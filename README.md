<p align="right"><a href="README.fr.md">Français</a></p>

<p align="center"><img src=".github/readme/banner-en.svg" width="100%" alt="FreeSpeech · Apps. Android, Windows and Linux."></p>

The apps of [FreeSpeech](https://github.com/rebisway/freespeech), an end-to-end encrypted messenger with no account and no phone number.

## Download

| Platform | Installation |
|---|---|
| Android 7 and later | [Google Play](https://play.google.com/store/apps/details?id=org.freespeech.mobile) or [APK file](https://github.com/rebisway/freespeech/releases/latest) |
| Windows | [Download](https://github.com/rebisway/freespeech/releases/latest) |
| Linux | [Download](https://github.com/rebisway/freespeech/releases/latest) · [installation](doc/en/INSTALL_DESKTOP_LINUX.en.md) |

## The apps

<p align="center">
  <img src="store/screenshots/en/01-chats.png" alt="FreeSpeech" width="250">
  <img src="store/screenshots/en/03-chat.png" alt="FreeSpeech" width="250">
  <img src="store/screenshots/en/05-group-chat.png" alt="FreeSpeech" width="250">
</p>

Chats and groups, replies and reactions, photos, videos and documents, contacts added by QR code and verified, encrypted backup, PIN lock and remote wipe. Ten languages, light and dark themes. [All features](doc/en/FEATURES.en.md).

<p align="center"><img src=".github/readme/desktop-en.jpg" width="100%" alt="FreeSpeech on a computer"></p>

## Getting started

On first launch the app creates your identity on the device and asks you to save it: nobody can recover it for you. Then add a contact with a QR code or a single-use card. Servers are chosen in the settings.

## Building

```bash
dotnet build FreeSpeech.Client.slnx
```

The `freespeech-common` and `freespeech-server` repositories must sit next to this one. [Details, Android app and tests](doc/en/BUILD.en.md).

## Documentation

| Subject | French | English |
|---|---|---|
| Mobile and desktop features | [FEATURES.fr.md](doc/fr/FEATURES.fr.md) | [FEATURES.en.md](doc/en/FEATURES.en.md) |
| Installing the desktop client on Linux | [INSTALL_DESKTOP_LINUX.fr.md](doc/fr/INSTALL_DESKTOP_LINUX.fr.md) | [INSTALL_DESKTOP_LINUX.en.md](doc/en/INSTALL_DESKTOP_LINUX.en.md) |
| Client architecture, classes and database | [doc/diagrams/](doc/diagrams/) | [doc/diagrams/](doc/diagrams/) |
| Building the apps | [BUILD.fr.md](doc/fr/BUILD.fr.md) | [BUILD.en.md](doc/en/BUILD.en.md) |

## Other repositories

| Repository | Content |
|---|---|
| [freespeech](https://github.com/rebisway/freespeech) | Project overview |
| [freespeech-common](https://github.com/rebisway/freespeech-common) | Protocol and shared library |
| [freespeech-server](https://github.com/rebisway/freespeech-server) | Relay, push gateway, directory |

## Contributing

Bug reports, reviews, tests and fixes are welcome. To report a security vulnerability, write to <contact@rebisway.com>.

## Licence

[GNU AGPL v3.0 or later](LICENSE) · © 2024-2026 Thomas Gourgnier
