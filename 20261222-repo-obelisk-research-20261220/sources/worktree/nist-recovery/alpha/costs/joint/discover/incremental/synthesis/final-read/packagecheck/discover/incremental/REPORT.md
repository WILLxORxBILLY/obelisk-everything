# Minimum repair of a live record

[Replay the 3D experiment](Repair.html) · [Tomography](counts-plot.png) · [Transducers](networks-plot.png) · [Reproduction](RUN.md)

**Every prior aggregate survived at the same address with the same value.** Across the three target changes, the Obelisk path selected 1,225 extra rational coordinates in tomography and five on the network tables. Every addition was necessary. The six tested implementations produced identical updated records and predictions, including the optimal two-observation policy at all 3,108 context and schedule combinations. Compiled incremental classical methods used substantially less CPU. Storing the earlier distinctions reduced later repair requirements for everyone.

## What changed

The experiment retains A, extends it to support B, then retains that whole history as C and D arrive. Freezing only the immediately preceding target would answer a different question. The records are independent across known contexts. Counts in the table sum their dimensions.

| Dataset | Transition | Kept | Added | Live | Contexts patched | Added leaf bytes | Correct / total |
|---|---|---:|---:|---:|---:|---:|---:|
| Tomography | A → B | 2,001 | 932 | 2,933 | 493 / 772 | 104,110 | 195,755 / 203,024 |
| | B → C | 2,933 | 293 | 3,226 | 216 / 772 | 53,074 | 193,598 / 203,024 |
| | C → D | 3,226 | 0 | 3,226 | 0 / 772 | 0 | 193,598 / 203,024 |
| Transducers | A → B | 26 | 5 | 31 | 4 / 5 | 814 | 248 / 264 |
| | B → C | 31 | 0 | 31 | 0 / 5 | 0 | 252 / 264 |
| | C → D | 31 | 0 | 31 | 0 / 5 | 0 | 252 / 264 |

The initial A optima were 197,875 and 251. Keeping A saved **77 of the 370** coordinates that B alone would have needed for C, a 20.8% reduction. It also eliminated the need to patch 50 contexts. B alone had 2,660 coordinates versus 2,933 for A together with B. Thus the 77 avoided additions came with 273 more coordinates already retained. After C, a record for C alone could use 2,348 and 25 coordinates respectively. Cumulative retention consumes more space in exchange for supporting all past families. The comparison does not establish that keeping everything minimizes lifetime cost.

### Two actual repairs

![Histogram 4, total 70, retained point and both new directions](counts-plot.png)

For histogram 4, total 70, the two unit mixtures {(29,41), (33,37)} and {(27,43), (35,35)} agree on the entire retained record [4,0,4,4,8,4,6]. Under C their new values are [7,3] and [10,8]. The best common predictions make three and two mistakes respectively. One new coordinate already separates this particular pair. Two are needed for the entire context. The witness menu exhibits the separate necessity of each. No individual candidate class splits at B → C.

![Two transducer configurations separate under B](networks-plot.png)

In N_vs_Ea_opt, columns 5 and 3 have old values [3,0,3,6,5,5]. The two new measurements are [4,2] and [2,0]. Appending two copies of column 5 to each gives losses zero and two. All eight independent dimensions are now covered in this context. The next two changes require no queries here.

## Native implementation and information boundary

