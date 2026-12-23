# G1: the ladder and the start (section 1, sections 3.3 to 3.6)

Checker report, 2026-12-23. I read the study file around most of the 58 `ST-` records of these sections, and every one that carries a row, a bridge or an "exactly". For the other ids I read the record. I ran `thread_math_check.py` (all pass) and my own `bw/scripts/g1_sp.py`. Nobody rebuilt a proof.

## Faults, worst first

**1. High. "Binary x sign is the universal record that survives every crossing" (short form; 3.3; table of rival starts).** The study does not say this. `clock-standing-3e80/Proof.md` lines 41 to 59: give each fired actor a fixed group value, and demand equal records across every crossing ("an additional record contract"). Then the values commute and each squares to the identity. The universal group is V ⊕ F₂: a plain sum, the same for any sign table Q, for dimension 4 or more. The study's conclusion: "this entire class of conserved group records has no information about a closed history." So what survives every crossing is the part that forgets order. The sign, as order, is exactly what is lost.
The line of 12 December means something else. The record reads it as Y = X times Z: the exchange times the sign, which do not commute (Sessions.md line 653; `D3-information-memory-037`; the thread's own line 647). Three studies test the line and equate it with nothing: "A data type leaves the product open… I have no proof that the historical formulations are equivalent" (the file of `ST-B020-001`, line 17); `translation/RESULT.md` line 9; `Foundations2.md` line 21. The general theorem is a written proof; Lean checks only the ten-bit example (Proof.md line 89).
Fix: "One study shows that a record which must agree across every crossing can keep only the profile and one bit read from a sign table, added with no regard to order; it says nothing about a closed history [ST-B018-008]. This is not the line of 12 December. That line is Y = X times Z, and the record does not prove it equal to any other start."

**2. High. Row 3 and 3.3: "A change that keeps every comparison is rest or the turn. Nothing else fits."** False as written. On four bits 720 maps keep every comparison (the thread's own check N8; my script agrees). Both sources assume more: the change moves x only by adding the actor a (`ST-R036-012`), or it commutes with every turn that fixes a (`T-fnd-01`).
Fix: "A change by one actor a, which moves each thing by a or not at all, and keeps every comparison, is rest or the turn by a."

**3. Medium. Row 6 cites the wrong study.** In `composition-plus-one` the "extra flip" is a turn in a new direction (sign value 0), not a product of two answers. Its counted step is reuse of a composite's signature as a direction. Fix: cite `T-dict-17` and `T-reg-02` for row 6. Put `ST-B025-030` under the sign: "words of basis turns keep one sign table; a turn of the other sign value needs one reuse."

**4. Medium. Row 5, the least repair.** "One bit for each generator" is not in either source. `ST-B020-001` says eight records are necessary and enough: "exactly one further binary digit" beside the two parities, given D, R and L, in a trial language of two letters; "Other noncommuting laws are possible." `T-two-03` is an identity; it shows nothing about least. Beyond one cell the least such record needs four values for each profile (`ST-B035-028`). Fix: "One more bit beside the two parities, given the three conditions; which table is a further choice; four values beyond one cell."

**5. Medium. 3.3, "five other demands, each exact".** Three of them start with sums already there. `ST-B025-001` supplies "a representative of the disagreement of every two rows", needs a neighbor condition that fails on three active profiles, and says "The hypotheses below are my choices." `ST-B025-002` assumes rows closed under XOR. They force an action to equal the sum; they do not make sums. `ST-B030-039` is about the relation on two names (row 1). `ST-B026-001` needs at most four inner states and four particular records. Fix: split the list into "what makes sums" and "what forces an action to be the sum, given sums".

**6. Medium to low. Conditions dropped.**
- Row 11: "One event that occurs fixes the whole law." The study needs frame symmetry, an event that changes its target and still crosses its actor, and it speaks of crossing pairs only.
- Bridge 4: add "one-bit readings, where no change reads 0 and one step reads itself".
- The grade (3.3): the comparison graph must be connected, and the record not constant.
- Row 12: "chance" has no source. `T-fork-04` says one bit for each candidate, and "A global unaddressed bit will not break the swap."
- 3.5, the cylinder: "whenever modes factor". 3.6: "no file in the seven repos".

**7. Low.**
- Row 10, "For one answer: open". The study gives a complete finite rule; it lacks a formula and a fast method.
- Rival starts, "Positivity exists: one thing": the weakest reading. The register reads positivity as "at least one distinction exists" (`L03-the-start-052`); then it is row 1.
- The Ising line: n = 3 has one channel. So among two-channel lines of that family, Ising alone has a finite group.
- 3.5: write "the total reading can be recovered from three tables of pairs".
- 3.3, commute or braid: the quoted record is another theorem; the claim holds "wherever both paths exist".
- Bridge 5: write "two to the rank of what can be reached".
- The test sits at row 8, yet rows 1 to 7 are called runs of it.

## What holds

Row 2; the three conditions and the quaternion law; bridges 1, 2 and 3; rows 4, 8 and 9 under their demands; the exact price r minus d; the frozen and the full world; the four sign tables; the cone, ports and one-bit statements of 3.4 and 3.5; the gap in 3.6.
