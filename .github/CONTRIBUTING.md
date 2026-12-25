# Contributing

This is the MEO 3 platform specs and release packaging. It's one of four independent repos in the MEO 3 workspace
(`meo-edge`, `meo-cloud`, `meo-embedded` firmware, `meo` packaging); commit in each separately.

The packaging is being redesigned: for now the `Makefile` only builds the meo-edge release binary
(`make build`).

## Project layout

- `Makefile` — `build` (meo-edge release binary for the host arch) and `clean`
- `VERSION` — release version; artifact names come from it
- `docs/specs/` — platform specs shared by meo-edge, meo-cloud and meo-embedded

Build output goes to `build/`, which is gitignored.

## Conventions

- Identifiers follow the repo name: package `meo`, paths `/opt/meo`, `/etc/meo`, `/var/lib/meo`,
  CLI `meo`.
- Commits: small and scoped, Conventional Commits (`feat:`, `fix:`, `refactor:`, `docs:`).
