;; One repository as a poster block: a big numeral, the name, a slogan,
;; the GitHub description and links. `look` picks the colour and tilt.
(define-component (RepoCard n name lang slogan desc [look "paper"] [span 2] [page-url #f])
  (let ([url (string-append "https://github.com/lesliesrussell/" name)])
    `(article (@ (class ,(class-list "card" (string-append "card--" look) (format "span-~a" span))))
       (span (@ (class "card-n") (aria-hidden "true")) ,n)
       (p (@ (class "card-lang")) ,lang)
       (h3 (@ (class "card-name")) (a (@ (href ,url)) ,name))
       (p (@ (class "card-slogan")) ,slogan)
       (p (@ (class "card-desc")) ,desc)
       (div (@ (class "card-links"))
         (a (@ (class "card-link") (href ,url) (aria-label ,(string-append name " on GitHub"))) "Source ↗")
         ,@(if page-url
               `((a (@ (class "card-link") (href ,page-url)
                       (aria-label ,(string-append name " project site"))) "Site ↗"))
               '())))))
