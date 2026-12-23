# My checks, written in .obl

Agent-written, 2026-12-23. Each file states one claim from FRAMEWORK.md as `.obl` judgments, using only `case`, `read`, `other`, `change`, `covers`, `force`, `derive`, `build`, `prove` and `refute`. These are the finite-1 words plus `derive` and `build`.

**Not yet run by the Obelisk evaluator.** The Rust `obelisk-lang` is collection code, so I did not run it. Instead I read its rules in `fundamental-9d56c052/rust/src/dictionary.rs` and `engine.rs`, coded those rules by hand in a scratch file outside the repo, and checked every line. All 80 judgments come out as written. Running `obelisk-lang` is not possible from the collection: it needs the `obelisk-core` crate from `obelisk-v8`, which is not in the collection or on GitHub (probably on the Mac mini). Once that crate is here, `obelisk-lang` on these files settles them.

| File | Claim | Judgments |
|---|---|---|
| `01_d5_one_product.obl` | D5: XOR with constants reaches 8 of 16 two-input functions; one product reaches all 16 | 24 |
| `02a_f4_constant_k3.obl`, `02b_f4_constant_k4.obl` | F4: the constant 1 is in the XOR span of K_n's rows exactly for even n (n = 3, 4) | 6 |
| `03_f17_determination_derivation.obl` | F17: fixed by the readings exactly when derivable from them | 8 |
| `04_fusion_forces_xor.obl` | Dec 21 fusion theorem: of all 16 bits k(f, g), only constants, XOR and XNOR survive without the shared interior | 17 |
| `05a_quarter_turn.obl`, `05b_quarter_turn_memory.obl` | Dec 21 quarter turn: order four, not two; one bit is not enough memory, two are | 5 |
| `06_critical_cover_five_cycle.obl` | Critical cover on an odd cycle: no one-bit cover (all 16 cuts listed); a two-bit cover uses all three nonzero reports | 20 |

## What I could not write in .obl, and why

- **F17 without the constant.** The built `derive` adds the constant itself (`derive_formula` builds with `branch`), so "falls short without the constant" cannot be stated with it. The built language treats the constant 1 as available, like D5 and unlike F4 and F17 (Contradiction C1).
- **Compression defect rank, cone chart, metric example.** These need real numbers. The Boolean core of `.obl` has none.
- **Memory table of the guarded crossing.** This needs `compile` on a stated action family, and I could not confirm its argument form without running it.
- **F24 count, signed-word table.** The F24 claim is a sampled rate. The `word`/`enact` sign check needs `enact` outputs whose exact form I could not confirm without running it.
