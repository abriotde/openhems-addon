# Security policy

## Supported versions

Security fixes are made on the latest release of the add-on. Please update before reporting a problem.

## Reporting a vulnerability

**Please don't open a public issue.** Report it privately:

* on GitHub: <https://github.com/abriotde/openhems-addon/security/advisories/new>;
* or by email to **contact@openhomesystem.com**, with "OpenHEMS security" in the subject.

Tell us what you found, how to reproduce it, the version and the possible impact. A problem in OpenHEMS itself (not in the packaging) can also be reported on [openhems-sample](https://github.com/abriotde/openhems-sample/security/advisories/new).

## Good to know before you install

* **The web interface has no authentication.** The add-on publishes it on port 8000, so anyone who can reach that port can schedule your devices and edit the OpenHEMS configuration. Never forward this port to the Internet. For remote access, use a VPN or a reverse proxy with authentication and HTTPS.
* **The add-on can call the Home Assistant API** (`homeassistant_api: true`), which is how it switches your devices.
* **The add-on has read-write access to the Home Assistant configuration folder and to `/share`** (see `map` in `openhems/config.yaml`). The configuration folder usually contains `secrets.yaml`. Install it only on a system where you accept this, and keep backups.
* **Remove secrets before sharing logs or configuration** in an issue or a discussion.
