#!/bin/sh
# Copies the redesign into public/ for Cloudflare. Run from anywhere.
set -e
cd "$(dirname "$0")"
mkdir -p public
sed "s#\.\./app/static/files/resume\.pdf#/resume.pdf#" ../redesign/mine-v3.html > public/index.html
cp ../app/static/files/resume.pdf public/resume.pdf
