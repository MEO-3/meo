# meo

Release packaging for the MEO 3 gateway. This repo holds no product source: it builds the sibling
repos. The packaging is being redesigned; for now it only builds the edge release binary.

## Contents

- [Quick start](#quick-start)
- [Docs](#docs)

## Quick start

With `meo-edge/` checked out next to this repo:

```bash
make build   # meo-edge release binary for the host arch, via `cross`
```

## Docs

- [.github/CONTRIBUTING.md](.github/CONTRIBUTING.md) — project layout and conventions
