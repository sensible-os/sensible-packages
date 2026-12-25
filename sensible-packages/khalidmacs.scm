;;; sensible-packages --- khalidmacs: the khaalidrafi Emacs package fleet.
;;; Commentary:
;;;
;;; khalidmacs (https://github.com/khaalidrafi/khalidmacs) runs one
;;; package fleet on the desktop and on Android, pinned there through
;;; `package-vc-selected-packages' in personal/khalid-pkgs.el.  This
;;; module packages the same fleet for Guix, so a desktop install gets
;;; the identical commits the config would check out: one commit pin per
;;; repo (the fleet pins branches, Guix pins hashes, and the hash here
;;; is the branch head at packaging time).
;;;
;;; Upstream releases no tarballs and no tags, so every package is a
;;; Git snapshot: the base version is the upstream `;; Version:'
;;; header of the package's main file and the revision is "1", the
;;; first Guix packaging.  All but org-auto are GPL-3.0-or-later (the
;;; headers' SPDX); org-auto is MIT.
;;;
;;; Dependency law: Package-Requires decides propagated-inputs, and it
;;; is honest --- telega-org deliberately omits telega (package.el
;;; cannot see a distribution telega, and Guix has none either, so the
;;; add-on loads against whatever telega the user provides), and the
;;; elwidget-based widget modules use `declare-function' seams rather
;;; than require, exactly like upstream.  org is in the core Emacs, so
;;; `(org ...)' requires add no inputs.
;;;
;;; Four of the fleet's repositories are private on GitHub (emacs-purple,
;;; org-roam-lite-ui, org-roadmap, org-import), and no unauthenticated CI
;;; fetch can clone them: their origins pin source snapshots published as
;;; release assets of this channel's own public repository (the
;;; fleet-src-20261224 release), taken at the exact commit -- the same
;;; publicity the channel's substitute mirror gives the built Elisp
;;; anyway.  If a repository ever goes public, swap its origin back to a
;;; git-reference pin and drop the asset from the release.
;;;
;;; Updating: `git fetch' the repo, pin the new head's full SHA, and
;;; refresh the nar hash of the checkout without .git:
;;;   git clone --branch <branch> https://github.com/khaalidrafi/<repo>
;;;   git -C <repo> checkout <sha> && rm -rf <repo>/.git
;;;   guix hash -x <repo>
;;; Bump the revision when the same base version moves, the base when
;;; upstream bumps the Version: header.  For the private four, roll a
;;; new fleet-src-<date> release with fresh tarballs and re-pin the
;;; asset URLs and sha256s.
;;;
;;; Code:

(define-module (sensible-packages khalidmacs)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix base32)
  #:use-module (guix git-download)
  #:use-module (guix build-system emacs)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (gnu packages emacs-build)
  #:use-module (gnu packages emacs-xyz))

(define %org-activity-commit
  "20804ed845e193582afcc9277ce5b9d3bd0a5276")

(define-public emacs-org-activity
  (package
    (name "emacs-org-activity")
    (version (git-version "1.0" "1" %org-activity-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/org-activity.git")
             (commit %org-activity-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1pmq9b7zw046bvg38sjps2v7bla36rgbcd3j163300pc0pcwgijr"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/org-activity")
    (synopsis "ActivityWatch alternative that journals time into plain Org")
    (description
     "org-activity samples the current activity on a timer and
journals wall time as ordinary Org CLOCK data, one file per day under
org-directory/org-activity/, so org-clock-report, the agenda and
org-clock-sum keep working without the package.  The engine ships with two
optional sources in the same checkout: a Linux module crediting the system
foreground window (xdotool on X11, hyprctl on Hyprland) while you work
outside Emacs, and an Android module pulling Usage Access screen time from
an export file or the Emacshell bridge.  ActivityWatch-style category
rollups, StayFree-style daily limits and an hour-of-day timeline chart are
built on top of the same clock data.")
    (license license:gpl3+)))

(define %telega-org-commit
  "54b4a6db1ed0366a64443eee180f23bffab1f4b1")

(define-public emacs-telega-org
  (package
    (name "emacs-telega-org")
    (version (git-version "0.1.0" "1" %telega-org-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/telega-org.git")
             (commit %telega-org-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0nc3h6xxzdn5bbrgj10jrrc3j8s6fvih939m3ciiddsqd8c6if11"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f
      ;; telega-org.el's ;;;###autoload block registers `telega:ID' links
      ;; with `org-link-set-parameters' as the autoloads load, and the
      ;; build Emacs (emacs-minimal) carries no Org: the
      ;; validate-compiled-autoloads phase dies on the void function.
      ;; Under any full Emacs with Org the autoloads are fine.
      #:phases
      #~(modify-phases %standard-phases
          (delete 'validate-compiled-autoloads))))
    (home-page "https://github.com/khaalidrafi/telega-org")
    (synopsis "Org mode chat list for the telega Telegram client")
    (description
     "telega-org-mode renders telega's chat list as an Org buffer
of headings instead of an ewoc of buttons: one heading per chat with unread
count and last message, groups configured as telega match expressions.
Because Org redraws two lines of text rather than a few hundred widgets, the
list stays cheap on a phone or an old laptop.  RET hands over to
telega's own chat buffer; telega:ID links, a dynamic-block chat list, sparse
tag trees, and touch gestures (single tap to open, long press to mark read,
drag to scroll) ride on Org and telega public APIs only.  telega is a
deliberate non-requirement: the add-on loads against any telega install,
and Guix carries none, so it is not a propagated input.")
    (license license:gpl3+)))

(define %emacs-purple-commit
  "a5a4cd1a124c774be8227fb88e7945988ecce44a")

(define-public emacs-purple
  (package
    (name "emacs-purple")
    (version (git-version "0.1" "1" %emacs-purple-commit))
    (source
     (origin
       ;; The repository is private on GitHub, so no unauthenticated
       ;; CI fetch can reach it: the origin pins the source snapshot
       ;; published as a release asset of this channel's own
       ;; repository, taken at the exact commit (the
       ;; fleet-src-20261224 release).
       (method url-fetch)
       (uri
        "https://github.com/sensible-os/sensible-packages/releases/download/fleet-src-20261224/emacs-purple-a5a4cd1a124c.tar.gz")
       (sha256
        (base32 "0w3qcgm38cj77xd13z9dz8mqiypsjwnyvpwbil1idfymdsbq41j0"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/emacs-purple")
    (synopsis "Emacs frontend for the libpurple-discord C daemon")
    (description
     "libpurple-discord.el spawns the `elim' C helper and talks
