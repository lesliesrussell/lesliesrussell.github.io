# lesliesrussell.github.io

My front page on the web, built with [chezstro](https://github.com/lesliesrussell/chezstro).
Live at **https://lesliesrussell.github.io/**.

```sh
just dev      # http://127.0.0.1:4321, live reload
just check    # link/alt-text check, then build into dist/
```

- **Featured repos:** edit the `chez-stack` and `machines` lists at the top of
  `src/pages/index.ss`. The last number in each row is how many of the grid's 6
  columns the card spans.
- **Look:** `src/styles/site.css`. Fonts (Fraunces, Big Shoulders Stencil
  Display, Rubik Mono One) are set in `chezstro.config.ss` and self-hosted.
- **Deploy:** pushing to `master` runs `.github/workflows/pages.yml`, which
  builds with chezstro and publishes to GitHub Pages.
