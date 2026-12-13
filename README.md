# Kalyna

<img src="assets/image-sources/logo.png" alt="Kalyna Solutions logo" width="96" align="right">

Kalyna is the consulting site and portfolio of Daniel Jonsson, a software
developer based in Stockholm. It showcases his work in full-stack development,
DevOps, and technical team leadership, with selected projects, work history,
and ways to get in touch.

**Visit kalyna.se** · [Svenska](https://www.kalyna.se/) · [English](https://www.kalyna.se/en/)

The site is built with Tableau, an Elixir static site generator, using Phoenix
components and Tailwind CSS. Both languages share the same templates, and the
build also generates Markdown versions of the portfolio.

## Run locally

From the repository root, with Elixir 1.20, Erlang/OTP, Python 3, and
ImageMagick 7 (`magick`) with WebP support installed, run

```sh
mix deps.get
mix tableau.server
```

Open [localhost:4999](http://localhost:4999/) for a live-reloading preview.

## Edit the site

| To update | Edit |
| --- | --- |
| Portfolio copy and links | [`lib/portfolio_content.ex`](lib/portfolio_content.ex) |
| Work history | [`lib/experience.ex`](lib/experience.ex) |
| English translations | [`lib/translations.ex`](lib/translations.ex) |
| Page templates and styles | [`lib/pages/`](lib/pages/) and [`assets/css/site.css`](assets/css/site.css) |

Use `_pages/` for published pages and `_wip/` for unpublished pages. Edit
original raster artwork in `assets/image-sources/` or `assets/logo-sources/`.
The build generates the WebP, PNG, and ICO variants. Restart the preview or
run `mix kalyna.images` after editing a raster source during a preview session.
See the [company logo notes](notes/company-logos.md) for logo sources.

## Generate the CV PDFs

Install Chrome or Chromium before running the production build or development
server. Both commands generate the Swedish and English A4 CVs from the shared
portfolio data. Git ignores the generated PDFs under `extra/`.

Set `CHROME_BIN` to the browser executable if it is outside the standard
locations. To regenerate just the PDFs, run `mix kalyna.cv`. That task also
accepts `--chrome /path/to/chrome`.

## Test and publish

Run `mix test` to build and check the production site. In the [dev-machine](https://gitlab.com/DanOpcode/dev-machine)
environment, install the browser-test dependencies with `npm ci`, then `npm test`
checks both languages on desktop and mobile Chromium using the VM's Playwright
installation, including axe accessibility scans in both themes and with
disclosures closed and open.

```sh
npm ci
npm test
```

Build the production site with:

```sh
MIX_ENV=prod mix build
```

The [Pages workflow](.github/workflows/pages.yml) checks the production build on
pull requests and publishes the generated `docs/` to `www.kalyna.se` on pushes
to `main`. Git ignores the generated directory.

The build generates the downloadable vCard and sets `security.txt` to expire
365 days after the UTC build date.
