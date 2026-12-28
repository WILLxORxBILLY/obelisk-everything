2-adic Walsh divisibility and the multiplicative complexity of small cycle polynomials

Build:   tectonic hc4-walsh-complexity.tex   (pdfLaTeX-compatible sources, pure ASCII)
Sources: hc4-walsh-complexity.tex (preamble, abstract), part-intro.tex, part-theory.tex
         (Sections 2-3), part-hc4.tex (Section 4), part-hc5.tex (Section 5),
         part-width.tex (Section 6), part-formal.tex (Section 7), bib.tex.

Checks:  python3 -B checks.py > checks.out     (single-threaded, Python 3 + numpy, < 1 s)
         Recomputes every finite fact the proofs of Theorems A-C use.

Auxiliary programs named in the certificates (corroboration only; no proof depends on them):
  work/theory/  t_check.py                          (Section 3, ~12 s)
  work/hc4/     f_check.py f_combin.py f_stress.py f_witness.py   (Section 4)
  work/hc5/     h_check.py h_indep.py h_stress.py h_compare.py    (Section 5)
  work/width/   w_check.py w_search.py              (Section 6; w_search ~3.5 min)
Each folder has its own README.txt and AUDIT.txt. BRIEF.txt and CONVENTIONS.txt there are
working notes, not part of the paper.
