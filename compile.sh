#!/bin/sh
# Compile base + custom CVs to PDFs in build/ and report page counts.
cd "$(dirname "$0")" || exit 1
mkdir -p build
for f in Soumyadeep_Biswas_Resume.tex custom-cvs/*.tex; do
  latexmk -pdf -interaction=nonstopmode -outdir=build "$f" >/dev/null 2>&1
  p="build/$(basename "${f%.tex}").pdf"
  printf '%s: %s page(s)\n' "$(basename "$f")" "$(pdfinfo "$p" 2>/dev/null | awk '/Pages/{print $2}')"
done
