;;; wuzapi's Go dependency tree, generated at packaging time; do not edit.
;;;
;;; One row per module zip `go build' needs for wuzapi, pinned at the versions its go.sum selects:
;;;   (module-path version nix-base32-of-the-proxy-zip)
;;; wuzapi-go-module turns each row into a go-build-system package that
;;; installs the module source into the GOPATH union.  Every package name
;;; carries the go-wuzapi- prefix so it can never collide with the go-* packages
;;; guix itself ships (Owner law: this channel carries no package guix or
;;; nonguix already provides).  Refresh:
;;;
;;;   ./scripts/gen-wuzapi-modules.py <version> \
;;;       > sensible-packages/wuzapi-modules.scm

(define-module (sensible-packages wuzapi-modules)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix download)
  #:use-module (guix base32)
  #:use-module (guix build-system go)
  #:use-module (gnu packages compression)
  #:export (%wuzapi-go-modules wuzapi-go-module
            wuzapi-mangle wuzapi-proxy-escape))

(define (wuzapi-mangle module)
  "guix's go-module->guix-package-name mangling, under the go-wuzapi-
prefix so no generated name can ever collide with the go-<module>
packages guix itself ships."
  (string-downcase
   (string-map (lambda (c)
                 (if (member c '(#\. #\/ #\_ #\~))
                     #\- c))
               module)))

(define (wuzapi-proxy-escape module)
  "The module-path escaping proxy.golang.org expects: every uppercase
letter becomes ! plus its lowercase form, everything else passes
through untouched."
  (string-concatenate
   (map (lambda (c)
          (if (char-upper-case? c)
              (string-append "!" (string (char-downcase c)))
              (string c)))
        (string->list module))))

(define (wuzapi-sans-first-component path)
  "The module path without its first component: the go-build-system
unpack phase copies the proxy zip's single top-level directory's
contents into the destination, which strips the first component of
the module path, leaving the module at src/<sans-first>@v<version>."
  (let loop ((i 0) (n (string-length path)))
    (cond ((= i n) "")
          ((char=? (string-ref path i) #\/)
           (substring path (+ i 1) n))
          (else (loop (+ i 1) n)))))

(define (wuzapi-go-module module version hash)
  "A go-build-system package that installs one Go module's source
into the GOPATH union.  Guix's own go-<module> packages cannot be
used: they exist at guix's versions, while wuzapi's go.sum pins
its own — and the Owner's law is that this channel duplicates no
package guix already carries.  The module zip from proxy.golang.org
has a single top-level directory, which the go-build-system unpack
phase strips, so the source lands at src/<module>."
  (let ((suffix (wuzapi-sans-first-component module)))
    (package
      (name (string-append "go-wuzapi-" (wuzapi-mangle module)))
    (version version)
    (source
      (origin
        (method url-fetch)
        (uri (string-append "https://proxy.golang.org/"
                            (wuzapi-proxy-escape module)
                            "/@v/v" version ".zip"))
        (sha256 (base32 hash))))
    (build-system go-build-system)
    (arguments
      (list #:tests? #f
            #:skip-build? #t
            #:install-source? #t
            #:import-path module
            #:phases
            #~(modify-phases %standard-phases
                (add-after 'unpack 'flatten-proxy-zip-layout
                  (lambda* (#:key import-path #:allow-other-keys)
                    ;; A proxy.golang.org zip nests the module as
                    ;; <module>@v<version>/ under the module's own path
                    ;; components, and the stock unpack copies the first
                    ;; component's contents into the destination, leaving the
                    ;; module at src/<sans-first>@v<version>.  Raise it to
                    ;; exactly src/<import-path>, where the GOPATH union and
                    ;; the install phase expect it.
                    (let* ((src (string-append (getenv "GOPATH")
                                                "/src/" import-path))
                           (nested (string-append src "/"
                                                   #$suffix
                                                   "@v" #$version)))
                      (when (directory-exists? nested)
                        (let ((tmp "/tmp/wuzapi-module-flatten"))
                          (when (directory-exists? tmp)
                            (delete-file-recursively tmp))
                          (copy-recursively nested tmp #:keep-mtime? #t)
                          (delete-file-recursively src)
                          (mkdir-p src)
                          (copy-recursively tmp src #:keep-mtime? #t)
                          (delete-file-recursively tmp)))))))))
    ;; The go-build-system unpack phase shells out to unzip for .zip
    ;; sources; it is a build-time tool, so native-inputs.
    (native-inputs (list unzip))
    (synopsis "Go module source for the wuzapi build")
    (description
     "The Go module @code{<module>} at the version wuzapi's go.sum
selects, fetched from the module proxy.  It exists only as an input
of @code{wuzapi}; the module's own licenses live in its source tree.")
    (home-page #f)
      (license #f))))

(define %wuzapi-go-modules
  (list
   (wuzapi-go-module "filippo.io/edwards25519" "1.2.0" "05qw73xgggi0b926y6ynzvqnlf7anwhvabzvn0qs1nl8kg5d7wlq")
   (wuzapi-go-module "github.com/DATA-DOG/go-sqlmock" "1.5.2" "00i2nns3f3gkiy441zzhrn7s5x5pq8rqmdp8rq3bsy7p2mpr5zlh")
   (wuzapi-go-module "github.com/PuerkitoBio/goquery" "1.10.3" "0cznx22cs7j1jhyvqa9rb5rd8jkq6qwx9q6028xw9szv71965f4k")
   (wuzapi-go-module "github.com/agnivade/levenshtein" "1.2.1" "0d150bvmmxq4zzs19yj36hw9l609qjhxxs36lr2irjm570pv3g96")
   (wuzapi-go-module "github.com/andybalholm/cascadia" "1.3.3" "1n00zjj4lfs43vjsvppq7i3s69adf4aw831jd8gy5mysccar4vfc")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2" "1.36.3" "0a1jysmlm2cprgfdxjdy6z2idp6ad1qyyaffjkk579r93grk2flm")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/aws/protocol/eventstream" "1.6.10" "0fyh95wlinij0m1imrsgncxqlbl6vxg2hqpcqwb88gjr8jgl2y3f")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/credentials" "1.17.67" "01wibrzh8dl3c2pv7drj11ghjaqc1l53cj99qcl6sscxv5450c9w")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/internal/configsources" "1.3.34" "1bsawzsfqh3xj2dxix2jksvj7pwh6083q390hq1qxfn1a5pfi0rf")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/internal/endpoints/v2" "2.6.34" "1kdnbypz351zf96v50bis7y02yzvzqfrsn02amc4a1hx5w4x1iwi")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/internal/v4a" "1.3.34" "006pw7x8i81446dw1v8yd909yfnvj147mlz8qlai0ccq4d42jxx5")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding" "1.12.3" "13mz9xnc3nvsff5wa3sbsfrrcplw2zdz03nr02w7mdyp7sb5nq64")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/service/internal/checksum" "1.7.2" "0h0r6yvg44jssbgch4kig2wc5c8cq96a6krsls44zg47vz9ycavz")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/service/internal/presigned-url" "1.12.15" "1gqq149p1lhx8iqnc2y3ifk976kxxl5209jv9hjziiq4yjgmplvw")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/service/internal/s3shared" "1.18.15" "062k5jkzkvcbxxcczn01gxvgdbv8mjj1sg8a95svvq718yzwxj4z")
   (wuzapi-go-module "github.com/aws/aws-sdk-go-v2/service/s3" "1.79.4" "0sk7r2yhz2f1nyajlv9sgxyrybdir2ivkiwvxk87gga9x8wn2y5k")
   (wuzapi-go-module "github.com/aws/smithy-go" "1.22.3" "04gg15069aafwkj2hbcc4qq75fak41xhdlq9b7s5fg8kx66z8bap")
   (wuzapi-go-module "github.com/beeper/argo-go" "1.1.2" "18z9f0ijnymwcyxgn9rh8284mcvnvw7h9caqcfg4m7ac7am3hc8p")
   (wuzapi-go-module "github.com/coder/websocket" "1.8.16" "1cpxa12s5ng2hwn6rh6yla67sigx1z0akr99qqwhv43qf1f5lsmg")
   (wuzapi-go-module "github.com/dustin/go-humanize" "1.0.1" "0ipsg53djjj8j0d1lgnyfr4x0zbf025rhc1zv39y5968hkm0951i")
   (wuzapi-go-module "github.com/elliotchance/orderedmap/v3" "3.1.1" "1l1nshsmbagd6kgjd9c69ac5cf65zybizgxm99x23c4y3n45yjyy")
   (wuzapi-go-module "github.com/go-resty/resty/v2" "2.16.5" "0m3jbg813nyy65pfar5h3ibmgxksfsxy8szfwl4rkgivm9klzdjg")
   (wuzapi-go-module "github.com/go-sql-driver/mysql" "1.8.1" "1alxbmi2x7hr0yy47g74kks8x4r9qr661iny9kplwvc9ryp9zibl")
   (wuzapi-go-module "github.com/google/go-cmp" "0.7.0" "0fgmnffr2c3ngzr7pdh9n3q1i2jzl7sd387vhcvhwcicdw2cxab4")
   (wuzapi-go-module "github.com/google/pprof" "0.0.0-20250317173921-a4b03ec1a45e" "0ncm7i2hf5xkwnaq7cy7h73nhpdgq1k8faqmfwi3aq9kqsqq00rd")
   (wuzapi-go-module "github.com/google/uuid" "1.6.0" "1vd6725h6mpakfx39k6x1lagbnqy8h34ws2rw812gx0pf8vjzw6h")
   (wuzapi-go-module "github.com/gorilla/mux" "1.8.1" "0fhrdksqsvd4gcb6d4kjks6r2qppwgfmjv0b997gcrxa7ii470kj")
   (wuzapi-go-module "github.com/jmoiron/sqlx" "1.4.0" "1bf3pmv6dq3y1dk0aa41a22sry1ij9lwks8w867bs4ivlfvcjalr")
   (wuzapi-go-module "github.com/joho/godotenv" "1.5.1" "0k03giwxkzs2nv3c30lqyqiqq1wizdlfqpd7fgqsf8xk9rwhf8zl")
   (wuzapi-go-module "github.com/justinas/alice" "1.2.0" "11v5zrkcb1a5gp81jsjhxvzbqmcxmdaridlm8lxy63rxc5m5vmmj")
   (wuzapi-go-module "github.com/lib/pq" "1.10.9" "1wp62vi023mjnx827wpbjq08bl5dxz21401m6mishipqcypsg4b7")
   (wuzapi-go-module "github.com/mattn/go-colorable" "0.1.15" "0f9kwrimx2986h5xw2vn3l62950v30r5hyxxf85dmvn53ksl8492")
   (wuzapi-go-module "github.com/mattn/go-isatty" "0.0.24" "1f1lh8a658xxh8fy7zqrmxjdx1bxh5x4kqlnpzvlmbg0pb0gxksg")
   (wuzapi-go-module "github.com/mattn/go-sqlite3" "1.14.55" "1nnard43ad9xpzy1fygn24a5pzv6fsrzi94lzkc68nh2pjhw3n2l")
   (wuzapi-go-module "github.com/mdp/qrterminal/v3" "3.2.1" "1574mcb0n3j31g8iqi1hkhr5283b6h9r3kdcs8hhkvsc1ccv7iha")
   (wuzapi-go-module "github.com/ncruces/go-strftime" "0.1.9" "1b31wn7pdphw90wg7zqcmc5n67x03xqahs67jg7fizdqknffwiiw")
   (wuzapi-go-module "github.com/nfnt/resize" "0.0.0-20180221191011-83c6a9932646" "170hbc0jlkawmsvrrpqdk4js2yb21y4zyb9dfsfz4pjy9sqprsdq")
   (wuzapi-go-module "github.com/patrickmn/go-cache" "2.1.0+incompatible" "0m9w6pbim25559zgcshkrvb7sqk8xhrn6r9zji5b1zlw7hzc3lfm")
   (wuzapi-go-module "github.com/petermattis/goid" "0.0.0-20261216001037-62aa10022a66" "1rn30hdpb30h71frzadqlh82y0b0zq61w2z97lbb641dl54vzh2l")
   (wuzapi-go-module "github.com/rabbitmq/amqp091-go" "1.10.0" "116qvm93nx2ncz78q0dd7g02g09nrmxydid5kl8f98fls5w27bsw")
   (wuzapi-go-module "github.com/remyoudompheng/bigfft" "0.0.0-20230129092748-24d4a6f8daec" "1613p2wh2yjngal0l3q03fwy9979y4gkzc6pgc7mvmc4qcr6rqcv")
   (wuzapi-go-module "github.com/rs/xid" "1.6.0" "1cifnrhpappdn8ggxmhq77dhhrjgmjfn47i9453mx0vyiam1qnrr")
   (wuzapi-go-module "github.com/rs/zerolog" "1.35.1" "0bsdd18insyikmhjzzihsg0n6x9vxjh31zws7ky1m1kyi3g99bli")
   (wuzapi-go-module "github.com/skip2/go-qrcode" "0.0.0-20200617195104-da1b6568686e" "140fr792sq8jqbl9mi8w2jpvj95kjdsfh3fzq8f1s03r3k8w9h9z")
   (wuzapi-go-module "github.com/stretchr/testify" "1.12.1" "17sqcmamzz6fc3i6lhrk0q190rdkg70id6wq4zmryzhb9cffsx38")
   (wuzapi-go-module "github.com/vektah/gqlparser/v2" "2.5.37" "05hykdrl3qmgzqqfxv55pk0fm2j6208is8mpasnflsvwl3d421fl")
   (wuzapi-go-module "github.com/vincent-petithory/dataurl" "1.0.0" "0xlr4v539fyzw8ixszk0q9lp3x26pgzwn3zzaylzsxlj9b1zfbl4")
   (wuzapi-go-module "go.mau.fi/libsignal" "0.2.3" "0qpqvj7jh3nf2hh12h68hdnb7ab459bfc13wmmn66yxb9k6nj4qn")
   (wuzapi-go-module "go.mau.fi/util" "0.12.0" "178rp8k9nsbf63gmz9h2b9y66c1n0kv4wmjcja73wi0clddi8yp2")
   (wuzapi-go-module "go.mau.fi/whatsmeow" "0.0.0-20261216125811-64f1e9c15737" "05al1vq5yayzwf8fyy5wdfrkh0811bw3l1c909wlj3wmpi8fnfrq")
   (wuzapi-go-module "go.uber.org/goleak" "1.3.0" "00h7cbfnig8qly3pg8ll9y49n1jj6kyjgr94y29djc6qww6fzvbh")
   (wuzapi-go-module "go.yaml.in/yaml/v3" "3.0.5" "01cjw5im48f172kjggilb563fz7hqpw9m24bqnp86qpn6nm0rmzj")
   (wuzapi-go-module "golang.org/x/crypto" "0.62.0" "1hyi6ixg2sikpwz5bqyg9l3dbd7wxrhin94y98zxg6zihfzddhhd")
   (wuzapi-go-module "golang.org/x/exp" "0.0.0-20261214193729-c46b427933ef" "1jdpxbczza9i963kmnrmaklj133lrk6dqgs32pz5s5aqr35h1gb0")
   (wuzapi-go-module "golang.org/x/image" "0.32.0" "1v64wxlh932wdhgn470pcq1kq7ig7z78syv27dnj4vkqj6zc9966")
   (wuzapi-go-module "golang.org/x/mod" "0.44.0" "1b99jklzc4d489zjl8db36acvkikg8ddamxpjkr60m2v6azw9zwa")
   (wuzapi-go-module "golang.org/x/net" "0.65.0" "0sxkvb2a8l26rhc0f5xm3l0zs8h31h63x680n0c2ly43hmavzbmk")
   (wuzapi-go-module "golang.org/x/sync" "0.25.0" "1q6zcxmdswqsqh9xl27wfvx1aa5rw9f5wwcc5w6fqz91grys2zf2")
   (wuzapi-go-module "golang.org/x/sys" "0.51.0" "0b5hnjxdl9cixcvpq9lrvikbdq8k634ssps5cg41rq8lh5icpy8h")
   (wuzapi-go-module "golang.org/x/term" "0.49.0" "19nz45ij75dp67g897szpqmdc5ma65kc7gddigmyq2psz0699z70")
   (wuzapi-go-module "golang.org/x/text" "0.45.0" "1811hl0gn9a8h1sfc9wyky3pavzn27fzb7gc805j5ixa5hfcg3sl")
   (wuzapi-go-module "golang.org/x/time" "0.6.0" "0lkc4v0cbfpi4i3bwdv8aycibpyqa3x0fgxrdkphlki5na20ayg8")
   (wuzapi-go-module "golang.org/x/tools" "0.54.0" "13fkxgfl5dpabdmgv2n1339am185dilpx7gy05fw7vshghj70338")
   (wuzapi-go-module "google.golang.org/protobuf" "1.36.12" "1rlvdgw6ppf3s4jd22050sw6x6668ldw20mxv47rahpz98bs7y38")
   (wuzapi-go-module "modernc.org/cc/v4" "4.26.1" "19anjng65yc80dh7kmzqmfdc610a6jwyj9hbpfj737c2jbmgcqa2")
   (wuzapi-go-module "modernc.org/ccgo/v4" "4.28.0" "1s4hxal4wp78xmv7gcqd9h670pqqal2hclji3q11hafdy3lc6kfi")
   (wuzapi-go-module "modernc.org/fileutil" "1.3.1" "0p3l1ap0v13b2158pdksj7ap4j4041yz1k8b30iw9iam3954v21c")
   (wuzapi-go-module "modernc.org/gc/v2" "2.6.5" "1xg22h92x4kv0jb1y1v0w0y0prhfrsn58dfkljn3wy1f47lfzb41")
   (wuzapi-go-module "modernc.org/libc" "1.65.8" "0lsfcflrqj5zag4mvdhbi572l8574wqf79lsdf7m68v9ws5qm1fl")
   (wuzapi-go-module "modernc.org/mathutil" "1.7.1" "0bmx82r0lcz8r07i6qsxvjfdpnzj49qf6w73pyc12yjmxccdmq2v")
   (wuzapi-go-module "modernc.org/memory" "1.11.0" "033xc34999nacdimi0bqd89mkhzdn83gw13j948nv2l120fvhc29")
   (wuzapi-go-module "modernc.org/opt" "0.1.4" "0jpzysypgwl13gkg6mgg4cs11yjb2kkq29nbdds63lbl9pg5rr3p")
   (wuzapi-go-module "modernc.org/sortutil" "1.2.1" "1q8ydnfgiq1i26d6nx6ldx02rn3rz27vh7pk33h6q5ajsmcyc7cy")
   (wuzapi-go-module "modernc.org/sqlite" "1.37.1" "13pm99dcnn1phyyyijsh2jw4qxs3wy7rld02dib36xsf0yayi75y")
   (wuzapi-go-module "modernc.org/strutil" "1.2.1" "1i43qh1hm5p7bjkgq7gvnqvq5bs5gayd9yl347c5y70llhfad3sv")
   (wuzapi-go-module "modernc.org/token" "1.1.0" "0n3waxhwvprrahxmyq6g1zsw1m8c4gx8brq9kvd6j1dikyga9yiy")
   (wuzapi-go-module "rsc.io/qr" "0.2.0" "1jb780m4ay8z42qbyy41p7gq1ynhh873ly72gjzk36nn5iq17clf")
))
