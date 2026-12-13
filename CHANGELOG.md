# Changelog

## 1.1.0 (2026-12-13)

- Text is 20% smaller: `$presentation-font-size-root` is now 35px (was 44px).
  All other sizes scale from it.
- Images and figures are centred on the slide, with their captions. Images in
  a column are centred within the column; images inside a line of text are
  unchanged.

## 1.0.1 (2026-12-13)

- Fix: the demo deck could not find `hafro.R` in talks created with
  `quarto use template jmburgos/hafro-quarto-template`, because Quarto installs
  the extension in `_extensions/jmburgos/hafro/`. The setup chunk now searches
  `_extensions/` for the file.
- README: explain where the extension is installed, and the matching paths.

## 1.0.0 (2026-12-13)

First public version.

- 16:9 reveal.js format `hafro-revealjs` following the Hafró brand guide
  (colours, tint scales, condensed headings, running header).
- Blue or light title slide with official wordmark in Icelandic or English.
- Automatic section slides with the wave emblem as a watermark.
- Statement, inverse, photo, panel and column layouts.
- Embedded fonts (Barlow, Barlow Condensed, JetBrains Mono) and SVG logos, so
  decks are single self-contained HTML files.
- `theme_hafro()`, `theme_hafro_dark()` and colour scales for ggplot2, with a
  categorical palette checked for colour-vision deficiency.
- Demo deck published with GitHub Pages.
