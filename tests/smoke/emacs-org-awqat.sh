#!/usr/bin/env bash
# Smoke test for emacs-org-awqat: the emacs-build-system install lands the fleet
# library files under share/emacs/site-lisp/org-awqat-<version>/ (the
# elpa directory is the package name minus the emacs- prefix, plus the
# version), so this checks the package's main library arrived -- and
# that the build byte-compiled it, which the install only does for
# files that actually parsed.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

lib=$(find "$out/share/emacs/site-lisp" -type f -name 'org-awqat.el' | head -1)
[ -n "$lib" ] || { echo "missing org-awqat.el under $out/share/emacs/site-lisp" >&2; exit 1; }

# The compiled form must sit next to it: a library that failed to
# byte-compile installs without one, and half the fleet would then only
# fail at load time.
[ -f "${lib}c" ] || { echo "no byte-compiled form of org-awqat.el next to $lib" >&2; exit 1; }
