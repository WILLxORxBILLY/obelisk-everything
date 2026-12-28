# OB-TRAJ-2 cards

Nothing was run. Counts of judgments are what the files declare. Paths are under /home/user/obelisk-everything.

## 3-studies/exchange-and-witnesses/frame-query-01a290db
- **What the programs are:** six in `obl/` (Anchors, Cost, Crossing, Depth, Live, Relative) plus menu banks. Words: `turn`, `compare`, `compile`, `force`, `prove`/`refute`. Listed Lean: Probe (hand-written), four generated certificates.
- **Declared:** generators E, M; Z neutral, F = other(E,M). 18 triples of Z and two different charges; 12 eligible; Live uses those 12. Orientation = F compared with the three turns applied to E.
- **Built:** Crossing: grant = change(eligible, orientation), 2 paid steps. Depth: 10. Cost: 3. Others: none. Relative compares each contact with a reference pair (72 cases).
- **Judged:** 71 in all. Crossing 21: grant derivable with orientation, not from incidence alone; 3, 4, 6 classes; grant alone not reusable. Depth 9: depths 0-4 miss orientation, 5 recovers it. Live 10: permission free, reusable, reversible under passage 010. Relative 9: gap free; flips when only the target changes frame; zero for the contact's own pair. Anchors 8 (3, 9, 18 classes). Cost 14 (one change is not enough). [001-008, 012-014]
- **In Lean:** Probe, 23 theorems: a record stable under both crossings misses orientation exactly when some frame turn fixes it everywhere; a stable yes/no record refusing all neutral-middle cases is constantly no; with eligibility generated, an incomplete one-orientation permission exists exactly when the record determines orientation. Uses `Classical`; imports Obelisk, WitnessExchange, ForceDictionary. Certificates: 21, 9, 10, 9 judgment theorems; import ForceDictionary, StandardComplexity. No `sorry`, `axiom`, `native_decide`. [009-011]
- **Result carried:** `Result.md` sections 2-6. Probe states the same as 3 and 4; certificates give finite instances.
- **Beyond the report:** Depth's future columns are typed-in literals in both .obl and Lean; Depth.lean omits the offered expression and proves only the head entries of the output triples. The report says such proofs are scoped to their columns. The literal lists show 2, 4, 9, 14, 17, 18 classes, as reported. No contradiction found.
- **Not read:** Relative.lean (LARGE, 387 lines): read 1-200, 348-387, searched judgments 233-301; lines 17-231 are 72 `alg_g..` definitions, each with a `decide` theorem. Anchors.lean (not listed) and menu banks.

## 3-studies/exchange-and-witnesses/generate-29199
- **Programs:** `Regrow.obl` (not on the list), 1790 lines, 850 `change`, 30 given columns on 12 cases, one judgment. `Probe.lean`.
- **In Lean:** 4 theorems: join and reduced side keep links inside an equivalence E away from a label z (the side version also needs P to be an equivalence); a join never refines its input; equal readings with different targets give no decoder. Imports Obelisk and Mathlib sets. No `sorry`/`axiom`/`native_decide`. [015, 016]
- **Result carried:** `Result.md` section 2. Same. The all-size generation theorems are written proofs only, as the report says.
- **Beyond the report:** the single judgment, `covers(all 30 inputs, s01)`, holds for any column computed from those inputs. It does not test that the join or split is right. The report puts that check in Python.
- **Not read:** the body of Regrow.obl, beyond the first 120 lines and a search.

## 3-studies/exchange-and-witnesses/identity-29199
- **Programs:** `Silent.obl`: 21 cases, 7 `change` (each makes OR of two answers); `covers`: orbit recovered (prove), ordered pair not (refute), ordered pair with one orientation bit (prove).
- **In Lean:** 5 theorems: a split two-valued question has a one-point side exactly when no question crosses it; a space inside a union of two lies in one; a side test; a swap-invariant reading cannot recover which came first; a Boolean instance. No `sorry`/`axiom`/`native_decide`. [017, 018]
- **Result carried:** `Result.md` sections "The reconstruction" and "Verification". The Lean states steps only; the full reconstruction and the costs are written proofs, as the report says.

## 3-studies/exchange-and-witnesses/joint-29199
- **Programs:** `Cuts.obl`: 27 cases, 9 `change`; 2 refute (retention and cancellation do not recover each other), 1 prove (two parity cuts recover the third).
- **In Lean:** 7 theorems: the only one-bit compositional readings are OR and XOR; the pair (ever, net) covers both; the local replacement xy+yz to xy+xy+xz keeps it; two triangle identities (the OR one assumes a = false); no single bit holds both. No `sorry`/`axiom`/`native_decide`. [019, 020]
- **Result carried:** `Result.md` sections 1 and 3. Same for these. Completeness of the replacement and the graph invariant are written proofs.

## 3-studies/otherness/force-return-29199
- **Programs:** seven .obl files, not on the list, and `Probe.lean`. Judgments (prove/refute): Preserve 10/0, Return 14/2, Ends 7/1, Pulse 3/0, Collision 4/1, Enact 6/1, Action 13/3.
- **In Lean:** 6 theorems. An action preserves every monotone test exactly when it covers every action's returns; uniqueness means one and no other; equal readings with different answers give no decoder; a fixed subset of a least closure holds the seeds exactly when it is the whole closure; then the mandatory and forbidden criteria. Uses `Classical`. Imports Obelisk. No `sorry`/`axiom`/`native_decide`. [021, 022]
- **Result carried:** `Read.md`, "An action is mandatory iff it covers every return and for each rival ...". Same statement.
- **Beyond the report:** the Preserve and Return judgments I searched are consistency checks: mandatory and forbidden never both hold, and if the undelayed action covers, every delayed one does. The counts (1,300, 2, 2,477, 567) are not stated in any judgment. `Action.obl` is not mentioned in `Read.md`.
- **Not read:** long column lines of the .obl files; only Collision.obl in full, the rest by judgment lines.

## 4-outside-problems/20261222-repo-obelisk-research-20261220/sources
- **Programs:** one Lean file, `.../palomar/.work/whole-corpus/SixReadings.lean`, 101 lines. No .obl.
- **What is declared and built:** records in four reals; six quadratic scores on copies of one record; an error form on score differences. No paid step.
- **In Lean:** 8 theorems. Exact identity for the error [024]; bounds 3 and 6 times the product of the two squared distances; scores equal exactly when v = w or v = -w [023]; a function of v factors through the scores exactly when it is even. No `sorry`/`axiom`/`native_decide`. Imports `Scores`.
- **Result carried:** `RESULT.md`, "F(v) = F(w) if and only if w = v or w = -v". Same. The Lean states less than the report on: both constants attained, depth three sharp, six scores needed, the repair cost, and the purity section.
- **Beyond the report:** I found no `Scores.lean` in the collection, loose or in its top-level zip listings, so the definitions this file rests on (`size`, `z`, `T`, `U`) are only given in prose in `RESULT.md`.
- **Not read:** nothing in the Lean file.
