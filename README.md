# Personal webpage

Source of [afiliot.github.io](https://afiliot.github.io), built with
[Jekyll](https://jekyllrb.com/) and the
[Minimal Mistakes](https://mmistakes.github.io/minimal-mistakes/) theme.
Originally forked from
[CRIStAL-Sigma/cristal-sigma.github.io](https://github.com/CRIStAL-Sigma/cristal-sigma.github.io).

## Local development

Requires Ruby 3.x (`brew install ruby`).

```sh
bundle install
bundle exec jekyll serve --livereload   # http://127.0.0.1:4000
```

## Layout

| Path                | Contents                                                            |
| ------------------- | ------------------------------------------------------------------- |
| `index.md`          | Home page                                                            |
| `_pages/`           | About, Publications, CV                                              |
| `_bibliography/`    | BibTeX source and CSL style for the publication list                 |
| `_data/navigation.yml` | Top navigation bar                                                |
| `_includes/`, `_layouts/` | Local overrides only — everything else comes from the theme gem |
| `_cv/`              | LaTeX source of the CV (not published by Jekyll)                     |
| `_plugins/`         | Build-time tweaks                                                    |
| `assets/`           | Images, PDFs and the self-hosted [Academicons](https://jpswalsh.github.io/academicons/) font |

The publication list is rendered by
[jekyll-scholar](https://github.com/inukshuk/jekyll-scholar) from
`_bibliography/afiliot.bib`; since that plugin is not on the GitHub Pages
whitelist, the site is built and pushed to the `gh-pages` branch by
[`.github/workflows/main.yml`](.github/workflows/main.yml) rather than by GitHub
Pages itself. Pull requests get a build check but are not deployed.

## Curriculum vitae

`_cv/` holds the LaTeX source; `/cv/` on the site embeds the PDF it produces.
The PDF is committed to `assets/pdfs/cv.pdf`, so CI needs no TeX toolchain —
rebuild it locally after editing the source, and commit both:

```sh
cd _cv
make          # writes .build/cv.pdf and copies it to ../assets/pdfs/cv.pdf
make watch    # rebuild on every save
make clean    # drop the intermediates in _cv/.build/
```

The document needs **XeLaTeX** — `deedy-resume.cls` loads `fontspec`, which
aborts under pdflatex. `_cv/.latexmkrc` pins the engine and the output
directory, so a bare `latexmk` works too; `.vscode/settings.json` points LaTeX
Workshop at the Makefile, because its stock `latexmk -pdf` recipe would
otherwise select pdflatex and fail with:

```
Fatal Package fontspec Error: The fontspec package requires either XeTeX or LuaTeX.
```

Requires XeLaTeX plus a few TeX Live packages:

```sh
tlmgr install lato raleway fontawesome5 microtype
```

The headshot is shared with the site (`assets/images/bio_photo.jpeg`); `make`
downsamples a copy into `_cv/.build/` so the published PDF stays around 150 kB
rather than 2 MB.

## Updating dependencies

```sh
bundle update
```
