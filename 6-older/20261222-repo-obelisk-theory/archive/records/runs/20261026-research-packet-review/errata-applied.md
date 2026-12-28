# Errata applied by the owner (researcher), 2026-10-26, after starscream's set review of #30, #31, #32

All sixteen required findings applied as worded in `review.md`; advisories applied where marked.

## #30 attraction map
- F1 (required): fact 3's arc-overlap formula capped at min(2a, 2b, …); the monotonicity sentence rewritten as given.
- F2 (required): the expected result (linear rise of the union volume from zero separation; finite sideways pull; closing in finite time; what the runs measure) added to §1 before "How much they pull"; S6 heading changed to "The starting angle below which closing beats landing".
- F3 (required): "close to the same line of sight …" → "close to under a degree … stay within about 0.1° …"; "clusters do form" → "close pairs meet"; "merged into one point and descended together" → "met (under 0.1° apart) and then moved and landed together under the package's coverage convention" (§1 and S4); §3 bullet 2 replaced as given; the packet title's "merge" → "meet".
- F4 (required): threshold bracketed 30°–40° (sector) and 25°–40° (tent, sweep; 30° not run), not mapped elsewhere, in §1 and S6.
- F5 (required): S6's "smallest reached … not a transient" replaced by the rises-after-contact sentence as given; S4's "hundredth-of-a-degree scale" replaced as given.
- F6 (required): "four-cell runs" → "three-cell runs (S4)" in T1 remark (b).
- F7 (required): §3 bullet 2 now states exactly what #20 said and what holds (the picture sentence for its 60° start; W3 stands as written).
- F8 (advisory): the settings note (max_step 0.04; no landing possible within 150 steps; 40° and 60° sector pairs land 24.45° and 55.34° apart when run to landing) added to S6.
- F10 (advisory): interpreter note added to Reproduce; `scan.py` S4 block marked not run; `s4.py` docstring corrected (prints to stdout).
- F9 (advisory, for the lead): not applied here; T1 remark (c) stands as the reviewer read it (C11 an instance; C12(a) only for the exact flow).

## #31 lean proofs
- F1 (required): option (a): the bracket now starts at 1.12 (§1, §2 (iii), check.py P2); smallest margin 0.3299 on 200,000 intervals; (iii) noted as overlapping (i).
- F2 (required): the false "ratio F/3Ω never below 9.29" replaced by the given parenthesis (difference smallest, 0.34, at the left end; F/Ω never below 9.13 near R = 2.2); check.py now prints the minimum of F/Ω (9.1318 at R = 2.197).
- F3 (required): floor cells covered in T3 fact 1 by a neighbour farther out along the floor; §5 wording replaced as given.
- F4 (required): the proposed #20 note's last clause replaced as given (two-cell meeting; three-cell runs; nothing proved for three or more).
- F5 (required): V's facts 1–3 added to T3 consequence (d); the #16 note's parenthetical now says "V = conv(K ∪ Sec(p)) (heredity by #16's prose proof)".
- F6 (required): T4's two phrases replaced as given; the closing sentence kept.
- F7 (advisory): "never zero under the law (the package would record a landing at its tolerance …)".
- F8 (advisory): "numeric certificate (to be made interval-arithmetic if it is to count as verified)"; the equivalence of the set form with #16's W(q) ⊆ W(p) form stated once in (d).

## #32 activation speed
- F1 (required): the #29 bullet replaced as given (no blur-versus-windows numbers cited; "unless x is known"; clock-free observables unaffected; unequal activations change routes).
- F2 (required): "to the last bit" → exact for x = ½, ¼ (powers of two), about 1e-11 at x = 0.3 and 0.7.
- F3 (required): "unless that is intended, one of three things would have to give".
- F4 (advisory): "a slower neighbour pulls differently"; "any strictly increasing normalization"; A4 noted as illustrating T1 rather than testing it.

Outputs regenerated: `20261026-lean-proofs/check-output.txt` (P2 on [1.12, 3]). The committed `s5-output.txt`, `s6-output.txt` and `scan-output.txt` were produced under `/usr/bin/python3` 3.9.6 and are unchanged; the review's reruns under 3.14 are recorded in `review.md`.
