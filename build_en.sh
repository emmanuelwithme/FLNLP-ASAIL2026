#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/en"
mkdir -p ../build/en
ln -sfn ../shared ../build/shared
export BIBINPUTS="$(pwd):$(pwd)/../shared:${BIBINPUTS:-}"
export TEXINPUTS="$(pwd):$(pwd)/../shared/ceurart-primary:${TEXINPUTS:-}"

# Clear latexmk's stale error state so previous failed runs do not cause a
# false nonzero exit on an otherwise up-to-date build.
rm -f ../build/en/main_en.fdb_latexmk

latexmk -g -pdf -synctex=1 -interaction=nonstopmode -file-line-error -outdir=../build/en main_en.tex
