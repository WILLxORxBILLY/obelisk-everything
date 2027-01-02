Audit X5 scripts (independent code; none imports the session's sharp_*.py).  Run from this directory with python3.
common.py, opt.py          G(P,W) in double and 50-60 digit precision, analytic gradients, projected gradient, exact paired minimum
t00_gradcheck              gradients and 2x2 closed form                                      -> t00_gradcheck.log
t01_admissible, t01b       claim 1: admissible set (both inclusions), Tr identity, B<->C symmetry -> t01_admissible.log, t01b_admissible_refine.log
t02_second_order           claim 2: sympy series (n=2,3), exact rationals (n=4,6), 60 digits (n<=10) -> t02_second_order.log
t03_small_p                claim 3: slope near P=0, W^TW<=I-P, equality case, general projectors, regime-2 gap -> t03_small_p.log
t04_duality                claim 4: duality incl. degenerate P; explicit purification (proof)   -> t04_duality.log
t05_delta_mono             claim 5: Delta identity, qualifiers, loss of the chain, largest drop -> t05_delta_mono.log
t06_search (+ t06b)        claim 6: 2,000,000-sample search, descents, 50-digit rechecks        -> logs_adv/search_s1.log, t06b_sub1_recheck.log
t07_2x2_theorem, t07b      claim 7a: the coordinating lane's 2x2 theorem, Bernstein tables      -> t07_2x2_theorem.log, t07b_note_tables.log
t08_pairing (run_pairing.sh, pairing_jobs.txt)  claim 7b: pairing conjecture, 757 spectra n=4..12 -> logs_pairing/
t09, t09b                  2x2 minimizer map, interior spectra                                 -> t09_2x2_minimizer_map.log, t09b_interior_examples.log
t10_pairing_adversarial    bilevel ascent on (paired - general), great circles (n=4)          -> logs_adv/adv_n*.log
t11_mixed_projector        second order near projectors of every rank; two-scale family        -> logs_adv/mixedproj.log
t12_n4_exhaustive          exhaustive grid over the whole 4x4 ball (a.J+ + b.J-)                -> logs_ex/
t13_misc, t14_chain316     invariances and largest drop; the 3/16 chain's five steps            -> t13_misc.log, t14_chain316.log
make_jsonl.py              writes ../X5.jsonl (quotes checked against paragraph_135_143.txt)
