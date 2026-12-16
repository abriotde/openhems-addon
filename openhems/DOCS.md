# OpenHEMS add-on

## Configuration

Open the web interface (**Open Web UI**) and choose **Parameters** in the menu. You will declare:

1. your grid connection: the power sensor, your subscribed power and your contract;
2. your devices: for each one, the switch entity, its power and the strategy to use.

You don't need to create an access token: the add-on uses the one provided by Home Assistant.

All options are described in the [OpenHEMS configuration documentation](https://openhems.readthedocs.io/en/latest/configure.html).

## Add OpenHEMS to your dashboard

Add a **Webpage** card to your dashboard, with the address of the web interface followed by `/?n=1`. For example: `http://192.168.1.202:8000/?n=1` (use the IP address of your Home Assistant).

## Files

| File | Location |
|---|---|
| Log | `/share/openhems/openhems.log` |
| History (SQLite) | `/share/openhems/openhems.sqlite3` |

## Troubleshooting

* **The web interface doesn't open.** Check that the add-on is started, look at its **Log** tab, and check that no other service uses port 8000.
* **A device doesn't start.** Check in Home Assistant that its switch and sensors are available (not `unavailable` or `unknown`), that the device is scheduled, and that there is enough power margin. Then read `/share/openhems/openhems.log`.
* **You need more details.** Set `server.loglevel` to `debug` in the configuration and restart the add-on.

## Help

* [Questions and ideas](https://github.com/abriotde/openhems-sample/discussions)
* [Problem with the add-on](https://github.com/abriotde/openhems-addon/issues)
* [Problem with OpenHEMS itself](https://github.com/abriotde/openhems-sample/issues)
