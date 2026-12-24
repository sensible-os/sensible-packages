#!/usr/bin/env bash
# Smoke test for python-fetch-use: pure-Python library, so the check is that the
# importable package directory (and its py.typed marker, the closest
# thing a wheel has to a manifest) landed in site-packages.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

dir=$(find "$out" -type d -name 'fetch_use' | grep site-packages | head -1)
[ -n "$dir" ] || { echo "missing fetch_use/ in site-packages under $out" >&2; exit 1; }
[ -f "$dir/py.typed" ] || { echo "missing py.typed in $dir" >&2; exit 1; }
