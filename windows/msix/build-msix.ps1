# SPDX-License-Identifier: AGPL-3.0-or-later
#
# Packs the Flutter Release folder into build\msix\zinarix-watch.msix and signs
# it. Used by CI:
#   pwsh windows\msix\build-msix.ps1 -Version 1.0.N.0 -SourceDir build\windows\x64\runner\Release
# The certificate comes from $env:WINDOWS_CERT_PFX_BASE64 and
# $env:WINDOWS_CERT_PASSWORD (see docs/FIRMA_WINDOWS.md). Without them the
# package is still built, signed with a throwaway certificate, and a warning
# says it won't install until the real certificate exists.
param(
  [Parameter(Mandatory = $true)][string]$Version,
  [Parameter(Mandatory = $true)][string]$SourceDir
)
$ErrorActionPreference = 'Stop'
$root = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$out = Join-Path $root 'build\msix'
$stage = Join-Path $out 'stage'
Remove-Item $out -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $stage | Out-Null

# The Windows SDK tools, newest version on the machine.
$kits = "${env:ProgramFiles(x86)}\Windows Kits\10\bin"
$bin = Get-ChildItem $kits -Directory | Where-Object { $_.Name -match '^10\.' } |
  Sort-Object { [version]$_.Name } -Descending |
  ForEach-Object { Join-Path $_.FullName 'x64' } |
  Where-Object { Test-Path (Join-Path $_ 'makeappx.exe') } | Select-Object -First 1
if (-not $bin) { throw 'No encontré makeappx.exe del Windows SDK.' }
$makeappx = Join-Path $bin 'makeappx.exe'
$signtool = Join-Path $bin 'signtool.exe'

# The certificate: the real one from the secrets, or a throwaway one.
$pfx = Join-Path $env:RUNNER_TEMP 'zinarix-msix.pfx'
$pass = $env:WINDOWS_CERT_PASSWORD
if ($env:WINDOWS_CERT_PFX_BASE64) {
  [IO.File]::WriteAllBytes($pfx, [Convert]::FromBase64String($env:WINDOWS_CERT_PFX_BASE64))
} else {
  Write-Host '::warning::Sin certificado propio para el MSIX: este paquete no se podrá instalar. Ver docs/FIRMA_WINDOWS.md'
  $pass = [guid]::NewGuid().ToString('N')
  $tmp = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=Zinarix Watch' `
    -CertStoreLocation Cert:\CurrentUser\My -NotAfter (Get-Date).AddDays(2) `
    -TextExtension @('2.5.29.19={text}')
  Export-PfxCertificate -Cert $tmp -FilePath $pfx -Password (ConvertTo-SecureString $pass -AsPlainText -Force) | Out-Null
}
$cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($pfx, $pass)
$publisher = $cert.Subject

# Files: the app, the logos and the manifest with version and publisher.
Copy-Item (Join-Path $SourceDir '*') $stage -Recurse
Copy-Item (Join-Path $PSScriptRoot 'Assets') (Join-Path $stage 'Assets') -Recurse
$manifest = Get-Content (Join-Path $PSScriptRoot 'AppxManifest.xml') -Raw
$manifest = $manifest.Replace('__VERSION__', $Version).Replace('__PUBLISHER__', [Security.SecurityElement]::Escape($publisher))
Set-Content -Path (Join-Path $stage 'AppxManifest.xml') -Value $manifest -Encoding UTF8

$msix = Join-Path $out 'zinarix-watch.msix'
& $makeappx pack /o /h SHA256 /d $stage /p $msix | Out-Null
if ($LASTEXITCODE -ne 0) { throw "makeappx falló ($LASTEXITCODE)" }
& $signtool sign /q /fd SHA256 /f $pfx /p $pass $msix
if ($LASTEXITCODE -ne 0) { throw "signtool falló ($LASTEXITCODE)" }

# The public half of the certificate, for the one-time trust step.
[IO.File]::WriteAllBytes((Join-Path $out 'zinarix-watch.cer'), $cert.Export('Cert'))
Remove-Item $pfx -Force
Write-Host "MSIX listo: $msix ($publisher)"
