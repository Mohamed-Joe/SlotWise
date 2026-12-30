#!/usr/bin/env bash
# Usage: ./install.sh [claude|codex|cursor|gemini|all] [--project DIR] [--uninstall]
# Copyright 2026 Mr. Joe. Apache-2.0.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/plugin/skills"
target="all"; base="$HOME"; remove=0
while [ $# -gt 0 ]; do
  case "$1" in
    claude|codex|cursor|gemini|all) target="$1" ;;
    --uninstall) remove=1 ;;
    --project) base="${2:?--project needs a folder}"; shift ;;
    *) echo "Usage: $0 [claude|codex|cursor|gemini|all] [--project DIR] [--uninstall]" >&2; exit 1 ;;
  esac
  shift
done
put() {
  local dest="$base/$1" s n f
  for s in "$src"/*/; do
    n="$(basename "$s")"
    if [ "$remove" = 1 ]; then
      for f in "$s"*.md; do rm -f "$dest/$n/$(basename "$f")"; done
      rmdir "$dest/$n" 2>/dev/null || true
    else
      mkdir -p "$dest/$n"; cp "$s"*.md "$dest/$n/"
    fi
  done
  if [ "$remove" = 1 ]; then echo "removed -> $dest"; else echo "installed -> $dest"; fi
}
case "$target" in
  claude) put .claude/skills ;;
  codex)  put .agents/skills ;;
  cursor) put .cursor/skills ;;
  gemini) put .gemini/skills ;;
  all) put .claude/skills; put .agents/skills; put .cursor/skills; put .gemini/skills ;;
esac
