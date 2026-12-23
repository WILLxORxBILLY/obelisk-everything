# F1-structure: check of sections 1, 2 and 3.1 to 3.6

Checked 23 December against the document at 814 lines. Every cited record in these sections was opened and its source read. Nothing was built. The spine holds: the pairing is how far AND is from adding up (M1), and the record says it too.

## Worst first

**1. "Order does not matter / order matters" (section 1, items 1 and 2) is wrong on both sides.**
- The register says `change` is "Commutative, associative, idempotent" (spec/D5). Order does not matter in AND.
- The register's Lean file has `turn_order_matters` (Fundamental.lean, line 206): two turns built from comparison alone differ in the two orders. No sign is added there.
- Fix: "As steps on answers, neither `other` nor `change` depends on order. Order matters one level up, and the pairing decides it: two turns, or two signed words, differ in the two orders exactly when their pairing is 1. The sign is what the swap costs."

**2. The level table puts "the turn, the crossing" in the paid column.** The dictionary gives `turn` cost 0 and `braid` cost 0 (DICTIONARY.md, rows 12 and 13). Only `change` is paid. Fix: three columns: adds (free) / pairs, where order matters (free) / multiplies (paid).

**3. "Does one ingredient force the other? The record's answer so far is no" (3.3).**
- L03-the-start-059 is about the probability rule, not the sign.
- v6 forces the sign once the four are put on a line and each exchange fixes both points of the other pair (THEORY.md P1, P2; C103, ConstitutiveDistinctions.lean). Kernel-checked by the source's account.
- The two-replies note (3-studies/otherness/axiom-return-1220/Result.md, about 20 December) gets the signed product law (k,i,j)(l,m,n) = (k+l+jm, i+m, j+n) as a truth-table identity, once a reply may be compared with its own input. That is M1 and M2 in the record. The thread never cites it.
- Fix: "From comparison alone: no [L03-033, L03-044, L03-058]. With a placement on a line: yes, in v6. With three named permissions on replies: yes, in the two-replies note. The open question is what forces the placement or the permissions."
- The table of rival starts lacks the v6 systems P, O and Q, the two-replies route, "positivity exists", and "it is just charge and otherness" [L03-019], the message that does name two ingredients.

**4. 3.4 "As operations one order is minus the other" has an unstated condition.** It holds in v6 under P1 and P2 (stated choices). In the otherness note the two named exchanges still commute as operations (Z and -Z); the sign is between one of them and a third exchange, of the pairs (OTHERNESS.md, lines 77 to 83). The 1220 note: treating the two named exchanges as sign-opposed "would give a false proof".

**5. "The cone is the force table of the test" (section 1, bridge 3).** Tip, boundary and inside match force results. Outside does not: one weight is negative, and no count of cases is negative. The plan puts the agents outside. Fix: "The closed cone is the force table. Outside is beyond the table."

## Medium

**6. Ports (3.5).** "Every point outside is a pair of ports" holds over the real numbers. Over the rationals, where the proofs are checked, v6 gives an outside point with no port (THEORY.md, part 4). At the tip every direction is a port. A pair of ports fixes the point only up to scale and cone half.

**7. Chart (3.5).** The theorem takes four stated choices, P1 to P4, not one input. "Forced" means up to a positive scale, given the comparison with the even state and the locked regions, which already write r = 1 - h. C103 is stronger and absent.

**8. Maximum entropy (3.5).** "The exact content" is the writer's reading. The reply two minutes later reads the line as equality of entropies, with curvature 1/2.

**9. Light cone (3.5).** It needs complex numbers (P5, a stated choice). It is the light cone of the space of forms, not of physical space and time [L03-the-start-027].

**10. Boundary datum (3.6).** Add the status: a datum only; two stated choices; the summary theorem takes four cited facts and one conjecture [L01-core-v6-025, 028, 033, 030]. Replace "one level lower" with "about objects only".

**11. Square of a word (3.3).** It has the AND sign only for words without a factor i. That freedom is the four sign tables: AND, two AND-NOTs, OR. The no-preference rule picks OR (quaternion). The thread's AND singles out *both*.

**12. 3.2 "The base is not binary".** The source: "most fundamentally you could reduce to binary".

**13. 3.1 stone quote.** The original is in the collection: references/hermes/20260918_122813_40e191bd.md, line 137. Two earlier messages of that day come first.

**14. 3.1 table.**
- "0 to 1" is a continuous state in September. The record's link is q and c = 1 - 2q, one bit in the middle (history/5, lines 2567 to 2612).
- "Isn't real" means imaginary in September [L11-019]. T-doodle-01 does not link it.
- "Kernel-checked" is true of the later step, not of the link.
- Missing: September's pyramid on four axes against the cone, and v6's pyramid control.

**15. Section 2, item 1.** T-job-08 says "otherness and charge", not the sign. L12-observatory-025 puts the centre in the September question.

## Not checked
Lean proof bodies; M05-02 in its zip; sections 3.7 on.
