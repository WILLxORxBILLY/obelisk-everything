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
| `11_one_plane.obl` | Step 62 (rewritten Dec 26): in step 59's frame, keep one made item J; among meanings silent to J exactly one of m and m + J is charged | 33 |
| `12_only_reading.obl` | Step 64 (added Dec 26): in step 59's world, the words that no remaining actor touches are exactly those the kept items span, for nothing kept, each readable word, each actor, and each silent pair of the two | 92 |
| `13a_charged_is_odd.obl`, `13b_nine_no_table.obl`, `13c_uncharged_needs_both.obl` | Step 66 (rewritten Dec 26): charged means not neither on an odd number of planes; the nine uncharged profiles of two planes have no table of fixed signs (infeasible), and one fewer rule leaves it free; every uncharged profile that is not neither is on both planes | 15 |
| `14a_where_two_meet.obl`, `14b_three_planes.obl` | Step 68 (rewritten Dec 26): two profiles that meet at one plane are silent exactly when they use the same meaning there; on two planes uncharged, on three charged; a member can be divided out | 6 |
| `15a_two_planes_nothing_left.obl`, `15b_three_planes_one_left.obl` | Step 70 (rewritten Dec 26): two planes, nothing is silent to a full silent set except its members (infeasible); three planes, everything left over is charged (forced) | 51 |
| `16a_two_planes_one_turn.obl`, `16b_three_planes_free.obl` | Step 72 (rewritten Dec 26): take one member out; with two planes the turn that changes it is forced, with three it is free | 63 |
| `17a_which_member_goes.obl`, `17b_left_over_plane.obl` | Step 74 (rewritten Dec 26): an uncharged g that comes in says which member goes (forced); turns by the plane left over change no comparison with a member and move some g | 132 |
| `18_two_sets_one_turn.obl` | Step 76 (rewritten Dec 26): one turn across two silent sets on four planes, 12 cases | 48 |
| `19a_pool_of_replies.obl`, `19b_ports_beyond_words.obl` | Steps 80 and 82 (added Dec 26): for all 576 pools of two replies, the cone of step 9 is the squared bracket and is 0 exactly at one port, and by twos ports cannot be told apart; the word lines keep the word ports, and a line from a port of X to a port of Z does not | 8 |
| `20a_five_cells_three_kept.obl`, `20b_five_cells_two_kept.obl`, `20c_four_cells_two_kept.obl` | Maldacena session (added Dec 26): recovery from part of a code is `covers`. Five-cell code: every three cells recover both questions, no two cells recover either. Four-cell code: two cells recover half | 44 |
| `21a_lines_cross_evenly.obl`, `21b_least_area_is_a_change.obl` | Maldacena session (added Dec 26): with an even number of line ends at each vertex, every cut is crossed evenly; the least area is one `change` of two private readings, neither side reads it, and the ring's parity bit repairs that. Uses the older word `build` twice | 24 |
| `22_crossing_is_the_other_pairs.obl` | Maldacena session (added Dec 26): the two orders of aa on cells 1, 2 and bb on cells 1, 3 differ by a sign exactly when a and b are other. Uses the older words `word` and `enact` | 2 |
| `23_refusing_comes_after_performing.obl` | Step 79 (added Dec 26): on one pair, the law that refuses a pair because u + v is already present can know that only when the comparison of u and v has been performed and was positive | 7 |
| `24a_the_run_that_stops.obl`, `24b_the_run_that_goes_on.obl`, `24c_the_first_step_shows.obl` | Steps 79 and 81 (added Dec 26): the same 80 judgments, with the same verdicts, in a run that stopped at four items and in one with twelve. Before the first step one judgment differs | 161 |
| `25a_row_a_sum_left_out.obl`, `25b_row_copies_refused.obl`, `25c_row_all_made.obl` | Step 81 with two pairs (added Dec 27): the same 231 judgments under three laws. The verdicts are the same when copies are refused (34 things) and when every comparison is made (58 things); 6 change when a sum is left out | 693 |
| `26_same_firing_twice.obl` | Step 85 (added Dec 28): the language takes the same firing under two names, and a list with both has four entries, not three. No comparison tells the two apart. 3 judgments; a planted false one is rejected. |
| `27_a_repeat_is_an_event.obl` | Step 85 (added Dec 28): one x and one y, each of the two comparisons made 0 to 3 times. Which comparisons were made settles the number of things that mean x + y, and no part of the number of events | 15 |
| `28a_the_first_time.obl`, `28b_the_other_order.obl`, `28c_the_same_again.obl`, `28d_a_correction.obl` | Steps 85 and 89 (added Dec 28): `perp` asks if every entry is told apart. The first [x,y] is, by comparisons. [y,x] is, by the order sign. x changed and changed back is, by construction. [x,y] made again is a hidden twin at all three levels, and only a reading of when tells it apart | 11 |
| `29_what_the_state_keeps.obl` | Step 89 and F21 (added Dec 28): which constructions are present settles what every future shows, and no future shows how often each was made | 15 |
| `30a_how_often_is_not_fixed.obl`, `30b_two_parts_and_a_port.obl` | Step 90 (added Dec 28): the things present do not say how many acts there were or which came first; two parts joined at a port say what is present in the whole but not how many events there were, and one bit repairs it. 20 judgments; each one flipped is rejected. |
| `31_two_ends_on_five_planes.obl` | An attack on step 91 (added Dec 28): on five planes with a charged joint item, firing makes j1 j2 x3, which joins exactly two of the five places the start gives, and eight of all sixteen. 7 judgments; each one flipped is rejected. |

## What I could not write in .obl, and why

- **F17 without the constant.** The built `derive` adds the constant itself (`derive_formula` builds with `branch`), so "falls short without the constant" cannot be stated with it. The built language treats the constant 1 as available, like D5 and unlike F4 and F17 (Contradiction C1).
- **Compression defect rank, cone chart, metric example.** These need real numbers. The Boolean core of `.obl` has none.
- **Memory table of the guarded crossing.** This needs `compile` on a stated action family, and I could not confirm its argument form without running it.
- **F24 count, signed-word table.** The F24 claim is a sampled rate. The `word`/`enact` sign check needs `enact` outputs whose exact form I could not confirm without running it.
