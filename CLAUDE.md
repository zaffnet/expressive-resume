# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

A LaTeX resume/cover letter for Zafarullah Mahmood. The document class hierarchy is `resume.tex` → `ExpressiveResume.cls` → `Expressive.cls` → `article`. Bibliography entries live in `publications.bib` and are rendered with `biblatex`/`biber`.

## Building the PDF

```bash
./setup.sh
```

`setup.sh` runs `latexmk -xelatex` and Biber in the `thubo/latexmk` Docker image, pinned by digest. It fails on a LaTeX error or a Biber warning, such as a citation missing from `publications.bib`. CI runs the same script.

Output: `resume.pdf` in the repo root.

## CI/CD

GitHub Actions workflow (`.github/workflows/build-pdf.yml`) runs on pushes to `main` and PRs. It runs `setup.sh`, saves the PDF and page images as the `resume-pages` artifact, and fails unless the PDF is one US Letter page. PRs get a comment with the artifact link. Only pushes to `main` publish to Cloudflare R2, which is public.

## Architecture

- **`Expressive.cls`** — Base class: defines section/subsection formatting, custom commands (`\achievement`, `\achievementSkill`, `\role`, `\project`, `\tech`, `\mooc`), contact info commands (`\email`, `\phone`, `\github`, `\linkedin`, `\kaggle`, `\webpage`, `\location`), color scheme, hyperlink setup, and list styling. Uses `keycommand` for named arguments.
- **`ExpressiveResume.cls`** — Resume-specific subclass: loads `Expressive`, sets page geometry (US Letter, 0.5in margins), and defines `\resumeheader` (a key-value command for the name/contact block with optional QR code overlay).
- **`resume.tex`** — The actual resume content. Sets fonts (EB Garamond), configures `biblatex` with custom author bolding and a custom `inproceedings` driver, and uses the commands from the class files.
- **`publications.bib`** — BibTeX entries for publications, cited from `resume.tex`.

## Key Details

- The `\tech{}` command renders text in semibold brown (used for technologies/skills).
- The `\role` command uses overlapping `\rlap`/`\makebox` for a three-column layout (title left, company center, dates right).
- The resume must fit on one US Letter page with 10pt body text. CI fails otherwise.
- Before you call a PR ready to merge, download the rendered pages from CI and look at them: `gh run download <run-id> -n resume-pages -D <new empty dir>`.
- Never read the claude-api skill's `shared/prompt-audit.md` whole. Search it, or read only the lines you need.
