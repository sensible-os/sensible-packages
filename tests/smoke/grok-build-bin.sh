#!/usr/bin/env bash
# Smoke test for grok-build-bin: the payload is a static-pie ELF with no
# PT_INTERP, so the real proof is running the installed command aliases
# and checking that they answer the pinned version from the module.
# Nothing here authenticates or touches credentials.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

payload="$out/bin/agent-host"
[ -f "$payload" ] || { echo "missing $payload" >&2; exit 1; }
[ -x "$payload" ] || { echo "$payload is not executable" >&2; exit 1; }
head -c 4 "$payload" | grep -q $'ELF' ||
  { echo "$payload is not an ELF" >&2; exit 1; }

# Upstream's command names plus the legacy cursor-cli alias must all
# resolve to the same static-pie binary.
for name in grok agent gork cursor-agent cursor-cli; do
  [ -L "$out/bin/$name" ] || { echo "missing $out/bin/$name symlink" >&2; exit 1; }
  [ "$(readlink "$out/bin/$name")" = "agent-host" ] ||
    { echo "$out/bin/$name does not point at agent-host" >&2; exit 1; }
done

pin=$(sed -n 's/^  "\([0-9][0-9.]*\)")$/\1/p' sensible-packages/grok-build.scm)
[ -n "$pin" ] || { echo "could not read %grok-build-version" >&2; exit 1; }

read -r _ got _ <<<"$("$out/bin/grok" --version)"
[ "$got" = "$pin" ] ||
  { echo "grok --version answered '$got', expected '$pin'" >&2; exit 1; }

echo "grok-build-bin smoke test passed ($pin)"
