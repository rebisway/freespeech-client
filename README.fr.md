<p align="right"><a href="README.md">English</a></p>

<p align="center"><img src=".github/readme/banner-fr.svg" width="100%" alt="FreeSpeech · Applications. Android, Windows et Linux."></p>

Les applications de [FreeSpeech](https://github.com/rebisway/freespeech), messagerie chiffrée de bout en bout sans compte ni numéro de téléphone.

## Télécharger

| Plateforme | Installation |
|---|---|
| Android 7 et ultérieur | [Google Play](https://play.google.com/store/apps/details?id=org.freespeech.mobile) ou [fichier APK](https://github.com/rebisway/freespeech/releases/latest) |
| Windows | [Télécharger](https://github.com/rebisway/freespeech/releases/latest) |
| Linux | [Télécharger](https://github.com/rebisway/freespeech/releases/latest) · [installation](doc/fr/INSTALL_DESKTOP_LINUX.fr.md) |

## Les applications

<p align="center">
  <img src="store/screenshots/en/01-chats.png" alt="FreeSpeech" width="250">
  <img src="store/screenshots/en/03-chat.png" alt="FreeSpeech" width="250">
  <img src="store/screenshots/en/05-group-chat.png" alt="FreeSpeech" width="250">
</p>

Conversations et groupes, réponses et réactions, photos, vidéos et documents, contacts ajoutés par QR code et vérifiés, sauvegarde chiffrée, code PIN et effacement à distance. Dix langues, thèmes clair et sombre. [Toutes les fonctionnalités](doc/fr/FEATURES.fr.md).

<p align="center"><img src=".github/readme/desktop-fr.jpg" width="100%" alt="FreeSpeech sur ordinateur"></p>

## Utilisation

À la première ouverture, l’application crée votre identité sur l’appareil et vous demande de la sauvegarder : personne ne peut la récupérer à votre place. Ajoutez ensuite un contact par QR code ou fiche à usage unique. Les serveurs se choisissent dans les réglages.

## Compilation

```bash
dotnet build FreeSpeech.Client.slnx
```

Les dépôts `freespeech-common` et `freespeech-server` doivent se trouver à côté de celui-ci. [Détails, application Android et tests](doc/fr/BUILD.fr.md).

## Documentation

| Sujet | Français | English |
|---|---|---|
| Fonctionnalités du mobile et du bureau | [FEATURES.fr.md](doc/fr/FEATURES.fr.md) | [FEATURES.en.md](doc/en/FEATURES.en.md) |
| Installer le client de bureau sous Linux | [INSTALL_DESKTOP_LINUX.fr.md](doc/fr/INSTALL_DESKTOP_LINUX.fr.md) | [INSTALL_DESKTOP_LINUX.en.md](doc/en/INSTALL_DESKTOP_LINUX.en.md) |
| Architecture cliente, classes et base de données | [doc/diagrams/](doc/diagrams/) | [doc/diagrams/](doc/diagrams/) |
| Compiler les applications | [BUILD.fr.md](doc/fr/BUILD.fr.md) | [BUILD.en.md](doc/en/BUILD.en.md) |

## Les autres dépôts

| Dépôt | Contenu |
|---|---|
| [freespeech](https://github.com/rebisway/freespeech) | Présentation du projet |
| [freespeech-common](https://github.com/rebisway/freespeech-common) | Protocole et bibliothèque partagée |
| [freespeech-server](https://github.com/rebisway/freespeech-server) | Relais, passerelle de notifications, annuaire |

## Contribuer

Les signalements, les relectures, les tests et les corrections sont les bienvenus. Pour signaler une faille de sécurité, écrivez à <contact@rebisway.com>.

## Licence

[GNU AGPL v3.0 ou ultérieure](LICENSE) · © 2024-2026 Thomas Gourgnier
