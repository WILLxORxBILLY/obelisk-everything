# background-rest, chunk 1 of 1: what it holds that the thread lacks

Agent-written, 2026-12-23. Statuses are each source's own. Nothing was built or rerun. Most of this chunk is the 22 December survey of the repos; several items below are the studies it points to, which I opened.

## Items, most important first

1. v6 MirrorTwoCategory: the mirror does not preserve the Klein datum's class; the symmetrized class extends to D8; gauging <X>, conditional on Decoppet-Yu, gives a non-invertible mirror D with D x D = V_[e] + V_[Z]. No non-invertible D exists over Vect as it stands. Drinfeld centre not built; cone not reached.
   - ids: C-observatory-013-050, C-observatory-015-029
   - date: v6, 5-15 Dec (survey 22 Dec); kind: result; thread: lacks; section: 3.6 (the 2-category gap)
2. Exact cost of keeping only answers under reversible commands, any stop up to T: slot recursion m(t+1,C) = max over g in {forget, each command} of the sum of m(t,B) with g(B)=C. The total is both the least number of classical states and the least complex dimension. Written proof; no Lean, no priority claim.
   - ids: J-extra-064-006
   - date: 2026-12-18; kind: result; thread: lacks; section: 3.9 (predicting is cheaper than running)
3. Odd Motion Theorem: on one positive pair with uniform responses, a third active profile is forced exactly when some lossless bank changes an odd number of response strings, equivalently breaks an opposite pair, equivalently (two outputs) truly mixes inputs; two outputs suffice, smallest odd number moved is three. Lossy version: |A-C| <= L. Partly Lean.
   - ids: C-observatory-015-017
   - date: date not stated; kind: result; thread: lacks; section: 3.3 row 2 (second exact criterion for sums)
4. Replay Theorem: if the outside disagreement change of i,j,i is the same after every history and second changes obey C(i,j) xor C(j,k) = C(i,k), repeating any word restores every future disagreement record. Under the finite-experiment fit premise the triangle identity alone is necessary and sufficient. Bare symmetric distinction does not force return.
   - ids: C-observatory-015-018
   - date: date not stated; kind: result; thread: lacks; section: 3.3 (turn undoes itself) and 3.11 (arrow)
5. Signed action test: X and Z each undo themselves. XZXZp = ZXZXp and differs from p if and only if the reachable states realize exactly the eight signed words, faithfully. Two endpoint comparisons and depth four are both minimal (paper proofs). Fails on the four named distinctions themselves; involution laws are inputs.
   - ids: C-observatory-015-014
   - date: date not stated; kind: result; thread: lacks; section: 3.3 (exact conditions for the sign)
6. One-law loop: each thing has exactly one other (s x = y iff x != y) holds exactly when a four-move loop returns the position and reverses a mark, using only equality and s, no numbers. Paper form: (CM)^2 = F, F not the identity. Lean text, not built.
   - ids: C-observatory-013-054, C-observatory-015-002
   - date: 2026-12-11; kind: formulation; thread: holds partly; section: 3.3 rival starts table
7. v7 UnaryOther.lean: from the one law, 4 det(remainder) = (1-k)^2 - x^2 - z^2, and the cone's lateral surface is exactly det = 0 (0 <= h < 1), with a stated choice of rational sign grading, through the v6 form boundary. Copy is in the collection; not built. So one law reaches the cone boundary.
   - ids: C-observatory-014-027, J-extra-064-014, C-observatory-015-032
   - date: v7, about 16 Dec (read 22 Dec); kind: join; thread: holds partly; section: 3.3 rival starts / 3.5
8. Missing join: the one-law start (exactly two things) and the .obl start (one comparison, turns on three slots) are joined by no checked statement. The survey's proposed bridge theorem: the sign that the three-slot word returns is the mark that the four-move loop reverses.
   - ids: mp-after-013, C-observatory-014-026
   - date: 2026-12-22; kind: join; thread: lacks; section: 7 (gaps) and 3.3
9. The twist has a visible effect: on the composite, the same visible exchange squares to identity untwisted and to the central sign with C76. Yet an explicit zero example has two fields, coherent crossing, reusable records and compatible decoration, so those premises cannot force C76. Written.
   - ids: C-observatory-014-030, J-extra-064-018
   - date: 2026-12-18; kind: counter-model; thread: holds partly; section: 3.6 and section 5 (C76 row)
