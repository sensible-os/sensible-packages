#!/usr/bin/env bash
# Smoke test for google-antigravity-ide-bin: the Antigravity IDE desktop app,
# a VS Code fork Electron tree installed under lib/ with the ELF interpreter
# and RUNPATH patched for the store, a wrapped main binary, a desktop entry
# and a login-dance launcher.  Check what can be checked headlessly: the tree
# layout, the patched loader of every ELF that gets exec'd, the synthesized
# .desktop and icon, and the wrapper's answer to --version (the IDE's CLI
# entry prints the embedded VS Code base version and commit before any GUI,
# account or network is touched -- measured on this exact pin).
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

launcher="$out/bin/antigravity-ide"
appdir="$out/lib/antigravity-ide"

[ -x "$launcher" ] || { echo "missing launcher $launcher" >&2; exit 1; }
[ -f "$appdir/antigravity-ide" ] || { echo "missing main binary" >&2; exit 1; }
[ -f "$appdir/resources/app/product.json" ] ||
  { echo "missing product.json" >&2; exit 1; }

# Every ELF the package execs must have its interpreter rewritten to the
# store loader: the kernel resolves PT_INTERP literally, and upstream's
# /lib64/ld-linux-x86-64.so.2 does not exist on Guix.  A patchelf
# regression answers ENOENT at launch, not at smoke time.
for elf in antigravity-ide chrome_crashpad_handler chrome-sandbox; do
  interp="$(readelf -l "$appdir/$elf" 2>/dev/null |
    sed -n 's/.*Requesting program interpreter: \(.*\)]/\1/p')"
  case "$interp" in
    /gnu/store/*/ld-linux-x86-64.so.2) ;;
    *) echo "$elf interpreter not patched: $interp" >&2; exit 1 ;;
  esac
done

# The Antigravity release version lives in product.json as ideVersion (the
# `version' field there is the VS Code base, not the IDE release).
idever="$(grep -oE '"ideVersion"[[:space:]]*:[[:space:]]*"[^"]*"' \
  "$appdir/resources/app/product.json" | head -1 |
  sed -E 's/.*"([^"]*)"$/\1/')"
case "$idever" in
  2.10.0) ;;
  *) echo "product.json ideVersion is not the packaged pin: $idever" >&2; exit 1 ;;
esac

# The desktop entry and its icon must exist and point at our launcher.
[ -f "$out/share/applications/antigravity-ide.desktop" ] ||
  { echo "missing .desktop entry" >&2; exit 1; }
[ -f "$out/share/icons/hicolor/scalable/apps/antigravity-ide.svg" ] ||
  { echo "missing icon" >&2; exit 1; }
grep -q "Exec=$out/bin/antigravity-ide" \
  "$out/share/applications/antigravity-ide.desktop" ||
  { echo ".desktop does not point at the packaged launcher" >&2; exit 1; }

# `--version' is the safe probe: the IDE's CLI path answers the embedded VS
# Code base version and the release commit and exits before the GUI or any
# agent starts (measured on this exact pin).
vout="$(timeout 120 "$launcher" --version 2>/dev/null | head -3 || true)"
case "$vout" in
  *1.107.0*) ;;
  *) echo "launcher --version did not answer the base version: $vout" >&2; exit 1 ;;
esac

echo "google-antigravity-ide smoke test passed (ide $idever, base $vout)"
