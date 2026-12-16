<div align="center">
  <img alt="OpenHEMS" src="logo.png" width="120">
  <h1>OpenHEMS add-on for Home Assistant</h1>
  <strong>Run your heavy appliances at the cheapest or sunniest time.<br>
  Local, open-source, installed in a few clicks.</strong>
</div>

<p align="center">
  <a href="https://github.com/abriotde/openhems-addon/blob/main/LICENSE"><img alt="Licence" src="https://img.shields.io/github/license/abriotde/openhems-addon"></a>
  <a href="https://github.com/abriotde/openhems-addon/releases"><img alt="GitHub release" src="https://img.shields.io/github/v/release/abriotde/openhems-addon"></a>
  <a href="https://github.com/abriotde/openhems-addon/actions"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/abriotde/openhems-addon/publish_docker.yaml?branch=main"></a>
  <a href="https://openhems.readthedocs.io/en/latest/"><img alt="Documentation" src="https://img.shields.io/readthedocs/openhems"></a>
</p>

[OpenHEMS](https://github.com/abriotde/openhems-sample) is a Home Energy Management System. You tell it what you want ("charge the car for 2 hours"), and it decides **when** to switch the device on: in off-peak hours, when electricity is cheap, or when your solar panels produce.

This repository packages OpenHEMS as a Home Assistant add-on.

![OpenHEMS in Home Assistant](images/screenshot.png)

## Requirements

* Home Assistant with add-on support (for example Home Assistant OS), on `amd64` or `aarch64`.
* A sensor for your grid power.
* For each device to manage: a switch entity, and ideally a power sensor.

## Installation

[![Add the repository to your Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fabriotde%2Fopenhems-addon)

1. Click the button above, or go to **Settings → Add-ons → Add-on store → ⋮ → Repositories** and add `https://github.com/abriotde/openhems-addon`.
2. Open **OpenHEMS** in the store and click **Install**. It can take a while, depending on your hardware.
3. Click **Start**. Enabling **Start on boot** and **Watchdog** is recommended.
4. Click **Open Web UI**, then open **Parameters** in the menu to declare your grid, your contract and your devices.

You don't need to create an access token: the add-on uses the one provided by Home Assistant.

A [video in French](https://www.youtube.com/watch?v=1rb9n-XyTsM) shows the installation and configuration. More details are in the [add-on documentation](openhems/DOCS.md) and the [OpenHEMS documentation](https://openhems.readthedocs.io/en/latest/).

> **Security:** the web interface (port 8000) has no authentication. Keep it on your local network and never expose it to the Internet. See [SECURITY.md](SECURITY.md).

## Where to ask

| I want to... | Go to |
|---|---|
| Ask a question or share an idea | [Discussions](https://github.com/abriotde/openhems-sample/discussions) |
| Report a problem with installing, starting or updating the add-on | [Add-on issues](https://github.com/abriotde/openhems-addon/issues) |
| Report a problem with scheduling, strategies, tariffs or the web interface | [OpenHEMS issues](https://github.com/abriotde/openhems-sample/issues) |
| Report a vulnerability | [SECURITY.md](SECURITY.md) |

Not sure which one? Open it here, we will move it if needed.

## Versions

The add-on follows the version number of OpenHEMS, so some numbers may be skipped. See the [changelog](openhems/CHANGELOG.md).

## Contributing

Testing on your own installation is already a great help. See [CONTRIBUTING.md](CONTRIBUTING.md) and our [Code of Conduct](CODE_OF_CONDUCT.md).

## Support the project

If OpenHEMS saves you money, you can [buy us a coffee](https://buymeacoffee.com/openhomesystem).

## License

See [LICENSE](LICENSE).
