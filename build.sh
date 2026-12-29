#!/usr/bin/env bash
# Decode the site's binary assets (stored as base64 text in the repo) into dist/.
set -euo pipefail
rm -rf dist
mkdir -p dist
cp index.html privacy.html terms.html robots.txt sitemap.xml dist/
find _b64 -type f -name '*.b64' | while read -r f; do
  rel="${f#_b64/}"
  rel="${rel%.b64}"
  mkdir -p "dist/$(dirname "$rel")"
  base64 -d "$f" > "dist/$rel"
done
cd dist && sha256sum $(find . -type f | sort)
