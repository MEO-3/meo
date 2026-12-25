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

- [docs/specs/specs__dev_info.md](docs/specs/specs__dev_info.md) — device info
- [docs/specs/specs__dev_prop.md](docs/specs/specs__dev_prop.md) — device properties
- [docs/specs/specs__dev_act.md](docs/specs/specs__dev_act.md) — device actions
- [docs/specs/meo/specs__radio_proxy.md](docs/specs/meo/specs__radio_proxy.md) — radio proxy to hub MQTT
- [docs/specs/meo/specs__device_mqtt.md](docs/specs/meo/specs__device_mqtt.md) — edge to device MQTT
- [.github/CONTRIBUTING.md](.github/CONTRIBUTING.md) — project layout and conventions
