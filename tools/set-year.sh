#!/usr/bin/env bash
# Writes the copyright year into every notice. Usage: tools/set-year.sh [YEAR]
set -euo pipefail
cd "$(dirname "$0")/.."
y="${1:-$(TZ=Africa/Cairo date +%Y)}"
[[ "$y" =~ ^20[0-9]{2}$ ]] || { echo "bad year: $y" >&2; exit 1; }
sed -i -E \
  -e "s/([Cc]opyright )20[0-9]{2}/\1$y/g" \
  -e "s/(&#169; )20[0-9]{2}/\1$y/g" \
  -e "s/(\.svg\?v=)20[0-9]{2}/\1$y/g" \
  README.md NOTICE plugin/README.md install.sh install.ps1 install.cmd \
  docs/assets/signature-dark.svg docs/assets/signature-light.svg
