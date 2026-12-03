# meo

Release packaging for the MEO 3 gateway. This repo holds **no product source** — it builds the sibling repos, stages their artifacts into one tree, and packages it.

Expected workspace layout:

```
meo-3/
├── meo/        <- this repo
└── meo-edge/   edge service
```

## Build

```bash
make dist            # host arch: tarball
make dist-arm64      # needs `cross` for the BLE binary
make deb             # .deb for the host arch, from the staged tree
make deb-arm64
make stage           # the tree alone, at build/stage/meo, no tarring
```

Build host needs **JDK 17–21** (the service's Gradle build fails on 22+, checked by `make build-service`), `cross`, and podman/docker — `dpkg-deb` is absent on non-Debian hosts, so `scripts/deb.sh` runs it in `debian:bookworm-slim`.

Output lands in `build/dist/`. The tarball extracts to `meo/`:

```
meo/
├── bin/          meo (start|stop|restart|status|logs), install.sh, uninstall.sh
├── service/      Java service: bin/ launcher + lib/*.jar
├── ble/          meo-helper (arch-matched)
├── config/       meo.env, mosquitto-meo.conf
├── systemd/      meo-ble, meo-service
└── data/         runtime home (meo.db)
```

## Install on a gateway

```bash
curl -sSL https://raw.githubusercontent.com/MEO-3/meo/main/scripts/install_on_neo.sh | bash
```

`scripts/install_on_neo.sh` resolves the latest release and installs the .deb for the host architecture. `--version=X.Y.Z` pins a release; `--uninstall` (or `--purge`) reverses it.

By hand, from a downloaded artifact:

```bash
sudo apt install ./meo_<version>_arm64.deb
# or, anywhere / without root:
tar -xzf meo-<version>-linux-arm64.tar.gz && sudo meo/bin/install.sh
```

Both install to `/opt/meo` (program files), `/etc/meo` (config — dpkg keeps your edits as conffiles, `install.sh` leaves a new version as `*.dist`), `/var/lib/meo` (data), plus the two systemd units and `/usr/bin/meo`. `apt purge` or `sudo meo/bin/uninstall.sh [--purge]` reverses it.

Without root or systemd the tree also runs in place: `meo/bin/meo start` spawns both processes and logs to `meo/run/`.

## Known constraints

- **The JRE dependency is derived, not hardcoded.** `stage.sh` records the service's bytecode version in `BUILD_INFO` and `deb.sh` turns it into `Depends: openjdk-<n>-jre-headless`. A JDK-21 build therefore requires openjdk-21, which **Debian 12 / Raspberry Pi OS Bookworm do not ship at all**, not even in backports. Those gateways need a JDK-17 rebuild, Debian 13, or a third-party JDK.
- **Broker must be on the gateway.** The Rust BLE service hardcodes `localhost:1883`; it is not configurable.
- **BLE binaries must be cross-built.** A host `cargo build` on a modern distro links a glibc newer than the gateways have, and the binary then refuses to start. `make dist` uses `cross` for both arches, and `stage.sh` fails the build if a binary's glibc floor exceeds `GLIBC_FLOOR` (2.36, Bookworm).
- **Firmware is not packaged.** `meo-arduino` ships to devices via PlatformIO.

Cutting a release: see [RELEASE.md](RELEASE.md).
