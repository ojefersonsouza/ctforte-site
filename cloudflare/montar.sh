#!/bin/bash
# Monta a pasta do site para o Cloudflare Pages e o zip para subir.
# Uso: bash cloudflare/montar.sh   (rodar na raiz do repo)
set -e
cd "$(dirname "$0")/.."
rm -rf cloudflare/dist cloudflare/site.zip
mkdir -p cloudflare/dist
git ls-files | grep -v -E '^(cloudflare/|README.md$|vercel.json$|\.vercelignore$|\.gitignore$)' | while read -r f; do
  mkdir -p "cloudflare/dist/$(dirname "$f")"; cp "$f" "cloudflare/dist/$f"
done
cp cloudflare/_headers cloudflare/dist/
(cd cloudflare/dist && zip -qr ../site.zip .)
echo "ok: $(find cloudflare/dist -type f | wc -l | tr -d ' ') arquivos em cloudflare/dist e cloudflare/site.zip"