to it over stdin/stdout JSON-lines, wrapping libpurple's Discord connection
in Emacs buffers, and reading credentials from the user's existing
password-store through auth-source-pass.  This package installs the Emacs
frontend only; the C helper is built from the same repository upstream
(compile.sh) and its path is a defcustom, so the binary is a deployment
concern the same way it is for a package-vc install of the repo.")
    (license license:gpl3+)))

(define %lark-org-commit
  "e894073e71b9e1b9b5e64c7e0feac53d7a9b1a17")

(define-public emacs-lark-org
  (package
    (name "emacs-lark-org")
    (version (git-version "0.4" "1" %lark-org-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/lark-org.git")
             (commit %lark-org-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1d2lwhhm8i5b7ny6q8a1ins2jbw5rml9pi4k5z11iq17zw4m2k7s"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/lark-org")
    (synopsis "Org chat UI for Lark Messenger")
    (description
     "lark-org renders the Lark/Feishu chat list as an Org buffer
conforming to ORG-CHAT-STANDARD v1.1: headings per chat, last-message
previews as plain text, group folding with org-cycle, and message history
navigation the way any Org buffer moves.  The backend talks to the Lark Open
Platform over its web API, so the package needs nothing but Emacs and
credentials.")
    (license license:gpl3+)))

(define %org-roam-lite-ui-commit
  "853ecc70218cecd0a37623e490848860aaaa9b72")

(define-public emacs-org-roam-lite-ui
  (package
    (name "emacs-org-roam-lite-ui")
    (version (git-version "0.1" "1" %org-roam-lite-ui-commit))
    (source
     (origin
       ;; The repository is private on GitHub, so no unauthenticated
       ;; CI fetch can reach it: the origin pins the source snapshot
       ;; published as a release asset of this channel's own
       ;; repository, taken at the exact commit (the
       ;; fleet-src-20261224 release).
       (method url-fetch)
       (uri
        "https://github.com/sensible-os/sensible-packages/releases/download/fleet-src-20261224/org-roam-lite-ui-853ecc70218c.tar.gz")
       (sha256
        (base32 "0m11d4sm1sp1rdbd65g1iy3ksdzznyd6vl6w2dcck70928ra3ls3"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (propagated-inputs (list emacs-org-roam emacs-simple-httpd emacs-websocket))
    (home-page "https://github.com/khaalidrafi/org-roam-lite-ui")
    (synopsis "Fast, lightweight web UI for org-roam")
    (description
     "org-roam-lite-ui serves a Svelte 5 + Vite rewrite of
org-roam-ui from Emacs: the same graph, note previews and live updates, with
an entry bundle around 26 kB gzipped instead of more than a megabyte.  The
.el side is the server --- renamed fork of upstream org-roam-ui.el with
incremental graphupdate sends and optional token auth --- pushing graph
updates over a WebSocket while simple-httpd serves the static build.  That
build is produced from the repository with @code{npm run build} into
@file{out/}; the repo ships no bundle (a package-vc install has none
either), so this store package installs the Emacs server, protocol and all,
and the web bundle stays a build-time artifact wherever the .el is loaded
from.")
    (license license:gpl3+)))

(define %org-roadmap-commit
  "735f07c2d73a95db1f2ea54d2322affdd2ac0886")

(define-public emacs-org-roadmap
  (package
    (name "emacs-org-roadmap")
    (version (git-version "0.1.0" "1" %org-roadmap-commit))
    (source
     (origin
       ;; The repository is private on GitHub, so no unauthenticated
       ;; CI fetch can reach it: the origin pins the source snapshot
       ;; published as a release asset of this channel's own
       ;; repository, taken at the exact commit (the
       ;; fleet-src-20261224 release).
       (method url-fetch)
       (uri
        "https://github.com/sensible-os/sensible-packages/releases/download/fleet-src-20261224/org-roadmap-735f07c2d73a.tar.gz")
       (sha256
        (base32 "0hw2p70apg1rxvcyr6snmhnpk5349nzzxmi0ymzs23hs29kcfb3n"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/org-roadmap")
    (synopsis "ASCII roadmaps from Org TODO trees, plus roadmap.sh import")
    (description
     "org-roadmap renders any Org TODO tree into a Unicode
flowchart roadmap with jump buttons back to the source headlines, imports
roadmap.sh pages by URL or JSON export into properly nested Org TODO trees
(typed edges plus node geometry, not a flat dump), and adds a roadmap
agenda view collecting roadmap items across all agenda files.  A roadmap.sh
list importer completes titles from the site's index with an offline-safe
cache, and a milestone progress API exposes per-milestone completion as
plain data for other tools.")
    (license license:gpl3+)))

(define %org-learn-commit
  "e03b0029cbed5387d0e883cfce9fd5435c4b9f75")

(define-public emacs-org-learn
  (package
    (name "emacs-org-learn")
    (version (git-version "0.1.0" "1" %org-learn-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/org-learn.el.git")
             (commit %org-learn-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1dys4bwapkvp6hzk48gi8v9vxfpxvsga6c9mv2vwn0lfrr6mdbbf"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (propagated-inputs (list emacs-org-roadmap))
    (home-page "https://github.com/khaalidrafi/org-learn.el")
    (synopsis "Org-based learning helper for Emacs")
    (description
     "org-learn is an Org-based learning helper: spaced-repetition
drill over Org entries, a discipline module, review sessions and a roadmap
tie-in that draws learning trees with org-roadmap.  Scheduling and progress
live in the Org entries themselves (SCHEDULED, properties and TODO state),
so the notes stay plain Org that agenda views already understand.")
    (license license:gpl3+)))

(define %agent-org-commit
  "cdff4856ab2b84d3c9098f984d6820f994ed15e4")

(define-public emacs-agent-org
  (package
    (name "emacs-agent-org")
    (version (git-version "0.1.0" "1" %agent-org-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/agent-org.git")
             (commit %agent-org-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "07f4ys0s70vmbb42hyxzx7fdlka27391r97wcwzqcf798mcwpn23"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (propagated-inputs (list emacs-acp))
    (home-page "https://github.com/khaalidrafi/agent-org")
    (synopsis "Org-native ACP client for Emacs")
    (description
     "agent-org drives ACP (Agent Client Protocol) coding agents
from an Org buffer: every conversation is a plain Org file with heading per
turn, agent replies land as Org text, clock data tracks agent sessions, and
the ACP handshake, tool calls and context management are the protocol layer
underneath.  Providers spawn the agent binaries themselves (the antigravity
provider launches @code{agy acp}), so the package needs only Emacs, the ACP
library, and Org --- the agents are runtime lookups, not build-time
dependencies.")
    (license license:gpl3+)))

(define %org-awqat-commit
  "52074ef35424d3d993e31c91c3cfceb8c8278f2c")

(define-public emacs-org-awqat
  (package
    (name "emacs-org-awqat")
    (version (git-version "0.1.0" "1" %org-awqat-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/org-awqat.git")
             (commit %org-awqat-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1km1mca73rjr1afmqxslwhpxfl6wy647mm0yzckdvmlin76rcqgg"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/org-awqat")
    (synopsis "Islamic times for Emacs: Hijri dates and Salah schedules")
    (description
     "org-awqat brings the Islamic day into Emacs: Hijri date
display, Salah and Jama'ah times for the configured location, and Hijri
Org timestamps for scheduling on the Islamic calendar.  The widget module
also renders home-screen widgets through elwidget when that Android widget
maker is present, using declare-function seams so the package itself loads
everywhere.")
    (license license:gpl3+)))

(define %org-islam-commit
  "5a1c36a8a9bb22be2b6b900cbbc78995dc4f0f73")

(define-public emacs-org-islam
  (package
    (name "emacs-org-islam")
    (version (git-version "0.1.0" "1" %org-islam-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/org-islam.git")
             (commit %org-islam-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1nlr7nd32sbiphvqziizy2axfpg859sgwanvshbmf8w6lzkq3dzw"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/org-islam")
    (synopsis "Islamic (Hijri) calendar support for Org mode")
    (description
     "org-islam extends cal-islam for Org users: Arabic timestamp
overlays, and the maghrib day boundary so Org days roll at maghrib rather
than midnight --- agenda grouping and SCHEDULED/DEADLINE arithmetic follow
the Islamic day the way the calendar actually runs.")
    (license license:gpl3+)))

(define %org-import-commit
  "a42568e981e38a7b27168701f62f42c2d9b41fbf")

(define-public emacs-org-import
  (package
    (name "emacs-org-import")
    (version (git-version "1.2" "1" %org-import-commit))
    (source
     (origin
       ;; The repository is private on GitHub, so no unauthenticated
       ;; CI fetch can reach it: the origin pins the source snapshot
       ;; published as a release asset of this channel's own
       ;; repository, taken at the exact commit (the
       ;; fleet-src-20261224 release).
       (method url-fetch)
       (uri
        "https://github.com/sensible-os/sensible-packages/releases/download/fleet-src-20261224/org-import-a42568e981e3.tar.gz")
       (sha256
        (base32 "07nmm6wlk4xw88jr1blpl8jm69agzlanbi386rn1ms0nnmd1csxc"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (propagated-inputs (list emacs-plz emacs-s emacs-dash))
    (home-page "https://github.com/khaalidrafi/org-import")
    (synopsis "Import anything into Org")
    (description
     "org-import pulls material from web pages, files and agent
sources into plain Org entries: readable extracts, agentic import backends
and transient-driven UIs for choosing what lands.  HTTP goes through plz
with s and dash doing the text surgery, so an import is one Org capture
away from being an agenda item.")
    (license license:gpl3+)))

(define %org-auto-commit
  "e0dfe0e8b0fd3e3fc3ac6a90366b7c0b8e19465f")

(define-public emacs-org-auto
  (package
    (name "emacs-org-auto")
    (version (git-version "0.2.0" "1" %org-auto-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/org-auto.git")
             (commit %org-auto-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "07fxhbglrm3ijwjfbzmlgkdbh7yym5jg80jhz4svafblxq30sb05"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/org-auto")
    (synopsis "Run Emacs commands stored on Org entries at their time")
    (description
     "org-auto executes Emacs commands stored on Org entries at
their SCHEDULED or DEADLINE time: the entry carries the command to run
(the Org Auto way), and the package wakes up at the right moment and runs
it --- an org-mode replacement for cron that keeps the schedule in the same
file as everything else.")
    (license license:expat)))

(define %loophabits-commit
  "56c24b3eed27ab1a9e534922f70e01137ec573f3")

(define-public emacs-loophabits
  (package
    (name "emacs-loophabits")
    (version (git-version "0.4.0" "1" %loophabits-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/loophabits.git")
             (commit %loophabits-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "18nw37f0s93bl46nfsyyh5nkh38sq3kfz1bgy24pinvqfbs69xw1"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/loophabits")
    (synopsis "Loop Habit Tracker features on plain Org files")
    (description
     "loophabits is org-habit-extended: Loop Habit Tracker's
feature set (a habit tracker for Android) rebuilt on plain Org files and
the built-in org-habit module, extending it with streaks, history and
goal-style views without the habit data ever leaving Org.  The package's
library file is org-habit-extended.el, providing that feature name.")
    (license license:gpl3+)))

(define %elwidget-commit
  "14247c11c18270f87e878e05602ea5fe045ce8d8")

(define-public emacs-elwidget
  (package
    (name "emacs-elwidget")
    (version (git-version "0.3.0" "1" %elwidget-commit))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/khaalidrafi/elwidget.git")
             (commit %elwidget-commit)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0qa9mq5z6hnjk74lm99pvcwgw2rjpjn86gmwqp65ggzqlwk56910"))))
    (build-system emacs-build-system)
    (arguments
     ;; The repos carry ERT tests run from Emacs, but no `make check'
     ;; target for the build system's check phase to drive -- without
     ;; this the phase runs make and dies on the missing rule.
     (list
      #:tests? #f))
    (home-page "https://github.com/khaalidrafi/elwidget")
    (synopsis "Widget maker for Emacs on Android")
    (description
     "elwidget defines home-screen widgets in Elisp for Emacs on
Android (the org.gnu.emacs app): widgets declared as trees render on the
launcher and refresh from the Emacs session behind them.  elwidget-org
ships alongside with built-in Org widgets --- agenda summaries, clock
tables, habit bars --- and other packages register their own (org-activity
and org-awqat do) through the same define interface.")
    (license license:gpl3+)))
