#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

docker run --rm --user "$(id -u):$(id -g)" -v "$PWD":/data -w /data --entrypoint latexmk \
  thubo/latexmk@sha256:6abdddea990de6f9f23623cafcb20e3a1be6ff191ebc6b93e3b92413a2b82098 \
  -xelatex -interaction=nonstopmode -halt-on-error resume.tex

# Biber only warns about a citation that is missing from publications.bib.
! grep WARN resume.blg
