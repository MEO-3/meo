# Install on a gateway

## One-liner

```bash
curl -sSL https://raw.githubusercontent.com/MEO-3/meo/main/scripts/install_on_neo.sh | bash
```

`scripts/install_on_neo.sh` resolves the latest release and installs the .deb for the host
architecture. `--version=X.Y.Z` pins a release; `--uninstall` (or `--purge`) reverses it.

## By hand

From a downloaded artifact:

```bash
sudo apt install ./meo_<version>_arm64.deb
# or, anywhere / without root:
tar -xzf meo-<version>-linux-arm64.tar.gz && sudo meo/bin/install.sh
```

## What gets installed

| Path | Contents |
| --- | --- |
| `/opt/meo` | program files |
| `/etc/meo` | config: dpkg keeps your edits as conffiles, `install.sh` leaves a new version as `*.dist` |
| `/var/lib/meo` | data |
| `/lib/systemd/system` | `meo-ble.service`, `meo-service.service` |
| `/usr/bin/meo` | control CLI: `meo start`, `stop`, `restart`, `status`, `logs` |

`apt purge` or `sudo meo/bin/uninstall.sh [--purge]` reverses it.

## Run in place

Without root or systemd the extracted tree also runs in place: `meo/bin/meo start` spawns both
processes and logs to `meo/run/`.

## Constraints

- **The broker must be on the gateway.** The BLE service hardcodes `localhost:1883`; it is not
  configurable.