10. A sign alone gives no regrouping obstruction: the Pauli commutator sign lives in a strictly associative algebra (X,Z on one qubit). The Pauli sign, the binary radical and the degree-four C76 class have different types; extra pentagon-wiring hypotheses are needed to get the nonzero class.
   - ids: J-extra-064-007
   - date: 2026-12-18; kind: counter-model; thread: lacks; section: 3.6 (the sign cannot be relabeled away)
11. Thread says any record obeying three plain rules has at most two values. The source also requires the comparison graph of the original marks to be connected; dropping it permits more values (two isolated marks keep two separate parities).
   - ids: C-observatory-014-018
   - date: date not stated (survey 22 Dec); kind: formulation; thread: holds wrongly; section: 3.3 'The grade' [ST-B083-037]
12. Location Theorem: detecting that two marks differ takes one question; detecting where forces a second question sharing exactly one endpoint. To tell n>=3 single-change places apart needs exactly ceil(2n/3) comparisons. The table gives a mathematical witness, but joint access to one probe is independent of the table.
   - ids: J-extra-063-046
   - date: date not stated; kind: result; thread: lacks; section: 3.3 / 3.13 (shared ports)
13. Forced third: a deterministic response that leaves non-partners alone, keeps comparisons among targets and changes something is forced to be x + B(x,y)y when the silent targets span the hyperplane; a six-tip cycle shows interaction alone need not grow without that. Consistency across targets stays assumed. Written proofs.
   - ids: C-observatory-015-015, C-observatory-015-016
   - date: date not stated; kind: counter-model; thread: holds partly; section: 3.3 row 3 (the turn)
14. Who knows the question (Otherness square, 82,944 states): exact supplement is 1 bit if the right mask is known, 2 bits if only the left or neither; one fixed literal list needs 4 tests; 48 triangles rule out a one-bit supplement chosen by a one-bit hint from the right mask (3 to 20 encoders needed). Pairwise codes do not give a joint code.
   - ids: J-extra-064-005
   - date: 2026-12-18; kind: result; thread: lacks; section: 3.9 (who chooses, and when)
15. One family of 'positive-third' populations realizes every binary graph as an ambiguity about its own origin: restoring k missing columns leaves N choices with 2^C(k,2) <= N <= 3*2^C(k,2); one omitted role can be fixed while every pair of omissions is ambiguous. Edition's claim; written.
   - ids: J-extra-064-012
   - date: 2026-12-18; kind: result; thread: lacks; section: 3.9 or 3.3 (what a restored basis forgets)
16. 17 Dec full check: no 2-category in Lean; the cone statement is open with ten failed routes; the natural dimension of these 2-categories does not depend on the twist, so a dimension-type index cannot see the anomaly; nobody had computed whether the twist changes any fusion table.
   - ids: C-observatory-014-029
   - date: 2026-12-17; kind: route that failed; thread: lacks; section: 3.6 (Gap)
   - later: Claim of 21 December that the cone emerges as a 2-category boundary; no connecting text in the collection.
17. Limit of the test itself: a 'no with a witness' is the designed output of the recovery method. It names which distinction must be supplied, not that it is forced. The theorem also cannot tell whether a session chose states, record and target to match its write-up.
   - ids: C-observatory-014-008, C-observatory-014-011, C-observatory-014-009
   - date: 2026-12-17; kind: account of the whole; thread: lacks; section: 4 (the position) and 3.7
18. 19 Dec cold compile: of 151 distinct side-study Lean files, 116 pass (5,344 theorems on standard axioms) and 35 do not: 25 missing an upstream build, 2 real proof failures, 2 out of memory, 2 timeouts, 4 link or warning. This is a source's own ledger, not rebuilt here.
   - ids: C-observatory-015-042
   - date: 2026-12-19; kind: result; thread: lacks; section: 8 (not rebuilt)
19. 11 Dec audit of joins: 136 joins, 60 forced, 15 forced up to symmetry, 34 chosen but derivable, 27 chosen. Taking the nappe as a direct factor of the boundary group (Q8 x nappe) is chosen, not derivable; only centrality is proved, and the 3+1D boundary group rests on it.
   - ids: C-observatory-014-031
   - date: 2026-12-11; kind: account of the whole; thread: holds partly; section: 3.6
   - later: Later v6/v7 work not checked against this audit.
