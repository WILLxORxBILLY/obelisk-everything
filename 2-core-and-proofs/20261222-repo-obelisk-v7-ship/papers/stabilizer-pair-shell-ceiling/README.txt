A stabilizer ceiling for publicly recorded qubits, and collapse versus
separation on Walsh shells  (quant-ph / cs.IT)

Files
  stabilizer-pair-shell-ceiling.tex   main file (amsart); inputs the parts below
  part-intro.tex                      introduction, Theorems A, B, C
  part-ceiling.tex                    Sections 2-3: readout task, ceiling 13148/78125,
                                      three-qubit witness 929987528063646/62500000^2
  part-collapse.tex                   Section 4: exact threshold, collapse criterion,
                                      finite separation W = 1/2 vs G <= 1/k,
                                      full-shell bound W_d <= 1/sqrt(N+1)
  part-pair.tex                       Section 5: doubled cube, W_2 >= 1/sqrt(29),
                                      G_2 <= (3/r)^(1/4), lift to even weights
  part-formal.tex                     Section 6: what is kernel-checked, what is written
  bib.tex                             8 references
  stabilizer-pair-shell-ceiling.pdf   compiled paper (33 pages)
  checks.py / checks.out              standalone single-threaded checks (Python 3 + numpy),
                                      about 4 s; ends with "ALL CHECKS PASSED"
  certificates/                       the deeper per-section programs named in the
                                      certificates of the text, with their outputs:
                                      c_check.py (~95 s), k_check.py (~10 s),
                                      k_indep.py, p_check.py (~25 s)

Build
  tectonic -X compile stabilizer-pair-shell-ceiling.tex
  python3 -B checks.py > checks.out

Status of the last build: 0 errors, 0 undefined references, 0 overfull boxes,
0 bytes >= 128 in every source file.

The folder work/ holds drafting material (briefs, audit notes, Lean maps) with
internal paths; remove it before sharing.
