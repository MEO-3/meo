# meo

The MEO 3 platform specs and release packaging for the gateway. This repo holds no product source:
it builds the sibling repos. The packaging is being redesigned; for now it only builds the edge
release binary.

## Contents

- [Quick start](#quick-start)
- [Docs](#docs)

## Quick start

With `meo-edge/` checked out next to this repo:

```bash
make build   # meo-edge release binary for the host arch, via `cross`
```

## Docs

- [docs/specs/specs__dev_attr.md](docs/specs/specs__dev_attr.md) — device attributes
- [docs/specs/specs__dev_capability.md](docs/specs/specs__dev_capability.md) — device capabilities
- [docs/specs/specs__device_mqtt.md](docs/specs/specs__device_mqtt.md) — edge to device MQTT
- [docs/specs/specs__cloud_mqtt.md](docs/specs/specs__cloud_mqtt.md) — edge to cloud MQTT
- [.github/CONTRIBUTING.md](.github/CONTRIBUTING.md) — project layout and conventions