20. Controls on the cone: a rematched flat rival has the cone's Gram and projected stiffness matrices for one cell pair and can match it under every permitted intervention; a plain cache beat the cone on cost in 40 paired runs.
   - ids: J-extra-064-023, J-extra-064-025
   - date: before 22 Dec; exact date not stated; kind: counter-model; thread: holds partly; section: 3.5 (what overlap cannot show)
21. 26 v7 core Lean files (UnaryOther, ChargeLift, PortRestriction and others) are in the collection, only in the observatory corpus, with copies of 259 v7 core files and a hashed list of 5,168. None built.
   - ids: C-observatory-014-047, J-extra-064-016, C-observatory-013-055
   - date: 2026-12-22; kind: named thing; thread: holds partly; section: 8 (not in the collection)
22. Cone derivation of 10 Dec ('emergent cone') names four added premises: anticommutation, positive normalized response states, an independently variable binary reference, and a probe compatibility law. The four distinctions alone do not force the geometry.
   - ids: C-observatory-014-037, C-observatory-014-036
   - date: 2026-12-10; kind: formulation; thread: holds partly; section: 3.5 (stated choices)
   - later: v6 main theorem, which states four choices of its own.

## Where the source files are (under /home/user/obelisk-everything)

- Item 1: 2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/MirrorTwoCategory.lean
- Items 2, 14: 7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Five-01a289a3/Reversible.md and Square.md; item 15: Derivations/Foundations.md there; item 9: Synthesis.md line 89 there
- Item 3: 3-studies/otherness/Obelisk-Third/third-from-otherness/README.md
- Item 4: 3-studies/otherness/return-from-otherness/README.md
- Item 5: 3-studies/memory-and-records/minimum-recovery/README.md
- Item 7: .../Five-01a289a3/Corpus/sources/f146ab5ea451.lean lines 301-314
- Item 11: 3-studies/otherness/parity-from-otherness/README.md (Two Value Theorem)
- Item 12: 3-studies/exchange-and-witnesses/hidden-overlap/README.md and 1-obl-language/20261222-repo-obelisk-obl-foundations/shared-probe/README.md
- Item 13: 3-studies/otherness/forced-third/README.md
- Item 16: 2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-full-check-of-targets.md
- Item 18: 3-studies/whole-picture-and-reviews/full-scale-audit-2026-12-19/MASTER_COLD_VERIFIED_LEDGER.md

## Names that the tables of section 5 do not have

- Odd Motion Theorem
- Loss Threshold Theorem
- Reversible Classification Theorem (lossless banks)
- Replay Theorem
- Triangle Criterion Theorem
- Third Witness Theorem
- signed action test (eight signed words)
- four-move loop (law_iff_loop)
- UnaryOther
- MirrorTwoCategory / mirror defect
- lagrangian_iff_square
- Location Theorem
- Two Thirds Theorem (ceil(2n/3))
- Missing Pattern Theorem
- Triangle Spectrum Theorem
- Silent Witness Theorem
- Six Tip Cycle Theorem
- Otherness square ('Who gets to know the question')
- four-phase test / reversible slot recursion
- positive-third law
- Odd Circuit Theorem
- First Ambiguity Theorem
- Two Value Theorem
- FORCED-OR-CHOSEN audit
- cold-verification ledger of 19 December
- the 'index jump'
- marked composition law
- Exchange-Incidence
- Charge-from-Comparison

## Not read

Thread: sections 1-8 read in full; the Sources table only by grep. Chunk: read in full. About 80 records printed. Survey files opened in part (03, 03b, 03c, 07, 08, parts of the 05c leads and tsv files); 01, 02, 04, 05 digests, 05b catalog, 06 listings and working notes not opened. The earlier v2 zip not opened separately. No Lean or script run; no proof checked. Some study READMEs behind items were read (third-, return-from-otherness, forced-third, hidden-overlap, minimum-recovery, shared-probe head, parity, Square.md, Reversible.md, Derivations head). MirrorTwoCategory: header only. UnaryOther: theorem lines only.
