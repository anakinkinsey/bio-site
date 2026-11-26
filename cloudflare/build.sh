#!/bin/sh
# Copies a redesign page (default: the live one) into public/ for Cloudflare.
#   ./build.sh               -> redesign/mine-v4.html
#   ./build.sh mine-v3.html  -> try another version, e.g. on staging
set -e
cd "$(dirname "$0")"
SRC="../redesign/${1:-mine-v4.html}"
mkdir -p public
sed "s#\.\./app/static/files/resume\.pdf#/resume.pdf#" "$SRC" > public/index.html
sed "s#\.\./app/static/files/resume\.pdf#/resume.pdf#" ../redesign/plain.html > public/plain.html
cp ../app/static/files/resume.pdf public/resume.pdf
