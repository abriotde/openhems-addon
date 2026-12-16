# Contributing to the OpenHEMS add-on

Thank you for helping! By taking part you agree to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Which repository?

* **This one** contains the Home Assistant packaging: Dockerfile, add-on configuration, startup script, add-on documentation.
* **[openhems-sample](https://github.com/abriotde/openhems-sample)** contains OpenHEMS itself: strategies, tariffs, drivers, web interface. Code changes for those go there, see its [contributing guide](https://github.com/abriotde/openhems-sample/blob/main/CONTRIBUTING.md).

## Ways to help without writing code

* Install the add-on and tell us what was unclear.
* Test on `aarch64` hardware (Raspberry Pi 4 or 5...) and report how it goes.
* Improve the documentation or add screenshots.
* Answer other users in the [discussions](https://github.com/abriotde/openhems-sample/discussions).

## Working on the add-on

The add-on is in the `openhems/` folder. It installs the version of OpenHEMS pinned in `openhems/requirements.txt` from PyPI.

Check that the image builds:

```bash
docker build --build-arg TARGETARCH=amd64 -t openhems-addon:dev openhems
```

To try it in Home Assistant, copy the `openhems/` folder into the `/addons` folder of your Home Assistant, and remove the `image:` line from the copied `config.yaml` (otherwise Home Assistant downloads the published image and ignores your changes). It then appears under **Local add-ons** in the store.

The `openhems-test/` folder is a separate variant used to test images before a release.

## Pull requests

1. Create a branch from `main`.
2. Keep the change small and say how you tested it (architecture, Home Assistant version).
3. Add a line in `openhems/CHANGELOG.md` if users will notice the change.
4. Don't change `version:` in `openhems/config.yaml`: maintainers set it when releasing.
