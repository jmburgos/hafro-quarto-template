# Maintaining the repository

Notes for whoever looks after the [Hafró presentation template](README.md) on GitHub. Users of the template do not need any of this.

## First upload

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

    Do this before the workflow first runs. Without it, the `build` job succeeds but the `deploy` job fails with "Failed to create deployment (status: 404)", and the demo link shows a 404 page. If that happens, switch Pages on as above and use **Re-run all jobs** on the failed run.

4. Mark the first release:

    ```bash
    git tag v1.0.0
    git push origin v1.0.0
    ```

    Optionally, create a release from the tag on GitHub (**Releases > Draft a new release**) and paste the matching part of [`CHANGELOG.md`](CHANGELOG.md).

## Making changes

1. Edit the files, then test locally: `quarto render template.qmd` and open `template.html`.
2. If you change the instructions, edit `README.Rmd` (not `README.md`) and regenerate the Markdown version in R with `rmarkdown::render("README.Rmd")`. No chunks in the README are run, so this only reformats the text.
3. Increase `version:` in `_extensions/hafro/_extension.yml`, and add an entry to `CHANGELOG.md`. Use `1.0.1` for fixes, `1.1.0` for new features and `2.0.0` for changes that could break existing talks.
4. Commit, push, and tag the new version as in step 4 of [First upload](#first-upload).

## The demo deck workflow

`.github/workflows/publish-demo.yml` re-publishes the demo deck after every push to `main`, and can also be started by hand from the **Actions** tab. It has two jobs:

- `build` installs Quarto, R, ggplot2 and the Barlow fonts, renders `template.qmd`, and keeps the result as the site's `index.html`. Because it runs the R code, it also checks that `hafro.R` still works.
- `deploy` publishes that page with GitHub Pages.

If a run fails, open it in the **Actions** tab: the failed job and its error are listed at the top. A failure in `build` usually means a problem in the template or the R code. A failure in `deploy` usually means a GitHub Pages setting (see step 3 of [First upload](#first-upload)).

## Regenerating the embedded fonts

`hafro-fonts.css` holds the fonts as base64 data, built from the [Fontsource](https://fontsource.org) packages `@fontsource/barlow`, `@fontsource/barlow-condensed`, `@fontsource-variable/jetbrains-mono` and `@fontsource-variable/source-sans-3` (Greek only), Latin and Latin Extended subsets. To change fonts, download the `.woff2` files from those packages, encode them with base64 into `@font-face` rules of the same form, and update the font names in `hafro.scss`.

## Logos

The SVG logos were extracted from the institute's official vector files (`Logo Hafro.pdf`, English and Icelandic). If the institute issues new logos, replace the files in `_extensions/hafro/img/` and keep the same names.
