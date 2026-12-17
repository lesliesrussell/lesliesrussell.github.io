;; GitHub Pages serves dist/404.html for any path it doesn't have.
`(Base (@ (title "Not found"))
   (section (@ (class "lost"))
     (h1 (@ (class "lost-n")) "404")
     (p (@ (class "lost-say")) "Nothing here. " (em "Dada would approve."))
     (a (@ (class "btn") (href ,(href "/"))) "Back to the front")))
