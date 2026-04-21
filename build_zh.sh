#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/zh"
mkdir -p ../build/zh
ln -sfn ../shared ../build/shared
export BIBINPUTS="$(pwd):$(pwd)/../shared:${BIBINPUTS:-}"
export TEXINPUTS="$(pwd):$(pwd)/../shared/ceurart-primary:${TEXINPUTS:-}"
rm -f ../build/zh/main_zh.pdf ../build/zh/main_zh.xdv ../build/zh/main_zh.fdb_latexmk

# ceurart enables pdfx; under XeLaTeX this emits a known pdfx CreationDate
# error even when the PDF is generated successfully. Also clear latexmk's
# state file and force a rebuild so it does not report a stale "up-to-date"
# result after the outputs were deleted.
set +e
latexmk -g -f -e '$xdvipdfmx=q/xdvipdfmx -V 5 -E -o %D %O %S/' -xelatex -synctex=1 -interaction=nonstopmode -file-line-error -outdir=../build/zh main_zh.tex
status=$?
set -e

if [[ ! -f ../build/zh/main_zh.pdf ]]; then
  exit "${status}"
fi
