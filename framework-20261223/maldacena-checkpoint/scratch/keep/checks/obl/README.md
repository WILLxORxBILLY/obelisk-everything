# My checks, written in .obl

Agent-written, 2026-12-23. Each file states one claim from FRAMEWORK.md as `.obl` judgments, using only `case`, `read`, `other`, `change`, `covers`, `force`, `derive`, `build`, `prove` and `refute`. These are the finite-1 words plus `derive` and `build`.

**Run by the Obelisk evaluator, Dec 23: 80 of 80 judgments satisfied.** I built `obelisk-lang` from a scratch copy of `fundamental-9d56c052/rust` (Billy allowed the build and the run). Its dependency `obelisk-core` (from `obelisk-v8`) is not in the collection, so I wrote a stand-in for the only two items it imports, `receipt` and `otherness::Space`: `receipts/obelisk-core-STANDIN.rs`. `Space` puts port i at row D[i] and sets b(a,x) = u·x where Du = a. None of the eight files declares a `compare` table, so no judgment touches the stand-in `Space`; only `receipt` (the JSON wrapper) is used. Every file ran with `obelisk-lang run`, exit 0, `all_satisfied: true`; the full receipts are in `receipts/`. Before that I had checked all 80 by hand against `dictionary.rs` and `engine.rs`, with the same result.

| File | Claim | Judgments |
|---|---|---|
| `01_d5_one_product.obl` | D5: XOR with constants reaches 8 of 16 two-input functions; one product reaches all 16 | 24 |
| `02a_f4_constant_k3.obl`, `02b_f4_constant_k4.obl` | F4: the constant 1 is in the XOR span of K_n's rows exactly for even n (n = 3, 4) | 6 |
| `03_f17_determination_derivation.obl` | F17: fixed by the readings exactly when derivable from them | 8 |
| `04_fusion_forces_xor.obl` | Dec 21 fusion theorem: of all 16 bits k(f, g), only constants, XOR and XNOR survive without the shared interior | 17 |
| `05a_quarter_turn.obl`, `05b_quarter_turn_memory.obl` | Dec 21 quarter turn: order four, not two; one bit is not enough memory, two are | 5 |
| `06_critical_cover_five_cycle.obl` | Critical cover on an odd cycle: no one-bit cover (all 16 cuts listed); a two-bit cover uses all three nonzero reports | 20 |
| `07_direction.obl`, `08_twice.obl` | Step 26e (added Dec 26): the order sign is free given the comparison; one `change` on an ordered frame builds it; the present state cannot show that a turn fired until one bit is kept | 16 |
| `09_order_is_direction.obl` | Step 26f (added Dec 26): on one pair, one turn (done once or twice) directs no crossing; two different turns direct all three; the other order gives the opposite direction. Uses `compare` and `turn` | 48 |
| `10a` to `10d` (`firing_keeps_charge`, `charge`) | Step 61 (added Dec 26): a charged pair that fires makes a charged meaning, forced; a charged silent pair would not; the charge costs one paid change for each pair | 15 |
| `11_one_witness.obl` | Step 62 (added Dec 26): with one made item J kept, exactly one of m and m + J acts, for every m silent to J and every choice of J | 33 |
| `12_only_reading.obl` | Step 64 (added Dec 26): in step 59's world, the words that no remaining actor touches are exactly those the kept items span, for nothing kept, each readable word, each actor, and each silent pair of the two | 92 |
| `13a_acting_is_odd.obl`, `13b_nine_words_no_table.obl`, `13c_facts_are_relations.obl` | Step 66 (added Dec 26): a word acts exactly when it touches an odd number of started pairs; the nine readable words between two pairs have no table of fixed answers (infeasible), and one fewer rule leaves it free; every readable word is about both | 15 |
| `14a_ties_that_meet.obl`, `14b_three_witnesses.obl` | Step 68 (added Dec 26): two ties that meet at a witness are silent exactly when they use the same meaning there; a joint word of two witnesses never acts, of three it does; a held fact can be divided out | 6 |
| `15a_two_witnesses_nothing_left.obl`, `15b_three_witnesses_one_left.obl` | Step 70 (added Dec 26): for each of the 6 full sets of facts about two witnesses no word is left over (infeasible); for each of the 45 about three, every word left over acts (forced) | 51 |
| `16a_closed_is_forced.obl`, `16b_open_is_free.obl` | Step 72 (added Dec 26): let go of one fact from a full set. With two witnesses the act that changes it is forced, apart from the facts that stay (18); with three it is free (45) | 63 |
| `17a_question_decides.obl`, `17b_leftover_moves_questions.obl` | Step 74 (added Dec 26): for two witnesses, a full set of facts and an open question force which held facts stay and which go (72); for three, an act of the left-over witness leaves every question's comparisons with the held facts alone, and moves some questions (60) | 132 |
| `18_asker_counted_in.obl` | Step 76 (added Dec 26): two witnesses ask two others, 12 cases. After the one act the question alone is not held, the question tied to the asker's word is, and so is the old fact tied to the asker's old fact | 48 |
| `19a_two_copies_answers.obl`, `19b_two_copies_tables.obl` | Step 80 (added Dec 26): with the sign on, two witnesses are never the same on X, Y and Z, and can be other on all three; for all 343 tables from −3 to 3 out of 3, two copies refuse exactly those outside the ball, and with the sign off that no longer holds | 8 |
| `20a_five_cells_three_kept.obl`, `20b_five_cells_two_kept.obl`, `20c_four_cells_two_kept.obl` | Maldacena session (added Dec 26): recovery from part of a code is `covers`. Five-cell code: every three cells recover both questions, no two cells recover either. Four-cell code: two cells recover half | 44 |
| `21a_lines_cross_evenly.obl`, `21b_least_area_is_a_change.obl` | Maldacena session (added Dec 26): with an even number of line ends at each vertex, every cut is crossed evenly; the least area is one `change` of two private readings, neither side reads it, and the ring's parity bit repairs that. Uses the older word `build` twice | 24 |
| `22_crossing_is_the_other_pairs.obl` | Maldacena session (added Dec 26): the two orders of aa on cells 1, 2 and bb on cells 1, 3 differ by a sign exactly when a and b are other. Uses the older words `word` and `enact` | 2 |

## What I could not write in .obl, and why

- **F17 without the constant.** The built `derive` adds the constant itself (`derive_formula` builds with `branch`), so "falls short without the constant" cannot be stated with it. The built language treats the constant 1 as available, like D5 and unlike F4 and F17 (Contradiction C1).
- **Compression defect rank, cone chart, metric example.** These need real numbers. The Boolean core of `.obl` has none.
- **Memory table of the guarded crossing.** This needs `compile` on a stated action family, and I could not confirm its argument form without running it.
- **F24 count, signed-word table.** The F24 claim is a sampled rate. The `word`/`enact` sign check needs `enact` outputs whose exact form I could not confirm without running it.
