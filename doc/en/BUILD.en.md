# Building the apps

You need the .NET 10 SDK, and the `freespeech-common` and `freespeech-server` repositories next to this one: the tests start real servers.

```bash
dotnet build FreeSpeech.Client.slnx
dotnet test FreeSpeech.Client.slnx
dotnet build FreeSpeech.Desktop.slnx
```

## Trying it locally

A relay and two clients, each with its own profile, in three terminals:

```bash
dotnet run --project ../freespeech-server/freespeech.relay --no-launch-profile --urls http://localhost:5299
dotnet run --project freespeech.console -- alice http://localhost:5299
dotnet run --project freespeech.console -- bob http://localhost:5299
```

The first time a profile starts, the console asks for three recovery phrases of at least 75 characters each, all different. `help` lists the commands.

## Android app

It needs the .NET Android workload, a path without accented characters and the `google-services.json` file of a Firebase project in `freespeech.mobile/`.

```bash
dotnet build FreeSpeech.Mobile.slnx -f net10.0-android36.0
dotnet build FreeSpeech.Mobile.slnx -f net10.0-windows10.0.19041.0
```

## Default addresses

The apps start with example servers. To build with your own, copy `freespeech.defaults.props.example` to `freespeech.defaults.props` and fill it in.
