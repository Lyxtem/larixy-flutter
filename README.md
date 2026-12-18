# Larixy Mobile

Native Android and iOS client for [Larixy](https://larixy.xyz), built with
[Flutter](https://flutter.dev).

Larixy is a fork of Fluxer (© Fluxer Platform AB), licensed under
AGPL-3.0 with the app store additional permission in
[LICENSE-APPSTORE-EXCEPTION](./LICENSE-APPSTORE-EXCEPTION). See
[NOTICE](./NOTICE). Larixy is not affiliated with or endorsed by Fluxer
Platform AB.

Source code: https://github.com/Lyxtem/larixy-flutter

## Download

> [!WARNING]
> [Fluxer Oxygen](https://fluxer.com/help/fluxer-oxygen) desktop client is currently in an open Canary (Alpha), we are not accepting bug reports for it at this time. Any reports for Oxygen on the feedback site will be closed.
>
> This is a Canary so there will be bugs and things can break at any moment.

| Platform | Channel | Status | Get it |
| --- | --- | --- | --- |
| iOS | App Store | Stable | [Download](https://apps.apple.com/app/id6761338365) |
| iOS | AltStore PAL | Soon | — |
| iOS | TestFlight | Active | Invite only |
| Android | Google Play | Stable / Beta | [Download](https://play.google.com/store/apps/details?id=com.fluxer) |
| Android | GitHub APK | Stable / Beta | [Releases](https://github.com/fluxerapp/flutter_client/releases) (FCM/OSS below) |
| Android | Obtainium | Stable / Beta | [Auto-updates from GitHub](#auto-updates-with-obtainium) |
| Android | F-Droid | Soon | — |
| Android | Accrescent | Waiting for Accrescent submissions to be open | — |
| macOS (Oxygen) | Direct | Open Canary **(not accepting bug reports)** | [Installer](https://pkgs.fluxer.com/oxygen/latest/macos) - [Portable](https://pkgs.fluxer.com/oxygen/latest/macos-portable) |
| Windows (Oxygen) | Direct | Open Canary **(not accepting bug reports)** | [Installer](https://pkgs.fluxer.com/oxygen/latest/windows) - [Portable](https://pkgs.fluxer.com/oxygen/latest/windows-portable) |
| Linux (Oxygen) | Direct | Open Canary **(not accepting bug reports)** | AppImage: [Download](https://pkgs.fluxer.com/oxygen/latest/linux-appimage) - Flatpak: `flatpak install --from https://pkgs.fluxer.com/oxygen/latest/linux-flatpakref` |

### Android (APK)

Download the latest **beta** build from [GitHub releases](https://github.com/fluxerapp/flutter_client/releases).

**Most phones (Samsung, Pixel, etc.):** install the **FCM** APK. Look for `betafcm` in the name, e.g. `app-arm64-v8a-betafcm-release.apk`. Not sure which file? Pick the one with `arm64-v8a`, or the universal `app-betafcm-release.apk`.

**Degoogled phones (GrapheneOS, no Google apps):** install the **OSS** APK (`betaoss`) and set up [UnifiedPush](https://unifiedpush.org) (e.g. Sunup).

#### Auto-updates with Obtainium

**Easiest install:** use [Obtainium](https://obtainium.imranr.dev/) to install and auto-update from GitHub. Beta releases are marked **pre-release** on GitHub, so the link must enable that option — the simple `obtainium://add/...` URL cannot do this.

Use **one** of these one-click links (FCM for most phones, OSS for degoogled). Each enables pre-releases, filters to the correct APK (`betafcm` or `betaoss`), and picks the right CPU architecture automatically:

- **Fluxer Beta (FCM):** [Add to Obtainium](https://apps.obtainium.page/redirect?r=obtainium%3A%2F%2Fapp%2F%7B%22id%22%3A%22com.fluxer%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Ffluxerapp%2Fflutter_client%22%2C%22author%22%3A%22fluxerapp%22%2C%22name%22%3A%22Fluxer%20Beta%20%28FCM%29%22%2C%22additionalSettings%22%3A%22%7B%5C%22includePrereleases%5C%22%3Atrue%2C%5C%22fallbackToOlderReleases%5C%22%3Atrue%2C%5C%22apkFilterRegEx%5C%22%3A%5C%22betafcm%5C%22%2C%5C%22autoApkFilterByArch%5C%22%3Atrue%7D%22%7D)
- **Fluxer Beta (OSS):** [Add to Obtainium](https://apps.obtainium.page/redirect?r=obtainium%3A%2F%2Fapp%2F%7B%22id%22%3A%22com.fluxer%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Ffluxerapp%2Fflutter_client%22%2C%22author%22%3A%22fluxerapp%22%2C%22name%22%3A%22Fluxer%20Beta%20%28OSS%29%22%2C%22additionalSettings%22%3A%22%7B%5C%22includePrereleases%5C%22%3Atrue%2C%5C%22fallbackToOlderReleases%5C%22%3Atrue%2C%5C%22apkFilterRegEx%5C%22%3A%5C%22betaoss%5C%22%2C%5C%22autoApkFilterByArch%5C%22%3Atrue%7D%22%7D)

## APK Verification

Stable, beta, and canary Android release builds on GitHub are signed with this SHA-256 certificate fingerprint:
`91:E4:98:E1:B8:A6:C8:BA:99:41:5E:DB:29:78:29:6B:6C:58:BA:A5:E2:D2:A6:49:CE:C6:2D:A7:A8:29:C7:BC`

Google Play Store builds are signed with Googles key: `2D:DE:2A:9D:3D:13:7C:17:87:31:3D:D8:BB:61:F4:59:3C:2A:97:18:05:B3:ED:F6:B8:39:B0:AA:D2:E7:76:C9`

## Bug reporting

Report bugs and request features at [feedback.fluxer.com](https://feedback.fluxer.com). Sign in with your Fluxer account. GitHub Issues are closed.

## Contributing

See [`CONTRIBUTING.md`](./CONTRIBUTING.md) for developer setup, builds, translations, and pull request guidelines.

## License

Fluxer Mobile is licensed under the [GNU Affero General Public License v3](./LICENSE) (AGPLv3), together with an [App Store additional permission](./LICENSE-APPSTORE-EXCEPTION) under section 7 of the AGPLv3 that allows the app to be distributed through application stores (such as the Apple App Store and Google Play) without changing the project's public AGPLv3 licensing.
