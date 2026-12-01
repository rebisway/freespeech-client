# Compiler les applications

Il faut le SDK .NET 10, et les dépôts `freespeech-common` et `freespeech-server` à côté de celui-ci : les tests lancent de vrais serveurs.

```bash
dotnet build FreeSpeech.Client.slnx
dotnet test FreeSpeech.Client.slnx
dotnet build FreeSpeech.Desktop.slnx
```

## Essai en local

Un relais et deux clients, chacun avec son profil, dans trois terminaux :

```bash
dotnet run --project ../freespeech-server/freespeech.relay --no-launch-profile --urls http://localhost:5299
dotnet run --project freespeech.console -- alice http://localhost:5299
dotnet run --project freespeech.console -- bob http://localhost:5299
```

Au premier lancement d’un profil, la console demande trois phrases de récupération d’au moins 75 caractères chacune, toutes différentes. `help` liste les commandes.

## Application Android

Elle demande la charge de travail Android de .NET, un chemin sans caractères accentués et le fichier `google-services.json` d’un projet Firebase dans `freespeech.mobile/`.

```bash
dotnet build FreeSpeech.Mobile.slnx -f net10.0-android36.0
dotnet build FreeSpeech.Mobile.slnx -f net10.0-windows10.0.19041.0
```

## Adresses par défaut

Les applications démarrent avec des serveurs d’exemple. Pour compiler avec les vôtres, copiez `freespeech.defaults.props.example` en `freespeech.defaults.props` et renseignez-le.
