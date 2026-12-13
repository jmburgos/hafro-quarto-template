<!-- README.md is generated from README.Rmd. Edit README.Rmd. -->

# Hafró presentation template for Quarto

A Quarto reveal.js template for presentations at Hafrannsóknastofnun (Marine and Freshwater Research Institute, MFRI). It follows the institute's visual identity (logo, colours, tint scales and typography from the brand guide) and produces a single, self-contained HTML file that works offline.

**[See the demo deck](https://jmburgos.github.io/hafro-quarto-template/)**

![Examples of slides made with the template](images/preview.jpg)

## Quick start

In a terminal, make a folder for your talk and create the presentation from the template:

```bash
mkdir my-talk && cd my-talk
quarto use template jmburgos/hafro-quarto-template
quarto preview my-talk.qmd
```

Edit `my-talk.qmd`, and render with `quarto render my-talk.qmd` when you are done.

## Contents

1. [What you get](#what-you-get)
2. [Folder contents](#folder-contents)
3. [Requirements](#requirements)
4. [Starting a new presentation](#starting-a-new-presentation)
5. [Rendering and presenting](#rendering-and-presenting)
6. [Front matter options](#front-matter-options)
7. [Slide types](#slide-types)
8. [Text and layout helpers](#text-and-layout-helpers)
9. [Figures from R](#figures-from-r)
10. [Citations and references](#citations-and-references)
11. [Brand notes](#brand-notes)
12. [Customising the template](#customising-the-template)
13. [Troubleshooting](#troubleshooting)
14. [Maintaining the repository](#maintaining-the-repository)
15. [Licence](#licence)

## What you get

- A 16:9 canvas (1600 × 900) suited to modern projectors and screens.
- A blue title slide with the official wordmark in white, in Icelandic or English, plus a white alternative.
- Automatic blue section slides for every level-1 heading (`#`), with the wave emblem as a watermark.
- Clean content slides: condensed brand-style headings with a short blue accent bar, a small letter-spaced running header at top left, the page number at top right and the emblem at bottom right.
- Ready-made slide types: statement, inverse (dark), photo, panels and columns.
- Code blocks, tables, callouts and references styled to match.
- `theme_hafro()` and colour scales for ggplot2, so figures match the slides. The categorical palette has been checked for colour-vision deficiency.
- Fonts and logos embedded in the HTML file, so decks look the same on any computer and need no internet connection.

## Folder contents

```
hafro-quarto-template/
├── _extensions/hafro/        the template itself
│   ├── _extension.yml        format defaults (size, logo, transitions, ...)
│   ├── hafro.scss            the theme: colours, typography, layouts
│   ├── hafro-fonts.css       embedded fonts (generated, do not edit)
│   ├── hafro.lua             section slides, title slide, logos
│   ├── title-slide.html      title slide layout
│   ├── hafro-after.html      small accessibility fix
│   ├── hafro.R               ggplot2 theme and colour scales
│   ├── img/                  official logos as SVG (blue and white)
│   └── licenses/             font licences (SIL OFL 1.1)
├── template.qmd              demo deck showing every slide type
├── references.bib            example bibliography
├── README.Rmd                these instructions (edit this one)
├── README.md                 the same instructions, generated from README.Rmd
├── CHANGELOG.md              what changed in each version
├── LICENSE                   MIT, with exclusions for logos and fonts
├── images/preview.jpg        picture used in this README
├── .github/workflows/        publishes the demo deck to GitHub Pages
├── .gitignore                files Git should not track
└── .quartoignore             files not copied into new talks
```

When you create a talk with `quarto use template`, only `_extensions/`, the demo deck and `references.bib` are copied. The files listed in `.quartoignore` stay behind.

**Where the extension ends up.** In this repository it is in `_extensions/hafro/`. When Quarto installs it from GitHub, it adds the account name, so in your talk's folder it is in `_extensions/jmburgos/hafro/`. The demo deck finds it in either place. Paths in these instructions use `_extensions/hafro/`; in a talk created from GitHub, read them as `_extensions/jmburgos/hafro/`.

## Requirements

- **Quarto** 1.4 or later. Check with `quarto --version`.
- **R** with the packages `knitr`, `rmarkdown` and `ggplot2`, if your slides contain R code.
- Recommended R packages: `ragg` (sharper figure text with the correct fonts) and `systemfonts` (lets `theme_hafro()` check whether Barlow is installed).
- For R figures to use the brand-style font, install **Barlow** and **Barlow Condensed** on your computer. They are free from Google Fonts (fonts.google.com/specimen/Barlow). With Homebrew on a Mac this may work: `brew install --cask font-barlow font-barlow-condensed`. The slides themselves do not need this, because their fonts are embedded.

```r
install.packages(c("knitr", "rmarkdown", "ggplot2", "ragg", "systemfonts"))
```

## Starting a new presentation

### Option A: create a new talk from the template (recommended)

Make an empty folder for the talk, go into it in a terminal, and run:

```bash
mkdir ~/talks/2027-01-cod-survey
cd ~/talks/2027-01-cod-survey
quarto use template jmburgos/hafro-quarto-template
```

Quarto asks for confirmation, then downloads the template from GitHub and copies the extension and the demo deck. The demo deck is renamed after the folder, here `2027-01-cod-survey.qmd`. Edit it, or delete its slides and keep the front matter.

If you have a local copy of the repository (for example without internet access), give its path instead:

```bash
quarto use template ~/path/to/hafro-quarto-template
```

### Option B: add the template to an existing folder or Quarto project

```bash
cd path/to/existing/folder
quarto add jmburgos/hafro-quarto-template
```

This only installs the extension, in `_extensions/jmburgos/hafro/`. Then set the format in your document:

```yaml
format: hafro-revealjs
```

### Option C: download by hand

On GitHub, use **Code > Download ZIP**, unzip it, and copy the `_extensions` folder next to your `.qmd` file. Then use `format: hafro-revealjs`.

### Updating a talk to a newer version of the template

Each talk carries its own copy of the extension in `_extensions/`, so existing talks never change when the template is updated. To update a talk, run this in the talk's folder and answer yes when asked to overwrite:

```bash
quarto add jmburgos/hafro-quarto-template
```

To use a specific release, add its tag, for example `quarto add jmburgos/hafro-quarto-template@v1.0.0`. Releases are listed in [CHANGELOG.md](CHANGELOG.md) and on the repository's Releases page.

## Rendering and presenting

In a terminal, from the talk's folder:

```bash
quarto preview mytalk.qmd   # live preview, reloads on save
quarto render mytalk.qmd    # produces mytalk.html
```

In RStudio or Positron, use the **Render** or **Preview** button. In Emacs, run the commands above from a shell or with `quarto-mode`.

The result is a single file, `mytalk.html`, with fonts, logos and figures inside it. Copy it to a USB stick, email it or put it on a shared drive, and open it in any modern browser (Chrome, Edge, Firefox or Safari).

### Keyboard shortcuts while presenting

| Key | Action |
|-----|--------|
| `→` / `Space` | next slide or fragment |
| `←` | previous slide |
| `F` | full screen |
| `S` | speaker view (notes, timer, next slide) in a separate window |
| `O` or `Esc` | overview of all slides |
| `B` or `.` | black screen pause |
| `M` | menu (slide list, tools) |
| `Alt` + click | zoom in on part of a slide |
| `E` | print view, for saving as PDF |

### Saving as PDF

There are two ways. DeckTape gives the most reliable result and can be scripted. The browser route needs nothing extra.

#### With DeckTape (recommended)

[DeckTape](https://github.com/astefanutti/decktape) is a command-line tool that opens the presentation in a headless browser and captures each slide as one PDF page. It gives more reliable results than printing from the browser: page size, backgrounds and fonts come out exactly as on screen, and it can be scripted.

It needs [Node.js](https://nodejs.org) 22.12 or later (on a Mac with Homebrew: `brew install node`). Install DeckTape once:

```bash
npm install -g decktape
```

Then, from the talk's folder, give it the template's slide size (1600 × 900):

```bash
decktape reveal --size 1600x900 mytalk.html mytalk.pdf
```

To try it without installing, use `npx decktape` instead of `decktape`. The first run downloads a browser, so it takes a minute.

| Option | Effect |
|--------|--------|
| `--size 1600x900` | Match the template's 16:9 canvas. Always use this |
| `--slides 1-5,8` | Export only some slides |
| `--fragments` | One page per fragment step, so incremental points build up over several pages. Without it (the default) each slide is one page, shown fully built |
| `--pause 1500` | Wait longer on each slide, in milliseconds (default 1000). Useful for slides with large figures |
| `--pdf-title "Title"` | Set the PDF's title metadata |
| `--screenshots` | Also save each slide as a PNG image (in `screenshots/`) |
| `--chrome-path <path>` | Use your installed Chrome instead of the downloaded browser |

Notes:

- Do not add `?print-pdf` to the address when using DeckTape. It captures slides one by one and the print view stops it from finishing.
- If a local file does not load properly, serve the folder and point DeckTape at the address instead: run `python3 -m http.server 8000` in one terminal and `decktape reveal --size 1600x900 http://localhost:8000/mytalk.html mytalk.pdf` in another.
- Without Node.js, DeckTape also runs with Docker:

    ```bash
    docker run --rm -t -v "$(pwd):/slides" ghcr.io/astefanutti/decktape reveal --size 1600x900 mytalk.html mytalk.pdf
    ```

- The template was tested with DeckTape 3.17.

#### From the browser

Open the HTML in Chrome, press `E` to switch to print view, then print to PDF with layout **Landscape**, margins **None** and **Background graphics** switched on. You can also add `?print-pdf` to the end of the address instead of pressing `E`.

## Front matter options

A typical header:

```yaml
---
title: "Cod distribution on the Icelandic shelf"
subtitle: "Results from the spring survey, 1996 to 2026"
author: "Julian M. Burgos"
institute: "Marine and Freshwater Research Institute"
event: "Málstofa Hafrannsóknastofnunar"
date: today
date-format: "D MMMM YYYY"
lang: en
format:
  hafro-revealjs:
    footer: "Hafrannsóknastofnun"
bibliography: references.bib
---
```

| Option | Values | Effect |
|--------|--------|--------|
| `title`, `subtitle` | text | Title slide headings |
| `author`, `institute` | text, or a list for several | Byline on the title slide |
| `event` | text | Small label above the title, for example the meeting or seminar |
| `date` | `today`, or a date such as `2027-01-15` | Shown in the byline |
| `date-format` | for example `"D MMMM YYYY"` | How the date is written |
| `lang` | `en` or `is` | Language of the wordmark on the title slide, the date and Quarto's labels (for example "Heimildir") |
| `hafro-title` | `blue` (default) or `light` | Blue or white title slide |
| `hafro-sections` | `true` (default) or `false` | Turn automatic blue section slides on or off |
| `hafro-watermark` | `true` (default) or `false` | Show the large emblem on title and section slides |
| `footer` (inside `format`) | text | Running header at top left. Shown in capitals. Leave it out for none |
| `bibliography`, `csl` | file paths | Citations, see below |

Any reveal.js option can be changed under `format: hafro-revealjs:`. Examples:

```yaml
format:
  hafro-revealjs:
    footer: "ICES WGDEC 2027"
    slide-number: false          # hide page numbers
    transition: none             # no fade between slides
    code-line-numbers: false     # no line numbers in code
    chalkboard: true             # draw on slides (note: not with embed-resources)
    embed-resources: false       # faster renders while drafting
```

## Slide types

Every `##` heading starts a new slide. A `---` line starts a slide without a title.

### Section slides

A level-1 heading becomes a blue section slide with the emblem watermark. Text below the heading appears as a short description.

```markdown
# Results {kicker="Part 2"}

What the survey shows
```

- `kicker` adds a small label above the heading.
- Add `{.plain}` to keep a level-1 heading as an ordinary white slide.
- Add your own `background-color` or `background-image` to override the blue.

### Ordinary slides

```markdown
## Survey design {kicker="Methods"}

- Bullets use the brand blue as markers
- Keep to three or four points per slide
  - Second-level points are smaller
```

`kicker` works on `##` slides too.

### Statement slide

For one number or one sentence: the thing you want people to remember.

```markdown
## {.statement}

[73%]{.big-number}

of stations had higher densities than in 2015.
```

The `##` line can hold a short label, for example `## Key finding {.statement}`.

### Inverse (dark) slide

```markdown
## Satellite view {.inverse}
```

A deep-blue slide with white text. Good for maps, satellite images and video. Use `theme_hafro_dark()` for figures on it.

### Photo slide

```markdown
## Bottom trawl survey {.photo background-image="img/trawl.jpg"}

[Photo: Name Surname]{.credit}
```

The photograph fills the slide. The title sits in a dark band at bottom left and the credit at bottom right. Use photographs of at least 1920 pixels wide and get permission for any photograph you did not take.

For a background without the title band, use `background-image` alone. Other useful attributes: `background-size="contain"`, `background-position="right"`, `background-opacity="0.4"`, `background-video="clip.mp4"`.

### Columns and panels

```markdown
## Two things side by side

:::: {.columns .v-center}
::: {.column width="55%"}
Text on the left.
:::
::: {.column width="45%"}
::: {.panel}
### Key result
A pale box with a title.
:::
:::
::::
```

- `.v-center` on the columns aligns them vertically.
- `{.panel}` gives a pale blue box. `{.panel .accent}` gives a solid blue box with white text.
- A heading inside a panel becomes the panel's title automatically.

### Figures and images

```markdown
## Map

![Survey stations in 2026.](img/map.png){fig-alt="Map of Iceland with 600 survey stations."}
```

- Add `.r-stretch` to make an image fill the rest of the slide: `![](img/map.png){.r-stretch}`.
- Always write alt text with `fig-alt`, especially for decks that will be shared or published.

### Incremental points and fragments

```markdown
::: {.incremental}
- Appears first
- Then this
:::

Some text, then [a later reveal]{.fragment}.
```

Use sparingly. Most talks are better without them.

### Speaker notes

```markdown
::: {.notes}
Remember to mention the 2019 gear change.
:::
```

Press `S` while presenting to see them.

### Callouts

```markdown
::: {.callout-note}
## Note
Text.
:::
```

Types: `callout-note`, `callout-tip`, `callout-important`, `callout-caution`, `callout-warning`.

### Code

Code chunks and code blocks get a pale background, a blue rule and a copy button. To show code without running it:

````markdown
```{r}
#| echo: true
#| eval: false
model <- glm(count ~ depth + temp, family = poisson, data = d)
```
````

Highlight lines with `#| code-line-numbers: "2-3"`.

### Tables

Markdown tables, `knitr::kable()` and `gt` tables all work. Numbers line up because the theme uses tabular figures. Keep tables short: six rows or fewer on a slide.

## Text and layout helpers

| Syntax | Result |
|--------|--------|
| `[text]{.muted}` | grey text |
| `[text]{.accent}` | blue text |
| `[text]{.highlight}` | amber highlighter stroke |
| `[text]{.small}`, `[text]{.tiny}` | smaller text |
| `[LABEL]{.kicker}` | small letter-spaced label |
| `[42]{.big-number}` | very large number |
| `::: {.panel}` | pale box |
| `::: {.panel .accent}` | solid blue box |
| `:::: {.columns .v-center}` | vertically centred columns |

## Figures from R

The first chunk of the demo deck loads the theme:

```r
hafro_r <- list.files("_extensions", pattern = "^hafro\\.R$",
                      recursive = TRUE, full.names = TRUE)
source(hafro_r[1])
if (requireNamespace("ragg", quietly = TRUE)) {
  knitr::opts_chunk$set(dev = "ragg_png")
}
```

Then:

```r
ggplot(d, aes(year, index, colour = area)) +
  geom_line(linewidth = 1) +
  scale_colour_hafro_d() +
  labs(x = NULL, y = "Survey index", colour = NULL) +
  theme_hafro()
```

### Functions

| Function | Use |
|----------|-----|
| `theme_hafro(base_size = 16, grid = "y", legend = "top")` | Main theme. `grid` can be `"y"`, `"x"`, `"xy"` or `"none"` |
| `theme_hafro_dark()` | For `{.inverse}` slides |
| `scale_colour_hafro_d()`, `scale_fill_hafro_d()` | Categorical, up to 6 groups. `other = TRUE` adds grey for an "Other" group |
| `scale_colour_hafro_c()`, `scale_fill_hafro_c()` | Sequential, pale to deep blue (abundance, depth, density) |
| `scale_colour_hafro_div(midpoint = 0)`, `scale_fill_hafro_div()` | Diverging, blue to grey to amber (anomalies, change) |
| `hafro_pal(n)` | The first `n` categorical colours, for base R or other packages |
| `hafro_cols` | Named brand colours, for example `hafro_cols["blue"]` |

### Categorical palette

| Order | Colour | Hex |
|-------|--------|-----|
| 1 | Hafró blue | `#0076a9` |
| 2 | Amber | `#c98015` |
| 3 | Indigo | `#5a5fb5` |
| 4 | Teal | `#3aaa98` |
| 5 | Plum | `#a8407a` |
| 6 | Olive | `#7f8f22` |
| Other | Hafró grey | `#5c6670` |

The colours are used in this fixed order, so the first group is always Hafró blue. The palette was checked with a colour-vision simulation: neighbouring colours stay distinguishable for the common forms of colour blindness. Teal is slightly light on white, so label teal lines directly or keep the legend. With more than six groups, combine the smallest into "Other" or use facets.

### Figure size

The default figure size is 10 × 5.6 inches at 200 dpi, which fills a slide under a title. Change it per chunk:

```r
#| fig-width: 6
#| fig-height: 5
```

When a figure is the only content under a slide title, Quarto stretches it to fill the remaining space automatically.

## Citations and references

1. Point `bibliography:` at a `.bib` file. To use your main bibliography, give its full path, for example `/Users/yourname/Documents/bibtex/references.bib`.
2. Optionally set a citation style with `csl:`, for example `/Users/yourname/.csl/apa.csl`. Styles can be downloaded from the [Zotero Style Repository](https://www.zotero.org/styles).
3. Cite with `[@halpern2008]`, `@halpern2008` or `[@halpern2008; @wickham2016]`.
4. End the deck with:

```markdown
## References

::: {#refs}
:::
```

If there are many references, add `{.scrollable}` to that slide or split them over two slides.

## Brand notes

From the institute's logo page and the brand guide (Hype, 2016):

- **Colours.** Blue, Pantone 7690 C, `#0076a9`. Grey, Pantone 431 C, `#5c6670`. The guide uses 100, 80, 60, 40, 20, 10 and 5 % tints of both. The theme uses these, plus a deep blue (`#003b55`) for dark slides.
- **Typography.** The brand typeface is **Gineso**: Condensed Bold for headings and Book for subtitles. Gineso is a commercial font, so it is not embedded. Instead the template uses the free, very similar **Barlow Condensed** for headings and **Barlow** for text. If Gineso is installed on the presenting computer, headings use it automatically.
- **Logo.** The SVG logos in `_extensions/hafro/img/` come from the official vector files. Do not stretch, recolour (other than blue or white) or rearrange them. Keep clear space around the logo. On blue backgrounds, use the white versions.
- **Imagery.** The guide uses calm, grey-blue sea and horizon photographs. Photo slides with such images fit the identity well.

## Customising the template

### Colours, fonts and spacing

Edit `_extensions/hafro/hafro.scss`. The `scss:defaults` section at the top holds all colours and sizes. For example, to make body text larger:

```scss
$presentation-font-size-root: 48px;
```

### Per-talk tweaks without touching the template

Create `custom.scss` next to your talk, then:

```yaml
format:
  hafro-revealjs:
    theme: [default, _extensions/jmburgos/hafro/hafro.scss, custom.scss]
```

Use `_extensions/hafro/hafro.scss` instead if you copied the extension by hand.

### Logos

The template looks for these files in `_extensions/hafro/img/`:

| File | Used for |
|------|----------|
| `emblem_blue.svg` | corner logo on content slides, watermark on the light title slide |
| `emblem_white.svg` | watermark on blue title and section slides |
| `wordmark_white_en.svg`, `wordmark_white_is.svg` | blue title slide |
| `wordmark_blue_en.svg`, `wordmark_blue_is.svg` | light title slide |
| `stacked_*.svg` | stacked versions, not used by default, available for your own slides |

To use the Icelandic and English wordmark side by side, or a project logo, replace or add files and adjust `title-slide.html`.

### Fonts

`hafro-fonts.css` contains the fonts as embedded data. Do not edit it by hand. To use other fonts, change `$hafro-font-display` and `$font-family-sans-serif` in `hafro.scss`, and either embed them in the same way or load them with an `@import` (which needs internet access when rendering).

## Troubleshooting

**An empty extra slide appears.** A heading inside a `:::` block (other than `.panel`) turns the block into a slide. Use bold text instead of a heading, or use `.panel`.

**Figures from R use the wrong font.** Install Barlow on your computer (see [Requirements](#requirements)), install the `ragg` package, and restart R.

**`theme_hafro` not found, or "cannot open the connection" when sourcing `hafro.R`.** The setup chunk cannot find `hafro.R`. Talks created from GitHub have it in `_extensions/jmburgos/hafro/hafro.R`, not `_extensions/hafro/hafro.R`. Use the setup chunk from the demo deck (it searches `_extensions/` for the file), and check that the talk is in the same folder as `_extensions`.

**Rendering is slow or the HTML file is large.** Embedding fonts, figures and logos makes the file larger (about 4 MB before figures). While drafting, set `embed-resources: false` under `format: hafro-revealjs:`. Switch it back before sharing.

**Equations do not show offline.** Maths uses MathJax, which is downloaded when rendering. Render once with an internet connection.

**Text runs off the slide.** Reduce the content, split the slide, or add `{.smaller}` or `{.scrollable}` to the heading.

**`chalkboard: true` gives an error.** The chalkboard plugin cannot be used together with `embed-resources: true`. Set `embed-resources: false` for that talk.

## Maintaining the repository

This section is for whoever looks after the template on GitHub.

### First upload

1. Create an empty repository called `hafro-quarto-template` under the `jmburgos` account on GitHub (no README, licence or `.gitignore`, because the folder already has them). Make it **public**, so `quarto use template` works without signing in.
2. In a terminal, from this folder:

    ```bash
    git init -b main
    git add .
    git commit -m "Hafró presentation template 1.0.0"
    git remote add origin https://github.com/jmburgos/hafro-quarto-template.git
    git push -u origin main
    ```

    With the GitHub CLI, steps 1 and 2 can be one command: `gh repo create jmburgos/hafro-quarto-template --public --source=. --push` (after `git init`, `git add` and `git commit`).

3. Turn on the demo page: on GitHub go to **Settings > Pages**, and under **Build and deployment** set **Source** to **GitHub Actions**. Then go to **Actions**, choose **Publish demo deck** and press **Run workflow** (later pushes publish automatically). After a few minutes the deck is at <https://jmburgos.github.io/hafro-quarto-template/>.
4. Mark the first release:

    ```bash
    git tag v1.0.0
    git push origin v1.0.0
    ```

    Optionally, create a release from the tag on GitHub (**Releases > Draft a new release**) and paste the matching part of `CHANGELOG.md`.

### Making changes

1. Edit the files, then test locally: `quarto render template.qmd` and open `template.html`.
2. If you change the instructions, edit `README.Rmd` (not `README.md`) and regenerate the Markdown version in R with `rmarkdown::render("README.Rmd")`. No chunks in the README are run, so this only reformats the text.
3. Increase `version:` in `_extensions/hafro/_extension.yml`, and add an entry to `CHANGELOG.md`. Use `1.0.1` for fixes, `1.1.0` for new features and `2.0.0` for changes that could break existing talks.
4. Commit, push, and tag the new version as in step 4 of [First upload](#first-upload).

The GitHub Action re-publishes the demo deck after every push to `main`. It installs R, ggplot2 and the Barlow fonts, so it also checks that the R parts of the template still work. If a run fails, the **Actions** tab shows the error.

### Regenerating the embedded fonts

`hafro-fonts.css` holds the fonts as base64 data, built from the [Fontsource](https://fontsource.org) packages `@fontsource/barlow`, `@fontsource/barlow-condensed`, `@fontsource-variable/jetbrains-mono` and `@fontsource-variable/source-sans-3` (Greek only), Latin and Latin Extended subsets. To change fonts, download the `.woff2` files from those packages, encode them with base64 into `@font-face` rules of the same form, and update the font names in `hafro.scss`.

### Logos

The SVG logos were extracted from the institute's official vector files (`Logo Hafro.pdf`, English and Icelandic). If the institute issues new logos, replace the files in `_extensions/hafro/img/` and keep the same names.

## Licence

The template's code and documentation are released under the [MIT licence](LICENSE), copyright Julián M. Burgos.

Two parts are excluded:

- The **Hafrannsóknastofnun logos and wordmarks** belong to the institute. They are included so that staff and collaborators can make presentations on its behalf. Do not use or modify them for anything else.
- The **fonts** (Barlow, Barlow Condensed, JetBrains Mono and Source Sans 3) are distributed under the SIL Open Font License 1.1. See `_extensions/hafro/licenses/`.
