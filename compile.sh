#!/bin/sh
# Compile base + custom CVs. PDFs go to iCloud Drive > CV (base) and CV/Custom CVs (role copies).
# Scratch files in build/ are deleted afterwards; the .log is kept only for CVs that fail or are not 1 page.
cd "$(dirname "$0")" || exit 1
CV_DIR="$HOME/Library/Mobile Documents/com~apple~CloudDocs/CV"
mkdir -p "$CV_DIR/Custom CVs" || exit 1
rm -rf build; mkdir -p build
for f in Soumyadeep_Biswas_Resume.tex custom-cvs/*.tex; do
  b="$(basename "${f%.tex}")"
  latexmk -pdf -interaction=nonstopmode -outdir=build "$f" >/dev/null 2>&1
  pages="$(pdfinfo "build/$b.pdf" 2>/dev/null | awk '/Pages/{print $2}')"
  if [ "$b" = Soumyadeep_Biswas_Resume ]; then dest="$CV_DIR"; else dest="$CV_DIR/Custom CVs"; fi
  [ -f "build/$b.pdf" ] && cp "build/$b.pdf" "$dest/$b.pdf"
  printf '%s: %s page(s)\n' "$b" "${pages:-FAILED}"
  if [ "$pages" = 1 ]; then rm -f build/"$b".*; else echo "  -> check build/$b.log"; fi
done
rmdir build 2>/dev/null
