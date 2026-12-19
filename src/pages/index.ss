;; The front page: a poster, a manifesto, and the works in two movements.
;; To feature a different repo, edit the lists below:
;; (number name language slogan github-description look columns [github-pages-url])
;; look is one of paper, ink, red, blue, yellow; columns is how many of
;; the grid's 6 columns the card spans (make each row add up to 6).

;; Project sites share the Pages host but deploy separately. Network-path URLs
;; keep Chezstro from treating them as routes in this build.
(define chez-stack
  '(("01" "chez-wasm" "Rust" "Chez, in the browser."
     "Stock Chez Scheme 10.4.1 pb boot files, run by a Rust kernel natively and in WebAssembly."
     "ink" 4 "//lesliesrussell.github.io/chez-wasm/")
    ("02" "chun" "Rust" "One binary. All of Scheme."
     "A single-binary toolchain for Chez Scheme: run, test, packages, and self-contained builds."
     "yellow" 2 "//lesliesrussell.github.io/chun/")
    ("03" "chez-formats" "Scheme" "Parsers for the boring files."
     "TOML, dotenv, CSV and YAML for Chez Scheme."
     "paper" 3)
    ("04" "eryx" "Scheme" "An IDE that lives in the terminal."
     "A live terminal IDE for Chez Scheme."
     "blue" 3 "//lesliesrussell.github.io/eryx/")
    ("05" "chezstro" "Scheme" "You are standing inside it."
     "An Astro-style static site generator written in Chez Scheme. This page was built with it."
     "red" 6 "//lesliesrussell.github.io/chezstro/")))

(define machines
  '(("06" "dunk" "Rust" "Homebrew, with a face."
     "A Mason-inspired terminal UI for Homebrew, written in Rust."
     "yellow" 2 "//lesliesrussell.github.io/dunk/")
    ("07" "CRiMe" "Rust" "A CRM for people who hate CRMs."
     "A local-first terminal CRM with custom schemas, relationship workflows, CSV imports, and an MCP server."
     "paper" 2)
    ("08" "gike" "TypeScript" "Pubky, from the prompt."
     "A Pubky client with a native TUI, JSON CLI, MCP server, and guided setup."
     "ink" 2)))

(define (cards rows)
  (map (lambda (r)
         `(RepoCard (@ (n ,(list-ref r 0)) (name ,(list-ref r 1)) (lang ,(list-ref r 2))
                       (slogan ,(list-ref r 3)) (desc ,(list-ref r 4))
                       (look ,(list-ref r 5)) (span ,(list-ref r 6))
                       ,@(if (null? (list-tail r 7)) '()
                             `((page-url ,(list-ref r 7)))))))
       rows))

;; (headline explanation)
(define manifesto
  '(("Solve problems, don't create new ones."
     "Build purpose-built tools, not sprawling,
      generalized platforms.")

    ("Simplicity through disciplined engineering."
     "Refine relentlessly. Cut what isn't needed.
      Challenge every architectural decision.
      Sharpen the pencil until it has a point.")

    ("User ownership and freedom."
     "No unnecessary intermediaries between people
      and what is theirs. Privacy is inherent,
      not granted.")

    ("Technology fitness over popularity."
     "From each tool according to its ability,
      for each problem according to its need.")

    ("Engineering and aesthetics are inseparable."
     "Every interaction, every interface, and every
      architectural decision should be intentional.
      Beauty is not an afterthought.")

    ("Empowerment over dependency."
     "Build tools that extend human capability
      without diminishing human autonomy.
      Independence and interoperability first.")))

`(Base (@ (title "Leslie Russell")
          (description "Leslie Russell builds languages, toolchains and terminal machines: Chez Scheme from the browser to the static site, and Rust tools for the terminal."))

   ;; I. The poster
   (section (@ (class "hero") (aria-labelledby "name"))
     (div (@ (class "wedge") (aria-hidden "true"))
       (span (@ (class "disc")))
       (span (@ (class "blade"))))
     (h1 (@ (id "name") (class "name"))
       (span (@ (class "name-1")) "Leslie")
       (span (@ (class "name-2")) "Russell"))
     (p (@ (class "stamp")) "Builds" (br) "tools" (br) "in the" (br) "dark")
     (p (@ (class "hero-lede"))
        "Languages, toolchains and terminal machines. "
        (em "Mostly in parentheses,") " sometimes in Rust, "
        "always with the lights low and the compiler loud.")
     (p (@ (class "scatter") (aria-hidden "true"))
       (span (@ (class "s1")) "(λ")
       (span (@ (class "s2")) "run")
       (span (@ (class "s3")) "build")
       (span (@ (class "s4")) "ship)")))

   ;; II. The manifesto
   (section (@ (id "manifesto") (class "manifesto") (aria-labelledby "m-h"))
     (h2 (@ (id "m-h") (class "label")) "Manifesto, in six points")
     (ol ,@(map (lambda (m) `(li (div (p (@ (class "m-head")) ,(car m)) (p (@ (class "m-why")) ,(cadr m))))) manifesto)))

   ;; III. The works
   (section (@ (id "works") (class "works") (aria-labelledby "w-h"))
     (h2 (@ (id "w-h") (class "works-h")) (span "The") (span "Works"))
     (p (@ (class "works-lede"))
        "Eight repositories in two movements. Read the first one in order: "
        "each piece stands on the one before it, and the last one built this page."))

   (section (@ (class "movement movement--red") (aria-labelledby "mv1"))
     (header (@ (class "mv-head"))
       (span (@ (class "mv-roman") (aria-hidden "true")) "I")
       (h2 (@ (id "mv1") (class "mv-title")) "The Chez Scheme stack")
       (p (@ (class "mv-note")) "From the WebAssembly kernel up to the website, one language all the way."))
     (div (@ (class "grid")) ,@(cards chez-stack)))

   (section (@ (class "movement movement--blue") (aria-labelledby "mv2"))
     (header (@ (class "mv-head"))
       (span (@ (class "mv-roman") (aria-hidden "true")) "II")
       (h2 (@ (id "mv2") (class "mv-title")) "Terminal machines")
       (p (@ (class "mv-note")) "Full-screen tools for the black rectangle where real work happens."))
     (div (@ (class "grid")) ,@(cards machines))))
