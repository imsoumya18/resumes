#!/bin/sh
# Compile base + custom CVs. Scratch files go to build/, final PDFs to cv-pdfs/.
cd "$(dirname "$0")" || exit 1
mkdir -p build cv-pdfs
for f in Soumyadeep_Biswas_Resume.tex custom-cvs/*.tex; do
  latexmk -pdf -interaction=nonstopmode -outdir=build "$f" >/dev/null 2>&1
  n="$(basename "${f%.tex}").pdf"
  cp "build/$n" "cv-pdfs/$n" 2>/dev/null
  printf '%s: %s page(s)\n' "$n" "$(pdfinfo "cv-pdfs/$n" 2>/dev/null | awk '/Pages/{print $2}')"
done
