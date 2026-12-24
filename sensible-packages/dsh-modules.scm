;;; dsh's npm dependency tree, generated at packaging time; do not edit.
;;;
;;; One row per tarball npm installs for @deepseek-ai/dsh on linux-x64:
;;;   (npm-name version sha256 install-path)
;;; INSTALL-PATH is relative to the package directory and is also where npm
;;; would unpack it, nested node_modules included.  To refresh this file after
;;; bumping dsh: extract the new tarball, run
;;;   npm install --package-lock-only --ignore-scripts --no-audit --no-fund
;;; in it, keep the packages whose os/cpu/libc fields still match linux-x64,
;;; hash every remaining registry tarball with `guix hash -f nix-base32', and
;;; emit one row per package at the install path the lockfile names.

(define-module (sensible-packages dsh-modules)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix base32)
  #:use-module (ice-9 match)
  #:export (%dsh-node-modules %dsh-node-bin-links %dsh-node-inputs
            %dsh-node-install-plan dsh-npm-origin dsh-input-name))

(define (dsh-npm-origin name version digest)
  "Return the origin of npm package NAME at VERSION as a tarball, where
DIGEST is the base-32 sha256 of the tarball.

These origins are used as build inputs, so each one only downloads and
verifies; the dsh build unpacks them into its node_modules tree."
  ;; Scoped packages live under /@scope/ but their file name drops the scope:
  ;; @img/sharp-linux-x64 is served as /@img/sharp-linux-x64/-/sharp-....tgz.
  (let* ((parts (string-split name #\/))
         (scoped (string-prefix? "@" name))
         (scope (and scoped (car parts)))
         (base (if scoped (cadr parts) name)))
    (origin
      (method url-fetch)
      (uri (string-append "https://registry.npmjs.org/"
                          (if scoped (string-append scope "/") "")
                          base "/-/" base "-" version ".tgz"))
      (sha256 (base32 digest)))))

(define (dsh-input-name install-path)
  "Return the build-input name under which the tarball that belongs at
INSTALL-PATH is handed to the build.  Install paths are unique, so sanitising
one identifies the dependency it holds: \"node_modules/@img/sharp-linux-x64\"
becomes \"node-modules-img-sharp-linux-x64\"."
  (list->string
   (map (lambda (c) (if (or (char=? c #\/) (char=? c #\@) (char=? c #\_))
                        #\-
                        c))
        (string->list install-path))))

(define %dsh-node-modules
  (list
   (list "@agentclientprotocol/sdk" "1.4.0"
         "0dss6rj7zxr6w1dpahjc1dl4068ld8glv66cbdp402avf3vv1gjp"
         "node_modules/@agentclientprotocol/sdk")
   (list "@anthropic-ai/sdk" "0.129.0"
         "1cnzwbhsdn50wvg1z27z9lrzl3jripxxgbnvmn7yjbqx8wqs3yys"
         "node_modules/@anthropic-ai/sdk")
   (list "@aws-sdk/client-bedrock-runtime" "3.1127.0"
         "1vdn38cnb7f6ys18l63yk7imhal9q2xs6k25kw5iva77w8b3d66b"
         "node_modules/@aws-sdk/client-bedrock-runtime")
   (list "@aws-sdk/core" "3.982.2"
         "0r95vz7126vr1b41f35xwfqdhlln0xz3pxrfmgg9wkwyv42l9dcr"
         "node_modules/@aws-sdk/core")
   (list "@aws-sdk/credential-provider-env" "3.972.91"
         "13v3qsvizh7n7v2rnxjf56h21zk2kkvlns14qn8ilrify551cy1j"
         "node_modules/@aws-sdk/credential-provider-env")
   (list "@aws-sdk/credential-provider-http" "3.973.2"
         "09m55q3x12h0bs8576pk2mbpk7z47x2m97d7zfx3b6vf9kg1m56b"
         "node_modules/@aws-sdk/credential-provider-http")
   (list "@smithy/node-http-handler" "4.14.2"
         "0j0pj28p018pj5f4z9yrbylmdlbw4swnrwszd55ipl19yxw1ryc9"
         "node_modules/@aws-sdk/credential-provider-http/node_modules/@smithy/node-http-handler")
   (list "@aws-sdk/credential-provider-ini" "3.974.2"
         "0jshhx6dpp4dy7vxc6g2q5b7q9rznzpcgxiwkkyiw4g4niv7dydv"
         "node_modules/@aws-sdk/credential-provider-ini")
   (list "@aws-sdk/credential-provider-login" "3.973.2"
         "1ivs2qd8s2w2mvzs455sgqbwsrsbqg7ba9243b5v8aircfqq5xca"
         "node_modules/@aws-sdk/credential-provider-login")
   (list "@aws-sdk/credential-provider-node" "3.972.82"
         "0310dcd92rkixcq6z7mbva9d4dw0ii9yqvxjzlvxq7inkqhk51rg"
         "node_modules/@aws-sdk/credential-provider-node")
   (list "@aws-sdk/credential-provider-process" "3.972.91"
         "08dm6zq98sqnz24b09wdpr51pk7qm467fn8qff0ac1xn5hd99jgq"
         "node_modules/@aws-sdk/credential-provider-process")
   (list "@aws-sdk/credential-provider-sso" "3.974.2"
         "12z50z6rpz508hslvnxmhn457skcq6cifhmhbc4ybpvhw7cwr9j2"
         "node_modules/@aws-sdk/credential-provider-sso")
   (list "@aws-sdk/token-providers" "3.1197.0"
         "03fmih5cap1fzvrcmkmimb622qf7s3isyvmyx835k9wchjpkp03j"
         "node_modules/@aws-sdk/credential-provider-sso/node_modules/@aws-sdk/token-providers")
   (list "@aws-sdk/credential-provider-web-identity" "3.973.2"
         "0fh6bb5ysp5aicagcph424x42kxndghg4wrjmgnnqxapahl2a4zf"
         "node_modules/@aws-sdk/credential-provider-web-identity")
   (list "@aws-sdk/eventstream-handler-node" "3.972.46"
         "1h6wi9pd51qj5y7f09i06j67s7dkg9jpiq31gbgf146bgh901gad"
         "node_modules/@aws-sdk/eventstream-handler-node")
   (list "@aws-sdk/middleware-eventstream" "3.972.42"
         "0r4h2hf95diiziya8xsklwv5bhx617w2l9k26zwqncbg1059wlzm"
         "node_modules/@aws-sdk/middleware-eventstream")
   (list "@aws-sdk/middleware-websocket" "3.972.73"
         "1hysj3vi1d2h0wa18p8zllj116sn8fsq3bjfnvz7il3c481vjwgq"
         "node_modules/@aws-sdk/middleware-websocket")
   (list "@aws-sdk/nested-clients" "3.998.10"
         "084h7cwi6d9413983lmzmvh9zp0kgf2nmrr73i49m4zsflk37sxw"
         "node_modules/@aws-sdk/nested-clients")
   (list "@smithy/node-http-handler" "4.14.2"
         "0j0pj28p018pj5f4z9yrbylmdlbw4swnrwszd55ipl19yxw1ryc9"
         "node_modules/@aws-sdk/nested-clients/node_modules/@smithy/node-http-handler")
   (list "@aws-sdk/signature-v4-multi-region" "3.996.53"
         "00i8qin6nxhb8k5v1fxpx5k1085310m9xl8sdk1qj7jy7m6vi42h"
         "node_modules/@aws-sdk/signature-v4-multi-region")
   (list "@aws-sdk/token-providers" "3.1127.0"
         "1h4m7k7ifmabsqfbnf34sj7p3lap01m62spvrf3xzgivf65ablym"
         "node_modules/@aws-sdk/token-providers")
   (list "@aws-sdk/types" "3.975.2"
         "1637pw3dqgb4q3hdpr0hg0y407id1dfvkgk6mgkckk099cmbiqg9"
         "node_modules/@aws-sdk/types")
   (list "@aws-sdk/xml-builder" "3.972.45"
         "0inqjl4xgv50zi6p724byba33zl4a8lahdssyzb30n357klc1ifm"
         "node_modules/@aws-sdk/xml-builder")
   (list "@aws/lambda-invoke-store" "0.3.0"
         "0rxniijkjvx2qpbgd2d2s70j3i70dfqvbgb8jskkqikfy7bq9lcs"
         "node_modules/@aws/lambda-invoke-store")
   (list "@babel/code-frame" "7.29.20"
         "155psyr7wvcnviibg14xka0ijl0pyr5kjyllcqc0hb6ffpcxidn4"
         "node_modules/@babel/code-frame")
   (list "@babel/helper-validator-identifier" "7.29.20"
         "07lcd66r02ip84jhiix93zhpcgdi534wyl81k649rmdxj0lrnwdh"
         "node_modules/@babel/helper-validator-identifier")
   (list "@babel/runtime" "7.29.20"
         "1w0vbrx37xp4fpmjf1b88mdvmpxl641mp4296zjk7ry6j775sgc3"
         "node_modules/@babel/runtime")
   (list "@deepseek-ai/cordis" "4.2.1"
         "1v30f382yl5jkpplxdhgf8wd70hwzpgbw396g1xqmiyd9sy8pc25"
         "node_modules/@deepseek-ai/cordis")
   (list "@deepseek-ai/cordis-plugin-group" "1.2.1"
         "04c844mslx95x3zxsh6vpyy5ypvv79776b04mg1vs9kd0njzgyzc"
         "node_modules/@deepseek-ai/cordis-plugin-group")
   (list "@deepseek-ai/cordis-plugin-include" "1.2.1"
         "0dppchlfa7c1h88s12w5kyyn5r4dx2vyddz9fpz1lw26d6qrj2xq"
         "node_modules/@deepseek-ai/cordis-plugin-include")
   (list "@deepseek-ai/cordis-plugin-loader" "1.2.1"
         "16da507zp7cc2skzqg12vpis1vl3vazx0qicwp11jp3qjigg9z9j"
         "node_modules/@deepseek-ai/cordis-plugin-loader")
   (list "@deepseek-ai/cordis-plugin-timer" "1.3.1"
         "1bzihwb4qsgrpkplyrryl6v1rlbyzbmivliqmplazma9jxcil70q"
         "node_modules/@deepseek-ai/cordis-plugin-timer")
   (list "@deepseek-ai/cosmokit" "1.10.1"
         "0dj6nmi6bvsr8yqyjna6j9ybcmnivyzq63x5i5qcdmlxinr3hycr"
         "node_modules/@deepseek-ai/cosmokit")
   (list "@deepseek-ai/dsh-acp" "0.3.0-rc.4"
         "0s8pqsfa4487sf8fdy8945b6s0q8qzpx5vz3r9w8jrrd2d41ymrr"
         "node_modules/@deepseek-ai/dsh-acp")
   (list "@deepseek-ai/dsh-acp-app" "0.3.0-rc.4"
         "0zhgx8z78sc3m5pyki4blrdzwf4mx13gslymqpyxcppbgkn0kk39"
         "node_modules/@deepseek-ai/dsh-acp-app")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-acp/node_modules/zod")
   (list "@deepseek-ai/dsh-action-cards" "0.3.0-rc.4"
         "1xp2aycl34ikjmmkdc48jqqb2sfjz505mqp8kvb1zgyx8bqyi8fw"
         "node_modules/@deepseek-ai/dsh-action-cards")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-action-cards/node_modules/zod")
   (list "@deepseek-ai/dsh-agent" "0.3.0-rc.4"
         "18iw0ifxa3akxljxqxqdrlm142a2rrsrrqaw6ajqsf4723s9cz24"
         "node_modules/@deepseek-ai/dsh-agent")
   (list "@deepseek-ai/dsh-agent-default-model" "0.3.0-rc.4"
         "0ygc8b0dvmmpwc7n90y49v1vxqkz3z8xvdnb7kv7fcq3y68n2bzh"
         "node_modules/@deepseek-ai/dsh-agent-default-model")
   (list "@deepseek-ai/dsh-agent-instructions" "0.3.0-rc.4"
         "0s7k4fz2ikvrzxfpna4f1jb8jn1ln6c9jgap91x76yrkpzjf4qj9"
         "node_modules/@deepseek-ai/dsh-agent-instructions")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-instructions/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-loop" "0.3.0-rc.4"
         "07mm0dwvf6s67si2zxh2jg3h295srjvp5rq65cmh327ac5rr960z"
         "node_modules/@deepseek-ai/dsh-agent-loop")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-loop/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-preset" "0.3.0-rc.4"
         "0za8dh8fknk7f0341fr9989lg31kqlnimsyksjqx6sc54sbdqicl"
         "node_modules/@deepseek-ai/dsh-agent-preset")
   (list "@deepseek-ai/dsh-agent-preset-registry" "0.3.0-rc.4"
         "0qh8hxx8n1ac7035iij7dal8gbdprxbm2frazcn7862p7vwvrg09"
         "node_modules/@deepseek-ai/dsh-agent-preset-registry")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-preset-registry/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-team" "0.3.0-rc.4"
         "0gbk94h3c87kxp739xgk95nyzhh5c1zfv3m0asx756wycy51jr2c"
         "node_modules/@deepseek-ai/dsh-agent-team")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-team/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-tool-presentation" "0.3.0-rc.4"
         "13si94rfcjzy5z6wcpniai6009jjd6f9n1j3c4hz9h73ysrfj3ms"
         "node_modules/@deepseek-ai/dsh-agent-tool-presentation")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent/node_modules/zod")
   (list "@deepseek-ai/dsh-anonymous-user-id" "0.3.0-rc.4"
         "0pf08aswplf8caiygbcr4jm6n40asfxrss26vic0ahmmfzy56xdn"
         "node_modules/@deepseek-ai/dsh-anonymous-user-id")
   (list "@deepseek-ai/dsh-api-gateway" "0.3.0-rc.4"
         "1xvja1jm77lakaqzs96hkf161nywwhcgp7cxj0l5iszhiflkwrcz"
         "node_modules/@deepseek-ai/dsh-api-gateway")
   (list "@deepseek-ai/dsh-api-job-controller" "0.3.0-rc.4"
         "0ilcgi5lvzcssgzb97rrymf68pd57l1s5nv52l32k0nwjgd38mph"
         "node_modules/@deepseek-ai/dsh-api-job-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-job-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-remote-access" "0.3.0-rc.4"
         "1cy2i86g2dwxrf1jjbd1wmvw4s5jfr2rpq0fqgdswliyv4kcrfg9"
         "node_modules/@deepseek-ai/dsh-api-remote-access")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-remote-access/node_modules/zod")
   (list "@deepseek-ai/dsh-api-remotes" "0.3.0-rc.4"
         "0gvx7rdrcas0pj3qjpw56w0485ycwm7zxkb2w89ibrr42hjrfrbh"
         "node_modules/@deepseek-ai/dsh-api-remotes")
   (list "@deepseek-ai/dsh-api-session-controller" "0.3.0-rc.4"
         "1yyb21z8crvz4iqs8va1dam4p9c40928a8ii3h48rardpqvlsqj5"
         "node_modules/@deepseek-ai/dsh-api-session-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-session-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-settings-controller" "0.3.0-rc.4"
         "0y35k1lnq53gs7lb807awam4das2xizx0gzbnyfdx8vfryr6jnjf"
         "node_modules/@deepseek-ai/dsh-api-settings-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-settings-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-terminal-controller" "0.3.0-rc.4"
         "0w24qi6i7yz3v2vc1dy6qakvqi5i5baca1pqvmbwl97cm2f22png"
         "node_modules/@deepseek-ai/dsh-api-terminal-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-terminal-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-workspace-controller" "0.3.0-rc.4"
         "19hzwqj1hqfdf688vgz0hhhkk18ij96k16sfss6g9x47qdyn272s"
         "node_modules/@deepseek-ai/dsh-api-workspace-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-workspace-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-workspace-files" "0.3.0-rc.4"
         "0m9rfcxprfas7wkzqgf56s36mjcpcfi285kqrjw4gsp5vfkr2p60"
         "node_modules/@deepseek-ai/dsh-api-workspace-files")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-workspace-files/node_modules/zod")
   (list "@deepseek-ai/dsh-app-boot" "0.3.0-rc.4"
         "1w106bd4kcss2brp35pa1v5qd3w2l87y5glqfgxslc2gwrkvh807"
         "node_modules/@deepseek-ai/dsh-app-boot")
   (list "@deepseek-ai/dsh-app-cast" "0.3.0-rc.4"
         "01232k0nvwfw491ld0345cpvdw3iqsmvy2rvw19kqa2dk94mwxk7"
         "node_modules/@deepseek-ai/dsh-app-cast")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-app-cast/node_modules/zod")
   (list "@deepseek-ai/dsh-atomic-write" "0.3.0-rc.4"
         "1dv118jadbb80wqklr1vkj306x68ij9ginywf4hcvrgfir5a2jhv"
         "node_modules/@deepseek-ai/dsh-atomic-write")
   (list "@deepseek-ai/dsh-attachment" "0.3.0-rc.4"
         "1rzd47zhwixbi2f3qjm9h0d2gzf6d614dlxdwjizlm0q6208qx1w"
         "node_modules/@deepseek-ai/dsh-attachment")
   (list "@deepseek-ai/dsh-attachment-local" "0.3.0-rc.4"
         "0phbcsql110aqb85ksr3yzbpbsvwn5rzfyxpvkvf71bf0n9g79jw"
         "node_modules/@deepseek-ai/dsh-attachment-local")
   (list "@deepseek-ai/dsh-authorization" "0.3.0-rc.4"
         "1y9wnxbrxkcvjfsfk4bq51z5wxblh3yf02zc2qr49hmrdkdncbih"
         "node_modules/@deepseek-ai/dsh-authorization")
   (list "@deepseek-ai/dsh-base" "0.3.0-rc.4"
         "1dy90lwdvr514mlr4sz8r1238s7kk9n3nh15r3rpnsq4psc7fvwv"
         "node_modules/@deepseek-ai/dsh-base")
   (list "@deepseek-ai/dsh-bash-local" "0.3.0-rc.4"
         "05h6z0lq6104p72hi1xajgqr0i6pjjscsygh832k0xl6rkr55xlg"
         "node_modules/@deepseek-ai/dsh-bash-local")
   (list "@deepseek-ai/dsh-bash-sandbox" "0.3.0-rc.4"
         "121nlllis652qvr7yrwlkd29mzkpms166fi1k4q7f58m1638j36h"
         "node_modules/@deepseek-ai/dsh-bash-sandbox")
   (list "@deepseek-ai/dsh-brand" "0.3.0-rc.4"
         "00wqjydx7lzhj0rk2clpxjwl69wg8jfqqg0fnxzbizijyf250nxk"
         "node_modules/@deepseek-ai/dsh-brand")
   (list "@deepseek-ai/dsh-chunked-list" "0.3.0-rc.4"
         "01pwiisg2ngxgka9i4fmn8qf590ddqx2qxizwrqw2f2gh0dfcnwk"
         "node_modules/@deepseek-ai/dsh-chunked-list")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-chunked-list/node_modules/zod")
   (list "@deepseek-ai/dsh-cli-account" "0.3.0-rc.4"
         "0rg5j7l4mjqw0m9fbw93bzl35hxn9waw71yk43r8nzvv4p7iw4l5"
         "node_modules/@deepseek-ai/dsh-cli-account")
   (list "@deepseek-ai/dsh-client-connection" "0.3.0-rc.4"
         "0n1vl2dj947shbn0ijp5x57g02i671gn8r8qc8wcsxjzqhwb2kic"
         "node_modules/@deepseek-ai/dsh-client-connection")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-connection/node_modules/zod")
   (list "@deepseek-ai/dsh-client-file-upload" "0.3.0-rc.4"
         "10hm3s95cc3fdb8c1iin3ai8fv8f8jk87xjf5z471mql9w50knxq"
         "node_modules/@deepseek-ai/dsh-client-file-upload")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-file-upload/node_modules/zod")
   (list "@deepseek-ai/dsh-client-hmr" "0.3.0-rc.4"
         "0hmlzsfl10f6b55flz4ippx3kifiiw5h2c2v98y7idy82r5s2a1r"
         "node_modules/@deepseek-ai/dsh-client-hmr")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-hmr/node_modules/zod")
   (list "@deepseek-ai/dsh-client-locale" "0.3.0-rc.4"
         "0bazqjsf0hfghb3ds70a1j9856j7fjp0njlbglhrjfxxcmrqwc06"
         "node_modules/@deepseek-ai/dsh-client-locale")
   (list "@deepseek-ai/dsh-client-modules" "0.3.0-rc.4"
         "1s1spr6kggyfvz72d101scasybl2jrml5qlrjac2fp3ylkr9ydiw"
         "node_modules/@deepseek-ai/dsh-client-modules")
   (list "@deepseek-ai/dsh-client-product-analytics" "0.3.0-rc.4"
         "1gn3frjwfy4k9abh0zr13p3rkqrh8sm7nxp7cafiqnghxmvb375g"
         "node_modules/@deepseek-ai/dsh-client-product-analytics")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-product-analytics/node_modules/zod")
   (list "@deepseek-ai/dsh-client-remote-connection" "0.3.0-rc.4"
         "0rs23flcfhfvq4724k1fvcxwdbyfyv0fwx2vbmn3cb9cxjha4mq6"
         "node_modules/@deepseek-ai/dsh-client-remote-connection")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-remote-connection/node_modules/zod")
   (list "@deepseek-ai/dsh-client-resources" "0.3.0-rc.4"
         "1hxi251h8wfa11liwiqqrd7r4dyz016r7ibjc5smp8404f9zalbv"
         "node_modules/@deepseek-ai/dsh-client-resources")
   (list "@deepseek-ai/dsh-client-script-realm" "0.3.0-rc.4"
         "0f2qq96zi2jh691alsskfrwidlmw2r1wsvwph2ynlkqf0mfrl173"
         "node_modules/@deepseek-ai/dsh-client-script-realm")
   (list "@deepseek-ai/dsh-client-script-realm-iframe" "0.3.0-rc.4"
         "16cpgh86i8yvv18fx9wdq0bwn1m5lmzf59kpv8x8zk1skcj83g16"
         "node_modules/@deepseek-ai/dsh-client-script-realm-iframe")
   (list "@deepseek-ai/dsh-client-shortcuts" "0.3.0-rc.4"
         "1dbm9in43kvnvc8vgybcyfi3wcjnkglswashczm3gk97fnl5wagw"
         "node_modules/@deepseek-ai/dsh-client-shortcuts")
   (list "@deepseek-ai/dsh-client-ui-account-notifications" "0.3.0-rc.4"
         "1fm7k9ra8zfzccd0410v91g8ak1hpsy8md5f90q2rkhgd29va69g"
         "node_modules/@deepseek-ai/dsh-client-ui-account-notifications")
   (list "@deepseek-ai/dsh-client-ui-action-cards" "0.3.0-rc.4"
         "0wvrndxpfjrc1x95i49b6w66qxp0q77w3d4imcinsfmkmal1ci3g"
         "node_modules/@deepseek-ai/dsh-client-ui-action-cards")
   (list "@deepseek-ai/dsh-client-ui-agent-preset" "0.3.0-rc.4"
         "1avhbfywrg0gqx5akxidfnbjhyp06lsby8nsghrzdyj2pmvgyw0k"
         "node_modules/@deepseek-ai/dsh-client-ui-agent-preset")
   (list "@deepseek-ai/dsh-client-ui-agent-team" "0.3.0-rc.4"
         "0s86w91crwzqirri3868qd5vvp1bpgyxjrznqvngdh8j9gagfhca"
         "node_modules/@deepseek-ai/dsh-client-ui-agent-team")
   (list "@deepseek-ai/dsh-client-ui-approval" "0.3.0-rc.4"
         "09fskyc18cvjd41p536rx88ay8dxbj2zk6chyfbypgni8lvkw7bb"
         "node_modules/@deepseek-ai/dsh-client-ui-approval")
   (list "@deepseek-ai/dsh-client-ui-attachment" "0.3.0-rc.4"
         "1jhrz26q7k27g2chs40s3n1hdc4byy6102pmd99s2ad0jmsaz3d6"
         "node_modules/@deepseek-ai/dsh-client-ui-attachment")
   (list "@deepseek-ai/dsh-client-ui-brand-official" "0.3.0-rc.4"
         "0wdqc0lj1wb3w8xjvxi6naphfxahnbxslpr2g9w1pwn6d945xr1l"
         "node_modules/@deepseek-ai/dsh-client-ui-brand-official")
   (list "@deepseek-ai/dsh-client-ui-chat" "0.3.0-rc.4"
         "0g9jmb95zbk8f773gsg9rayfqyy3czwjm7avr9j1qdakga3nvq0n"
         "node_modules/@deepseek-ai/dsh-client-ui-chat")
   (list "@deepseek-ai/dsh-client-ui-commands" "0.3.0-rc.4"
         "0cjqjczip29vvdw9ly51ki93bhrh7fya96c4dk4rijl4cgi69zmn"
         "node_modules/@deepseek-ai/dsh-client-ui-commands")
   (list "@deepseek-ai/dsh-client-ui-connector-account" "0.3.0-rc.4"
         "1x9akz93zbf431vswvsjf1a224rz7rmmyrdmr897rbaqpdq8d90x"
         "node_modules/@deepseek-ai/dsh-client-ui-connector-account")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-connector-account/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-connectors" "0.3.0-rc.4"
         "16hi0dabhkl4j03z2w0rq701czl5r8ma9s3ml18jyz6lqgk9xbxb"
         "node_modules/@deepseek-ai/dsh-client-ui-connectors")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-connectors/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-context-menu" "0.3.0-rc.4"
         "1rrnqy5dfd678m07c7y80a6p0kpbwrxn3pjchp56vbli5awja5vz"
         "node_modules/@deepseek-ai/dsh-client-ui-context-menu")
   (list "@deepseek-ai/dsh-client-ui-conversation" "0.3.0-rc.4"
         "04anisq7slrgxrdwvg8kxfmcn3x2z6i2m51lndjw2rmcz9mgpzhj"
         "node_modules/@deepseek-ai/dsh-client-ui-conversation")
   (list "@deepseek-ai/dsh-client-ui-cordis" "0.3.0-rc.4"
         "19kw3byb50jzdbh7p3x6q5yl81w57rbwnw72p1v6fg3f5jfj6ffn"
         "node_modules/@deepseek-ai/dsh-client-ui-cordis")
   (list "@deepseek-ai/dsh-client-ui-creation-recommendations" "0.3.0-rc.4"
         "12mk1lw88ws7yvyvwgmizmrwm7ld31im8cywzk5m79jvzrcqzm46"
         "node_modules/@deepseek-ai/dsh-client-ui-creation-recommendations")
   (list "@deepseek-ai/dsh-client-ui-deliverables" "0.3.0-rc.4"
         "0l3irssrk8s8mdqacamrl3x1wdf7dyp1an008vpwci7rqq4yf9gv"
         "node_modules/@deepseek-ai/dsh-client-ui-deliverables")
   (list "@deepseek-ai/dsh-client-ui-device-info" "0.3.0-rc.4"
         "00pdlykmr142gifmgf9jsjcr8g60fqwkx3a8yg8nzyiysllyd6y6"
         "node_modules/@deepseek-ai/dsh-client-ui-device-info")
   (list "@deepseek-ai/dsh-client-ui-directory-picker-browse" "0.3.0-rc.4"
         "1mcq0v0h07dw7xf852z6bd9vcf363xlkmqrjwc4n33isqp4qjnw1"
         "node_modules/@deepseek-ai/dsh-client-ui-directory-picker-browse")
   (list "@deepseek-ai/dsh-client-ui-directory-picker-native" "0.3.0-rc.4"
         "0ys760w9y7rr4qf3li8ivflzldrw9hncz7wp1c5kjqpbv7sp9pzl"
         "node_modules/@deepseek-ai/dsh-client-ui-directory-picker-native")
   (list "@deepseek-ai/dsh-client-ui-dockkit" "0.3.0-rc.4"
         "02zgw6k68hvwncr2m7vs5gx6n0pbn1rvd897zvg0sq9f00xnc974"
         "node_modules/@deepseek-ai/dsh-client-ui-dockkit")
   (list "@deepseek-ai/dsh-client-ui-entry-customization" "0.3.0-rc.4"
         "0xvvlgxgfrckq0d9c1aig2rxgs9izcxx7nmmgdbq1pgnvpdl6lci"
         "node_modules/@deepseek-ai/dsh-client-ui-entry-customization")
   (list "@deepseek-ai/dsh-client-ui-exec-host" "0.3.0-rc.4"
         "1h1qrnai6kgd1m9xk47lc02a1s8sf43848rwj776s3zraz1cgfjc"
         "node_modules/@deepseek-ai/dsh-client-ui-exec-host")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-exec-host/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-file-actions" "0.3.0-rc.4"
         "0m68dm7sw058bf3kjpmk6pbppcn5s2nvp9jccix9avq5684pqf2z"
         "node_modules/@deepseek-ai/dsh-client-ui-file-actions")
   (list "@deepseek-ai/dsh-client-ui-file-drag" "0.3.0-rc.4"
         "0b7d3v26fmxjjdy3ym29yh4b5m5f6fs2bim6g1hv6whf9j97fvw6"
         "node_modules/@deepseek-ai/dsh-client-ui-file-drag")
   (list "@deepseek-ai/dsh-client-ui-goal" "0.3.0-rc.4"
         "09bkh92w5f0qn9acalnzl116qb7azlj5wx6pwsj10l48r1kns2q3"
         "node_modules/@deepseek-ai/dsh-client-ui-goal")
   (list "@deepseek-ai/dsh-client-ui-input-trigger" "0.3.0-rc.4"
         "1kkaxdd4nhlmgpyj73j5kw2qx45g589p54wn0dim8j5xrl63z6k4"
         "node_modules/@deepseek-ai/dsh-client-ui-input-trigger")
   (list "@deepseek-ai/dsh-client-ui-jobs" "0.3.0-rc.4"
         "0m9xx1wclflacwcb7bx40qxi6bcp77nix01wji7ks72qhdipan02"
         "node_modules/@deepseek-ai/dsh-client-ui-jobs")
   (list "@deepseek-ai/dsh-client-ui-layout" "0.3.0-rc.4"
         "150pc2x1jbr6jk0ldy60pc15gwc0zk38sddz7z9s2ix753zp7xc2"
         "node_modules/@deepseek-ai/dsh-client-ui-layout")
   (list "@deepseek-ai/dsh-client-ui-message-feedback" "0.3.0-rc.4"
         "11nmwrf9imdqdzmdcb61zcsa6ingmfdmhal85zdgc6hhmcgjlfcr"
         "node_modules/@deepseek-ai/dsh-client-ui-message-feedback")
   (list "@deepseek-ai/dsh-client-ui-model-selection" "0.3.0-rc.4"
         "1378a5d2kmllhkpbh4q0qiwr888nrwj0rm0jh5p69m4lg459kc52"
         "node_modules/@deepseek-ai/dsh-client-ui-model-selection")
   (list "@deepseek-ai/dsh-client-ui-office-frame-forwarding" "0.3.0-rc.4"
         "1cr6sp3rql91iyzflk57l0l2vlr4n963wbkjnq8p5sj6a09dpdf0"
         "node_modules/@deepseek-ai/dsh-client-ui-office-frame-forwarding")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-office-frame-forwarding/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-open-in-app" "0.3.0-rc.4"
         "0zq3x4jl8d8d7kdjs9lx31lj4aw55qcq6r2nr15h05rchazyw8w8"
         "node_modules/@deepseek-ai/dsh-client-ui-open-in-app")
   (list "@deepseek-ai/dsh-client-ui-permission-presets" "0.3.0-rc.4"
         "1v4fh5gjyalm23bpd0pjq1952n4pcx1d68xfi9a13dpwmzzib3ya"
         "node_modules/@deepseek-ai/dsh-client-ui-permission-presets")
   (list "@deepseek-ai/dsh-client-ui-plan" "0.3.0-rc.4"
         "1mj0gjnjqaj9vwpyl2iz408dh1vx895ns8yjzq7xqjs60vc0c33q"
         "node_modules/@deepseek-ai/dsh-client-ui-plan")
   (list "@deepseek-ai/dsh-client-ui-plugin-manager" "0.3.0-rc.4"
         "0qzw2dvq3yrmjgc03hdpf2fh6psna37l0f5v7aicx4yzmjbm9v5x"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-manager")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-manager/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-plugin-market" "0.3.0-rc.4"
         "12gp6n59wdnp2ffkpx76hgmx05d3xfv3r2nx7h9rw73wsbs7wpd7"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-market")
   (list "@deepseek-ai/dsh-client-ui-plugin-recommendations" "0.3.0-rc.4"
         "0mscgpdfa00nhslpsgcs0y0fs8q29r7zlm4r1h29mfbismqqvniz"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-recommendations")
   (list "@deepseek-ai/dsh-client-ui-primitives" "0.3.0-rc.4"
         "0a5zs7q84d07d0gpk2niznfmlqwpndk1b6375807zsw7mdmf7d1i"
         "node_modules/@deepseek-ai/dsh-client-ui-primitives")
   (list "@deepseek-ai/dsh-client-ui-react" "0.3.0-rc.4"
         "1535fkd7lk6i28lhhi8285w23qbb8phys6v860nbz3wkdpivym4h"
         "node_modules/@deepseek-ai/dsh-client-ui-react")
   (list "@deepseek-ai/dsh-client-ui-read-aloud" "0.3.0-rc.4"
         "189miqqm8d94zdcyw57jxrd2qdnp33dw4ngazkcsna4d8gadmisi"
         "node_modules/@deepseek-ai/dsh-client-ui-read-aloud")
   (list "@deepseek-ai/dsh-client-ui-reference" "0.3.0-rc.4"
         "1xlsji6158i05lciv7292ynqdlw93qg6k6aril2siqb5b88gmn5x"
         "node_modules/@deepseek-ai/dsh-client-ui-reference")
   (list "@deepseek-ai/dsh-client-ui-renderer" "0.3.0-rc.4"
         "09qdfkphly9ggafy00rw4idf883i4h8glng6fj83lad27q6ysvvs"
         "node_modules/@deepseek-ai/dsh-client-ui-renderer")
   (list "@deepseek-ai/dsh-client-ui-responsive" "0.3.0-rc.4"
         "047bb6vb9x144c6z7il7zrr8prviahp0yv6c6f27qjlm6m81zk88"
         "node_modules/@deepseek-ai/dsh-client-ui-responsive")
   (list "@deepseek-ai/dsh-client-ui-schedule" "0.3.0-rc.4"
         "1d71hvwkfdafxjyxj416hkn4zxgxmk4mn40cf9hzwqnhvw6l6zjk"
         "node_modules/@deepseek-ai/dsh-client-ui-schedule")
   (list "@deepseek-ai/dsh-client-ui-secret-mask" "0.3.0-rc.4"
         "03vxlia9kjg7gnxqlj8z1w0wm7kbg67wc557k488p6n87ilmj3b0"
         "node_modules/@deepseek-ai/dsh-client-ui-secret-mask")
   (list "@deepseek-ai/dsh-client-ui-session" "0.3.0-rc.4"
         "1rgh6x43dn77h3hqq00gqj70dqdq6mw37qmzbckg3j1bqc7vr7kh"
         "node_modules/@deepseek-ai/dsh-client-ui-session")
   (list "@deepseek-ai/dsh-client-ui-session-panel" "0.3.0-rc.4"
         "1q5jh4fd6bmcd8lk007dbcaicbz6racjyki08y058p8pys773ckz"
         "node_modules/@deepseek-ai/dsh-client-ui-session-panel")
   (list "@deepseek-ai/dsh-client-ui-session-status" "0.3.0-rc.4"
         "0iiqxfsbdyk2f2xwambp6qqk8gi31cabvpjlwzmvq738y8xjy7xx"
         "node_modules/@deepseek-ai/dsh-client-ui-session-status")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-session-status/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-settings" "0.3.0-rc.4"
         "1n6z3ygbsy9qg5034vg2a99db9n5b6wvhiz8nsvavqpbnpafbyjq"
         "node_modules/@deepseek-ai/dsh-client-ui-settings")
   (list "@deepseek-ai/dsh-client-ui-settings-account" "0.3.0-rc.4"
         "17hxm74khrn8fdlzmwy8gakcfyi63vv5479sjlcfmwpncdpzf7mg"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-account")
   (list "@deepseek-ai/dsh-client-ui-settings-agent-loop" "0.3.0-rc.4"
         "1qw64vggf0gymmi80jpxzvi4b66g7s25ykj7272h1cdxq1pfy3xw"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-agent-loop")
   (list "@deepseek-ai/dsh-client-ui-settings-general" "0.3.0-rc.4"
         "07f25pkpy8icxdi8jacgl4chdvcjdd4gvi8rl05v8pdh20zm7056"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-general")
   (list "@deepseek-ai/dsh-client-ui-settings-models" "0.3.0-rc.4"
         "15ql807vwsbndgh3ykyljjih9ar1b3i90jfnaknm288hcg664f84"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-models")
   (list "@deepseek-ai/dsh-client-ui-settings-session-log" "0.3.0-rc.4"
         "1svyiy3vxaj41bi1g74xp0y3xfyfglh7bqwm7g86vyl63kpqdcq9"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-session-log")
   (list "@deepseek-ai/dsh-client-ui-settings-shell" "0.3.0-rc.4"
         "04j3a352hwrisrkrdfcd2nn6d6k1lqgg3lhb4d9hkynz1kc1v4ka"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-shell")
   (list "@deepseek-ai/dsh-client-ui-settings-subagent" "0.3.0-rc.4"
         "138xblk6cbxih7z5dzbwg3lipajl2aclz7aa3p52skra1x3vnhk4"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-subagent")
   (list "@deepseek-ai/dsh-client-ui-settings-web-search" "0.3.0-rc.4"
         "1273hxhj0c2w116r2sb01k1kjrah67byg5mvcwwdxwgzkskg1a8k"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-web-search")
   (list "@deepseek-ai/dsh-client-ui-shortcuts" "0.3.0-rc.4"
         "1pn6i320zd38jasagfrpz5yshgj14rgaqbsbsa23hz9lj642y6i7"
         "node_modules/@deepseek-ai/dsh-client-ui-shortcuts")
   (list "@deepseek-ai/dsh-client-ui-sidebar" "0.3.0-rc.4"
         "1vhs7axs02nfib74g9yv2pg43j7jmvdbyhdfzdxg6npf1j6rfcbi"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar")
   (list "@deepseek-ai/dsh-client-ui-sidebar-browser" "0.3.0-rc.4"
         "1fp47s3fpwxv2sx59n4h4na6clck53bvagfyqm0zxnly54541ghh"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-browser")
   (list "@deepseek-ai/dsh-client-ui-sidebar-documentpreview" "0.3.0-rc.4"
         "0a4llnwpx8zmgzrkmf55w4j7s9ibfhihy9wv8kal0v9k07wv4d78"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-documentpreview")
   (list "@deepseek-ai/dsh-client-ui-sidebar-files" "0.3.0-rc.4"
         "02dvdqwq54lmxfw3zydlc1zhm911jzl1dnrpp9a3km698h7hhw42"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-files")
   (list "@deepseek-ai/dsh-client-ui-sidebar-right" "0.3.0-rc.4"
         "1fyyjsla02mrskk7bbj63j9pb4y62ynibv7889nh2a5q6ys8ha02"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-right")
   (list "@deepseek-ai/dsh-client-ui-sidebar-terminal" "0.3.0-rc.4"
         "1cgjgdrr6nfsfcn022q0wdwjr4zh8g9rnshlkhhspkhxqwcqdccq"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-terminal")
   (list "@deepseek-ai/dsh-client-ui-skill" "0.3.0-rc.4"
         "1jdm355grv4jfz6cjx5il2dcz439g703di3yfpydl2n9hanvqq5z"
         "node_modules/@deepseek-ai/dsh-client-ui-skill")
   (list "@deepseek-ai/dsh-client-ui-slot-inspector" "0.3.0-rc.4"
         "0imcyxfkscc9yr91kgjv8lm5702b4v5a1qml3hp6ivlkin1mvlmg"
         "node_modules/@deepseek-ai/dsh-client-ui-slot-inspector")
   (list "@deepseek-ai/dsh-client-ui-slots" "0.3.0-rc.4"
         "12lhy59mv4ibmawzdhdaf8qmqcss5hixphli355p91g1gkcxqzh0"
         "node_modules/@deepseek-ai/dsh-client-ui-slots")
   (list "@deepseek-ai/dsh-client-ui-subagent" "0.3.0-rc.4"
         "1gyyw8npiq9sk552qp76cyq2zgkp40p3mzwmgdb97mh000wrb6a4"
         "node_modules/@deepseek-ai/dsh-client-ui-subagent")
   (list "@deepseek-ai/dsh-client-ui-theme" "0.3.0-rc.4"
         "1hnd9zk1laszj1fylq1j1gqhdq1hxxhndglv3dp9ip3z38p286z9"
         "node_modules/@deepseek-ai/dsh-client-ui-theme")
   (list "@deepseek-ai/dsh-client-ui-tool" "0.3.0-rc.4"
         "1hj72kfi16i3yldxz2krqn60kgrb7lwdingx7042lcxw8i1q4ls5"
         "node_modules/@deepseek-ai/dsh-client-ui-tool")
   (list "@deepseek-ai/dsh-client-ui-trajectory" "0.3.0-rc.4"
         "14kjiqinyl7z6px6f0009rysbia8jhz5qd3fh1b6l80k2dzrmz0b"
         "node_modules/@deepseek-ai/dsh-client-ui-trajectory")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-trajectory/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-user-questions" "0.3.0-rc.4"
         "0hcp2n3qh98p0frfjs5acrg24s1958j6b4pi3hkak43a7yg1jpfy"
         "node_modules/@deepseek-ai/dsh-client-ui-user-questions")
   (list "@deepseek-ai/dsh-client-ui-workflow-run" "0.3.0-rc.4"
         "1ana0dlyrrfg83lh6qp2ga3ppg89d7n5sw274m1gjhhkxjjr8cg2"
         "node_modules/@deepseek-ai/dsh-client-ui-workflow-run")
   (list "@deepseek-ai/dsh-client-ui-workspace" "0.3.0-rc.4"
         "0l8q9dpxscdvjd6fz2sf20k6xyvlygjm0rf94day88jmaxi1dlbj"
         "node_modules/@deepseek-ai/dsh-client-ui-workspace")
   (list "@deepseek-ai/dsh-cmdline" "0.3.0-rc.4"
         "0mv5pl3wplrj8czd08nq6ch0msswsh2l0yargxikkfas5ib1z4mz"
         "node_modules/@deepseek-ai/dsh-cmdline")
   (list "@deepseek-ai/dsh-command-compact" "0.3.0-rc.4"
         "1ikngkmkq45mi542a8236r2llpbir9m1dmnigld8qww8pidr5n7g"
         "node_modules/@deepseek-ai/dsh-command-compact")
   (list "@deepseek-ai/dsh-command-feedback" "0.3.0-rc.4"
         "1w0y1x957v60qnp33k1vkbq8hlf0ikj68mab2ylanplsc71xkam6"
         "node_modules/@deepseek-ai/dsh-command-feedback")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-command-feedback/node_modules/zod")
   (list "@deepseek-ai/dsh-command-goal" "0.3.0-rc.4"
         "1b6rvcs4sn113ks14ly0nyhymj3c9mji7c8cmwdhixxhdihzx7vm"
         "node_modules/@deepseek-ai/dsh-command-goal")
   (list "@deepseek-ai/dsh-commands" "0.3.0-rc.4"
         "0cgmsgrgk5v2icxjafmf90bz9wpggcr2i44ar2fzpfk8qnnz8pxh"
         "node_modules/@deepseek-ai/dsh-commands")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-commands/node_modules/zod")
   (list "@deepseek-ai/dsh-compaction" "0.3.0-rc.4"
         "0rfh7c9jwi0zr6p4vccsxssvhz8s0mychsnfm9j026lq6h9rp3vd"
         "node_modules/@deepseek-ai/dsh-compaction")
   (list "@deepseek-ai/dsh-compaction-basic" "0.3.0-rc.4"
         "0f3mlvjl16m6n6qjv4yfddh5qiwy9i9j8821kvb78jf1h8wkib9w"
         "node_modules/@deepseek-ai/dsh-compaction-basic")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-compaction-basic/node_modules/zod")
   (list "@deepseek-ai/dsh-compaction-image-offload" "0.3.0-rc.4"
         "0ldza73f3a919rjhmqnq5dlfvdjnalicgw4m6azl4w26yxcs0a0g"
         "node_modules/@deepseek-ai/dsh-compaction-image-offload")
   (list "@deepseek-ai/dsh-compaction-tool-result-pruner" "0.3.0-rc.4"
         "0khrnvknhna1pr26ph1a42zshfxcbb112zr71cqxif1jwqdnw6iz"
         "node_modules/@deepseek-ai/dsh-compaction-tool-result-pruner")
   (list "@deepseek-ai/dsh-computer-use" "0.3.0-rc.4"
         "1amc0rmly42c3mqn2mgsg6aawpz12fi81i1522wzh2cvxi40fz2c"
         "node_modules/@deepseek-ai/dsh-computer-use")
   (list "@deepseek-ai/dsh-config-editor" "0.3.0-rc.4"
         "14v46cir7pg72a5wsngb3r2lq4sglmz5pazn0syfq7lpqzvg3c4y"
         "node_modules/@deepseek-ai/dsh-config-editor")
   (list "@deepseek-ai/dsh-cordis-client-runner" "0.3.0-rc.4"
         "0af4p60x4r8vs7k54brcidymx92k6ng9mfa7609zlkc19l7g8qw2"
         "node_modules/@deepseek-ai/dsh-cordis-client-runner")
   (list "@deepseek-ai/dsh-cordis-host-runner" "0.3.0-rc.4"
         "0p4plrh1b1c8z4dmhfx9dv99ivk0aigpzzavvgncaz074q4fxvpn"
         "node_modules/@deepseek-ai/dsh-cordis-host-runner")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cordis-host-runner/node_modules/zod")
   (list "@deepseek-ai/dsh-creation-recommendations" "0.3.0-rc.4"
         "1sq1gfnh32y7lqhpdwqv48yavs55fx79ph55yz71r5fc5ypbkz3i"
         "node_modules/@deepseek-ai/dsh-creation-recommendations")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-creation-recommendations/node_modules/zod")
   (list "@deepseek-ai/dsh-credentials" "0.3.0-rc.4"
         "1pksas00mbgy0qz27kh3ragfdkhlvl5m9lrcjh0sypc6y3f880wa"
         "node_modules/@deepseek-ai/dsh-credentials")
   (list "@deepseek-ai/dsh-credentials-local" "0.3.0-rc.4"
         "09g8281qdq25z4h8wbj48dkniqh2yjnyj2m78x7ncmpayghc3pic"
         "node_modules/@deepseek-ai/dsh-credentials-local")
   (list "@deepseek-ai/dsh-cua" "0.3.0-rc.4"
         "1fk5n6101l5xaz23zv470gqzlwq5gk7yvfwsyjv6vlidnw1q811q"
         "node_modules/@deepseek-ai/dsh-cua")
   (list "@deepseek-ai/dsh-cua-animations" "0.3.0-rc.4"
         "15sa2w292fvdcjs2c6zj2qb283x9ndpdp35in3j79lnm7wi8gp7c"
         "node_modules/@deepseek-ai/dsh-cua-animations")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cua-animations/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cua-macos/node_modules/zod")
   (list "@deepseek-ai/dsh-cua-mcp" "0.3.0-rc.4"
         "0p6h5nb327vy3qz29mn5fpvpal7v0sm5nqpim3dx69wjv3i2l7pc"
         "node_modules/@deepseek-ai/dsh-cua-mcp")
   (list "@deepseek-ai/dsh-cua-windows" "0.3.0-rc.4"
         "1hd5r8ndzll784dfc1dnsfsw7fz8dprjvizw5p9194jcwhjngxd0"
         "node_modules/@deepseek-ai/dsh-cua-windows")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cua-windows/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cua/node_modules/zod")
   (list "@deepseek-ai/dsh-deepseek-account" "0.3.0-rc.4"
         "12qp204vscnbam6bx4wpc856w5zrh75ksgk3llxzxnr6sii177sk"
         "node_modules/@deepseek-ai/dsh-deepseek-account")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-deepseek-account/node_modules/zod")
   (list "@deepseek-ai/dsh-deepseek-auth" "0.3.0-rc.4"
         "19k91sf99rpn0izd4hklzf88pw9hf1rwcavabnfid0424m8jkxac"
         "node_modules/@deepseek-ai/dsh-deepseek-auth")
   (list "@deepseek-ai/dsh-deepseek-chat-import" "0.3.0-rc.4"
         "0mvizradvs1c4rbq35smh6g2r8bbj3ldi3lyxh59ig5gx0a35jfc"
         "node_modules/@deepseek-ai/dsh-deepseek-chat-import")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-deepseek-chat-import/node_modules/zod")
   (list "@deepseek-ai/dsh-deepseek-llm-api-extensions" "0.3.0-rc.4"
         "0ghbg10vbgkzx45k1hsv5np6ij6w8n5c3anifwzwmzbgrr4c000j"
         "node_modules/@deepseek-ai/dsh-deepseek-llm-api-extensions")
   (list "@deepseek-ai/dsh-deliverable-file-references" "0.3.0-rc.4"
         "0kd3jrl8s8f9vmy5hzi2fca07jln0j4al9wkikpd6a9yg3amhspj"
         "node_modules/@deepseek-ai/dsh-deliverable-file-references")
   (list "@deepseek-ai/dsh-deque" "0.3.0-rc.4"
         "06rz1dfzkspbsxlmc7dpncfjigpagliz7ql85xlds5a99fj3651c"
         "node_modules/@deepseek-ai/dsh-deque")
   (list "@deepseek-ai/dsh-device-hub" "0.3.0-rc.4"
         "043bgljrqfw1phbfjbni712c11f55n48zcdm0q6a4whkz6wd72kv"
         "node_modules/@deepseek-ai/dsh-device-hub")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-device-hub/node_modules/zod")
   (list "@deepseek-ai/dsh-error" "0.3.0-rc.4"
         "1gh18njnam6vfnfrlxvglcz18x2s4alvjl6z4nnzp6k4vaim7g7q"
         "node_modules/@deepseek-ai/dsh-error")
   (list "@deepseek-ai/dsh-exec-host" "0.3.0-rc.4"
         "14agf4qfcy3amxh7s52drp4xrb60qb4gaqz5nfsr9x9fwzqrdsqb"
         "node_modules/@deepseek-ai/dsh-exec-host")
   (list "@deepseek-ai/dsh-exec-host-ssh" "0.3.0-rc.4"
         "1d58y0jaicj82dayh8kdd1f4p7mrpzg3hpmd0q9vba71fw5z9w1f"
         "node_modules/@deepseek-ai/dsh-exec-host-ssh")
   (list "@deepseek-ai/dsh-exec-host-ssh-config" "0.3.0-rc.4"
         "1a33f9vxjfvgzixgzvvyfl34x8ksg604s6lrmf8i37y694rphlki"
         "node_modules/@deepseek-ai/dsh-exec-host-ssh-config")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-exec-host-ssh-config/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-exec-host-ssh/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-exec-host/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-api-speech-to-text" "0.3.0-rc.4"
         "1xl0nid1vyb270fxnr72p9jp5mfvdvsz3nc5g0aamgirzksim1v5"
         "node_modules/@deepseek-ai/dsh-experimental-api-speech-to-text")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-api-speech-to-text/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-auto-review" "0.3.0-rc.4"
         "083v2p5pphrabp27y9i9iwfcvg2zaa1qj3x01yr9vcfl803fkz9q"
         "node_modules/@deepseek-ai/dsh-experimental-auto-review")
   (list "@deepseek-ai/dsh-experimental-badge-skill-bundle" "0.3.0-rc.4"
         "0wa1cl8qnj024kmxrlp5s7v1gxkmchj2xfllpdla188ckak3x0ma"
         "node_modules/@deepseek-ai/dsh-experimental-badge-skill-bundle")
   (list "@deepseek-ai/dsh-experimental-client-ui-cot-translation" "0.3.0-rc.4"
         "08f5y1v508xkx58damdwslij7960pqsl819lzbxpp9ydi9c017sg"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-cot-translation")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-cot-translation/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-client-ui-forge" "0.3.0-rc.4"
         "0wr1j6sb4hx35jmhbra2alz7qvdhqlbbx0gqh1bnskxhp51nl89g"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-forge")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-forge/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-client-ui-stats" "0.3.0-rc.4"
         "07ncy23nva65pc78fnsf8m0lpqkl73h2brhfmq2qfl0cz1zhyzrd"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-stats")
   (list "@deepseek-ai/dsh-experimental-client-ui-voice-input" "0.3.0-rc.4"
         "0invcmfjvjkdih5grvfwjpzv82b3zg5k6w3afz1c3dhfjghxbddh"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-voice-input")
   (list "@deepseek-ai/dsh-experimental-cot-translation-bundle" "0.3.0-rc.4"
         "0h07g6bm1baid1gcigrmhwi1pmi5dnxc59vwj2hvbz5k34srn9ln"
         "node_modules/@deepseek-ai/dsh-experimental-cot-translation-bundle")
   (list "@deepseek-ai/dsh-experimental-forge" "0.3.0-rc.4"
         "09xz29z3xpx8n02chawh7ygm8ww08igr2r0xsqq7kx2kypawzslq"
         "node_modules/@deepseek-ai/dsh-experimental-forge")
   (list "@deepseek-ai/dsh-experimental-forge-bundle" "0.3.0-rc.4"
         "1l8vnqagx73c843z9yk10511hmg2yf6csmbwxzf4gc9n53wbrs25"
         "node_modules/@deepseek-ai/dsh-experimental-forge-bundle")
   (list "@deepseek-ai/dsh-experimental-forge-github" "0.3.0-rc.4"
         "18q4q3a7m55v2pwz9dj39462vfwp6vkjbn5c67f9y659bvs52xp1"
         "node_modules/@deepseek-ai/dsh-experimental-forge-github")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-forge-github/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-forge-session" "0.3.0-rc.4"
         "1jviqqan4fysm9i15jqdclxzz36qar7p26a468331i7q1y4hdkvd"
         "node_modules/@deepseek-ai/dsh-experimental-forge-session")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-forge-session/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-inspector" "0.3.0-rc.4"
         "0bbjji9fn97v5dbiyl2mk29w27qhfg9sskv8a60zpvpzx9cy5zfa"
         "node_modules/@deepseek-ai/dsh-experimental-inspector")
   (list "@deepseek-ai/dsh-experimental-inspector-profile" "0.3.0-rc.4"
         "12ns9krp2hwfj8g4qh1l1zwnwsy2wbbzdcawjmxs1jdvw0vbgl0f"
         "node_modules/@deepseek-ai/dsh-experimental-inspector-profile")
   (list "@deepseek-ai/dsh-experimental-liveshare" "0.3.0-rc.4"
         "10p6nmxzra8aj61vzjk03fklv3mnab1xqfb3xc2ikah5dpr0bnmv"
         "node_modules/@deepseek-ai/dsh-experimental-liveshare")
   (list "@deepseek-ai/dsh-experimental-liveshare-protocol" "0.3.0-rc.4"
         "1gcm85iwmrxw9p0aa9g7yjl4gx5xs8cmryy5y4gnsisf625fpmqr"
         "node_modules/@deepseek-ai/dsh-experimental-liveshare-protocol")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-liveshare/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-plugin-market-bundle" "0.3.0-rc.4"
         "15cn21chjryszmkcrx00fbfjdfrnc3w45l7l1pv3kawv0ir00a3b"
         "node_modules/@deepseek-ai/dsh-experimental-plugin-market-bundle")
   (list "@deepseek-ai/dsh-experimental-ralph-bundle" "0.3.0-rc.4"
         "05b370amjarnnwbd30cl6vklcj7h4hy6fpdi4h261ac356qir78l"
         "node_modules/@deepseek-ai/dsh-experimental-ralph-bundle")
   (list "@deepseek-ai/dsh-experimental-session-inspector" "0.3.0-rc.4"
         "07anv80zlrakkx3xjbsb1xzpvpvv1a131hbnyx8fwypi8c0zxgh3"
         "node_modules/@deepseek-ai/dsh-experimental-session-inspector")
   (list "@deepseek-ai/dsh-experimental-session-search" "0.3.0-rc.4"
         "0jfpiamdszylzs1qy1ifv15dmcjildk9dnhisgas5v1akvbzq419"
         "node_modules/@deepseek-ai/dsh-experimental-session-search")
   (list "@deepseek-ai/dsh-experimental-session-titles-bundle" "0.3.0-rc.4"
         "19fd8dnjid2r8clc428d5lilbm4f0q7n5dqd5hnla8jz8q88pb3l"
         "node_modules/@deepseek-ai/dsh-experimental-session-titles-bundle")
   (list "@deepseek-ai/dsh-experimental-speech-to-text" "0.3.0-rc.4"
         "1bxc7ylayj5kcqzhc1n8888iaxl6sizsqai707wdhd4wqjkpaav3"
         "node_modules/@deepseek-ai/dsh-experimental-speech-to-text")
   (list "@deepseek-ai/dsh-experimental-speech-to-text-sensevoice" "0.3.0-rc.4"
         "0mad52hhi98ryl0c96bh2a75zagxqys0izd46z61647fwpa7mhhk"
         "node_modules/@deepseek-ai/dsh-experimental-speech-to-text-sensevoice")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-speech-to-text-sensevoice/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-terminal-bundle" "0.3.0-rc.4"
         "0rvg61f1vmi7aj2cdrjvbn86awxfcf6x5zsb4rs2gakl2zjwwwrm"
         "node_modules/@deepseek-ai/dsh-experimental-terminal-bundle")
   (list "@deepseek-ai/dsh-experimental-tool-worktree" "0.3.0-rc.4"
         "158im1fr244wqk2agncish4xj8rfw7ikiw1yv4i0wcjrjfp3ivb2"
         "node_modules/@deepseek-ai/dsh-experimental-tool-worktree")
   (list "@deepseek-ai/dsh-experimental-translator" "0.3.0-rc.4"
         "0fdfd9ap5jal7yn1cwciqv7ndvm3lmyp2klk1h0wa7c08hyn1y1z"
         "node_modules/@deepseek-ai/dsh-experimental-translator")
   (list "@deepseek-ai/dsh-experimental-voice-input-bundle" "0.3.0-rc.4"
         "1bd88i0psrcir9kqrkpn3757mzai5sla46jjd2lm7xsry8j0ha7i"
         "node_modules/@deepseek-ai/dsh-experimental-voice-input-bundle")
   (list "@deepseek-ai/dsh-experimental-worktree" "0.3.0-rc.4"
         "1hf8k759xaq1ydl8pyfiwzm9vrjxqd7s820927cfcabxpwdx9j3f"
         "node_modules/@deepseek-ai/dsh-experimental-worktree")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-worktree/node_modules/zod")
   (list "@deepseek-ai/dsh-file-reference" "0.3.0-rc.4"
         "1gk0ssdlm7m7xcmcbf74pccz5zv4xwx620zcqj8sbjzj0356bqcr"
         "node_modules/@deepseek-ai/dsh-file-reference")
   (list "@deepseek-ai/dsh-file-reference-local" "0.3.0-rc.4"
         "14f59r1fyn4aay0hv9435ikirmqmsvfhbj7hwy5g4xcly0b390lj"
         "node_modules/@deepseek-ai/dsh-file-reference-local")
   (list "@deepseek-ai/dsh-forge-gitlab" "0.3.0-rc.4"
         "1rsviffccsmhp1wzc66sfp151naa7c06wg997mlvd3si269ns6np"
         "node_modules/@deepseek-ai/dsh-forge-gitlab")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-forge-gitlab/node_modules/zod")
   (list "@deepseek-ai/dsh-frame-forwarding" "0.3.0-rc.4"
         "09kg7y60jnai5y8d64i1bks9xdxy9fc1pb01cvq22lmcf5krk293"
         "node_modules/@deepseek-ai/dsh-frame-forwarding")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-frame-forwarding/node_modules/zod")
   (list "@deepseek-ai/dsh-fs" "0.3.0-rc.4"
         "10sh1fmb7mwqashv2xrbkwhywakn61300jczi745r4b7an2iq010"
         "node_modules/@deepseek-ai/dsh-fs")
   (list "@deepseek-ai/dsh-fs-exec-host" "0.3.0-rc.4"
         "1v50ci0ml0j74cq74ndv8dpvbhkvbga7d7lwkvhws1z4adv4x36r"
         "node_modules/@deepseek-ai/dsh-fs-exec-host")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-fs-exec-host/node_modules/zod")
   (list "@deepseek-ai/dsh-fs-local" "0.3.0-rc.4"
         "1h4f6096q1gds52kww8ivg08v9q74c5wkxk79bgsbk8hfmn9kvsp"
         "node_modules/@deepseek-ai/dsh-fs-local")
   (list "@deepseek-ai/dsh-fs-observation-policy" "0.3.0-rc.4"
         "1vaipnpsyl10ylgnkiqr67ddxvcwpm3wcf2hrfc79i4qm01saa1s"
         "node_modules/@deepseek-ai/dsh-fs-observation-policy")
   (list "@deepseek-ai/dsh-fs-patch" "0.3.0-rc.4"
         "09d2qw13firqwgicvcdn9wpqz9893prg69j7x9mjnyd98s0yqqy9"
         "node_modules/@deepseek-ai/dsh-fs-patch")
   (list "@deepseek-ai/dsh-fs-sandbox" "0.3.0-rc.4"
         "0lp9ilb6yxwv03xqd4fif16l2avgvn70k93ficccy77ywmpcmf3k"
         "node_modules/@deepseek-ai/dsh-fs-sandbox")
   (list "@deepseek-ai/dsh-goal" "0.3.0-rc.4"
         "0925sl994nq62m9wdd7hsxcavqp8zb548sgs683k4q3m3rpchagl"
         "node_modules/@deepseek-ai/dsh-goal")
   (list "@deepseek-ai/dsh-goal-round-driver" "0.3.0-rc.4"
         "1v3ywaa5mlwgqdidwkj3c4p1fsvw9xis24g3dzq3d9ynacy8i08m"
         "node_modules/@deepseek-ai/dsh-goal-round-driver")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-goal/node_modules/zod")
   (list "@deepseek-ai/dsh-harness-dev-context" "0.3.0-rc.4"
         "0zj9faads5kja9x9zz4lnyg862zmwd2c81265px66pmvddk9fvi6"
         "node_modules/@deepseek-ai/dsh-harness-dev-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-harness-dev-context/node_modules/zod")
   (list "@deepseek-ai/dsh-headless" "0.3.0-rc.4"
         "11b7szdx6aa4qavdqnkymi69jzags7g65xfl6bfmfbs0mmq9b320"
         "node_modules/@deepseek-ai/dsh-headless")
   (list "@deepseek-ai/dsh-hmr" "0.3.0-rc.4"
         "04n3w6wdma3insky8yspnpa5clvsb4qx5z3qm9p0k9wij2bc5k28"
         "node_modules/@deepseek-ai/dsh-hmr")
   (list "@deepseek-ai/dsh-home-paths" "0.3.0-rc.4"
         "0f2cpmhf7f5q5w4zhnl9ci6jmriyqciic5mdrvwd82jvnlis2jy9"
         "node_modules/@deepseek-ai/dsh-home-paths")
   (list "@deepseek-ai/dsh-host-authentication-token" "0.3.0-rc.4"
         "1fy6r0287m8l1z9cc41fax966h69jaljapwdw107mycilk0qrn1d"
         "node_modules/@deepseek-ai/dsh-host-authentication-token")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-host-authentication-token/node_modules/zod")
   (list "@deepseek-ai/dsh-host-directory-picker" "0.3.0-rc.4"
         "1w030b71hc8ly5c7n62m9cmb4iybirk4lpllgrpamlhkpskdiw5b"
         "node_modules/@deepseek-ai/dsh-host-directory-picker")
   (list "@deepseek-ai/dsh-host-directory-picker-auto" "0.3.0-rc.4"
         "1f20f8j9bvb87h6f95vxq4fksac96sl0sb2i3l71d71hyfb8yx70"
         "node_modules/@deepseek-ai/dsh-host-directory-picker-auto")
   (list "@deepseek-ai/dsh-host-directory-picker-browse" "0.3.0-rc.4"
         "1palscv27jk8cy1mrlchmcv7fazv0qj8ykcv1qwpig3wpsirdcwb"
         "node_modules/@deepseek-ai/dsh-host-directory-picker-browse")
   (list "@deepseek-ai/dsh-host-directory-picker-native" "0.3.0-rc.4"
         "0rwxppwa9cylqw9s6vcyy412apr467whpwy88zfg30sqqgap9m73"
         "node_modules/@deepseek-ai/dsh-host-directory-picker-native")
   (list "@deepseek-ai/dsh-host-environment" "0.3.0-rc.4"
         "0jp25nhkyi2cjlwf5scr9z4qxhyhlnds76b895q7d9g9699qy6za"
         "node_modules/@deepseek-ai/dsh-host-environment")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-host-environment/node_modules/zod")
   (list "@deepseek-ai/dsh-host-frontend-static" "0.3.0-rc.4"
         "0cq4hqj5nh5pv9yrljjhb59b0nk25ahq9vrirrir23vw1sr4h8r9"
         "node_modules/@deepseek-ai/dsh-host-frontend-static")
   (list "@deepseek-ai/dsh-host-open-in-app" "0.3.0-rc.4"
         "0pan312nck8h7ivi2yk2f6kpxrvp14vrsvxl64zki11wvxc62mip"
         "node_modules/@deepseek-ai/dsh-host-open-in-app")
   (list "@deepseek-ai/dsh-host-plugin-inventory" "0.3.0-rc.4"
         "1ckvj7fawqc864al02wb4z965mz9rsffsfd0yrpi2vdi6vsmcs4c"
         "node_modules/@deepseek-ai/dsh-host-plugin-inventory")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-host-plugin-inventory/node_modules/zod")
   (list "@deepseek-ai/dsh-host-product-telemetry-otel" "0.3.0-rc.4"
         "16vld58w4h1knfwnyqqnja4lky87v9fg9jff7p37lzz11l8q3gg5"
         "node_modules/@deepseek-ai/dsh-host-product-telemetry-otel")
   (list "@deepseek-ai/dsh-host-webserver" "0.3.0-rc.4"
         "12j04hsgdp14j2v28ls1yhj8ak0z0gidpyw6s2w6hivnwyn37xjh"
         "node_modules/@deepseek-ai/dsh-host-webserver")
   (list "@deepseek-ai/dsh-http-proxy" "0.3.0-rc.4"
         "1i8inxqnlggr4grb5knj3psyxc3c3j1yrd1bxq50dn2lwy9pis2l"
         "node_modules/@deepseek-ai/dsh-http-proxy")
   (list "@deepseek-ai/dsh-jobs" "0.3.0-rc.4"
         "1q1w081a189niq0pnxzf1y78li444ln01s3rjq7x1x5mvf32r2zy"
         "node_modules/@deepseek-ai/dsh-jobs")
   (list "@deepseek-ai/dsh-jobs-local" "0.3.0-rc.4"
         "0cpgfvs7z57iiinxfsjmpip4m8l4a37rw0yvhb979qmxq2s4zmnp"
         "node_modules/@deepseek-ai/dsh-jobs-local")
   (list "@deepseek-ai/dsh-latest-reminder" "0.3.0-rc.4"
         "1g8niaaa9kl0g50zrfrvpk5wr9n4is5cj5v2scl181lhxi9yxq4d"
         "node_modules/@deepseek-ai/dsh-latest-reminder")
   (list "@deepseek-ai/dsh-launch-environment" "0.3.0-rc.4"
         "1rhvvjdw0zgnrdkg8z3mim5vapq9xlbff8jzi5hjysaxh8f3fsx2"
         "node_modules/@deepseek-ai/dsh-launch-environment")
   (list "@deepseek-ai/dsh-lazy-require" "0.3.0-rc.4"
         "1n8jk82pwsyhraj6754lg5n7mdixb47gmgw0rhr75255m8nw1xdz"
         "node_modules/@deepseek-ai/dsh-lazy-require")
   (list "@deepseek-ai/dsh-llm" "0.3.0-rc.4"
         "0srhv5f7kc1jz4wwb0d7dx3vsmfx34d86zxfsmgd3fa4jlxga49m"
         "node_modules/@deepseek-ai/dsh-llm")
   (list "@deepseek-ai/dsh-llm-deepseek" "0.3.0-rc.4"
         "1qg6jmgac5l0zc00ds36vdxfxcgpgp4835dlkfikd28w95l2vd1m"
         "node_modules/@deepseek-ai/dsh-llm-deepseek")
   (list "@deepseek-ai/dsh-llm-deepseek-account" "0.3.0-rc.4"
         "1qr2kkg8x5iinzxywvfijgiwc13y2i1nrkq6qffw4bd5jsdykcbj"
         "node_modules/@deepseek-ai/dsh-llm-deepseek-account")
   (list "@deepseek-ai/dsh-llm-deepseek-api-key" "0.3.0-rc.4"
         "0ayry3a6lk8ixvp0j9q39jx7narhafgm2xdc73v9n8nnai305mji"
         "node_modules/@deepseek-ai/dsh-llm-deepseek-api-key")
   (list "@deepseek-ai/dsh-llm-pi-ai" "0.3.0-rc.4"
         "1bw70jjd1yvw5jin50mp0vw9rcb0m2acbz77jgkasipj7pmpiwxv"
         "node_modules/@deepseek-ai/dsh-llm-pi-ai")
   (list "@deepseek-ai/dsh-llm-retry" "0.3.0-rc.4"
         "006dyxchy9cvdgzsyf1p6ib49jn4nffr68sn4sib3fhnhmd6z6fi"
         "node_modules/@deepseek-ai/dsh-llm-retry")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-llm-retry/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-llm/node_modules/zod")
   (list "@deepseek-ai/dsh-mcp-account" "0.3.0-rc.4"
         "0r11vzqyhp8pq5ag1fk41vp5f020yjj2ily5fr91wnc6rhp26gqm"
         "node_modules/@deepseek-ai/dsh-mcp-account")
   (list "@deepseek-ai/dsh-mcp-client" "0.3.0-rc.4"
         "1rdwyq8pbrqvy9z8kq9azbz2n35hlivcfpxbr1yxmsdir0ij28mn"
         "node_modules/@deepseek-ai/dsh-mcp-client")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-mcp-client/node_modules/zod")
   (list "@deepseek-ai/dsh-mcp-manager" "0.3.0-rc.4"
         "0i1fp185rbvssjnr9cpkmkacp3vjr428jkxa00gz9gn0iqvqjczs"
         "node_modules/@deepseek-ai/dsh-mcp-manager")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-mcp-manager/node_modules/zod")
   (list "@deepseek-ai/dsh-mcp-resources" "0.3.0-rc.4"
         "06fxw8fwfn4y43y4630mxcr5jaxr188dz6g74qnhgpp6r951lrb9"
         "node_modules/@deepseek-ai/dsh-mcp-resources")
   (list "@deepseek-ai/dsh-message-feedback" "0.3.0-rc.4"
         "0y86d6zy3bhwn49x74jfpgfi3bgrd8yqqqb4yaqvf2hkbv8l5nng"
         "node_modules/@deepseek-ai/dsh-message-feedback")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-message-feedback/node_modules/zod")
   (list "@deepseek-ai/dsh-message-quotes" "0.3.0-rc.4"
         "1v995z86n1qp6kjqvv3ccwb8wqh362588vg2zxxk26jir8f88nbz"
         "node_modules/@deepseek-ai/dsh-message-quotes")
   (list "@deepseek-ai/dsh-native-command" "0.3.0-rc.4"
         "1rk64lqyndphm3x8wvy6cwwh7s6d19fz4hfi5n81287vgdq39pnm"
         "node_modules/@deepseek-ai/dsh-native-command")
   (list "@deepseek-ai/dsh-office-frame-forwarding-bundle" "0.3.0-rc.4"
         "08jwj6yccw9wrc8mi3bj1g3ijkf0c1x8jw8c46nh4n0jpany96sb"
         "node_modules/@deepseek-ai/dsh-office-frame-forwarding-bundle")
   (list "@deepseek-ai/dsh-office-kit" "0.3.0-rc.4"
         "101irhrwivlhsqz7978v4lwyl4nf5k8zqzlg4ks7w9gqgfwbkrb5"
         "node_modules/@deepseek-ai/dsh-office-kit")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-office-kit/node_modules/zod")
   (list "@deepseek-ai/dsh-official-bundles" "0.3.0-rc.4"
         "073dhf672p9355pi9ccqrx8f9wrsclnvnnj6wscprg2l701di0nl"
         "node_modules/@deepseek-ai/dsh-official-bundles")
   (list "@deepseek-ai/dsh-otel" "0.3.0-rc.4"
         "08qfhks247b2716l2gr6lc1gamr6gaw6v6rphfikx03rhk90rkf9"
         "node_modules/@deepseek-ai/dsh-otel")
   (list "@deepseek-ai/dsh-output-retention" "0.3.0-rc.4"
         "0sm5a4n7n968lygyx23ccsr7r7pyak27kbvfdi62va2vsc34yq7y"
         "node_modules/@deepseek-ai/dsh-output-retention")
   (list "@deepseek-ai/dsh-package-manifest" "0.3.0-rc.4"
         "0a3rvqffnrvmgjyvikzp6i22bclv6k3zzikphkbi1zm08c18f29n"
         "node_modules/@deepseek-ai/dsh-package-manifest")
   (list "@deepseek-ai/dsh-permission-presets" "0.3.0-rc.4"
         "14i1bfyj6f88nix9g309s4mrfrphhxncbaycbm1gi6jckx1sxa9j"
         "node_modules/@deepseek-ai/dsh-permission-presets")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-permission-presets/node_modules/zod")
   (list "@deepseek-ai/dsh-persona" "0.3.0-rc.4"
         "0r1lqs0s4jdwljn5fpw5g8v0z4fc298mnjbcq3g9y0075yd80wnq"
         "node_modules/@deepseek-ai/dsh-persona")
   (list "@deepseek-ai/dsh-plan-mode" "0.3.0-rc.4"
         "0c5ik8dpjqpvnbndf87cy9qw9wi3zqvl62ad31f5m1dvi34bkvpc"
         "node_modules/@deepseek-ai/dsh-plan-mode")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plan-mode/node_modules/zod")
   (list "@deepseek-ai/dsh-plugin-detail" "0.3.0-rc.4"
         "04zhasx476g8610k6p7rhljyh48zk41d3rirc1d1zxqvrkm9b9ph"
         "node_modules/@deepseek-ai/dsh-plugin-detail")
   (list "@deepseek-ai/dsh-plugin-manager" "0.3.0-rc.4"
         "0fagw33hfd4601a4vpl76n9ahzwmzfa1wy4v6cinp6grxfksanqv"
         "node_modules/@deepseek-ai/dsh-plugin-manager")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plugin-manager/node_modules/zod")
   (list "@deepseek-ai/dsh-plugin-market" "0.3.0-rc.4"
         "01rgl739r53imh9qfdwlfsxqws8zla5rsqqqinkg3s44qlbbgwri"
         "node_modules/@deepseek-ai/dsh-plugin-market")
   (list "@deepseek-ai/dsh-plugin-market-index" "0.3.0-rc.4"
         "0zi9d8a8r3inrm1c91knwaqcqc8v6wr2kzj8kz1sc4h11b52wib7"
         "node_modules/@deepseek-ai/dsh-plugin-market-index")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plugin-market/node_modules/zod")
   (list "@deepseek-ai/dsh-plugin-package-inventory-deepseek" "0.3.0-rc.4"
         "1w8a7zxnasxpf30aq81ncdbm9ipcvggygwj18fibasgbkj65y0y7"
         "node_modules/@deepseek-ai/dsh-plugin-package-inventory-deepseek")
   (list "@deepseek-ai/dsh-plugin-recommendations" "0.3.0-rc.4"
         "14y08c5iild7xc1binaqrfdj91d46al762phfgww3p3zas96hkyq"
         "node_modules/@deepseek-ai/dsh-plugin-recommendations")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plugin-recommendations/node_modules/zod")
   (list "@deepseek-ai/dsh-ptc-runtime" "0.3.0-rc.4"
         "1scxg76v01v99dgc1a88ixdk5v1qsvb4s3rrq9g4x4ga1wscb2rg"
         "node_modules/@deepseek-ai/dsh-ptc-runtime")
   (list "@deepseek-ai/dsh-ptc-runtime-node" "0.3.0-rc.4"
         "1vdp76f3z67h2phkmmw2lnihnscfvkxpwk4yzxvwrmapxaqcndk3"
         "node_modules/@deepseek-ai/dsh-ptc-runtime-node")
   (list "@deepseek-ai/dsh-pwsh-local" "0.3.0-rc.4"
         "00jbniisl4a9ng6zdsaq0fqqp8lvk8vsydsz7cmsl5gi2id3ncgs"
         "node_modules/@deepseek-ai/dsh-pwsh-local")
   (list "@deepseek-ai/dsh-pwsh-sandbox" "0.3.0-rc.4"
         "003jsjpyx972shpx2h5lfi8kzgj170p56lx7wqdkaxix8y7hnjmj"
         "node_modules/@deepseek-ai/dsh-pwsh-sandbox")
   (list "@deepseek-ai/dsh-read-aloud" "0.3.0-rc.4"
         "003xgn2f3mgdzfmq77szzdjv78hl7d6a7yk485vc8wm691aa8yyh"
         "node_modules/@deepseek-ai/dsh-read-aloud")
   (list "@deepseek-ai/dsh-read-aloud-bundle" "0.3.0-rc.4"
         "1g9azq6viz3f3p0n2mx92flki3pamimqbmmnbgznkgm7lq8cd7yj"
         "node_modules/@deepseek-ai/dsh-read-aloud-bundle")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-read-aloud/node_modules/zod")
   (list "@deepseek-ai/dsh-repeat-tool-reminder" "0.3.0-rc.4"
         "10whnwh6dhl3rfkrxw77sx4297379aws4y19hwyp36jvmcww6si4"
         "node_modules/@deepseek-ai/dsh-repeat-tool-reminder")
   (list "@deepseek-ai/dsh-sandbox" "0.3.0-rc.4"
         "0mysvj9yi2b1nh815qik38lllwh7k8ln9r3qpxan5rl087bmscb5"
         "node_modules/@deepseek-ai/dsh-sandbox")
   (list "@deepseek-ai/dsh-sandbox-local" "0.3.0-rc.4"
         "1vjx3lcwcjsdp05x9z076qrvndwhfbc2m9ly0j2lpgqz47p3ixqx"
         "node_modules/@deepseek-ai/dsh-sandbox-local")
   (list "@deepseek-ai/dsh-sandbox-policy" "0.3.0-rc.4"
         "1azr06z1vnrwfvmymy02w1adn0h0hnh0z1sk0wz5f2cwvy5iwhg9"
         "node_modules/@deepseek-ai/dsh-sandbox-policy")
   (list "@deepseek-ai/dsh-sandbox-policy-git" "0.3.0-rc.4"
         "1v529v8jr9f5lw03zkrrbh8nmns3y5mwfl2pm49i77d6yj2i7k30"
         "node_modules/@deepseek-ai/dsh-sandbox-policy-git")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-sandbox-policy/node_modules/zod")
   (list "@deepseek-ai/dsh-sandbox-windows-acl" "0.3.0-rc.4"
         "0vi13jya4qj34d1nz4gb90mjmnglkh4d8jrv3y5jlr1bmjk29f41"
         "node_modules/@deepseek-ai/dsh-sandbox-windows-acl")
   (list "@deepseek-ai/dsh-schedule" "0.3.0-rc.4"
         "0cbh88wv215v534cfyzjg5fg20v0qg7as8qlyh3pv24sh2qm7j6y"
         "node_modules/@deepseek-ai/dsh-schedule")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-schedule/node_modules/zod")
   (list "@deepseek-ai/dsh-scope" "0.3.0-rc.4"
         "1li12brqz0qliqx3m8w75i8y6mpi95sr7h848sbrh8acq19flydr"
         "node_modules/@deepseek-ai/dsh-scope")
   (list "@deepseek-ai/dsh-sdk-app" "0.3.0-rc.4"
         "1fwlrldsyfxwx5l5nm6cyrjwnplp57dcm6i3v8hilvfc7qj01q2a"
         "node_modules/@deepseek-ai/dsh-sdk-app")
   (list "@deepseek-ai/dsh-sdk-jsonrpc-server" "0.3.0-rc.4"
         "0815gp3prma1lamm4h7cxllvyl762fnmg74zz9g5g0vfc3dmnd2l"
         "node_modules/@deepseek-ai/dsh-sdk-jsonrpc-server")
   (list "@deepseek-ai/dsh-sdk-minimal" "0.3.0-rc.4"
         "1fgbjgcxlbahqd6y64101bfhnc78b1gqr5fc30bpdfdhr57v0ihw"
         "node_modules/@deepseek-ai/dsh-sdk-minimal")
   (list "@deepseek-ai/dsh-sdk-preset" "0.3.0-rc.4"
         "1cnpyqlmdd15yxazlw7mawg16yfcrjn6y1qab1rnx0qbs31mf9vf"
         "node_modules/@deepseek-ai/dsh-sdk-preset")
   (list "@deepseek-ai/dsh-sdk-protocol" "0.3.0-rc.4"
         "19aqg272rhi9y7204hhr4m559ng148rsz44vy4ch3kbkjy5p96fz"
         "node_modules/@deepseek-ai/dsh-sdk-protocol")
   (list "@deepseek-ai/dsh-session" "0.3.0-rc.4"
         "0fpniy196zfbg4dwvcyc0hn8wbywmk3q3kjhnc79vqwxy3j7inb5"
         "node_modules/@deepseek-ai/dsh-session")
   (list "@deepseek-ai/dsh-session-auto-resume" "0.3.0-rc.4"
         "1b707qgcdd94rx3qb5znza2f6jy2shp71i15mn3dfxpjrb0rsvwc"
         "node_modules/@deepseek-ai/dsh-session-auto-resume")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-auto-resume/node_modules/zod")
   (list "@deepseek-ai/dsh-session-checkpoint-policy" "0.3.0-rc.4"
         "0ny44gz3080wrjgkxwg6dinfhfljn8h8i8idp4840yw209iaydc0"
         "node_modules/@deepseek-ai/dsh-session-checkpoint-policy")
   (list "@deepseek-ai/dsh-session-data" "0.3.0-rc.4"
         "02rigxv5hb5nd2df9jrmjm1q9mjl2s8cnizhldg023clspcaxs64"
         "node_modules/@deepseek-ai/dsh-session-data")
   (list "@deepseek-ai/dsh-session-data-persisted" "0.3.0-rc.4"
         "109pb69c08dgf4mvhzbcydlbvpk1vnqbdsdd2zlyyz06cz4ij4nc"
         "node_modules/@deepseek-ai/dsh-session-data-persisted")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-data/node_modules/zod")
   (list "@deepseek-ai/dsh-session-format" "0.3.0-rc.4"
         "05filb14lp528m402y81kr30lv0mpk1k5mzaymx6ylva8bpvzimr"
         "node_modules/@deepseek-ai/dsh-session-format")
   (list "@deepseek-ai/dsh-session-format-catalog" "0.3.0-rc.4"
         "16j2rbqmzaqrxjmzb6nwl32xdsl1md5w7zpapmwqm5jv4hwrhgbq"
         "node_modules/@deepseek-ai/dsh-session-format-catalog")
   (list "@deepseek-ai/dsh-session-format-v0-to-v1" "0.3.0-rc.4"
         "05dfh60m14770cmbmq56vimsqvh9s8fiizamxmlmriz7fx1h1jps"
         "node_modules/@deepseek-ai/dsh-session-format-v0-to-v1")
   (list "@deepseek-ai/dsh-session-format-v1-to-v2" "0.3.0-rc.4"
         "0wlcd0xy3bczb2n9b40y3087cg12i44jyfhdzr05yj1inzmwj92g"
         "node_modules/@deepseek-ai/dsh-session-format-v1-to-v2")
   (list "@deepseek-ai/dsh-session-format-v2-to-v3" "0.3.0-rc.4"
         "1ns4fd4yx6969naxq7sx2p68799h2w5v3gs2ss76fcmy8j2ff4za"
         "node_modules/@deepseek-ai/dsh-session-format-v2-to-v3")
   (list "@deepseek-ai/dsh-session-format-v3-to-v4" "0.3.0-rc.4"
         "1g5qlkz2ql0bjgzl4mhqk6yrd7342myk8vb605xpz2dird28pm7a"
         "node_modules/@deepseek-ai/dsh-session-format-v3-to-v4")
   (list "@deepseek-ai/dsh-session-log-deepseek" "0.3.0-rc.4"
         "0scs3m9barvjfsqxfb4ym08iyp6cv9k927as1aixjkk7i8f1a0dg"
         "node_modules/@deepseek-ai/dsh-session-log-deepseek")
   (list "@deepseek-ai/dsh-session-log-export" "0.3.0-rc.4"
         "1jdyjqd4mljslw9d535gfnvc9cb1qass5gijxpjyy4c54fl9dryy"
         "node_modules/@deepseek-ai/dsh-session-log-export")
   (list "@deepseek-ai/dsh-session-persistence" "0.3.0-rc.4"
         "1x7i1nvdl74mcx9w8y0c96s59fcmrb2i535wac9ayy53xwh00k4x"
         "node_modules/@deepseek-ai/dsh-session-persistence")
   (list "@deepseek-ai/dsh-session-persistence-jsonl" "0.3.0-rc.4"
         "0a8hn1xqpdsdy25rbw1nmzidagn0b3g1qb1iaqw3cd1gbs1dp02a"
         "node_modules/@deepseek-ai/dsh-session-persistence-jsonl")
   (list "@deepseek-ai/dsh-session-persistence-sqlite" "0.3.0-rc.4"
         "1xy1fiv0cq388xc6q8961ahycd6a3gkxhprxafv6svh0spygv377"
         "node_modules/@deepseek-ai/dsh-session-persistence-sqlite")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-persistence-sqlite/node_modules/zod")
   (list "@deepseek-ai/dsh-session-projection" "0.3.0-rc.4"
         "1w1m80wpl6ppj1slidwmj6mknsrprigng6dhbwd35jchj7zyykbr"
         "node_modules/@deepseek-ai/dsh-session-projection")
   (list "@deepseek-ai/dsh-session-projection-cache" "0.3.0-rc.4"
         "0nwia5z7d0s3rcglhp479j0ikn1jv4awlslvmihyp12k6m6ghbr3"
         "node_modules/@deepseek-ai/dsh-session-projection-cache")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-projection-cache/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-projection/node_modules/zod")
   (list "@deepseek-ai/dsh-session-query" "0.3.0-rc.4"
         "0061adjdms13pylyp2q7s3qd7n7lxzilzgainfg0141vk8awacpp"
         "node_modules/@deepseek-ai/dsh-session-query")
   (list "@deepseek-ai/dsh-session-query-sqlite" "0.3.0-rc.4"
         "022fzgv31c6ibv3q6r4yg63hh96z2mb2axba7przmq2fpmvfm8r7"
         "node_modules/@deepseek-ai/dsh-session-query-sqlite")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-query/node_modules/zod")
   (list "@deepseek-ai/dsh-session-reference" "0.3.0-rc.4"
         "0qvvqjig2hklflk8j3gsr8w8hxnx5nn2cfn5bq5grsy6nlwqwzag"
         "node_modules/@deepseek-ai/dsh-session-reference")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-reference/node_modules/zod")
   (list "@deepseek-ai/dsh-session-stats" "0.3.0-rc.4"
         "0wlkdvfp73ylmsa224cmdlwfacyp8s2d65zk70y0shc894nk5wkn"
         "node_modules/@deepseek-ai/dsh-session-stats")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-stats/node_modules/zod")
   (list "@deepseek-ai/dsh-session-store" "0.3.0-rc.4"
         "0vlr8sksgpx1f6f4f2z1llmd5g5vcjvqdqq3gbpxmjvqcgxl3l0q"
         "node_modules/@deepseek-ai/dsh-session-store")
   (list "@deepseek-ai/dsh-session-telemetry" "0.3.0-rc.4"
         "1nfkjvb082gw70ysc913ismvgx1dws4rjr8famy56mg7d7x4fkh6"
         "node_modules/@deepseek-ai/dsh-session-telemetry")
   (list "@deepseek-ai/dsh-session-telemetry-otel" "0.3.0-rc.4"
         "0mray2gis2b4gd5lkpzbc6cb3w1glbbpw1gl8qi3ygxxccpn6fz4"
         "node_modules/@deepseek-ai/dsh-session-telemetry-otel")
   (list "@deepseek-ai/dsh-session-title" "0.3.0-rc.4"
         "01c9inkffz5axhzxz9s8409z8x4b7ljvv0kwsbwfd9c9zsjxciq2"
         "node_modules/@deepseek-ai/dsh-session-title")
   (list "@deepseek-ai/dsh-session-title-all-prompts-llm" "0.3.0-rc.4"
         "11k9r0w3rii17dmg7iz0bxnkn2jsxhvyjypsxv7jhng07v6jgh79"
         "node_modules/@deepseek-ai/dsh-session-title-all-prompts-llm")
   (list "@deepseek-ai/dsh-session-title-first-prompt-llm" "0.3.0-rc.4"
         "0f7d2d2001m8gc31p5kg01in0i9yw9gskc55768arz1cpzmvrcq1"
         "node_modules/@deepseek-ai/dsh-session-title-first-prompt-llm")
   (list "@deepseek-ai/dsh-session-title-llm" "0.3.0-rc.4"
         "0p5n8shp1spz5pcjnzsr0n1yc4llikap0qaj16x21l4kkxjpsgza"
         "node_modules/@deepseek-ai/dsh-session-title-llm")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-title/node_modules/zod")
   (list "@deepseek-ai/dsh-session-turn-outline" "0.3.0-rc.4"
         "11jvx861c6bdshypw9yb21jmc2xnxnjb23yvcy4kgpvdanyw3lhv"
         "node_modules/@deepseek-ai/dsh-session-turn-outline")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-turn-outline/node_modules/zod")
   (list "@deepseek-ai/dsh-settings" "0.3.0-rc.4"
         "014ir30wl20bs4340r1jhng01kkypm7r91x3rqahrclh6360rqg4"
         "node_modules/@deepseek-ai/dsh-settings")
   (list "@deepseek-ai/dsh-shared-texture" "0.3.0-rc.4"
         "0l4xiga35npfc3kkh6bbx64kv425y2wfkpnw36jwx2qynf9zz9m6"
         "node_modules/@deepseek-ai/dsh-shared-texture")
   (list "@deepseek-ai/dsh-shell" "0.3.0-rc.4"
         "1jmqy8plpy6zls8ny5j96pr0zzzahch94jszs73k7sxacxh2irvw"
         "node_modules/@deepseek-ai/dsh-shell")
   (list "@deepseek-ai/dsh-shell-env" "0.3.0-rc.4"
         "0rryyc2pcz9r345jgqnqygw1yi174vrr2m79m8ww917583zppw1g"
         "node_modules/@deepseek-ai/dsh-shell-env")
   (list "@deepseek-ai/dsh-skill" "0.3.0-rc.4"
         "1305asyjmyx669fxl2c5b1rz8qgjn1xxcyngw55274hl3pkk25hq"
         "node_modules/@deepseek-ai/dsh-skill")
   (list "@deepseek-ai/dsh-skill-badge" "0.3.0-rc.4"
         "1ryny13fi8f250445ii5pmd5cd6avrqwg4cxabmnnn4qa23xbdib"
         "node_modules/@deepseek-ai/dsh-skill-badge")
   (list "@deepseek-ai/dsh-skill-filesystem" "0.3.0-rc.4"
         "0430kg74j87apnlmi5m4gs6wc8yzyhvfn6hcj4h9x3m8pmi1i0df"
         "node_modules/@deepseek-ai/dsh-skill-filesystem")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-skill-filesystem/node_modules/zod")
   (list "@deepseek-ai/dsh-skill-office" "0.3.0-rc.4"
         "0fafr310xkq6x51jx8g7jkg7z0sjksh5fxcjsnyp7qbbgyp95x0s"
         "node_modules/@deepseek-ai/dsh-skill-office")
   (list "@deepseek-ai/dsh-speech-to-text-deepseek" "0.3.0-rc.4"
         "1xlh15syl0y0bgjjj1g661fgq2xnfws3rckn93c44gig001hxfn6"
         "node_modules/@deepseek-ai/dsh-speech-to-text-deepseek")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-speech-to-text-deepseek/node_modules/zod")
   (list "@deepseek-ai/dsh-spill" "0.3.0-rc.4"
         "0zjin39fwy5w8f3zwi89d6y8kd67mv2mips426yj6hibibhxhkrq"
         "node_modules/@deepseek-ai/dsh-spill")
   (list "@deepseek-ai/dsh-spill-local" "0.3.0-rc.4"
         "15m7w0gax3s6qhzqz7v8dpn0qvrwhyskz2vx3rdqp154bc8fi4vl"
         "node_modules/@deepseek-ai/dsh-spill-local")
   (list "@deepseek-ai/dsh-spill-policy" "0.3.0-rc.4"
         "1sa8d86gp1py31las2yysdl2nb96grfyjblhq65fbd8jxsfxv14b"
         "node_modules/@deepseek-ai/dsh-spill-policy")
   (list "@deepseek-ai/dsh-storage" "0.3.0-rc.4"
         "1hzgjkp093pmhf2p8ypwzdcxrsaxj26vvfrsb1x7lk6r6y2wq4mn"
         "node_modules/@deepseek-ai/dsh-storage")
   (list "@deepseek-ai/dsh-storage-domain" "0.3.0-rc.4"
         "164iiz6vqnq3mnnlxnx5qhv6yk3pjv6cc4v9y03p7za193xwjsd9"
         "node_modules/@deepseek-ai/dsh-storage-domain")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-storage-domain/node_modules/zod")
   (list "@deepseek-ai/dsh-storage-json" "0.3.0-rc.4"
         "196wd7np8835dbdd6lnl0wlmbbxw9w0ykslfys7s4cynqmhnrp7a"
         "node_modules/@deepseek-ai/dsh-storage-json")
   (list "@deepseek-ai/dsh-subagent" "0.3.0-rc.4"
         "1cfrvyrqqrgcfwcwdvl5a8qcl4yy098wqky4zjyb4l5a9gz5bmgz"
         "node_modules/@deepseek-ai/dsh-subagent")
   (list "@deepseek-ai/dsh-subagent-fork-in-process" "0.3.0-rc.4"
         "0hisgr5280f649np5s7lwlhhivlb818br7a161932xlwn7zd64y9"
         "node_modules/@deepseek-ai/dsh-subagent-fork-in-process")
   (list "@deepseek-ai/dsh-subagent-spawn-in-process" "0.3.0-rc.4"
         "123kj8iirq1cycyjadyw26pjbqmjp93751md4gqgrflq8rzsf6zb"
         "node_modules/@deepseek-ai/dsh-subagent-spawn-in-process")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-subagent/node_modules/zod")
   (list "@deepseek-ai/dsh-subprocess" "0.3.0-rc.4"
         "1ija7lfh6kn8lkybz0dzfr61pi1ghjcax3ax1lnyj87bynglaspc"
         "node_modules/@deepseek-ai/dsh-subprocess")
   (list "@deepseek-ai/dsh-subprocess-local" "0.3.0-rc.4"
         "12i4af8a6dkphfvy5rmdw0zas0vz7gdmk3rkijl0hl33bwd0hz5d"
         "node_modules/@deepseek-ai/dsh-subprocess-local")
   (list "@deepseek-ai/dsh-system-prompt" "0.3.0-rc.4"
         "1p78qcgllq6vfl0akqzvka5vwhwwx8abdq1lpiqpdd6h6hb2jhwh"
         "node_modules/@deepseek-ai/dsh-system-prompt")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-system-prompt/node_modules/zod")
   (list "@deepseek-ai/dsh-terminal" "0.3.0-rc.4"
         "0wx1ig04a7zib9n5j32vdwy9qp0cw8ycwkwajfpwcniibsaalc10"
         "node_modules/@deepseek-ai/dsh-terminal")
   (list "@deepseek-ai/dsh-terminal-bash" "0.3.0-rc.4"
         "01g2ly0xaf51msi78wzahzlsch1hr6z27181qpsf71655xn8qjg7"
         "node_modules/@deepseek-ai/dsh-terminal-bash")
   (list "@deepseek-ai/dsh-terminal-panel" "0.3.0-rc.4"
         "1sajq6y14sqhl8h1rjvif8jki25y2h40smqb733jrw1p55a2wmwh"
         "node_modules/@deepseek-ai/dsh-terminal-panel")
   (list "@deepseek-ai/dsh-text-to-speech" "0.3.0-rc.4"
         "13gigjw1qqblk2yfymriigdb5agwp6ijcl30jcaqr1k7b296d0hl"
         "node_modules/@deepseek-ai/dsh-text-to-speech")
   (list "@deepseek-ai/dsh-text-to-speech-deepseek" "0.3.0-rc.4"
         "1jpa7h1smh9k6fs00gj57q7ijah4pwfzrgfqgv2ivszsfs20gzf0"
         "node_modules/@deepseek-ai/dsh-text-to-speech-deepseek")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-text-to-speech-deepseek/node_modules/zod")
   (list "@deepseek-ai/dsh-time-context" "0.3.0-rc.4"
         "0z3rpvdavy2fwcbjb5yhf27iar66zh571d9pdnxsa639ycnyn2hh"
         "node_modules/@deepseek-ai/dsh-time-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-time-context/node_modules/zod")
   (list "@deepseek-ai/dsh-timeline" "0.3.0-rc.4"
         "1y01nyljm3v5jxfzis2aj8z5py1ff5l3bbaa543rgl76d1zwwgd2"
         "node_modules/@deepseek-ai/dsh-timeline")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-timeline/node_modules/zod")
   (list "@deepseek-ai/dsh-timeout" "0.3.0-rc.4"
         "11zylp2xs1b7rfb84c22nz10wx67qp54zlkqyg9gn8m45kb5gxas"
         "node_modules/@deepseek-ai/dsh-timeout")
   (list "@deepseek-ai/dsh-tmux-context" "0.3.0-rc.4"
         "1gx45ry1drai6826z4ynw77nwqzwjhf1wa6xdkf3zvcsw3ahlfbr"
         "node_modules/@deepseek-ai/dsh-tmux-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tmux-context/node_modules/zod")
   (list "@deepseek-ai/dsh-token-meter" "0.3.0-rc.4"
         "0x0dgld1g3rix78znzp8a0xip16j8wrqiwh08ndwnn6ib3qn0n6s"
         "node_modules/@deepseek-ai/dsh-token-meter")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-token-meter/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-agent-team" "0.3.0-rc.4"
         "1534c9rwdpq2rv7asvwc2p1vvxlm3lgj0xqvhymi728gx331445l"
         "node_modules/@deepseek-ai/dsh-tool-agent-team")
   (list "@deepseek-ai/dsh-tool-ask-user" "0.3.0-rc.4"
         "1ga7xqzhdjcbqprhcml9d3zydb7a3vwvpzsnj2042g6jrp5a0gnv"
         "node_modules/@deepseek-ai/dsh-tool-ask-user")
   (list "@deepseek-ai/dsh-tool-bash" "0.3.0-rc.4"
         "13h2z26j31wngbaqq2zjqdgifh8c1aa9rppvgjkd6y33fnxs5x04"
         "node_modules/@deepseek-ai/dsh-tool-bash")
   (list "@deepseek-ai/dsh-tool-bash-persistent" "0.3.0-rc.4"
         "0yymmlbigxnbdis69p4l79y5isgw2fc5dpwyrz47zc74277b91py"
         "node_modules/@deepseek-ai/dsh-tool-bash-persistent")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-bash/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-call-timeout-policy" "0.3.0-rc.4"
         "1yjhcgx62g45jhsvw1hqm35a2mdz32d9i0ydaw0c42wf9da1myvc"
         "node_modules/@deepseek-ai/dsh-tool-call-timeout-policy")
   (list "@deepseek-ai/dsh-tool-cordis" "0.3.0-rc.4"
         "0skqrmkywfxf6p2yszz5aim5lbyvggmpz3xwxz8b6gsnrbs92m0q"
         "node_modules/@deepseek-ai/dsh-tool-cordis")
   (list "@deepseek-ai/dsh-tool-document" "0.3.0-rc.4"
         "0lxgz02q5jnz6fvr9zjf1airxbi2v79y1ks4dksvnysx2qvbnasi"
         "node_modules/@deepseek-ai/dsh-tool-document")
   (list "@deepseek-ai/dsh-tool-exec-host" "0.3.0-rc.4"
         "0i8yjys4w8k9x1f1r0d8p170hpg76w42cc2c6r4xs59szli5520p"
         "node_modules/@deepseek-ai/dsh-tool-exec-host")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-exec-host/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-fs" "0.3.0-rc.4"
         "0caqkqkf34wnl44g1bz1qmlc5x49hda5z4jvzbnfcq8jdg0z4vcx"
         "node_modules/@deepseek-ai/dsh-tool-fs")
   (list "@deepseek-ai/dsh-tool-fs-search" "0.3.0-rc.4"
         "1p3p5rqgdy38dlbjn85md1wxas4zmc7ajz9m9pr12q14wix2pjvv"
         "node_modules/@deepseek-ai/dsh-tool-fs-search")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-fs-search/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-goal" "0.3.0-rc.4"
         "111baicsdirm87f8j1qwg2lbii4gdsj4dhfird26sw6l3mqamvhd"
         "node_modules/@deepseek-ai/dsh-tool-goal")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-goal/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-jobs" "0.3.0-rc.4"
         "0s0afrfzpjp0piz88rhp1x56nv6ymfngfw4632nxnzg49x19p721"
         "node_modules/@deepseek-ai/dsh-tool-jobs")
   (list "@deepseek-ai/dsh-tool-present" "0.3.0-rc.4"
         "1hgrap8z2lkihab55zmfk013j0f1zhn3jzn92w8lpn8xhch47z7g"
         "node_modules/@deepseek-ai/dsh-tool-present")
   (list "@deepseek-ai/dsh-tool-pwsh" "0.3.0-rc.4"
         "0zk5h39ld7nk4k92j2vpp8iq5q4kwdh8xy2bh8z81ap9v29wyf3n"
         "node_modules/@deepseek-ai/dsh-tool-pwsh")
   (list "@deepseek-ai/dsh-tool-pwsh-persistent" "0.3.0-rc.4"
         "09383v16pnji3fjijijf01mfzhj5fc34y0zn8frhxgfy02kgvhxf"
         "node_modules/@deepseek-ai/dsh-tool-pwsh-persistent")
   (list "@deepseek-ai/dsh-tool-ralph" "0.3.0-rc.4"
         "1b3dpyrinh47np1gnmwy17p3qi1km9z5bnw2swa7z89p8jjjqh5x"
         "node_modules/@deepseek-ai/dsh-tool-ralph")
   (list "@deepseek-ai/dsh-tool-registry-native" "0.3.0-rc.4"
         "1ija74mipg1d9nq5lclv3jkwpm7bsfkpqx0wgcprqlmmcgam0r8n"
         "node_modules/@deepseek-ai/dsh-tool-registry-native")
   (list "@deepseek-ai/dsh-tool-registry-ptc" "0.3.0-rc.4"
         "0irhwlds2afzxhpy674zfwg0vwhhhyr1zm6i07b9xdnmpmm94vhr"
         "node_modules/@deepseek-ai/dsh-tool-registry-ptc")
   (list "@deepseek-ai/dsh-tool-schedule" "0.3.0-rc.4"
         "10hra5d6lwfx8sfasjh5pqy6kg00l1wy5kmxiyc5mll9gyfnvp0c"
         "node_modules/@deepseek-ai/dsh-tool-schedule")
   (list "@deepseek-ai/dsh-tool-session-control" "0.3.0-rc.4"
         "168x57qggzs7xiymxqjnw0c79y0md2va9m5wni43szrw339b63h4"
         "node_modules/@deepseek-ai/dsh-tool-session-control")
   (list "@deepseek-ai/dsh-tool-session-query" "0.3.0-rc.4"
         "0cwh2g2saj4n1nmyzdl380vkgzh032vw5n9fbg2dgsxkgviqhlga"
         "node_modules/@deepseek-ai/dsh-tool-session-query")
   (list "@deepseek-ai/dsh-tool-skill" "0.3.0-rc.4"
         "18nkmpjn9dqj8hc6zxfc07bdrgidzbzzvmxc6ab1gccjidn36q49"
         "node_modules/@deepseek-ai/dsh-tool-skill")
   (list "@deepseek-ai/dsh-tool-str-replace-editor" "0.3.0-rc.4"
         "0yly1w7lqw7zfwqjwflvmj6qxx6qz8p20fgf25rbil1gnxk6gqvm"
         "node_modules/@deepseek-ai/dsh-tool-str-replace-editor")
   (list "@deepseek-ai/dsh-tool-subagent" "0.3.0-rc.4"
         "09fvhr1d85yri8mvjk4mwxwjddvi4jyg30xsjck4dc6w49dj38a3"
         "node_modules/@deepseek-ai/dsh-tool-subagent")
   (list "@deepseek-ai/dsh-tool-subagent-control" "0.3.0-rc.4"
         "150vc1qr7gihs1dmv280hv9ip63lbsgxz43ycl2vmvj27w3bkl3c"
         "node_modules/@deepseek-ai/dsh-tool-subagent-control")
   (list "@deepseek-ai/dsh-tool-terminal" "0.3.0-rc.4"
         "0wcwhqfli8rfgdvpyqzpqx0cn2jij2dlbdh3x4wj18npiwqz8p49"
         "node_modules/@deepseek-ai/dsh-tool-terminal")
   (list "@deepseek-ai/dsh-tool-todo" "0.3.0-rc.4"
         "0wa2il0bxbms1yhziifvkggigdb3q1d0n5si4g6lh5jqh29p5pvr"
         "node_modules/@deepseek-ai/dsh-tool-todo")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-todo/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-web" "0.3.0-rc.4"
         "0v6wasifbsyrhvlgwyalivzaa6xsjk7hz7vd1a1q86zj1jdsrbrf"
         "node_modules/@deepseek-ai/dsh-tool-web")
   (list "@deepseek-ai/dsh-tool-workflow" "0.3.0-rc.4"
         "0dvhyspsk9gk8fil5q1lnm7sccd9gvw326w1yqc9dqp3jfgjyh9k"
         "node_modules/@deepseek-ai/dsh-tool-workflow")
   (list "@deepseek-ai/dsh-tool-workspace-dependencies" "0.3.0-rc.4"
         "02cg5s98q9yvhnzjlgawrj0z8w603vyzm0a3fcygfaxfhpf05i0f"
         "node_modules/@deepseek-ai/dsh-tool-workspace-dependencies")
   (list "@deepseek-ai/dsh-tools" "0.3.0-rc.4"
         "00458yx6kjdxzbzy2mq79vam49lj272hzd8bgicg48hs3m5f0vrv"
         "node_modules/@deepseek-ai/dsh-tools")
   (list "@deepseek-ai/dsh-typert-loader" "0.3.0-rc.4"
         "1pd4yn75hhqqm7jzsck8yzm3z3afcczwy7jlyr4g4bkn1zm3kbhz"
         "node_modules/@deepseek-ai/dsh-typert-loader")
   (list "@deepseek-ai/dsh-typert-protocol" "0.3.0-rc.4"
         "0rl8lhxipb4qswyp51kyhni747hjywsg2sly79g9cw3qbkv6fk59"
         "node_modules/@deepseek-ai/dsh-typert-protocol")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-typert-protocol/node_modules/zod")
   (list "@deepseek-ai/dsh-typert-registry" "0.3.0-rc.4"
         "12dqpjv2c5pcj31m3iarz6b936758xv20k5ffwnviag89x7nfqhg"
         "node_modules/@deepseek-ai/dsh-typert-registry")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-typert-registry/node_modules/zod")
   (list "@deepseek-ai/dsh-upstream-skills" "0.3.0-rc.4"
         "1w8nqzymq91rrfmarn69rjmwf4xkaz3g3aablmzq8npsc53xjdz1"
         "node_modules/@deepseek-ai/dsh-upstream-skills")
   (list "@deepseek-ai/dsh-user-approval" "0.3.0-rc.4"
         "14v8q38f35p487a64a7yvfvk1j7w0kk33m82dpc3yh4ca7yag4vc"
         "node_modules/@deepseek-ai/dsh-user-approval")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-user-approval/node_modules/zod")
   (list "@deepseek-ai/dsh-user-questions" "0.3.0-rc.4"
         "00v18l4rk667cbfnn8ykh8c9jd5ka1rac5ijzrs5jimr77jvpngh"
         "node_modules/@deepseek-ai/dsh-user-questions")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-user-questions/node_modules/zod")
   (list "@deepseek-ai/dsh-util-bwrap" "0.3.0-rc.4"
         "00fkldfn1brx7y1vmaqj0yqxh6sjqwfr9n7a469b81313ka1rskx"
         "node_modules/@deepseek-ai/dsh-util-bwrap")
   (list "@deepseek-ai/dsh-util-code-language" "0.3.0-rc.4"
         "1qql44bj0cah1rh1ih230ziq7xc27azzhlb49djr2kl437yp4kgp"
         "node_modules/@deepseek-ai/dsh-util-code-language")
   (list "@deepseek-ai/dsh-util-crypto" "0.3.0-rc.4"
         "1kblvxg6k4k3sraxkvv00ljqjlz744d1ics8qrcrb1nb5didk8mp"
         "node_modules/@deepseek-ai/dsh-util-crypto")
   (list "@deepseek-ai/dsh-util-file-operations" "0.3.0-rc.4"
         "09rd7jhwry5228bzpf4zs17q9n5zp4i7q91dls9ad43nfl6psanz"
         "node_modules/@deepseek-ai/dsh-util-file-operations")
   (list "@deepseek-ai/dsh-util-ripgrep" "0.3.0-rc.4"
         "0nh3gks371332kwbj24id4r4dawh6k0zz1qn0ryqkrhrmc9hxcq4"
         "node_modules/@deepseek-ai/dsh-util-ripgrep")
   (list "@deepseek-ai/dsh-util-text-search" "0.3.0-rc.4"
         "083lxd9bs616fclf1gk48k096x4vz51vai4l8m83pway12jkxgnm"
         "node_modules/@deepseek-ai/dsh-util-text-search")
   (list "@deepseek-ai/dsh-util-time" "0.3.0-rc.4"
         "04pxdxmp4glvfbkmx31s1r4292g7m0h8qpgxx8q58ndvpgbpms7n"
         "node_modules/@deepseek-ai/dsh-util-time")
   (list "@deepseek-ai/dsh-util-values" "0.3.0-rc.4"
         "0w2zd37bpk9krpjmvv0zz3yf1bf0r398cfah7ryd41migrqa62kp"
         "node_modules/@deepseek-ai/dsh-util-values")
   (list "@deepseek-ai/dsh-util-workspace-path" "0.3.0-rc.4"
         "1j5i3kmmfs1q4i3cl1i9xbgmhldy51qmiv9cz89ssb2r0gjc8fsf"
         "node_modules/@deepseek-ai/dsh-util-workspace-path")
   (list "@deepseek-ai/dsh-web" "0.3.0-rc.4"
         "1p78z7by7j40ibrqkb0bfckqm0xlkfjgq2a6xh7a9g9xpnkb205b"
         "node_modules/@deepseek-ai/dsh-web")
   (list "@deepseek-ai/dsh-web-app" "0.3.0-rc.4"
         "03aww81cpkb90rvjy75f16lqmd7443a1b9ikyfaiik98jg21lagh"
         "node_modules/@deepseek-ai/dsh-web-app")
   (list "@deepseek-ai/dsh-web-deepseek-api" "0.3.0-rc.4"
         "16g2f5r7yfvknq7pwanypjv0z28k4sjkf7glba9nyx0awpa0y21r"
         "node_modules/@deepseek-ai/dsh-web-deepseek-api")
   (list "@deepseek-ai/dsh-web-fetch-http" "0.3.0-rc.4"
         "15irw32rp3nbf4rlmnjygfm2ia8h3dqdj7x9fawcrhi7xhk3lb3g"
         "node_modules/@deepseek-ai/dsh-web-fetch-http")
   (list "@deepseek-ai/dsh-web-frontend" "0.3.0-rc.4"
         "0nrh1s9x0n7kk7cgx1y5y7wy2405xydya5bk1vjiv6dg71nlklxq"
         "node_modules/@deepseek-ai/dsh-web-frontend")
   (list "@deepseek-ai/dsh-web-search-deepseek" "0.3.0-rc.4"
         "09gv187vjr3mr8813swh1dr38ay5rsmv0xpvvqishlzg7rknyzbb"
         "node_modules/@deepseek-ai/dsh-web-search-deepseek")
   (list "@deepseek-ai/dsh-win32-process" "0.3.0-rc.4"
         "0fljqnys91jmcn5fkwy22hx7vpcdnrgkjypz1rq8hs317rwmp1k2"
         "node_modules/@deepseek-ai/dsh-win32-process")
   (list "@deepseek-ai/dsh-workflow" "0.3.0-rc.4"
         "1w6fkb0pam3m6gyh5cccg8pxxjab6kah1bzwf0q329brvrjw7pc5"
         "node_modules/@deepseek-ai/dsh-workflow")
   (list "@deepseek-ai/dsh-workflow-ptc" "0.3.0-rc.4"
         "13v0icpfhxajg2693sqdnk4id5ylnm7wjx21bb0s71qd15g9b9m0"
         "node_modules/@deepseek-ai/dsh-workflow-ptc")
   (list "@deepseek-ai/dsh-working-directory" "0.3.0-rc.4"
         "0pavjvg91lsdqyx3qw6693598kkfzpx3b46m2yx5kbxn483cyvp2"
         "node_modules/@deepseek-ai/dsh-working-directory")
   (list "@deepseek-ai/dsh-working-directory-context" "0.3.0-rc.4"
         "0l1cafm9f9j6nzrkgvlxb57f9b5x0jk6rdw0pbbn81yl4nysi8kq"
         "node_modules/@deepseek-ai/dsh-working-directory-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-working-directory/node_modules/zod")
   (list "@deepseek-ai/dsh-workspace" "0.3.0-rc.4"
         "0na70yj9xwafhs7jac73p6fcrr45q1529kcaaijn5kixb6wsn1in"
         "node_modules/@deepseek-ai/dsh-workspace")
   (list "@deepseek-ai/dsh-workspace-changes" "0.3.0-rc.4"
         "16rj5kh4x143hz56l0bm4vj88l0fd6304m8kxmdqnkr3fzb7bch1"
         "node_modules/@deepseek-ai/dsh-workspace-changes")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-workspace/node_modules/zod")
   (list "@deepseek-ai/libreoffice-kit" "0.2.5"
         "0jryccxi7fh05nnykyaf3sbjwa8wwbfbmc4cc86h035slmdb7d5s"
         "node_modules/@deepseek-ai/libreoffice-kit")
   (list "@deepseek-ai/libreoffice-kit-linux-x64-glibc" "0.2.4"
         "06sk6sc675agwghl9wdcyq45c27ygkp7m0h7ilvzb8klyphbdh60"
         "node_modules/@deepseek-ai/libreoffice-kit-linux-x64-glibc")
   (list "fflate" "0.8.2"
         "1p21s6c9kk613jzyqjxzw49s6y5xqzzg5xr964z5x3pww9hm1zb1"
         "node_modules/@deepseek-ai/libreoffice-kit/node_modules/fflate")
   (list "@deepseek-ai/node-addon-system" "0.1.2"
         "0vn3j68y3zjq59mix5wk61qcf7747vmp4awgp1paz88yrfq0nyil"
         "node_modules/@deepseek-ai/node-addon-system")
   (list "@deepseek-ai/node-addon-system-linux-x64" "0.1.2"
         "086c26k464rrykv18s1bwypcrcfx6na7nv7rs7zw6cr1xqdpgyvp"
         "node_modules/@deepseek-ai/node-addon-system-linux-x64")
   (list "@deepseek-ai/schemastery" "3.20.1"
         "0a5vnlknl1pzhvai011x8g0r96a7ddrw2qml3hd742hh3v14hl14"
         "node_modules/@deepseek-ai/schemastery")
   (list "@earendil-works/pi-ai" "1.11.0"
         "00gfaca7bvrpcsydv2hhlshgk4d6airmw9g7gs6yv1xpppvx5k5i"
         "node_modules/@earendil-works/pi-ai")
   (list "@earendil-works/pi-schema" "1.11.0"
         "1c2ksc1n7nbk9k2vh47qywic76v3yw7bqzvmgjkm2x31j8nh2zq5"
         "node_modules/@earendil-works/pi-schema")
   (list "@earendil-works/pi-telemetry" "1.11.0"
         "0l0gnlfqk6dk5zbb4phfc2cgjb1d7askwlgzl12zlcr2qjbvlxd7"
         "node_modules/@earendil-works/pi-telemetry")
   (list "@emnapi/runtime" "1.11.3"
         "0jaykdkjap399v92d0krwrc6y068vkxmr6jzsqv18mcbl09qksz6"
         "node_modules/@emnapi/runtime")
   (list "@eslint-community/regexpp" "4.12.4"
         "0cq6ddanf4drzd129741bcc829wgf5sci7y8k5r478hbb2i8hk6w"
         "node_modules/@eslint-community/regexpp")
   (list "@google/genai" "3.6.1"
         "1fg96v2qxi1mkr4yw1yrgh84lw4i1knsc2iwdrcmndijbasyx77b"
         "node_modules/@google/genai")
   (list "@img/colour" "1.1.0"
         "1cc55mq08pxqx9vnd1151kh4n076g6jl52ddj5qn9f6l6fng6bbc"
         "node_modules/@img/colour")
   (list "@img/sharp-libvips-linux-x64" "1.3.4"
         "02fiy5sqsbdpncgpyvdbxw59sycjs2in1yykl2b2r0n87xqwnwg3"
         "node_modules/@img/sharp-libvips-linux-x64")
   (list "@img/sharp-linux-x64" "0.35.5"
         "0d1kxab6lxaffqjbz197l4ch0kacb9dxwmd3hrvc0i1jbll8frsm"
         "node_modules/@img/sharp-linux-x64")
   (list "@img/sharp-wasm32" "0.35.5"
         "0f5vwnzz0dpfj8c14vff0bg4nvg1c8w5lf2kgfrdglhs7vsvv2n6"
         "node_modules/@img/sharp-wasm32")
   (list "@isaacs/fs-minipass" "4.0.1"
         "0dl2v4741w4lj36m2yg1h8qpvfbbxyfh7qkr1scah7ncrkiqdhks"
         "node_modules/@isaacs/fs-minipass")
   (list "@joplin/turndown-plugin-gfm" "1.0.73"
         "152g091p5qmzxjbxhm7wldsi5sccian2b93aqg5ai3s7ip6cb7rw"
         "node_modules/@joplin/turndown-plugin-gfm")
   (list "@js-temporal/polyfill" "0.5.1"
         "1qxkwrxid345y6ckkixsp3kvpjgs5n2pgj9hzlys6mcacyjlv6n9"
         "node_modules/@js-temporal/polyfill")
   (list "@keyv/serialize" "1.1.1"
         "0rhkz6a2w2n3clr555fpnhlnaf0m54x8qrffly27rvzds7vssc2p"
         "node_modules/@keyv/serialize")
   (list "@koromix/koffi-linux-x64" "3.1.1"
         "1zniacwn5f5c3161n8zx1p5zra68k82havbxnym598w2caj3hh0b"
         "node_modules/@koromix/koffi-linux-x64")
   (list "@mixmark-io/domino" "2.3.0"
         "0drnpm5dj430qdk09djd1wl86mvnng1dpsq3g9davi32p3y7wa3p"
         "node_modules/@mixmark-io/domino")
   (list "@modelcontextprotocol/client" "2.2.0"
         "0j0l3gnkzag5cx74xy4xdfrsq78sxnlqa5j5agl5a812bw2cjwq3"
         "node_modules/@modelcontextprotocol/client")
   (list "@modelcontextprotocol/core" "2.2.0"
         "1j4dpj59b7snam59b96gfi0f7c5a0hchqhl988h5nfvdnia1nhgb"
         "node_modules/@modelcontextprotocol/core")
   (list "@modelcontextprotocol/server" "2.2.0"
         "0jhphj09f25zf4y8cbj1wsx09cb48gma3g8qxcn909wgg93xi6c3"
         "node_modules/@modelcontextprotocol/server")
   (list "@opentelemetry/api" "1.9.1"
         "1liwcywxmyr0f8byvpdxwgm9h8ax74d16jngfczd5b3m8ypazqhi"
         "node_modules/@opentelemetry/api")
   (list "@opentelemetry/api-logs" "0.222.0"
         "0b3b50778rhddynrb7knagynhzlfwi1mhwv457j7df5b9g9c812p"
         "node_modules/@opentelemetry/api-logs")
   (list "@opentelemetry/core" "2.11.0"
         "1hgkpq0d02ll9gks5sbsz4dyxjrz4x9k7kxsh725mpx1s9cfm3q0"
         "node_modules/@opentelemetry/core")
   (list "@opentelemetry/otlp-exporter-base" "0.222.0"
         "01nbs22xmg2j6bhi4qgn8bkb1hbcdkkrkc8028jggrldlh4140ba"
         "node_modules/@opentelemetry/otlp-exporter-base")
   (list "@opentelemetry/otlp-transformer" "0.222.0"
         "1mbww2ha3hmn6nrl6azxpw1sbdlwhni3gmlsdn8pck28mcrhhb39"
         "node_modules/@opentelemetry/otlp-transformer")
   (list "@opentelemetry/resources" "2.11.0"
         "155jjr1hggb6x5rf2ijbj410frda5dnl71ls0x16q57clh17j05g"
         "node_modules/@opentelemetry/resources")
   (list "@opentelemetry/sdk-logs" "0.222.0"
         "095pvmq4a02rpsa1krk9d93f1z7fsfqzr98kx0vqnjjlmwdwzlq0"
         "node_modules/@opentelemetry/sdk-logs")
   (list "@opentelemetry/sdk-metrics" "2.11.0"
         "0zwgqpc6s2kgrf5b9xdb6gqjr6kxjqh3lww0qvyafbbx7ycnrx2x"
         "node_modules/@opentelemetry/sdk-metrics")
   (list "@opentelemetry/sdk-trace" "2.11.0"
         "1nzh71r4ir5k5ykg15jmnvga3bnc005hxpf0xrn1i9nsxn15wwld"
         "node_modules/@opentelemetry/sdk-trace")
   (list "@opentelemetry/semantic-conventions" "1.45.0"
         "1zjmx26d8m9vrfrxjdlsf931h4jgxz1pizrqgjzzkvviaymk82cg"
         "node_modules/@opentelemetry/semantic-conventions")
   (list "@protobufjs/aspromise" "1.1.2"
         "06f1w67bgnw3zr7hbhv0yfbzz5mwbqsnc1jyri5zmwh9ha5qfh80"
         "node_modules/@protobufjs/aspromise")
   (list "@protobufjs/base64" "1.1.2"
         "0shs0f28zn7q7vprwlh6kzfrnmsg2h94rhyzii3i4ma4w7k6wznn"
         "node_modules/@protobufjs/base64")
   (list "@protobufjs/codegen" "2.0.5"
         "009sl5cds5r1ikixc091pib9mvysiscl3a2h4hxa5jqv4b8zxfi0"
         "node_modules/@protobufjs/codegen")
   (list "@protobufjs/eventemitter" "1.1.1"
         "0z3r58vyqxn745pq700l9w1l1gif6n785ldd3lf7fbh6ny6bjdjm"
         "node_modules/@protobufjs/eventemitter")
   (list "@protobufjs/fetch" "1.1.1"
         "0s3jicdxhgqjsrdi18qvpgvp6fzbiqsz4f82ig1y3g6ycaf1sj2l"
         "node_modules/@protobufjs/fetch")
   (list "@protobufjs/float" "1.0.2"
         "0bbivv9vgs7myqayb6akklb35470lvkahlidc1abg09jsl9ddcr0"
         "node_modules/@protobufjs/float")
   (list "@protobufjs/path" "1.1.2"
         "131jr8ykzasqh4hjg7r15mnyirxqafxs4da5fgakcg0p23llwdnc"
         "node_modules/@protobufjs/path")
   (list "@protobufjs/pool" "1.1.0"
         "00r7ffp1skf16ad4dzl2z2ffzhrwl3vyj6mzqb8wgll2fb9dn8gp"
         "node_modules/@protobufjs/pool")
   (list "@protobufjs/utf8" "1.1.2"
         "0zfa7ymbgkz6wwwi90yaxh1k3qrhchff4ns138sx8lxvwm4cwasi"
         "node_modules/@protobufjs/utf8")
   (list "@sec-ant/readable-stream" "0.4.1"
         "19jxad9wmfj36zyvpick8wdb6hrnzx9r4w893gqgvrrqd54xhm7w"
         "node_modules/@sec-ant/readable-stream")
   (list "@sindresorhus/is" "7.2.0"
         "0m5fvvpy3dc3i4zafd8zkz770p4cjp727jy4z1x6dg2ww64ym8iw"
         "node_modules/@sindresorhus/is")
   (list "@sindresorhus/merge-streams" "4.0.0"
         "1ggy58pn5rwvswrxgn0dkg1brm6md3nkzciqxdc8mplqgzmbpqsn"
         "node_modules/@sindresorhus/merge-streams")
   (list "@smithy/core" "3.43.3"
         "164h6wlgqbzzcsnbw83wdcbxmylr0vx65cl1gknzg6rig1515j47"
         "node_modules/@smithy/core")
   (list "@smithy/credential-provider-imds" "4.6.0"
         "1n3gjw7wqr87mnb9zac6b45bra50s204dghlb8q0khr29iw0a7ba"
         "node_modules/@smithy/credential-provider-imds")
   (list "@smithy/fetch-http-handler" "5.8.1"
         "06a2zc3hxyn3x9lwjmrwplk0vnh7jmlls67ks08rsp22aimdpyw6"
         "node_modules/@smithy/fetch-http-handler")
   (list "@smithy/node-http-handler" "4.12.1"
         "1swfrzyf91lxpmzzqymvwplsh8nsi1dgpi7bbw4nvqfyzccmkl79"
         "node_modules/@smithy/node-http-handler")
   (list "@smithy/signature-v4" "5.7.6"
         "14kgi1j5dz8zx8xm1h0z34sbbsp0745vkqqlpdaj16zyhzmwbda3"
         "node_modules/@smithy/signature-v4")
   (list "@smithy/types" "4.21.0"
         "0gga0i2g377rpydvry4aj2ns9bazyb3bsq10ksfpd1ckpv9gv0rk"
         "node_modules/@smithy/types")
   (list "@standard-schema/spec" "1.1.0"
         "1byfgh3b6ngdj4vba2jw48bk9wl6gjqc7y2hshcba2i8prl75jx7"
         "node_modules/@standard-schema/spec")
   (list "@swc/helpers" "0.5.24"
         "0chfwl9q4b0y32b0yi2q4fi3dgjgcwkn3r6d7b8bnp0j8bjdhw9b"
         "node_modules/@swc/helpers")
   (list "@types/http-cache-semantics" "4.2.0"
         "0si8d9ad5sxflhq7cj292pf3kmmvb79p3awkn0qa158zmpcaswv5"
         "node_modules/@types/http-cache-semantics")
   (list "@types/node" "26.6.12"
         "1hkwvnr2nq986ci193j56cfy54q4x4458kjwifyx27hrna7jb5bg"
         "node_modules/@types/node")
   (list "@types/retry" "0.12.0"
         "1j7qm574gpf1favz78qzn79ky5g6xbflkwwz3f8wps51mdsxp5vw"
         "node_modules/@types/retry")
   (list "@vscode/ripgrep" "1.18.0"
         "0sch4j3s7ky7yyb54x51lfbh66idnn1na8hvf8asl776ifbwh4kd"
         "node_modules/@vscode/ripgrep")
   (list "@vscode/ripgrep-linux-x64" "1.18.0"
         "02aadf6rzqyvacg1axlykpls47kwf3byr7m0x672b74zw8jnxh4c"
         "node_modules/@vscode/ripgrep-linux-x64")
   (list "@xterm/addon-serialize" "0.14.0"
         "1yxvqm0w28j0j2zxfkv6l6b70al154n0iz738s21gin97n9918pr"
         "node_modules/@xterm/addon-serialize")
   (list "@xterm/headless" "6.0.0"
         "12npqip9wr7xjlvb7xbxm90wvbga8rvw3j2ppmnfzrvl2q5rgr07"
         "node_modules/@xterm/headless")
   (list "acorn" "8.19.2"
         "1a6by55jyww5cls1yl03l42a1bly670kgawkj5hxh6hf1y8k780v"
         "node_modules/acorn")
   (list "acorn-walk" "8.3.5"
         "1kgzsfj2lq2clmdyfy71k65fghgz6ihkr6lnnaprbb2qgirzzqjf"
         "node_modules/acorn-walk")
   (list "agent-base" "9.0.0"
         "17x8rcirms5s8d21m7ldrfzkn3nvx3c6prhxk54npy2gjb7gwq93"
         "node_modules/agent-base")
   (list "ajv" "8.20.0"
         "1cz7yr42yf4kb0znhwyxslqrxqcr2j5z0538zdgcrf5vjflb7w5j"
         "node_modules/ajv")
   (list "argparse" "2.0.1"
         "133jjyhcr25rf4vy7bca7x06dfmsyy819s1kbbyfc5c2zi3ki417"
         "node_modules/argparse")
   (list "base64-js" "1.5.1"
         "118a46skxnrgx5bdd68ny9xxjcvyb7b1clj2hf82d196nm2skdxi"
         "node_modules/base64-js")
   (list "bignumber.js" "9.3.1"
         "10ifa4ic5in9v44xgafclh1fxi5py4pyvamdp56gcrhf57m47agm"
         "node_modules/bignumber.js")
   (list "birpc" "4.2.0"
         "0vgbxgcwkzrgz5sj8h270r1wcnxwk89hpdc0y52b187m6xr24sby"
         "node_modules/birpc")
   (list "bowser" "2.15.1"
         "1ydd8882927nag6gbnr4f84rr73gn0b6nspdql6lr32rahj6qxb2"
         "node_modules/bowser")
   (list "brotli" "1.3.3"
         "096v5fggvvbm1849k7bcidi7s8i1zplik4cswkz9bpv3c87jcz1w"
         "node_modules/brotli")
   (list "buffer-equal-constant-time" "1.0.1"
         "0np7kzq65a7yvs7ch5vrhm6i9ayv7v3lqspdaiw3w422wdcm2icg"
         "node_modules/buffer-equal-constant-time")
   (list "bundle-name" "4.1.1"
         "1nink3irr7aaw9yrrpkb5mzkaw7yzgiyf968h2iq2ss5px9hs47n"
         "node_modules/bundle-name")
   (list "byte-counter" "0.1.0"
         "1gl2q906gzcardwjwbl63m31grmjvbvxh43r8p2rj2s31j2g1cbi"
         "node_modules/byte-counter")
   (list "bytes" "3.1.2"
         "10f5wgg4izi14lc425v7ljr1ayk28ycdjckfxpm4bnj0bankfpl3"
         "node_modules/bytes")
   (list "cacheable-lookup" "7.0.0"
         "1l4jrm1iw3a88b68q12jk6n9d0vbsl3852sakyrjzmjjdqwq2dwl"
         "node_modules/cacheable-lookup")
   (list "cacheable-request" "13.0.19"
         "09mp2fkyik65wp8djzj1qw3ns9w0kvakg5sibsfp32g17lachaj1"
         "node_modules/cacheable-request")
   (list "chokidar" "5.0.0"
         "1qzmyw8jg7gr3zj0f593phii9p4yqiy58g5b6g3q5r3ysnkpxl25"
         "node_modules/chokidar")
   (list "chownr" "3.0.0"
         "0q0k3cr7h7bmjxc85a2hji3ym47hgmgnbpl9v992451hlvdga92c"
         "node_modules/chownr")
   (list "clone" "2.1.2"
         "0gg90kb5jpm6bcmqfhvmfbx8dralysv5v9ph8b38a89ni9hkmxkx"
         "node_modules/clone")
   (list "commander" "15.1.0"
         "1psvqp0h27q0m9n8bgz2ni71nknqd248b253q64wil7n4jiid3rh"
         "node_modules/commander")
   (list "compressible" "2.0.18"
         "1mjr4010mlv5qim0n2by0gz5wiayscy7anaf712q19i4ha79syx5"
         "node_modules/compressible")
   (list "compression" "1.8.2"
         "19ip2l0r2rl4as0kp97q2bpj0hh2lgydph6g70w8sinn38q6rr0m"
         "node_modules/compression")
   (list "negotiator" "0.6.5"
         "0wlsf6mj18qzpcv3jypym1n35gkm2rhl1r8dkg367cs8iqdhzcsf"
         "node_modules/compression/node_modules/negotiator")
   (list "content-type" "2.1.0"
         "0n6pa2s08s6fibxay10y4lk5sb2bw32l5a9s4vfrcypqvpjqx827"
         "node_modules/content-type")
   (list "cross-spawn" "7.1.2"
         "00f1cipnj5w6kf3q2qziv4gaq5w2h16kqq33ml62ahrqxwx5a404"
         "node_modules/cross-spawn")
   (list "data-uri-to-buffer" "4.0.1"
         "18a22rwk14m78xxhh8kkqkhp9651ghpy3xrgavxjj2sxfwdjnx55"
         "node_modules/data-uri-to-buffer")
   (list "debug" "2.6.9"
         "160wvc74r8aypds7pym3hq4qpa786hpk4vif58ggiwcqcv34ibil"
         "node_modules/debug")
   (list "decompress-response" "10.0.0"
         "0xfb48c2pxyq7ayrr3g5gcdrdn17p5kpcjagf4bn08366mg645hv"
         "node_modules/decompress-response")
   (list "default-browser" "5.5.1"
         "09myy4lzx9mr19yr5vl3c5kazvmahpnz3mnxf2l4ddv5a0c9f692"
         "node_modules/default-browser")
   (list "default-browser-id" "5.0.1"
         "0ablblhrzy81aixklbvdvq5fzdybh33q1086vkk0sq8bv7hgp51w"
         "node_modules/default-browser-id")
   (list "define-lazy-prop" "3.0.0"
         "1da99k4vnnn9bxpgjniai8248bcf4w9cwyn7p3wlzii9l9kzxsdv"
         "node_modules/define-lazy-prop")
   (list "depd" "2.0.0"
         "19yl2piwl0ci2lvn5j5sk0z4nbldj6apsrqds3ql2d09aqh8m998"
         "node_modules/depd")
   (list "destroy" "1.2.0"
         "1a6gf6hn9zc4g6v3dqdcsc3v1n22qbv1s5xmdakljjgmdkl2gzcd"
         "node_modules/destroy")
   (list "detect-libc" "2.1.2"
         "09wlldyqvhf2w7q4xcch4xh6pvldy7c2vbx83m48dzvcq07yq397"
         "node_modules/detect-libc")
   (list "dfa" "1.2.0"
         "1b935a6x35pvn4rw723ps9pxzsnv2xdnk3q2jwnsmdks60xfp0fp"
         "node_modules/dfa")
   (list "diff" "9.0.0"
         "13xmnf3hr0qm51rz1ak2x381xmgi2d0dspg2frsn152mr4ivz65q"
         "node_modules/diff")
   (list "ecdsa-sig-formatter" "1.0.11"
         "1zj8r1gp6vg3as5d0qs2qsycn0qwwkjaaj5n7cn7f514zx6vjz28"
         "node_modules/ecdsa-sig-formatter")
   (list "ee-first" "1.1.1"
         "175r500n567a04qmswzw5hkgdnika3dvn63n284jlar2gvmyhj2i"
         "node_modules/ee-first")
   (list "encodeurl" "2.0.3"
         "1kv37a6g1v1x0rcqq69433g3pwc0p83s1rznx42bjn6m3p9bggh3"
         "node_modules/encodeurl")
   (list "escape-html" "1.0.3"
         "0rh35dvab1wbp87dy1m6rynbcb9rbs5kry7jk17ixyxx7if1a0d1"
         "node_modules/escape-html")
   (list "etag" "1.8.1"
         "1bqgznlsrqcmxnhmnqkhwzcrqfaalxmfxzly1ikaplkkm5w6ragn"
         "node_modules/etag")
   (list "eventsource" "3.0.7"
         "14hw12k1s7h7bdh5x7sdlx4ic9p4dw6mb7ppbafb6nbf36xx8qkw"
         "node_modules/eventsource")
   (list "eventsource-parser" "3.1.1"
         "1v9niv3704fq0s4l1dpkp2zxncpb9i0p6gny8yn7dspcdk5a1824"
         "node_modules/eventsource-parser")
   (list "execa" "10.2.1"
         "1ah29i3lvq2jlxhq2cbc7xlj0nxmvynlj4kgir0pq5mbi59sa5fc"
         "node_modules/execa")
   (list "extend" "3.0.2"
         "1ckjrzapv4awrafybcvq3n5rcqm6ljswfdx97wibl355zaqd148x"
         "node_modules/extend")
   (list "fast-deep-equal" "3.1.3"
         "13vvwib6za4zh7054n3fg86y127ig3jb0djqz31qsqr71yca06dh"
         "node_modules/fast-deep-equal")
   (list "fast-uri" "3.1.9"
         "0ppfm5ljwmjah3mkigahq7s14mvzc83fhf5dngksl40invvnfnjg"
         "node_modules/fast-uri")
   (list "fetch-blob" "3.2.0"
         "0lhcwk678vgadhilyfjmx5im77y55c52i37080icwzwplic0vgsa"
         "node_modules/fetch-blob")
   (list "fflate" "0.8.4"
         "0ln90q9i9h6yyf04jsjaxqpkwhqqkq8awq2ah7z8m9nnpcmjlx7v"
         "node_modules/fflate")
   (list "figures" "6.1.0"
         "1z0xwlwg029qbdrfvawjhh4b995px8b848qxc7sxv498fxf1byrh"
         "node_modules/figures")
   (list "fontkit" "2.0.4"
         "023sg69ifnppqr48a1k567jrg0bjf02ybzsbmcbcwgzkb98sk1pn"
         "node_modules/fontkit")
   (list "form-data-encoder" "4.1.0"
         "0wajiyv2pnggza5g7wmdlksm2am45z0hkpqfm2nsjmwa3swcz0fn"
         "node_modules/form-data-encoder")
   (list "formdata-polyfill" "4.0.10"
         "1sc7hip8lwxbz2jg2k0snyqqwb4s8087kdj11zyz0cza710kpxqz"
         "node_modules/formdata-polyfill")
   (list "fresh" "2.0.0"
         "1mvs4wihlr6bw05h7q12771qrkwrssm26bk80ysv4qjzn1x3j25d"
         "node_modules/fresh")
   (list "fuzzysort" "4.0.2"
         "0v0ldqmj1gr9pw5v7vwdixxl134y3gs4q4snir212mp098j57j7d"
         "node_modules/fuzzysort")
   (list "gaxios" "7.3.1"
         "174rd4f5jpx4axq1n3vqdl64wfi5w9hx8nvjkhpwj4ah8cxlr723"
         "node_modules/gaxios")
   (list "agent-base" "7.1.4"
         "0zmmkk3xhnkwb6djnvri7zyxllsdz5aa5w83x7afi959d0badm3x"
         "node_modules/gaxios/node_modules/agent-base")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/gaxios/node_modules/debug")
   (list "https-proxy-agent" "7.0.6"
         "1q603cjw6z348j2i7k7s5zb3kp91hi9lml298bv84214wpl8j3wn"
         "node_modules/gaxios/node_modules/https-proxy-agent")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/gaxios/node_modules/ms")
   (list "gcp-metadata" "8.1.2"
         "156v633mndhk6r6c7102idkkdian7irr3lpca90hfp3md34g5hzr"
         "node_modules/gcp-metadata")
   (list "get-stream" "9.0.1"
         "1ii445ia39i2qlcavinywlw0qx9k3ggkcabps00qzqqcfdnnyrwf"
         "node_modules/get-stream")
   (list "google-auth-library" "10.9.1"
         "0yijnnlxqhw8iypc3jqpr7923f6nb0j7g8cfb9w2gsi8ajw315a9"
         "node_modules/google-auth-library")
   (list "google-logging-utils" "1.1.3"
         "1g8bjykjsax507xazrgsz23qspq2237c1hkgfaz98grk9q6ir4is"
         "node_modules/google-logging-utils")
   (list "got" "14.6.6"
         "0xiisawzzh3rdfnsaj2k4kzzpzfakg6q2fjgzd8qz93v98x6q89j"
         "node_modules/got")
   (list "hosted-git-info" "9.0.3"
         "0wxnrvdfn0sm0kfg3ama55xii7rsf3ak9jy2hb264qizb7x1rfmm"
         "node_modules/hosted-git-info")
   (list "http-cache-semantics" "4.3.0"
         "1vlkwlpzq9wh9vvbvxy2ik91cyir9df2n3igbvd58yaq25m1wpnp"
         "node_modules/http-cache-semantics")
   (list "http-errors" "2.0.1"
         "0qbc38g805qi9bcywg082sz8kdgxkq4fssgjlfcrc1xg3fqvnqmd"
         "node_modules/http-errors")
   (list "http-proxy-agent" "9.1.0"
         "0vd7jypljz7ak2zy5hlrgagq8qvxys3pvc6nhkg9pgpa6z2z3329"
         "node_modules/http-proxy-agent")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/http-proxy-agent/node_modules/debug")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/http-proxy-agent/node_modules/ms")
   (list "http2-wrapper" "2.2.4"
         "03gq3syd1bb0sz3w36c45a8pdmwgvgc5ic248z2ir8gx4lgfi3zp"
         "node_modules/http2-wrapper")
   (list "https-proxy-agent" "9.1.0"
         "1va0x7fvaa15xfnxk3zcbb5f8iymrdfkgklnhd76m48qsaw8cpzh"
         "node_modules/https-proxy-agent")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/https-proxy-agent/node_modules/debug")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/https-proxy-agent/node_modules/ms")
   (list "human-signals" "8.0.1"
         "1xnl55qynw3yl5q89bqchsf1nrasbjjv6v15c3gc6s9x07cpwfdj"
         "node_modules/human-signals")
   (list "inherits" "2.0.4"
         "1bxg4igfni2hymabg8bkw86wd3qhhzhsswran47sridk3dnbqkfr"
         "node_modules/inherits")
   (list "ipaddr.js" "2.5.0"
         "1hr6ls6ig4svfihz9zyiqw9zi61dl1jjf39gc5hvysf85klplvsq"
         "node_modules/ipaddr.js")
   (list "is-docker" "3.0.0"
         "1vnxw8y4p31nx66rbgxhd40jc5zx8akmcf7fpl3gy7n84l5hn8qs"
         "node_modules/is-docker")
   (list "is-in-ssh" "1.0.0"
         "0m6r0p35lv8prm60i7sivbz3606yhsbjv3s0pmqqvzjl33j9l5fd"
         "node_modules/is-in-ssh")
   (list "is-inside-container" "1.0.0"
         "0yz0fbbkypqsx5d5cls1ik8928zkqhwl2kcp4iv7bi2g8fw9bpnv"
         "node_modules/is-inside-container")
   (list "is-plain-obj" "4.1.0"
         "1xr1ws5y464sf7if4zrk0fjxws4p1xwwx05h541mdkdpg97qf7f7"
         "node_modules/is-plain-obj")
   (list "is-stream" "4.0.1"
         "06cd55gjr6kbjwr0hryvmkiqdac4cxf7lfmk42hllcnph7aarx5q"
         "node_modules/is-stream")
   (list "is-unicode-supported" "2.1.0"
         "0qnkzlhkxra98ahzbpcr0w3sd2h22wrffn26gg5zjbz61r0c09jr"
         "node_modules/is-unicode-supported")
   (list "is-wsl" "3.1.1"
         "1cifp5r1mabbd24d1b81xgnh7dy0js7vwnx3hyj6iry2jsbkzygh"
         "node_modules/is-wsl")
   (list "isexe" "2.0.0"
         "0nc3rcqjgyb9yyqajwlzzhfcqmsb682z7zinnx9qrql8w1rfiks7"
         "node_modules/isexe")
   (list "jose" "6.3.1"
         "1yzg88c3qwkxwn7mgfgxwyd4j9z4sb01snl0sanqcgp7ij3adwh2"
         "node_modules/jose")
   (list "js-tokens" "4.0.0"
         "0lrw3qvcfmxrwwi7p7ng4r17yw32ki7jpnbj2a65ddddv2icg16q"
         "node_modules/js-tokens")
   (list "js-yaml" "4.3.3"
         "0g7vc7vhqhvsks4gynvqbk5rjaw9fa3vyhkxfxqyg4k577nls858"
         "node_modules/js-yaml")
   (list "jsbi" "4.3.2"
         "13ipid9zf0f5iwjfnyjz656z7pnd95blkjpaf03hlh0gix41678k"
         "node_modules/jsbi")
   (list "json-bigint" "1.0.0"
         "1dh3z67vh5084b07y8sklacnidzrddkqjjbc3kz6rcygaclm0ksc"
         "node_modules/json-bigint")
   (list "json-schema-to-ts" "3.1.1"
         "0r639hff6d5z17lzkzqb0c8p1blpl97ssi7nx59qgjis8m74xwzn"
         "node_modules/json-schema-to-ts")
   (list "json-schema-traverse" "1.0.0"
         "08cvg5wysj4r0ax2lvhx7j74l7da8w75klz5pmsc57zj5mi24ch2"
         "node_modules/json-schema-traverse")
   (list "jwa" "2.0.2"
         "1lv6j6ljjdiqpld9mf9kxyi94q73s99vh96an9g5afrqma4gai5c"
         "node_modules/jwa")
   (list "jws" "4.0.1"
         "04ifx47v412kfslgqgl7shj9im3wivl3f2p3r0311kpq4yq5yfpd"
         "node_modules/jws")
   (list "keyv" "5.6.0"
         "1q776734yr255pp2aby789nz4hr4ak5x2hb14qsw3bfshdy2p66v"
         "node_modules/keyv")
   (list "koffi" "3.1.1"
         "05rvw2lhs2l2483hpysdz33ni1g1kgh9rws0zrnd2mfiynawpqyn"
         "node_modules/koffi")
   (list "long" "5.3.2"
         "09kbcinla92p75h69i90v5n730wxfaxl34z5r597vpvkcx33w0v8"
         "node_modules/long")
   (list "lowercase-keys" "3.0.0"
         "0w8fkm177ilnwxwvqv4r1xyisnalgv0y3fj0wz4v0w8jvj784mmc"
         "node_modules/lowercase-keys")
   (list "lru-cache" "11.6.6"
         "0rn95dw3hg8rvhggb67l3j6c9dpbcyxhqylbf29m1i8qwj1q8574"
         "node_modules/lru-cache")
   (list "mime-db" "1.54.0"
         "0864s7g498w1f95yvgq0ayqlgpb8x49jfb80qmcbvsnhcm70a89b"
         "node_modules/mime-db")
   (list "mime-types" "3.0.2"
         "1b6j7px7npv0gli3v249m5a1rc2m8x3qxxpva23zy0y3af1x579g"
         "node_modules/mime-types")
   (list "mimic-response" "4.0.0"
         "1ssc0ya79dym26l97r94qa91khyivn5jnww9p8cg9bkagr6hz4qd"
         "node_modules/mimic-response")
   (list "minipass" "7.1.3"
         "04kxs8if6f6vj9vkhhrnzp3y58fls2300mlfr7yy6m9pfjz63b2j"
         "node_modules/minipass")
   (list "minisearch" "7.3.0"
         "0xa25m2cabn51fhy0yp27ipd8mg12zassc8xr78ks21qgxah8qha"
         "node_modules/minisearch")
   (list "minizlib" "3.1.0"
         "1qz2xkdz5zpr70z4g79pwb3ipxv81i4kfiv5y1qxswl1c4ljxgwr"
         "node_modules/minizlib")
   (list "ms" "2.0.0"
         "1jrysw9zx14av3jdvc3kywc3xkjqxh748g4s6p1iy634i2mm489n"
         "node_modules/ms")
   (list "negotiator" "1.1.0"
         "1m6fj8fixhv6hcjnfipsal14h82zh6ipzjgaln4r39lyna1s5b84"
         "node_modules/negotiator")
   (list "node-addon-api" "7.1.1"
         "10hzqyn8vxz16gmh4hwdxzw3kn83krkypc0wgb8hqz4pbb8ma15i"
         "node_modules/node-addon-api")
   (list "node-addon-native-custom-loader" "0.1.10"
         "13vmb2nk24sr3ffwlgwnfbk89fxhq44dkq8k271kazz6bx0gb1j9"
         "node_modules/node-addon-native-custom-loader")
   (list "node-addon-require-builtin" "0.1.10"
         "0n7fp8608mdsrszjnmjwd90isgabxfqn86pc999v7qslr2fn2hdy"
         "node_modules/node-addon-require-builtin")
   (list "node-addon-require-builtin-linux-x64-gnu" "0.1.10"
         "0390xnjwln9b32i0n6zywprmngw7q87n6vcqwiapj9amszy7klrp"
         "node_modules/node-addon-require-builtin-linux-x64-gnu")
   (list "node-domexception" "1.0.0"
         "0wf9c2mxlzvr2cjwdlg1kgml40idsdyccaswp03pi2ch909k98pb"
         "node_modules/node-domexception")
   (list "node-fetch" "3.3.2"
         "1ardip9x9gicwpbpv1nqw7f8cdngcg0ydy2l9dmjg3rz6q7gjnk1"
         "node_modules/node-fetch")
   (list "node-pty" "1.2.0-beta.15"
         "1ic95zycsd9qvajh777ljlk5hxjm2cni590pcbvyyxg07w6chjhi"
         "node_modules/node-pty")
   (list "normalize-url" "8.1.1"
         "0isjqkfk0mcz4hccnvd7036v1p3pxxhiaq5lw3bba6459jgq98kk"
         "node_modules/normalize-url")
   (list "npm-run-path" "6.0.0"
         "1pwdj6ghn661hpb4clp3bd5p4lmgcwdz484dkyjg4vm4wfikl5l2"
         "node_modules/npm-run-path")
   (list "path-key" "4.0.0"
         "19s9y2rp8b9wvbccpawvx895d69pam72r1vdvgma51h9k8n9m8mf"
         "node_modules/npm-run-path/node_modules/path-key")
   (list "on-finished" "2.4.2"
         "108sbpq5qy0g880wglwl1sr5fls1lib5skxvfp9dzwg9ajhcrxy9"
         "node_modules/on-finished")
   (list "on-headers" "1.1.0"
         "0962avqk7n8jxzghmi2q8h3wabr5riwvnlln4bs44m4n95wlf897"
         "node_modules/on-headers")
   (list "open" "11.0.4"
         "0740ci54m96m8v17v4mag560xynq8qmzx0dyjcvp0waxglsbjn25"
         "node_modules/open")
   (list "openai" "7.59.0"
         "1afvlip452zb8xvxmcb2ica8xqn7a4l06av20afgqznix35fl7bz"
         "node_modules/openai")
   (list "p-cancelable" "4.0.1"
         "1fbcmr8hinjjfg0ckn01g78pk5vbxpcj1q6cqkvhgrnrflp97hz0"
         "node_modules/p-cancelable")
   (list "p-limit" "7.3.3"
         "1xrj4im7p3x7fgg6kzj6a8kpg65spjpcxzw9x9zlbcidp0q21pmf"
         "node_modules/p-limit")
   (list "p-retry" "4.6.2"
         "0n5mgwrr69i01n5y8ah793dcyphjcrmbw7jzx3lj0cfyhjs2n491"
         "node_modules/p-retry")
   (list "pako" "0.2.9"
         "17ydqdhy9g76ppkbg0lgkk9837vkpga6gzw8w0m04mfinzqik4sa"
         "node_modules/pako")
   (list "parse-ms" "4.0.0"
         "0s7vnwlhl2513zvff5f21qml9yz3ds24z6gyz4k9vkbv7wcpxg5b"
         "node_modules/parse-ms")
   (list "parseurl" "1.3.3"
         "06h2bx1rilkdir3v9jlg94r1q2fn895s0vxjjs0wx5z027x4pvsn"
         "node_modules/parseurl")
   (list "partial-json" "0.1.7"
         "08k35xv5dhx2k0mlamp1yl5qzyfrjrvw6d2gl8ngn9fwdznzxsih"
         "node_modules/partial-json")
   (list "path-key" "3.1.1"
         "14kvp849wnkg6f3dqgmcb73nnb5k6b3gxf65sgf0x0qlp6n9k2ab"
         "node_modules/path-key")
   (list "pend" "1.2.0"
         "0zvd8cli24vpvgsf9ldmm5ibivmx02njp2d9a85p3px94ndjfbx1"
         "node_modules/pend")
   (list "picocolors" "1.1.1"
         "1nc2z3w16wpz2840srcwyxd747khwfvh66yigyrpwywn0wldpbnk"
         "node_modules/picocolors")
   (list "picomatch" "4.0.7"
         "1a20wz4mq49bigbh7dszhyaxz7d6358gv521izy9zgfdwcxlcyv9"
         "node_modules/picomatch")
   (list "pkce-challenge" "5.0.2"
         "1ilxf1mf5hgm3ngwnc17mv90x0kv1lrrflb4mwknz7hxjkrhpmy3"
         "node_modules/pkce-challenge")
   (list "powershell-utils" "0.2.1"
         "0x97l9agkdxxnvb53b4f7sbkqf1vz9p1x9a9hq0q6h1qjr78fy9j"
         "node_modules/powershell-utils")
   (list "pretty-ms" "9.3.1"
         "0ns7yk4my8c6dqpcgr9bnqv10mq1dc23p1dk8klz0pl6x3s3q1n0"
         "node_modules/pretty-ms")
   (list "protobufjs" "7.6.6"
         "1zkdxclaj4cnznfahypp12qzykgi0zqyx9kd74kmsl3b0jrl20nz"
         "node_modules/protobufjs")
   (list "proxy-agent-negotiate" "1.1.0"
         "15qrra5km7sjly0mjs8q6r32w19sdn3ij779mzzv1a41sgaj7v3f"
         "node_modules/proxy-agent-negotiate")
   (list "quick-lru" "5.1.1"
         "1prmggnyx8kw2f4fxbqpaj9hnlpkxaydmkgrvi7qv8h9la25i0xr"
         "node_modules/quick-lru")
   (list "range-parser" "1.3.0"
         "1bhgiw8k39icavl8qkyzj6q8pbrkwzlmc0k86aqqhryvfb09xdsi"
         "node_modules/range-parser")
   (list "readdirp" "5.1.1"
         "19fm2ijz7kd44ifq0v9cbfkrkgka5ma5cjjf316a2pkijy0nhnlk"
         "node_modules/readdirp")
   (list "require-from-string" "2.0.2"
         "10ldp2bzb86czf47kmvirn9x2976yh6g0my7l1spg3whcm4llsfb"
         "node_modules/require-from-string")
   (list "resolve-alpn" "1.2.1"
         "0853fjjwl8as4px6mh6fcs59mnk4l5f4g7yl7pig0m9s72w4z5zx"
         "node_modules/resolve-alpn")
   (list "resolve.exports" "2.0.4"
         "0qyp7yvj3lyj6jk1xddps5sw4kc4wzhjkd9p7m7lpz82k6pysbps"
         "node_modules/resolve.exports")
   (list "responselike" "4.0.2"
         "0lhcnmivmx02bah63n9mf1bw3qc8nrv3r2xc1vwnq96ds4cwribq"
         "node_modules/responselike")
   (list "restructure" "3.0.2"
         "0hab2da45dfvciakkmp0hc0mdpa2969dwsyj95k609lk5svrbhhi"
         "node_modules/restructure")
   (list "retry" "0.13.1"
         "1140kg3sia3i6fi3bzpypam1gysa7i3szdyci3l7am44br2dh8bm"
         "node_modules/retry")
   (list "rrule" "2.8.1"
         "02rhrir83p0fx7jd7m1cyvaqimcgniglvq8bjpfgwfg79n5vcgj1"
         "node_modules/rrule")
   (list "run-applescript" "7.1.0"
         "17ccrallz3df13sh6pdkpfcni3i3gharlzh236qxd85a2xqwx6nj"
         "node_modules/run-applescript")
   (list "safe-buffer" "5.2.1"
         "1s5kvjpwqsc682zcy71h9c6pxla21sysfwj270x6jjkca421h62x"
         "node_modules/safe-buffer")
   (list "saxes" "6.0.0"
         "1nwn5r953v568imgl8zz9bkr1ra67zkbilk5qdsx3jqwpvxm5pqw"
         "node_modules/saxes")
   (list "semver" "7.8.6"
         "1gvirlhhqd90i2jlj11zq5kibmjxnbi6xhf60c25s7lb9qr4qn66"
         "node_modules/semver")
   (list "send" "1.2.1"
         "0wn46l21fl21yf5abnx3yr6fr2kq4cxm7ggf5g5xs8yx2srly9gs"
         "node_modules/send")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/send/node_modules/debug")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/send/node_modules/ms")
   (list "serve-static" "2.2.1"
         "0hszcbfcncifwgxk060jy1andx4b7pzjbvig40cfnwlknlmzgm1n"
         "node_modules/serve-static")
   (list "setprototypeof" "1.2.0"
         "1qnzx8bl8h1vga28pf59mjd52wvh1hf3ma18d4zpwmijlrpcqfy8"
         "node_modules/setprototypeof")
   (list "sharp" "0.35.5"
         "1b592hhdm5val7ywbn0ycp27jpfd4qcs794cjf1w7x88ngkbnsrv"
         "node_modules/sharp")
   (list "shebang-command" "2.0.0"
         "0vjmdpwcz23glkhlmxny8hc3x01zyr6hwf4qb3grq7m532ysbjws"
         "node_modules/shebang-command")
   (list "shebang-regex" "3.0.0"
         "13wmb23w5srjpn9xx1c85yk5jbc5z9ypg0iz33h6nv5jdnmapnzy"
         "node_modules/shebang-regex")
   (list "shell-quote" "1.12.0"
         "19lqg1014hxd9avw6yl521qsdarwm21f9qz8hbvmymm0i9f2knrw"
         "node_modules/shell-quote")
   (list "sherpa-onnx-linux-x64" "1.13.8"
         "0b1ir72i5nz2dl4102bcc509l8ick8z48dbsla68b9axhb6ina8k"
         "node_modules/sherpa-onnx-linux-x64")
   (list "sherpa-onnx-node" "1.13.8"
         "1wghl7krynpa1ggamwgy5gfx6gy3zsd9272wrblvcl6r325pnanv"
         "node_modules/sherpa-onnx-node")
   (list "signal-exit" "4.1.0"
         "15dpm2y84hd7ybqy89raj6xza56dfj92i1vkad0sdxpc26l5hfwx"
         "node_modules/signal-exit")
   (list "smol-toml" "1.9.1"
         "0wmixyz66cpp5qdp2k3x0x32d91symy086dycr1jmhhq34pkkj2a"
         "node_modules/smol-toml")
   (list "ssh-config" "5.3.0"
         "0il0xwa68j9dmg54nhp92wkh1gp5fjsc4ln29s7rr6pcx1n00ngx"
         "node_modules/ssh-config")
   (list "standardwebhooks" "1.4.2"
         "0n6076xjq4mlsblms2nw5jwia0yshdlc37c0b25kg1jaispyr6d8"
         "node_modules/standardwebhooks")
   (list "statuses" "2.0.2"
         "1q4zjhjprvhdjc32px6b4b0i3ffn1mbqygp7yilbb204f4j0m06a"
         "node_modules/statuses")
   (list "strip-final-newline" "4.0.0"
         "17lsqdpy1wgnxm2g5ln2a86zps09a6xadqxq56rqsmgl373zcjax"
         "node_modules/strip-final-newline")
   (list "tar" "7.5.24"
         "1xl53mbawsyfj5b5wpzi2rnz9rf05sql25r606yd2f88n5xhwwn6"
         "node_modules/tar")
   (list "tiny-inflate" "1.0.3"
         "0klgdanxyf1rl8gs1ckpw9z41aww4a0n8gh4mypgzr94jhrjp4vk"
         "node_modules/tiny-inflate")
   (list "toidentifier" "1.0.1"
         "021fp42m51qbqbqabwhxky8bkfkkwza65lqiz7d2gqwd91vwqvqq"
         "node_modules/toidentifier")
   (list "ts-algebra" "2.0.0"
         "0p669fivm6k85ip9n54rv6bh70lcalrv43l6jhp9bdqyv27rdhzl"
         "node_modules/ts-algebra")
   (list "tslib" "2.9.1"
         "02k782x297dqwiilc0vmgdcf5gwlmsvc2g24hsq63hqjnm3ax4l0"
         "node_modules/tslib")
   (list "turndown" "7.2.5"
         "02wfx6ciqaxhz25167j3788s928fi5qsqd2ph8jzv9h7dk9w34by"
         "node_modules/turndown")
   (list "type-fest" "4.41.0"
         "0cl98zyggxrvx5w8adbyr4wvg3l4fmzcqrgia8q1kjfxlvh6kqbx"
         "node_modules/type-fest")
   (list "undici" "8.12.4"
         "0vnfl1hlp443h2drfzqhalcmr3ggrx6b9ri3x1k3cqkl47dqq196"
         "node_modules/undici")
   (list "undici-types" "8.9.0"
         "1ikq7qx4grfa4k5pg93snwd2lzlxh7mki2mc1sr2245zri8phn1s"
         "node_modules/undici-types")
   (list "unicode-properties" "1.4.1"
         "0qlrhjjjz4mjlhgbrr45hb9falnnyiw3fbppij9xdi0jqxw89ynz"
         "node_modules/unicode-properties")
   (list "unicode-trie" "2.0.0"
         "1dffvsb50qy1wpcc3zpakgrv3rk9ggpbai6m5g25w3ar5427bfbx"
         "node_modules/unicode-trie")
   (list "unicorn-magic" "0.3.0"
         "13lh0rv0k0bafp02x2krzk7vdj3qjd3ng0qrfd7z4kqlczlbpgz4"
         "node_modules/unicorn-magic")
   (list "vary" "1.1.2"
         "0wbf4kmfyzc23dc0vjcmymkd1ks50z5gvv23lkkkayipf438cy3k"
         "node_modules/vary")
   (list "web-streams-polyfill" "3.3.3"
         "0m5v1r411b7vlziw4bgk1vxc8mkxbnklsq20bk9ylqq2vk9kiq8y"
         "node_modules/web-streams-polyfill")
   (list "which" "2.0.2"
         "1p2fkm4lr36s85gdjxmyr6wh86dizf0iwmffxmarcxpbvmgxyfm1"
         "node_modules/which")
   (list "which-command" "0.1.0"
         "1p9navjy2y8w7bffpgkd4a7y7qphx6ykihqg84c5c0423hq3rkly"
         "node_modules/which-command")
   (list "ws" "8.21.3"
         "1hrd1jn7vgi9f82x60bzkymf3gzrvii1f95rnm8cx4ap43pm8d6z"
         "node_modules/ws")
   (list "wsl-utils" "1.0.1"
         "1gpjqq6k5410fys3n73gi85a5arv0wvrvwxgpycazq2viimac3yh"
         "node_modules/wsl-utils")
   (list "xmlchars" "2.2.0"
         "1a3daxxjcy0p0qbxcqp6d9z6h1czsab5xabanyavvr33i4lh1ydx"
         "node_modules/xmlchars")
   (list "yallist" "5.0.0"
         "15ffxgcsvvq8yp4rxcqnacl84i012jpsbrmh6cqkpavwmgdl77bw"
         "node_modules/yallist")
   (list "yaml" "2.9.1"
         "1lz5kpawfrwc1sb196r3my21qnl06213f65mnw3s5f2rym6cbxjf"
         "node_modules/yaml")
   (list "yauzl" "3.4.0"
         "125sm0gm7404v1pna0plmklapc4j0jyvxhqgky2fajsx42ijz5pc"
         "node_modules/yauzl")
   (list "yocto-queue" "1.2.2"
         "1bhbd2ncrbx8ijmpfpwil87lzykr3fiwf4pvrsr1dg6g7wav3rv9"
         "node_modules/yocto-queue")
   (list "yoctocolors" "2.2.0"
         "0p3zgy88305bnmpiq9d69z2nhcsn85s4yf293j5s9m5w15223cxb"
         "node_modules/yoctocolors")
   (list "zod" "4.6.7"
         "166n05r9d8qg3w8yn3jvpmn562r7pr8wjgvrdql70cnrprax3vw4"
         "node_modules/zod")
))

(define %dsh-node-bin-links
  ;; (link target), both relative to the package directory, as npm
  ;; creates them in each node_modules/.bin.
  (list
   (list "node_modules/.bin/acorn" "../acorn/bin/acorn")
   (list "node_modules/.bin/anthropic-ai-sdk" "../@anthropic-ai/sdk/bin/cli")
   (list "node_modules/.bin/cordis" "../@deepseek-ai/cordis/bin.js")
   (list "node_modules/.bin/dsoffice" "../@deepseek-ai/libreoffice-kit/lib/cli.js")
   (list "node_modules/.bin/is-docker" "../is-docker/cli.js")
   (list "node_modules/.bin/is-inside-container" "../is-inside-container/cli.js")
   (list "node_modules/.bin/js-yaml" "../js-yaml/bin/js-yaml.js")
   (list "node_modules/.bin/node-which" "../which/bin/node-which")
   (list "node_modules/.bin/pi-ai" "../@earendil-works/pi-ai/dist/cli.js")
   (list "node_modules/.bin/semver" "../semver/bin/semver.js")
   (list "node_modules/.bin/which-command" "../which-command/cli.js")
   (list "node_modules/.bin/yaml" "../yaml/bin.mjs")
))

;; What the dsh package hands to its build: one download derivation per
;; tarball, named after the path it belongs at, and the name/path pairs that
;; tell the build where to unpack each one.
(define %dsh-node-inputs
  (map (lambda (spec)
         (match spec
           ((name version digest path)
            (cons (dsh-input-name path)
                  (dsh-npm-origin name version digest)))))
       %dsh-node-modules))

(define %dsh-node-install-plan
  (map (lambda (spec)
         (match spec
           ((_ _ _ path) (cons (dsh-input-name path) path))))
       %dsh-node-modules))
