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
- `src/cover-letter.tex`: the cover letter template; built as-is, it is a general letter

## Tailored cover letters

Each application gets its own file in `applications/`, which git ignores apart from `example.tex`, so tailored letters stay private.

```powershell
Copy-Item applications/example.tex applications/acme.tex   # then edit it
./letter.ps1 acme -Open
# -> build/letters/muhammad-umair-cover-letter-acme.pdf
```

An application sets the company, role, recipient and date, `\focus` (`frontend`, `mobile` or `fullstack`, which decides whose work leads) and `\whyus`, a short paragraph on why this company. The build stops if `\whyus` is missing once a company is set, if `\focus` is unknown, or if the letter runs past one page. `letter.ps1` needs PowerShell 7 (`pwsh`), which also runs on macOS.

In Claude Code, `/cover-letter <job posting or URL>` writes the application file from the posting and builds it.
