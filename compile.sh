#!/bin/sh
# Compile base + custom CVs. PDFs go to cv-pdfs/. Scratch files in build/ are
# deleted afterwards; the .log is kept only for CVs that fail or are not 1 page.
cd "$(dirname "$0")" || exit 1
rm -rf build; mkdir -p build cv-pdfs
for f in Soumyadeep_Biswas_Resume.tex custom-cvs/*.tex; do
  b="$(basename "${f%.tex}")"
  latexmk -pdf -interaction=nonstopmode -outdir=build "$f" >/dev/null 2>&1
  cp "build/$b.pdf" "cv-pdfs/$b.pdf" 2>/dev/null
  pages="$(pdfinfo "cv-pdfs/$b.pdf" 2>/dev/null | awk '/Pages/{print $2}')"
  printf '%s: %s page(s)\n' "$b" "${pages:-FAILED}"
  if [ "$pages" = 1 ]; then rm -f build/"$b".*; else echo "  -> check build/$b.log"; fi
done
rmdir build 2>/dev/null
