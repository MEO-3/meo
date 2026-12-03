# Contributing

This is the MEO 3 release packaging. It's one of four independent repos in the MEO 3 workspace
(`meo-edge`, `meo-cloud`, `meo-arduino` firmware, `meo` packaging); commit in each separately.

The repo holds no product source: it builds the sibling repos, stages their artifacts into one tree,
and packages that as a tarball and a .deb.

## Project layout

- `Makefile` — entry point: component builds, `stage`, `package`/`dist`, `deb`
- `VERSION` — release version; artifact names come from it
- `scripts/`
  - `stage.sh` — assembles `build/stage/meo` from the sibling repos' build output
  - `deb.sh` — turns the staged tree into a .deb (in a Debian container on non-Debian hosts)
  - `install_on_neo.sh` — installer for gateways, fetches the latest release from GitHub
- `payload/` — files shipped inside the package
  - `bin/` — `meo` control CLI, `install.sh`, `uninstall.sh` (tarball installs)
  - `config/` — `meo.env`, mosquitto config
  - `debian/` — `control.in`, `conffiles`, maintainer scripts
  - `systemd/` — `meo-ble.service`, `meo-service.service`
- `docs/` — build, install and release docs

Build output goes to `build/`, which is gitignored.

## Conventions

- Bash scripts start with `set -euo pipefail`; debian maintainer scripts are POSIX `sh` with
  `set -e`.
- When something is missing, fail with the paths that were searched and the command that builds
  it, rather than producing a half-built tree.
- Check scripts with `bash -n <script>` before committing.
- Identifiers follow the repo name: package `meo`, paths `/opt/meo`, `/etc/meo`, `/var/lib/meo`,
  CLI `meo`.
- Commits: small and scoped, Conventional Commits (`feat:`, `fix:`, `refactor:`, `docs:`).
