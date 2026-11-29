# Résumé

Muhammad Umair's one-page résumé and cover letter, written in LaTeX and compiled with [Tectonic](https://tectonic-typesetting.github.io).

```sh
tectonic -X build
# -> build/muhammad-umair-resume/muhammad-umair-resume.pdf
# -> build/muhammad-umair-cover-letter/muhammad-umair-cover-letter.pdf
```

Install Tectonic with `brew install tectonic` (macOS) or from its [GitHub releases](https://github.com/tectonic-typesetting/tectonic/releases) (Windows). Packages are downloaded on first build.

- `src/_preamble.tex`: page layout, fonts and the macros for headings and entries
- `src/index.tex`: the résumé content
- `src/cover-letter.tex`: the cover letter; set `\company`, `\position` and `\recipient` at the top to tailor it, or leave them empty for a general letter
