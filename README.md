# Bust'd website

Static site, no build step.

- `/` coming soon page (`index.html`)
- `/logo` logo system (`logo/index.html`)
- `/lookbook` swim lookbook (`lookbook/index.html`, images in `lookbook/img/`)
- `/assets/...` logo SVGs and PNGs

Vercel settings: Framework preset "Other", no build command, output directory = repo root.

## Updating

Run `./sync.sh` to copy the latest pages from the project's brand folder and designs/lookbook. It also adds a proper
document head (charset, mobile viewport, favicon) and the "Coming soon / Logo system" tab switcher
from `partials/site-tabs.html` to both pages. Then commit and push; Vercel redeploys automatically.
