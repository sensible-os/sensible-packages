;;; sensible-packages --- browser-harness: browser-use's thin CDP harness.
;;; Commentary:
;;;
;;; https://github.com/browser-use/browser-harness (PyPI browser-harness
;;; 0.1.16) is the Browser-Use org's harness for driving a real browser
;;; from an agent: it attaches over the Chrome DevTools protocol to a
;;; Chrome the user already runs -- no Playwright, no browser downloads,
;;; no Electron.  Two entry points, browser-harness and browser-harness-mcp
;;; (the MCP tool surface, an optional extra upstream, not packaged here).
;;;
;;; Its runtime closure needs cdp-use (the type-safe CDP client) and
;;; fetch-use (the Browser-Use Fetch HTTP client), and neither is in Guix,
;;; so this module adds the pair first.  Upstream pins all four runtime
;;; deps exact (cdp-use==1.4.5, fetch-use==0.4.0, pillow==13.0.0,
;;; websockets==15.0.1); the package relaxes them to what Guix carries,
;;; the usual trade for a pure-Python stack -- python-httpx 0.28.1,
;;; python-websockets 16.0 over the pinned 15.0.1, python-pillow at
;;; exactly the pinned 13.0.0.  cdp-use and fetch-use build with
;;; hatchling, browser-harness with setuptools.
;;;
;;; Updating: bump the version, the URI and the sdist hash -- PyPI's JSON
;;; digests are sha256 hex, converted to the nix base32 the origins want
;;; with the usual scripts/nix32.py.
;;;
;;; Code:

(define-module (sensible-packages browser-harness)
  #:use-module (guix download)
  #:use-module (guix packages)
  #:use-module (guix base32)
  #:use-module (guix build-system pyproject)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (gnu packages python-build)
  #:use-module (gnu packages python-web)
  #:use-module (gnu packages python-xyz))

(define-public python-cdp-use
  (package
    (name "python-cdp-use")
    (version "1.4.5")
    (source
     (origin
       (method url-fetch)
       (uri (pypi-uri "cdp-use" version))
       (sha256
        (base32 "1816dmzx6abghpa8y48asprd5mrc8jyccax2ylzs0dk3yhns78qd"))))
    (build-system pyproject-build-system)
    (propagated-inputs (list python-httpx python-typing-extensions
                             python-websockets))
    (native-inputs (list python-hatchling))
    (home-page "https://github.com/browser-use/cdp-use")
    (synopsis "Type-safe generator/client library for the DevTools protocol")
    (description
     "cdp-use is the Browser-Use org's client for the Chrome
DevTools protocol: a type-safe, generated Python API over the full CDP
domain surface, spoken over websockets with httpx for the HTTP side.  It
powers browser-harness and any other tool that needs to drive a Chrome
without a browser bundled along.")
    (license license:expat)))

(define-public python-fetch-use
  (package
    (name "python-fetch-use")
    (version "0.4.0")
    (source
     (origin
       (method url-fetch)
       (uri (pypi-uri "fetch-use" version))
       (sha256
        (base32 "16hqpa0wv2a1p8mbq8axdgv9h06i8rlxc88ya2n6vv0795yrh4cm"))))
    (build-system pyproject-build-system)
    (native-inputs (list python-hatchling))
    (home-page "https://github.com/browser-use/fetch-use")
    (synopsis "Python client for the Browser-Use Fetch HTTP service")
    (description
     "fetch-use is the Browser-Use org's client for the Fetch
HTTP service: a small requests-style API for the proxy that fetches,
renders and returns web content for agents, with no runtime dependencies
of its own.")
    (license license:expat)))

(define-public python-browser-harness
  (package
    (name "python-browser-harness")
    (version "0.1.16")
    (source
     (origin
       (method url-fetch)
       (uri (pypi-uri "browser-harness" version))
       (sha256
        (base32 "0aw0jv53jbvvzz53v0bbprvddlrqdvrark2spv2gdhny1mzh5i9p"))))
    (build-system pyproject-build-system)
    (propagated-inputs (list python-cdp-use python-fetch-use python-pillow
                             python-websockets))
    (native-inputs (list python-setuptools python-wheel))
    (home-page "https://github.com/browser-use/browser-harness")
    (synopsis "Thin harness to control a real browser with an agent")
    (description
     "browser-harness is the Browser-Use org's command line for
driving an existing Chrome from an agent over the DevTools protocol: it
connects to a Chrome the user already runs, and screens, records and
replays through the CDP session -- no Playwright, no browser downloads.
The CLI (@code{browser-harness}, plus @code{browser-harness --doctor} for
install diagnosis) and an MCP server entry point both come from the
package; the optional mcp extra is upstream's own extra and stays
unpackaged here.")
    (license license:expat)))
