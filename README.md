# resumes

- `Soumyadeep_Biswas_Resume.tex` is the base CV (fit-check JDs against this).
- `custom-cvs/` holds one company/role copy per application (`Soumyadeep_Biswas_Resume_<Company>.tex`). Wording edits for a role go here, never in the base.
- Build: `./compile.sh` (latexmk, pdfLaTeX) writes PDFs to `cv-pdfs/` (scratch files are deleted; the log is kept in `build/` only if a CV is not 1 page) and prints page counts. Every CV must be exactly 1 page.
- Needs the `fontawesome` (v4) LaTeX package.
- Copies were exported from Overleaf on 2026-11-29 and hash-verified; the layout rules live in the optimise-cv skill.
