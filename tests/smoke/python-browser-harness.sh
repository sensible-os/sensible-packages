#!/usr/bin/env bash
# Smoke test for python-browser-harness: both entry points must be on
# PATH with store shebangs, and --version must answer from the
# installed metadata -- the CLI is dead on arrival if the dist-info
# importlib.metadata lookups do not resolve, which is exactly the
# failure mode a broken wheel layout would produce.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

for cmd in browser-harness browser-harness-mcp; do
  bin="$out/bin/$cmd"
  [ -x "$bin" ] || { echo "missing executable $bin" >&2; exit 1; }
  head -1 "$bin" | grep -q '^#!/gnu/store/' ||
    { echo "$bin has no store shebang: $(head -1 "$bin")" >&2; exit 1; }
done

"$out/bin/browser-harness" --version | grep -q '0.1.16' ||
  { echo "browser-harness --version does not report 0.1.16" >&2; exit 1; }