The inputs come from the previous frozen study of the [NIST tomography tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and [NIST numerical transducer tables](https://data.nist.gov/od/id/mds2-2844). The former has 25,378 tutorial shots, 4,300 distinct ordered count candidates, and 772 known histogram and sum contexts. The latter has 33 equally weighted configurations grouped by five known CSV files. These are in-sample experimental targets. No physical or quantum-computational claim is made.

A uses the four detector predicates A ≥ 6, B ≥ 10, A > B and A odd, or the four rounded endpoint quantiles of distinct legal network masks. It adds the XOR and AND of the first pair, the XOR of the second pair and the AND of the two XORs. B replaces the four compositions with |A−B| ≤ 4, A divisible by 3, B divisible by 3 and A ≥ 12 or, for networks, four quantiles of previously unused masks. C computes the same compositions using the four replacements. D reverses and complements C. The updater receives one current oracle at a time. The only prior basis imported is the committed A basis. Neither saved repair lists, later bases, future target words nor policies enter the selector.

1. **Initialize once.** [Preparation](prepare.py) and the [driver](kernel.cpp) reconstruct the original A dictionary once and materialize its sums on every feasible leaf. The retained matrix R consists of selected distance rows. Its columns of stored leaf values occupy independent immutable buffers. The live workspace keeps a right inverse U and a basis N for ker R. The input simulator holds the observations. Tests of the later schedules start from the initialized A state.
2. **Find only missing directions.** The scalar oracle returns the bit loss for two unit candidates forced to share one word. The driver streams one row at a time and projects only onto the null directions of R. A zero residual or a full existing span needs no new sensor. For nonzero residuals the unmodified local Obelisk core_krylov routine selects independent rows of D N, with zero dynamics and prime 1,000,003. Its input contains no labels or prior answer. [Selector code](live.py) and [native CLI samples](receipts/counts-cli.json). No full new basis is computed. If the old record has rank zero the whole target is missing, so the restriction is the entire problem.
3. **Extend instead of reinitializing.** For a selected row d, choose a current kernel vector v with d v ≠ 0, take u = v/(d v), add u to U, and subtract u(d w) from each other column w of U and N. Delete the consumed null direction. Integer numerators and denominators implement the update exactly. This changes working metadata. All earlier sensor and leaf columns retain their addresses and bytes. A zero repair leaves the dual arrays unchanged.
4. **Obtain only missing values.** The archive computes the new sensor sums on the earlier weighted blocks. The Obelisk path uses a 512-entry carry table actually compiled by the pinned Swift finite engine and evaluated by apply on all inputs. [Compilation](compile.json) and [application](apply.json). The host composes four nibble operations for 16-bit sums and interval differences. Detector cuts use prefixes. Network queries use a small subset table. Controls use direct arithmetic. The archive must still have access to the source or an equivalent side channel. Positive repair dimensions make recovery from the former summary alone impossible.
5. **Decode.** Calibrate the current words at the support of U or one example for an empty basis. For any current target indicator row f, predict its total as (f U)(R z). When the target is constant and the record empty, the optimal loss is zero and the calibrated word suffices. Fit the two-probe policy by minimizing each conditional branch independently for every legal first question. The only deployment observations are first and optional second binary answers. The old leaf sums supply the scores. The decoder and policy may change even with no new stored sums.
6. **Check externally.** The [pinned replay](replay.py) compiled the old records, selected probes and full distance responses on actual separating blocks for all 713 positive transitions. The engine's finite.protection selected every supplied repair direction as necessary. Its apply decoder agreed on every witness. [Receipt index](receipts/index.json). This is a separate finite check. The unbounded lower bound comes from the argument below. The pin has 549,248 bytes and SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e.

This is a new study driver around unchanged Obelisk routines. Projection, the incremental inverse, archive access and policy optimization are supplied operations shared with the controls. The measured Obelisk path uses the imported local rank code and precompiled Swift arithmetic table. It does not launch a process per repair. Generation of receipts is excluded.

## Proof of the exact minimum

Fix a context with n candidates and allow all nonnegative integer multiplicities z and all future within-context appends. Each target word yᵢ has eight bits. The scalar loss Dᵢⱼ is the Hamming distance. For each disagreement exactly one bit must be wrong. A record must determine the optimal total loss for every append.

Two blocks are equivalent precisely when D z = D z′. To see necessity, append more copies of i than the mass of either block. Its word now wins all eight majorities, revealing (D z)ᵢ. For sufficiency write sᵢ = 2yᵢ − 1, v = z − z′, t = ∑ vᵢ and a = ∑ vᵢ sᵢ. From Dv = 0 we obtain sᵢ · a = 8t for all i. If t ≠ 0 then u = a/t has sᵢ · u = 8 and u · u = 8 by summing against vᵢ/t. Thus every sᵢ equals u. Otherwise t = 0 and summing against vᵢ gives a · a = 0. Equal mass and equal bit counts yield equal loss profiles after every append. In the all-equal exception all optimal losses are zero.

With R frozen and N spanning its rational kernel, the exact minimum is

    Δ = rank(D N) = rank([R stacked with D]) − rank(R).

Any additive rational repair on the free multiset monoid is a rational matrix P. Sufficiency forces ker(R) ∩ ker(P) ⊆ ker(D). Otherwise clear denominators and split a violating vector into positive and negative blocks, then use the forcing append. Hence P must have at least rank(D N) rows. Choosing independent rows of D N and appending their corresponding original rows from D attains it. This proof is independent of pivot order and the encoder used by the classical controls.

Every reported rank was independently verified over the rationals. For each selected coordinate j, clear the denominator of the corresponding right-inverse column. Its two signed parts agree in every retained and added coordinate except j. Append enough copies of its anchor to both. Their losses differ by the cleared denominator. [All tomography witnesses](counts-proof.json) · [All transducer witnesses](networks-proof.json). The bound concerns rational additive coordinates for arbitrary multisets, not minimum bytes, oracle calls or the minimum code for one fixed set of leaves.

## CPU and memory

Apple M4, thread CPU, 15 shuffled rounds. The table reports the median time for a complete sequence of three changes from A. Twenty sequences were averaged per network sample. Preparation, compilation, verification, plotting and initial A construction are excluded. Repair includes loss calls, residual construction, selection, updating the inverse and archive computation of the missing sums. Through policy adds calibration, prediction and two-probe optimization. RSS is median peak whole-process memory over five separate launches including inputs and runtime. It is too coarse to interpret small differences as an advantage.

| Method | Tomography repair ms | Through policy ms | RSS MiB | Network repair µs | Through policy µs | RSS MiB |
|---|---:|---:|---:|---:|---:|---:|
| Obelisk | 58.012 | 58.820 | 37.13 | 291.66 | 322.37 | 25.33 |
| Obelisk cached | 56.024 | 57.147 | 37.75 | 316.55 | 352.77 | 25.31 |
| Integer elimination | 9.442 | 11.778 | 37.08 | 38.04 | 88.64 | 25.27 |
| Cached integer | 10.501 | 13.129 | 37.67 | 41.69 | 61.69 | 25.36 |
| Compiled elimination | 2.066 | 5.080 | 36.94 | 6.99 | 53.79 | 25.30 |
| Fused incremental | 1.442 | 5.464 | 37.06 | 6.38 | 50.26 | 25.30 |

[Timing samples](cpu.csv) · [Stage medians and quartiles](timing.json) · [RSS samples](rss.json). Integer elimination is the matched Python callback. Compiled elimination processes exactly the same residual and scalar calls in C++. Fused incremental tests each streamed row against the shrinking kernel and can terminate at full rank. It has the same access and a lower call count. Over B, C, D the matched methods used 108,234 / 435 in-memory scalar evaluations versus 93,667 / 353 for fused, counting repeat calls. These are not distinct pairs. The repeated evaluations avoid retaining a new distance table. No changes were announced, including D. Zero writes still require checking for a change.

| Live allocation, bytes | Tomography | Transducers |
|---|---:|---:|
| Initial leaf columns | 176,896 | 4,040 |
| Final leaf columns | 334,080 | 4,854 |
| Final sensor rows | 26,797 | 217 |
| Dual workspace and reserved column headers | 1,135,200 | 8,712 |
| Context containers | 179,128 | 1,184 |
| Shared input vectors | 798,572 | 38,160 |

The aggregate arrays use two bytes per slot, including an empty slot for each row. Every method retained identical arrays. C++ sizes use observed vector capacities and element sizes, excluding allocator overhead. The compiled patch function has a 5,408-byte stack frame. The append function has a further 1,456 bytes. The 512-byte arithmetic table is loaded once. Peak Python allocations for the uncached Obelisk runs were 111,640 / 5,320 bytes, versus 713,248 / 6,512 with caching and 808 / 808 for the compiled callbacks bypass. They are separate tracemalloc measurements excluding compiled state. The small network timings have substantial dispersion. No speed or memory advantage specific to Obelisk is established.

## Geometry and checks

The [viewer](Repair.html) represents a block by its multiplicity vector in real ℝⁿ. After each accepted row the point is the orthogonal projection onto the cumulative row space. A QR decomposition produces the axes, and successive segments are the differences between actual projections. The display keeps the old common direction and two new directions when possible. For larger repairs it includes the final contrast. It verifies that each final pair separation survives projection. Other separations can shrink. This visualization uses floating point. It does not score or prove equality. Distinct inputs may overlap before a repair.

[Independent verifier](verify.py) checks every legal leaf, all 1,230 directional collisions, the full inverse and annihilator, the cumulative rank, and agreement with the previously raw-file-audited policy. [Bounded verification manifest](audit01/manifest.json) and [evidence validation](validate.log). The [Lean probe](Probe.lean) checks the append recovery criterion, collision implication, prefix preservation and guarded continuation result. [Axiom output](lean.log). The dimension argument is a written proof. Parsing, timings and finite checks are computational self-audit. All six paths passed an additional overflow and undefined-behavior trap run. The old general adaptive-fold warning concerns potential exponential table growth. This experiment fixes depth at two and n ≤ 25. No Lake builds or changes to the shared repositories.
