// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The app's name, ids and where its updates come from.

/// Name shown to the user.
const appName = 'Zinarix Watch';

/// Android application id (also used as the app's own id towards the watch).
const appPackage = 'dev.zinarix.watch';

/// Ids the app had before, so their notifications are never forwarded either.
const oldAppPackages = {'mx.metta.metta_watch'};

/// The GitHub build this copy came from (the number in the release tag
/// "build-N"). CI sets it with --dart-define=APP_BUILD; local builds are 0.
const appBuild = int.fromEnvironment('APP_BUILD');

/// Version shown in Settings.
const appVersion = appBuild == 0 ? '1.0.0 (local)' : '1.0.$appBuild';

/// Where releases are published.
const githubRepo = 'abrahammettatobal-lang/RedmiWatchapp';

const brandMark = 'assets/brand/zinarix_mark.png';
const brandLogo = 'assets/brand/zinarix_logo.png';
