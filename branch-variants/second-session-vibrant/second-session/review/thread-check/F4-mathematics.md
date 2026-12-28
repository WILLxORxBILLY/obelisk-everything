# F4: mathematics referee report

Agent-written, 2026-12-23. The writer's 20 script lines pass. My checks S1 to S12: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/f4_check.py` and `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/f4_check2.py`. No proof was rebuilt.

## Faults, worst first

1. **Section 3.7, "the smallest members above the pairs are squares of four cases". False in general.** With record values 0, e1 to e5 and e1+...+e5, the only member has six cases (S6). On a full table it is true, and stronger: every member is a sum of squares. "Each paid step removes exactly one dimension" needs "if its product is new" (dictionary: "productive"). "Counted in paid steps" and gap 6 "exact" hold for all fixed answers together (price = record values minus independent free readings, S6), not for one answer.

2. **Sections 3.7 and 7, the two fours.** The register already has M8's order (F16, "Structure"). The same entry offers another translation, not one-to-one, and says "the names must not be identified". Omitted. My check: 0 of 24 one-to-one maps turn the ways force results combine into fusion (S7). So "one algebra" fails. What holds: the same two bits; force joins by OR; fusion is XOR; OR = XOR + AND. On a two-case frame, an answer collides exactly when its profile crosses `both`.

3. **Section 3.11 and the table in section 1, "the turn is the paid part".** Wrong. A turn by a fixed thing is additive (S8). The dictionary prices `turn` and `braid` at 0, `compose` at 1. The turned question stays free: B(u, T_q x) = B(T_q u, x). A product appears only when both sides are live readings: the register's controlled placement, R1 (F9).

4. **Sections 1 and 3.3: M1 to M3 are in the record, kernel-listed, and sharper.** v6 `core/ObeliskV6/Bridges/RefinementTable.lean` has the refinement law, exactly four tables (three dihedral, one quaternion), and squares and swaps from one cocycle. Two tables are in use: the words mark `both`; the cone's own lift marks all three; they differ by a free term (`words_row`, `cone_row`, `differ_by_character`). `Fundamental.lean` has `four_case_charge_bridge`. Neither is cited. "The sign is AND" picks one row without saying so.

5. **Section 3.3, M2a.** False for the 8 words with a factor i: Y = iXZ squares to plus (S1). The script's formula includes the phase, so it does not test the sentence.

6. **Section 3.5, M6.** "A plain number only because of the sign" is false. For any two such exchanges the square is x² + z² + 2κxz (S3). The sign removes the cross term. v6 has this (`round_iff`). M6d does not test "pyramid".

7. **Section 3.5, ports.** Two, one, none holds over the reals. Over the rationals, where the proofs run, a point outside can have none (v6's example, S5). The tip has every direction. A pair of ports fixes a ray, not a point. M10a does not count ports.

8. **Section 1, item 2, "order matters in it".** AND does not depend on order (register D5). The word product records order.

9. **Missing links.** (a) Register F9 and Foundations2: `change` = B(pA, qZ) = pq, given R1. This answers "does one ingredient force the other". (b) The turn by a is the only map, besides doing nothing, that keeps the pairing and fixes all that is silent to a (dictionary row 12; S8). (c) UnifiedDots: free operations cannot remove a shared port; composing needs a product; a third thing can test attachment.

10. **Section 3.9, "doubles".** Needs a full binary population and linear questions (Foundations2).

11. **Section 3.8, M6e.** True by definition, for linear entropy, not Shannon (S4). It is `Map.md` line 51.

12. **Section 3.4, M4 and M5.** True as relabelings. The second exchange moves `neither`: not a symmetry of fusion. M4a, b, d are the register's F18 table.

## Better formulations

- **The structure.** One sign table on the binary part. The pairing is its failure to add, for every table. Backwards: comparison fixes the sign up to a free part. The four tables are the four spellings of the one paid step that give 0 on `neither`: both; is only; is-not only; at least one (S9). Register D5 says the spelling is optional. So: *the pairing is the sign with its free part removed.* To check: which spelling each body of work needs.
- **Sign and motion.** A turn by a keeps the sign table exactly when a's own sign is minus (S12). With AND, only the turn by `both` does. Lifted by the dictionary's `dual`, it sends the `both` word to minus itself, so the lifted exchanges differ by the sign (S2).
- **Test and structure.** Pairs test fixed. Squares test free (full table). The square-sum of a product of two free readings is their pairing. A degree-two answer costs half the rank of its pairing (S11, four readings; the general case needs a proof or a citation).
- **Every level.** In v6, κ = 0 is the sign, the round cone, and "each exchange makes the other's outcome a fair coin": one full bit (`THEORY.md`, O2, O3).
- **The open step.** Forced: the turn, or nothing. Open: act or idle; which of two crossing things turns (one bit); which pair goes first. Candidate: the cocycle is 1 in exactly one order of a crossing pair. On the plane a direction rule is a sign table plus one reversal; a cycle exactly for the quaternion table (S9). To check against the 21 December direction study.
