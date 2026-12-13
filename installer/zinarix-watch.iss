; SPDX-License-Identifier: AGPL-3.0-or-later
;
; Windows installer for Zinarix Watch (Inno Setup 6).
; CI builds it with:
;   ISCC /DAppVersion=1.0.N /DSourceDir=<flutter Release folder> installer\zinarix-watch.iss
;
; It installs for the current user only (no administrator prompt), in
; %LOCALAPPDATA%\Programs\Zinarix Watch, with a Start menu entry and an
; uninstaller. The app's own updater runs a newer setup with /VERYSILENT
; /NOLAUNCH /LOG from a helper that waits for the app to close, records the
; setup's exit code and opens the app again.

#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\build\windows\x64\runner\Release"
#endif
#define AppName "Zinarix Watch"
#define AppExe "zinarix_watch.exe"

[Setup]
; Never change the AppId: Windows uses it to find the installed copy on updates.
AppId={{E3AC0845-EF82-4FE8-8CB6-90170CDA88ED}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=Zinarix
AppPublisherURL=https://github.com/abrahammettatobal-lang/RedmiWatchapp
AppSupportURL=https://github.com/abrahammettatobal-lang/RedmiWatchapp/issues
AppUpdatesURL=https://github.com/abrahammettatobal-lang/RedmiWatchapp/releases
VersionInfoVersion={#AppVersion}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\build\installer
OutputBaseFilename=zinarix-watch-setup
SetupIconFile=..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=force
RestartApplications=no
LicenseFile=..\LICENSE

[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[InstallDelete]
; Files from an older version that the new one no longer ships.
Type: filesandordirs; Name: "{app}\data"

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
; An update from inside the app runs silently; open the app again afterwards,
; unless the app's own helper (which passes /NOLAUNCH) opens it itself.
Filename: "{app}\{#AppExe}"; Flags: nowait; Check: RelaunchAfterSilentSetup

[Code]
function RelaunchAfterSilentSetup: Boolean;
var
  I: Integer;
begin
  Result := WizardSilent;
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), '/NOLAUNCH') = 0 then
      Result := False;
end;
