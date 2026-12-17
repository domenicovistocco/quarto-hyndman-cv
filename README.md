# quarto-hyndman-cv

**English** | [Italiano](README.it.md)

A Quarto template that brings the look of [Rob J Hyndman's CV](https://github.com/robjhyndman/CV) to **Typst**: no LaTeX, no R.

![The full CV, first pages](images/preview.png)

## Features

- **Boxed header**, sans-serif headings, dates in a column on the left
- **Numbered publications**, with links to the DOIs
- The **accent color** is an option
- Entries in **YAML** files, publications in **BibTeX**: the CV updates itself when the data change
- A **full** and a **short** version from the same source
- The same data in **more than one language**, with a file of translations
- Fonts included

## Installation

To start a new CV from the template:

```bash
quarto use template domenicovistocco/quarto-hyndman-cv
```

or, to add the format to an existing project:

```bash
quarto add domenicovistocco/quarto-hyndman-cv
```

You need Quarto 1.9 or later.

## Usage

Replace the data of Ada Linwood, who does not exist, with your own: the files in `data/`, `publications.bib`, and the header of the `.qmd` file. Then:

```bash
quarto render my-cv.qmd                                      # full version
quarto render my-cv.qmd -M cv-version:short -o my-cv-short.pdf   # short version
```

`template.qmd` (English) and `template-it.qmd` (Italian) are complete examples that share the same data.

| | Full | Short |
|---|---|---|
| English | [cv-full.pdf](examples/cv-full.pdf) | [cv-short.pdf](examples/cv-short.pdf) |
| Italian | [cv-completo.pdf](examples/cv-completo.pdf) | [cv-breve.pdf](examples/cv-breve.pdf) |

## Documentation

[GUIDE.md](GUIDE.md) covers data files, sections, publications, languages and all the options.

## See also

[quarto-tufte-cv](https://github.com/domenicovistocco/quarto-tufte-cv) reads the same files in a Tufte style, with timelines.

## Credits

- The design is by [Rob J Hyndman](https://robjhyndman.com), whose [CV](https://github.com/robjhyndman/CV) is in the public domain (CC0). This is an independent reimplementation in Typst. For the LaTeX version see [quarto-vitae/hyndman](https://github.com/quarto-vitae/hyndman).
- The names of the fields (`what`, `when`, `with`, `where`) come from [vitae](https://pkg.mitchelloharawild.com/vitae/).
- Fonts: [Fira Sans](https://github.com/mozilla/Fira) (OFL); their licenses are in the `fonts` folder of the extension.

Written by Domenico Vistocco with Claude (Anthropic). MIT license: see [LICENSE](LICENSE).
