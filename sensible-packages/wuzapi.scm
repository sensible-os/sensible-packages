;;; sensible-packages --- wuzapi: a REST API server for WhatsApp on whatsmeow.
;;; Commentary:
;;;
;;; WuzAPI (https://github.com/asternic/wuzapi) wraps the whatsmeow
;;; library (go.mau.fi/whatsmeow) as a simple REST service: it talks to
;;; WhatsApp's servers over websocket directly -- no Puppeteer, no Android
;;; emulator, no headless Chrome -- which keeps CPU and memory low enough
;;; for the workstation.  It serves multiple devices and concurrent
;;; sessions, sends and receives every message type WhatsApp has, and
;;; notifies consumers over webhooks (with optional HMAC signing) instead
;;; of polling.
;;;
;;; Storage is SQLite by default (modernc.org/sqlite, pure Go, no cgo) or
;;; Postgres; sessions are per-user with token auth, and the binary takes
;;; everything else as flags or .env configuration.  Upstream releases
;;; source only (`go build .`), no binaries, so this is a source package
;;; built by CI -- the one Go source package in the channel, and the first
;;; one to carry its whole module closure in a generated table
;;; (wuzapi-modules.scm) instead of reusing guix's go-<module> packages.
;;;
;;; Why not guix's own whatsmeow stack: guix ships most of it, but at
;;; guix's versions.  The channel's law is to define no package that guix
;;; or nonguix already provides, and whatsmeow tracks WhatsApp's protocol
;;; month by month -- wuzapi's go.sum pins the set it was tested against
;;; (2026-12-16 for whatsmeow), and drifting it would trade a build-time
;;; certainty for a runtime roulette.  Every generated module package is
;;; therefore named go-wuzapi-<module>, unable to collide with guix's
;;; go-<module> packages.
;;;
;;; Code:

(define-module (sensible-packages wuzapi)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix base32)
  #:use-module (guix build-system go)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (sensible-packages wuzapi-modules))

(define %wuzapi-version
  "1.1.3")

(define %wuzapi-source
  (origin
    (method url-fetch)
    ;; Not git-fetch: a (sha256) there is a git-commit hash only `guix
    ;; hash' can compute, so pin the GitHub archive tarball with its plain
    ;; sha256 instead (the bcon precedent).  The annotated tag v1.1.3
    ;; dereferences to commit 62bee25e0.
    (uri (string-append "https://github.com/asternic/wuzapi/archive/v"
                        %wuzapi-version ".tar.gz"))
    (sha256 (base32 "1s9aq9f3h1hfblqx1hgkf9m5986xrdrb9b80g3cxkg5wyrzrz513"))))

(define-public wuzapi
  (package
    (name "wuzapi")
    (version %wuzapi-version)
    (source
     %wuzapi-source)
    (build-system go-build-system)
    (arguments
     (list
      ;; No test suite offline: the tests need WhatsApp sessions.
      #:tests? #f
      ;; The module path is the bare "wuzapi"; the build phase reduces to
      ;; `go install wuzapi' against the GOPATH union the go-build-system
      ;; assembles from %wuzapi-go-modules.
      #:import-path "wuzapi"
      ;; The application binary is the only output worth keeping.
      #:install-source? #f
      ;; The GOPATH union is a tree of symlinks into the store, and go:embed
      ;; refuses to embed "irregular" (symlinked) files.  fix-embed-files
      ;; copies the matching files in-place; the default already covers
      ;; protobuf's editions_defaults.binpb, these cover the rest of the
      ;; embedded basenames the closure actually compiles (whatsmeow's
      ;; argo store and name-to-queryids, x/net's publicsuffix data files,
      ;; go.mau.fi/util's shortcodes and pblite, gqlparser's prelude, and
      ;; the whatsmeow store's *.sql upgrades).
      #:embed-files '("argo-wire-type-store\\.argo" "name-to-queryids\\.json"
                      "reportingfields\\.json"
                      "shortcodes\\.json"
                      "pblite\\.pb\\.raw"
                      "prelude\\.graphql"
                      "^text$"
                      "^nodes$"
                      "^children$"
                      "\\.sql$")))
    (inputs %wuzapi-go-modules)
    (home-page "https://github.com/asternic/wuzapi")
    (synopsis "REST API server for WhatsApp on the whatsmeow library")
    (description
     "WuzAPI serves a RESTful API for WhatsApp, implemented as a wrapper
around the whatsmeow library.  It communicates with WhatsApp's servers
over websocket directly, without Puppeteer or an Android emulator, which
keeps its CPU and memory footprint small.  It supports multiple devices
and concurrent sessions on one instance, token-authenticated per-user
sessions, sending and receiving text, image, audio, document, template,
video, sticker, location, contact and poll messages, group management,
and webhooks -- optionally HMAC-signed -- for events and incoming
messages.  Storage is SQLite by default or PostgreSQL, configured through
flags or a @file{.env} file.  Upstream warns that using it in violation of
WhatsApp's terms of service can get the number banned.")
    (license license:expat)))
