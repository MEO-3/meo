# meo

The MEO 3 platform specs and release packaging for the gateway. This repo holds no product source:
it builds the sibling repos. The packaging is being redesigned; for now it only builds the hub
release binary.

## Contents

- [Quick start](#quick-start)
- [Docs](#docs)
- [License](#license)

## Quick start

With `meo-hub/` checked out next to this repo:

```bash
make build   # meo-hub release binary for the host arch, via `cross`
```

## Docs

- [docs/json/](docs/json/) — the platform docs and specs, shown in MEO Studio
- [.github/CONTRIBUTING.md](.github/CONTRIBUTING.md) — project layout and conventions

### Write docs

Studio shows what is on `main`. To preview your changes before pushing, set `MEO_DOCS_PATH` to this
folder in Studio's `.env`.

`docs/json/index.json` lists the sections and their pages; a page is the file with that path, a
`title`, a one-sentence `description` and a list of `blocks`:

| `type`      | Fields                                                                                    |
|-------------|-------------------------------------------------------------------------------------------|
| `heading`   | `level` (`2` or `3`), `text`                                                              |
| `text`      | `text`                                                                                    |
| `list`      | `items`                                                                                   |
| `note`      | `style` (`tip`, `note` or `warning`), `text`                                              |
| `steps`     | `items`, each with a `title` and `blocks`                                                 |
| `code`      | `language` (`bash`, `javascript`, `json`, `python` or `text`), `text`, optional `title`           |
| `code-tabs` | `tabs`, each with a `title`, `language` and `text`                                        |
| `image`     | `src` (an SVG or PNG in `images/`, about 480 wide), `alt`                                 |
| `cards`     | `items`, each with an `icon` (`app`, `board`, `code` or `hub`), `title`, `text`, `page`   |
| `table`     | `columns` (`key`, `title`, `code` for code style), `rows`, optional `id`                  |

Text can hold Markdown code and links. Link to a page by its path, `[Actions](device-model/actions)`,
or to a heading on the same page, `[Access](#access)`. Apps can read table rows as data, so keep
numbers as numbers.

## License

[CC BY 4.0](LICENSE): use and change the docs, and name MEO as the source.
