# Lighthouse performance baseline | 2026-12-12

Measured the production output of `cb8254c533cd79d2d1dc96211bf2c2aa9a568ad2` for [#107](https://github.com/DanOpcode/kalyna.se/issues/107).

- Host: dev-machine, Fedora Linux 45 container, Linux `7.3.4+deb13-amd64` x86_64, AMD Ryzen 7 8700G, 16 logical CPUs and 91 GiB RAM visible.
- Runtime: Elixir 1.20.5, Erlang/OTP 29 (ERTS 17.1.3), Tailwind CSS 4.3.5, Python 3.15.2, Node.js 26.15.0 and npm 11.21.3.
- Browser: headless Google Chrome for Testing 160.0.8195.19, the Chromium executable supplied by mise-managed `@playwright/cli` 0.1.26.
- Lighthouse CLI 13.7.0, performance category, one fresh navigation per route and preset. The CLI defaults to mobile. `--preset=desktop` selects the desktop viewport, throttling and scoring configuration. Both use simulated throttling. [Lighthouse emulation documentation](https://github.com/GoogleChrome/lighthouse/blob/v13.7.0/docs/emulation.md)

## Reproduce

From the repository root in dev-machine, build production and keep the
loopback server running in one terminal.

```bash
MIX_ENV=prod mix deps.get
MIX_ENV=prod mix build
python3 -m http.server 4101 --bind 127.0.0.1 --directory docs
```

Run the following in a second Bash terminal with `jq` available. The commands
use the VM's current browser, so record the printed version for comparisons.
`--no-sandbox` lets headless Chromium start in the dev-machine container.
The JSON reports go to a temporary directory outside the checkout.

```bash
set -euo pipefail

installation="$(mise where npm:@playwright/cli)"
export CHROME_PATH="$(node - "$installation" <<'NODE'
const { createRequire } = require('node:module');
const installation = createRequire(process.argv[2] + '/package.json');
const cli = createRequire(installation.resolve('@playwright/cli/package.json'));
console.log(cli('playwright').chromium.executablePath());
NODE
)"
"$CHROME_PATH" --version

reports="$(mktemp -d)"
for route in sv en; do
  url=http://127.0.0.1:4101/
  if [[ "$route" == en ]]; then url="${url}en/"; fi

  for device in mobile desktop; do
    preset=()
    if [[ "$device" == desktop ]]; then preset=(--preset=desktop); fi

    npm exec --yes --package=lighthouse@13.7.0 -- lighthouse "$url" \
      "${preset[@]}" --only-categories=performance \
      --chrome-flags="--headless --no-sandbox" --output=json \
      --output-path="$reports/$route-$device.json" --quiet
  done
done
printf 'Reports: %s\n' "$reports"

jq -er '
  if .runtimeError or (.categories.performance.score == null) then
    error("Lighthouse did not score " + .requestedUrl)
  else
    [.requestedUrl, .configSettings.formFactor,
     (.categories.performance.score * 100 | round),
     (.audits["largest-contentful-paint"].numericValue | round),
     .audits["cumulative-layout-shift"].numericValue,
     (.audits["total-blocking-time"].numericValue | round),
     .audits["total-byte-weight"].numericValue] | @tsv
  end
' "$reports"/{sv-mobile,sv-desktop,en-mobile,en-desktop}.json
```

The columns are URL, form factor, performance score out of 100, Largest
Contentful Paint (LCP) in ms, Cumulative Layout Shift (CLS), Total Blocking
Time (TBT) in ms, and transferred bytes from Lighthouse's `total-byte-weight`
audit. LCP and TBT are rounded to the nearest millisecond. Stop the server
with Ctrl-C after the run.

## Results

| Route | Preset | Performance / 100 | LCP (ms) | CLS | TBT (ms) | Transfer (bytes) |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| `/` | Mobile | 100 | 1,369 | 0 | 0 | 231,636 |
| `/` | Desktop | 100 | 342 | 0 | 0 | 317,698 |
| `/en/` | Mobile | 100 | 1,365 | 0 | 0 | 229,038 |
| `/en/` | Desktop | 100 | 340 | 0 | 0 | 315,100 |

The reports confirmed 412 × 823 at 1.75× for mobile and 1350 × 940 at 1×
for desktop, with simulated CPU slowdown of 4× and 1×, respectively.

## Limits and follow-up

Loopback HTTP with Python's static server excludes GitHub Pages delivery,
including CDN behavior, HTTPS connection setup and production compression.
Browser updates, machine load and network conditions can move the results.
For a regression comparison, run both revisions on the same host and browser
with the same CLI and presets, and repeat before interpreting small changes.

Lighthouse navigation lab results do not directly measure Interaction to Next
Paint (INP). TBT describes main-thread blocking during page load and serves as
a lab proxy for responsiveness. Measuring INP requires interactions.
[web.dev on Total Blocking Time](https://web.dev/articles/tbt)

No follow-up issue was opened. Both routes recorded similar results within
each preset, with LCP below 1.4 s and zero measured CLS or TBT across all
four cases. This is the first baseline and provides no evidence of a
consequential regression.
