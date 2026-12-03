# meo

Release packaging for the MEO 3 gateway. This repo holds no product source: it builds the sibling
repos into a tarball and a .deb.

## Contents

- [Quick start](#quick-start)
- [Docs](#docs)

## Quick start

Build, with `meo-edge/` checked out next to this repo:

```bash
make dist   # tarball for the host arch
make deb    # .deb for the host arch
```

Install on a gateway:

```bash
curl -sSL https://raw.githubusercontent.com/MEO-3/meo/main/scripts/install_on_neo.sh | bash
```

## Docs

- [docs/build.md](docs/build.md) — build commands, host requirements, output layout, constraints
- [docs/install.md](docs/install.md) — installing, what goes where, running without systemd
- [docs/release.md](docs/release.md) — cutting a release, release notes template
- [.github/CONTRIBUTING.md](.github/CONTRIBUTING.md) — project layout and conventions
