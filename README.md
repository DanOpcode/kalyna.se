# Kalyna

<img src="extra/images/logo-128.webp" alt="Kalyna Solutions logo" width="96" align="right">

Kalyna is the consulting site and portfolio of Daniel Jonsson, a software
developer based in Stockholm. It showcases his work in full-stack development,
DevOps, and technical team leadership, with selected projects, work history,
and ways to get in touch.

**Visit kalyna.se** · [Svenska](https://www.kalyna.se/) · [English](https://www.kalyna.se/en/)

The site is built with Tableau, an Elixir static site generator, using Phoenix
components and Tailwind CSS. Both languages share the same templates, and the
build also generates Markdown versions of the portfolio.

## Run locally

From the repository root, with Elixir 1.20 and Erlang/OTP installed, run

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

Use `_pages/` for published pages and `_wip/` for unpublished pages. If you
replace an original image, run [`python3 scripts/optimize-images.py`](scripts/optimize-images.py)
with ImageMagick 7 installed to regenerate the WebP assets and optimized PNGs.
The original social card and 512px favicon are in `assets/image-sources/`. See the
[company logo notes](notes/company-logos.md) for logo sources.

## Test and publish

Run `mix test` for the Elixir checks. In the [dev-machine](https://gitlab.com/DanOpcode/dev-machine)
environment, `npm test` also checks both languages on desktop and mobile
Chromium using the VM's Playwright installation.

```sh
MIX_ENV=prod mix build
```

The [Pages workflow](.github/workflows/pages.yml) builds the production site on
pull requests and publishes the generated `docs/` from `main` once Pages is
configured to use GitHub Actions.

Until the first workflow deployment succeeds, rebuild after changing site
content, templates, or assets, and include the generated `docs/` changes in the
same pull request. After the cutover, the workflow builds the published copy.

For the cutover, verify the pull request build and merge the workflow into
`main`. In **Settings → Pages**, select **GitHub Actions** as the publishing
source and confirm that the custom domain is still `www.kalyna.se`. Run
**Publish GitHub Pages** from `main` in the Actions tab and verify that both
language versions load on the custom domain.

The build generates the downloadable vCard from the public contact details.
