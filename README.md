# resumes

LaTeX source for Soumyadeep's CVs: one base CV plus one tailored copy per application.

## Layout

- `Soumyadeep_Biswas_Resume.tex` is the base CV. Fit-check job descriptions against this.
- `custom-cvs/Soumyadeep_Biswas_Resume_<Company>.tex` is one role copy per application. Wording edits for a role go here, never in the base.
- `compile.sh` builds everything.

## Build

```sh
cd "/Users/soumya/VS Code Projects/resumes" && sh compile.sh
```

(`compile.sh` has no exec bit, so run it with `sh`.)

- Compiles with latexmk (pdfLaTeX) and prints the page count of each CV. Every CV must be exactly 1 page.
- PDFs are written to iCloud Drive, not to this repo:
  - base CV: `iCloud Drive/CV/Soumyadeep_Biswas_Resume.pdf`
  - role copies: `iCloud Drive/CV/Custom CVs/Soumyadeep_Biswas_Resume_<Company>.pdf`
- Scratch files go in `build/` and are deleted afterwards. A `.log` is kept only for a CV that fails or is not 1 page.
- Needs the `fontawesome` (v4) LaTeX package.

## New role copy

```sh
cp Soumyadeep_Biswas_Resume.tex custom-cvs/Soumyadeep_Biswas_Resume_<Company>.tex
```

Edit the copy, then run the build.

## Notes

- Copies were exported from Overleaf on 2026-11-29 and hash-verified. Overleaf is now a stale mirror.
- Layout and ATS rules live in the optimise-cv skill.
