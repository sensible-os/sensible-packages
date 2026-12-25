;;; sensible-packages --- grok-build: the unified Grok Build CLI (ex-Cursor Agent).
;;; Commentary:
;;;
;;; On 2026-11-30 Cursor was renamed Grok Build, and the Cursor CLI and the
;;; Grok CLI were merged into one unified CLI distributed from
;;; https://x.ai/cli/unified.  The version pointer at
;;; `https://x.ai/cli/unified/latest' is the feed for stable builds; each
;;; version publishes `agent-host-<version>-linux-x86_64.gz' plus a
;;; `.sha256' sidecar for the decoded binary.  Upstream's own installer
;;; (https://x.ai/cli/unified/install.sh) runs the decoded binary as
;;; `agent-host' and links `grok', `agent', `gork', `cursor-agent' and
;;; (when coming from Cursor) `cursor-agent' to it.
;;;
;;; The decoded payload is a static-pie ELF (`file' reports
;;; `ELF 64-bit LSB pie executable, static-pie linked, stripped') with no
;;; PT_INTERP and no DT_NEEDED: no patchelf, no glibc loader wrapper, no
;;; LD_LIBRARY_PATH.  The source is the gzip copy so Guix's url-fetch
;;; needs only gzip to unpack it, and its sha256 is the hash of the .gz.
;;;
;;; The old `cursor-cli-bin' name stays resolvable as a deprecated alias of
;;; `grok-build-bin' per the repo's Deprecation Policy, and the new package
;;; keeps the legacy `cursor-cli' command as a symlink to `agent-host' so
;;; existing scripts keep working after `guix pull'.
;;;
;;; Code:

(define-module (sensible-packages grok-build)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix base32)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix download)
  #:use-module (guix build-system trivial)
  #:use-module (gnu packages compression))

(define %grok-build-version
  "2.0.25")

(define %grok-build-source
  (origin
    (method url-fetch)
    ;; The version pointer is https://x.ai/cli/unified/latest; the .gz
    ;; sidecar hash for the decoded ELF is published as
    ;; agent-host-<version>-linux-x86_64.sha256 (beab5587... for 2.0.25).
    (uri (string-append "https://x.ai/cli/unified/agent-host-"
                        %grok-build-version "-linux-x86_64.gz"))
    (sha256 (base32 "1k8w0pgikvs92vxpnf0cbimipmh9ahzmis0cv5d0l18lzjn7rdq1"))))

(define-public grok-build-bin
  (package
    (name "grok-build-bin")
    (version %grok-build-version)
    (source
     %grok-build-source)
    (build-system trivial-build-system)
    (supported-systems '("x86_64-linux"))
    (arguments
     (list
      #:modules '((guix build utils)
                  (ice-9 popen)
                  (ice-9 rdelim))
      #:builder
      #~(begin
          (use-modules (guix build utils)
                       (ice-9 popen)
                       (ice-9 rdelim))
          (let* ((gzip (string-append (assoc-ref %build-inputs "gzip")
                                      "/bin/gzip"))
                 (bin (string-append #$output "/bin"))
                 (payload (string-append bin "/agent-host"))
                 (expected #$%grok-build-version))
            (mkdir-p bin)
            (with-output-to-file "agent-host"
              (lambda ()
                (invoke gzip "-dc"
                        #$source)))
            (copy-file "agent-host" payload)
            (chmod payload #o755)
            ;; Upstream's installer symlinks these names to agent-host;
            ;; cursor-cli is kept for the deprecated cursor-cli-bin.
            (for-each (lambda (name)
                        (symlink "agent-host"
                                 (string-append bin "/" name)))
                      '("grok" "agent" "gork" "cursor-agent" "cursor-cli"))
            ;; Fail the build if the payload does not answer the pinned
            ;; version, so a feed change cannot silently ship a wrong ELF.
            (let* ((port (open-pipe* OPEN_READ payload "--version"))
                   (line (read-line port))
                   (status (close-pipe port))
                   (tokens (if (string? line)
                               (string-split line #\space)
                               '())))
              (unless (and (zero? status)
                           (>= (length tokens) 2)
                           (string=? (cadr tokens) expected))
                (error "grok --version did not answer the pinned version"
                       expected line status)))))))
    (native-inputs (list gzip))
    (synopsis "Unified Grok Build CLI (Cursor Agent merged into Grok)")
    (description
     "Grok Build is the unified terminal coding agent that merges the
former Cursor CLI and Grok CLI.  This package repackages upstream's
static-pie agent-host binary from the stable unified feed and installs
it as @command{agent-host} with the @command{grok}, @command{agent},
@command{gork}, @command{cursor-agent} and legacy @command{cursor-cli}
command aliases.")
    (home-page "https://grok.com/product/build")
    (license (license:non-copyleft "https://x.ai/cli/unified/install.sh"
              "Proprietary Grok Build license — unfree, non-redistributable."))))

;; Deprecation Policy: keep the old package name resolvable for at least a
;; year, so `guix install cursor-cli-bin' warns and installs Grok Build.
(define-public cursor-cli-bin
  (deprecated-package "cursor-cli-bin" grok-build-bin))
