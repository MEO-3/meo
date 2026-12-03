# Build

This repo holds no product source: it builds the sibling repos, stages their artifacts into one
tree, and packages it. It expects this workspace layout:

```
meo-3/
├── meo/        <- this repo
└── meo-edge/   edge service
```

## Commands

```bash
make dist            # host arch: tarball
make dist-arm64      # needs `cross` for the BLE binary
make deb             # .deb for the host arch, from the staged tree
make deb-arm64
make stage           # the tree alone, at build/stage/meo, no tarring
```

The build host needs **JDK 17–21** (the service's Gradle build fails on 22+, checked by
`make build-service`), `cross`, and podman/docker. `dpkg-deb` is absent on non-Debian hosts, so
`scripts/deb.sh` runs it in `debian:bookworm-slim`.

## Output

Artifacts land in `build/dist/`. The tarball extracts to `meo/`:

```
meo/
├── bin/          meo (start|stop|restart|status|logs), install.sh, uninstall.sh
├── service/      Java service: bin/ launcher + lib/*.jar
├── ble/          meo-helper (arch-matched)
├── config/       meo.env, mosquitto-meo.conf
├── systemd/      meo-ble, meo-service
└── data/         runtime home (meo.db)
```

## Known constraints

- **The JRE dependency is derived, not hardcoded.** `stage.sh` records the service's bytecode
  version in `BUILD_INFO` and `deb.sh` turns it into `Depends: openjdk-<n>-jre-headless`. A JDK-21
  build therefore requires openjdk-21, which **Debian 12 / Raspberry Pi OS Bookworm do not ship at
  all**, not even in backports. Those gateways need a JDK-17 rebuild, Debian 13, or a third-party
  JDK.
- **BLE binaries must be cross-built.** A host `cargo build` on a modern distro links a glibc newer
  than the gateways have, and the binary then refuses to start. `make dist` uses `cross` for both
  arches, and `stage.sh` fails the build if a binary's glibc floor exceeds `GLIBC_FLOOR` (2.36,
  Bookworm).
- **Firmware is not packaged.** `meo-arduino` ships to devices via PlatformIO.
