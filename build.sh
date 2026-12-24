#!/usr/bin/env bash
# Build both Quarto sites and assemble the GitHub Pages folder (docs/).
set -euo pipefail
cd "$(dirname "$0")"
QUARTO="${QUARTO:-quarto}"
if ! "$QUARTO" --version >/dev/null 2>&1; then
  QUARTO="$HOME/.local/share/mise/installs/aqua-quarto-dev-quarto-cli/1.11.9/quarto-1.11.9/bin/quarto"
fi
for club in aarc barc; do python3 tools/gen_site.py "$club"; done
for site in AARCwebReport BARCwebReport; do
  (cd "$site" && "$QUARTO" render)
done
rm -rf docs/AARCwebReport docs/BARCwebReport
mkdir -p docs
cp -r AARCwebReport/_site docs/AARCwebReport
cp -r BARCwebReport/_site docs/BARCwebReport
cp site-index/index.html docs/index.html
touch docs/.nojekyll
echo "Built docs/"
