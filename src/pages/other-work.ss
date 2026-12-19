;; (name description [github-pages-url])
(define projects
  '(("dunk" "A Mason-inspired terminal UI for Homebrew, written in Rust."
     "//lesliesrussell.github.io/dunk/")
    ("CRiMe" "A local-first terminal CRM with custom schemas, relationship workflows, CSV imports, and an MCP server.")
    ("gike" "A Pubky client with a native TUI, JSON CLI, MCP server, and guided setup.")
    ("code-spider" "A CLI that indexes code, symbol references, and Git history to help developers and coding agents investigate a repository."
     "//lesliesrussell.github.io/code-spider/")
    ("verse" "A native writing app for songwriters and poets, with draft collections and a distraction-free editing mode."
     "//lesliesrussell.github.io/verse/")))

`(Base (@ (title "Other work")
          (description "Terminal tools, developer utilities, and writing software by Leslie Russell."))
   (section (@ (class "other-work") (aria-labelledby "other-work-title"))
     (h1 (@ (id "other-work-title")) "Other work")
     (ul (@ (class "other-work-list") (role "list"))
       ,@(map (lambda (project)
                (let ([name (car project)])
                  `(li
                     (h2 (a (@ (href ,(string-append "https://github.com/lesliesrussell/" name))) ,name))
                     (p ,(cadr project))
                     ,@(if (null? (cddr project)) '()
                           `((p (a (@ (href ,(caddr project))
                                     (aria-label ,(string-append name " project site"))) "Site ↗")))))))
              projects))))
