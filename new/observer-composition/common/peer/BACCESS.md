# 19.1 · Access, cost and failure ledger

[Main report](REPORT-19.md) · [74 layouts](evidence/costs.json) · [Adverse sources and paid variants](evidence/controls.jsonl) · [Totals by operation](evidence/totals.json)

## Installation, supply and retention

The rank-six installation has six original axis profiles, six residents, three independent command profiles, one duplicate shadow and four **additional** auxiliary axes. The eight-dimensional installation uses eight axes, eight residents, the same three command slots and one shadow. Both have 20 named pins. Each model supplies a 20 by 20 binary comparison table (400 entries including symmetry and the diagonal). Calibration fixes the old coordinates, two independent auxiliary hyperbolic pairs and zero cross terms at six. Setup has the same header with three dummy zero commands in the replay. Rank-six Dwire used 16 pins and 256 entries. The alternative effective synthesis at six adds one mixed input, 323, and enlarges the table to 441 entries. The duplicate is a negative control, never an independent measurement of authenticity. No constant roster, transport actor list, physical conversion or up-to-date association is inferred from a learned answer.

For transparent wiring, `header` in [machine.py](machine.py) constructs only pairings. Public axes, residents, input slots and the monitor can be simultaneously supplied under this model. An adaptive request communicates three masks, $3r$ bits in the logical chart. The matching supplier sets their **actual** pairings against every installed port. This is a priced installation operation requiring source access, not a feature of an answer-only controller. The file names, extra pulses, selector policy, phase of every command, program text and operator order are external. Within the CLI each program is immutable single assignment. It issues even inactive turns. Copy by value, arbitrary named fanout and routing in a common calibrated chart are allowed. Each two-argument turn occupies an actor and a target and produces a new version. There is no placement-distance cost metric in the specification. The logical shape and byte inventory below expose those dependencies rather than assuming a physical wire fabric or actual processor clock.

Each active mount takes one pulse and its inverse per site at six ($D u$), two and their inverses at eight (3 then 252). Capture compares each original with its actual pulsed version before undo. Every restored actor, returned signal and reversed lift has a full equality check against the incoming version using all $w$ basis comparisons on the difference and a zero anchor for `covers`, where $w=10,8$ respectively. The protected capture supplies $r$ hit flags per mount, joined to one admission condition. Body logic yields one control bit for setup/stop, two bits for data/reuse including one masked scalar. Only a success passes the scalar to the learner. Setup authorization must survive between commands as at least a valid/invalid distinction in the external issuer, scoped to a stable bank. Changing banks without invalidation breaks it. The data job also measures its own mount. A failed command can still evaluate internal values. The refusal is a release policy, with no native short-circuit.

The caller retains the command until the required outputs and full return verdict are captured. At rank six each independent live transport carries four actual residual bits, with a six-bit projected copy also retained in the serial experiment. Those residuals do not remain as additional state after inverse and release. The logical occupied-bit model counts every newly assigned profile at width $w$, each braid pair at $2w$, predicates at one and output bits explicitly. Peak counts a new result before retiring operands at last use. It excludes the input bank, program, communication, temporary subexpressions inside one dictionary evaluator and host state. All-assignment sum is also given. The native interpreter retains a name environment, actual comparison-answer rows and JSON. Neither number is an interpreter heap estimate. Signals, projections and gate results can carry auxiliary data even with a single live ingress. Checking all returns against retained input versions is stronger than checking only the visible six bits. It is weaker than cleaning an irreversible interpreter's memory.

A learned frame can be stored explicitly in $r^2$ bits (36 or 64) in canonical sorted order. The full unordered family has 32 or 4,608 frames, so 5 or 13 bits suffice to index it with an agreed enumeration. The actual replica embeds explicit masks in the program and has $w+3$ pins. [Replica receipts](evidence/replicas.jsonl) charge construction and all signal reversals, 88 turns for six and 96 for eight. Logs on disk also retain the trial labels, triples, original and noisy bit, source hashes, frame answers and residual masks. They are audit records outside the learner. No irreversible erasure of a receipt or the program archive is provided by an inverse transport.

## Arithmetic and word accounting

Let $k$ be transport length and $P$ the pulse turn cost, 12 or 32. For the direct staggered program the exact counts including the reverse words are

$$
C_{\rm data}=P+6r+6k+1,\qquad C_{\rm setup}=P+12r+2(r+1)k,\qquad C_{\rm reuse}=P+18r+8k+3 .
$$

A data request evaluates one full frame product, a reuse request three, and a setup checks two pilots. The 1 and 3 in the turn formulas pay for typed corrections. The $6r$ includes $3r$ signal steps and their actual inverses. Each request visits all residents. A calibration pilot measures first, middle and last signals and pays for all $r+1$ transports, including the common pin. Echo signals are uncomputed as soon as their needed displacements are retained. Stop only issues the mounted pulses and checks them (106 assignments at six, 143 at eight). An equivalent direct job under the `braid` route can cost extra indexed `read` operations. The historical `braid(a,x)` emits $(T_a x,a)$, so a braid counts as one turn, and the indexed read is charged separately. The final `read packet` is an assignment distinct from an indexed `read(...)`.

| Scalar job | Turns incl. braid | Indexed reads | Compare | Other | Change | Covers | Assignments | Bits total / peak | Bytes |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 Dwire | 48 | 55 | 98 | 53 | 18 | 12 | 285 | 1282 / 151 | 7930 |
| 6 paper | 127 | 0 | 157 | 48 | 21 | 15 | 369 | 1945 / 232 | 11021 |
| 6 full seven | 91 | 0 | 157 | 44 | 21 | 15 | 329 | 1545 / 192 | 10152 |
| 6 graph five | 79 | 0 | 157 | 43 | 21 | 15 | 316 | 1415 / 172 | 9854 |
| 8 Dwire | 80 | 73 | 162 | 91 | 24 | 16 | 447 | 2540 / 249 | 12683 |
| 8 four | 105 | 0 | 161 | 52 | 27 | 19 | 365 | 1465 / 152 | 10893 |

The previous guarded program and the direct replacements solve the same scalar tasks. In particular the latter also check their new inverse obligations. The improvement includes changed expression types and scheduling. If one keeps dynamic braid/read for the echo, the eight row takes 413 assignments, saving 34. At six the five row takes 352. Results are not a lower bound over all possible rewrites of Dwire. Holding other costs per invocation equal and pricing each row by nonnegative linear weights gives an exact break-even test. For the eight case, taking turn and braid to cost $T$, read $R$, comparison $C$, XOR $X$, change $H$ and a same-width cover $K$, the replacement saves exactly when

$$73R+C+39X>25T+3H+3K.$$

At six use width-specific cover costs. Five saves exactly when $55R+10X+12K_7>31T+59C+3H+15K_{11}$. These inequalities exclude placement and storage. Add their deltas to the right if priced. The setup and reuse costs, before post-run judgments, are as follows.

| Variant | Setup assignments / turns | Reuse assignments / turns |
|---|---:|---:|
| 6 Dwire | 537 / 84 | 602 / 120 |
| 6 paper | 698 / 266 | 688 / 227 |
| 6 full seven | 613 / 182 | 636 / 179 |
| 6 graph five | 584 / 154 | 619 / 163 |
| 8 Dwire | 847 / 128 | 898 / 176 |
| 8 four | 687 / 200 | 712 / 211 |

The scripts charge **one per explicit `produce`** independently of the historical metadata field. The main rows prepare actors by `other` and issue zero `produce`. Every listed `change` is a paid Boolean product. Each `turn` or `braid` is separately counted, including a silent one. A full frame multiplication is an additional semantic count of work already expanded in the table. It is never treated as a free primitive. If budgeting one further unit per semantic product, add one per data and three per reuse on either side. The historical assignment `produce(a,x)` returns $a+x$ only on a hit, otherwise zero. It cannot substitute for a reversible turn. The two erasure controls return [1,0,1] when testing zero collisions and self-turn.

In [extras.py](extras.py) the positive preparation route really emits 12 effective `produce` calls at eight (minimal by the [separate Rust search](length/positive.rs)), or 40 at six with the extra bridge (an upper bound). One mixing resource is necessary in the latter restricted model since separate orthogonal seed banks cannot produce an effective mixed hit. These jobs still pay XORs for all other ordinary operations. Actual data assignments become 366 and 342. The paid change plus produce counts there are 39 and 61. The setup/reuse totals become 688/713 at eight, 606/645 at six. Changing the available preparation expressions changes which pulse subexpressions can be shared. All these calls are re-prepared per job. An installation retaining the prepared actors would keep their profiles and wiring for later turns.

The optional packed check uses record keys 0 and 1 with correct target anchors. `covers` enforces equal targets on equal keys, exactly enforcing every member of the conjunction. Positive and negative controls include the old job under the same rewrite. The resulting counts at six are 257 old and 282 new, and at eight 409 old and 321 new. Packed widths 80, 158, 138 and 162 mean 3,160, 12,403, 9,453 and 13,041 possible pair tests respectively. These wide operations are not interchangeable with single-bit gates. [The ledger](ledger.py) reports the corresponding all-pairs budget on normal cover calls too.

## Total workload and empirical timing

Apply the actual cost of each fixed body once per matching request. Eight six-dimensional sessions have 1,575 scalar calls. Six eight-dimensional sessions have 186. All 14 setups are included. The same 1,775 issue events yield 3,536 retained reply bits if all status and payload bits are archived. The 1,761 requests carry 32,814 logical command bits before encoding headers ($1575\cdot18+186\cdot24$). There are 36 channel flips on this common subset. The repeated 46-session experimental inventory is larger. Program bytes below are total issued uncompressed source, including repeated headers. A cached program can share the body across inputs. Post-run proofs, benchmarks and the learner's own external computation are separate.

| Six + eight | Assignments | Turns | Comparisons | Indexed reads | All assigned bits | Source bytes |
|---|---:|---:|---:|---:|---:|---:|
| Old + old | 541395 | 91920 | 187650 | 102027 | 2541182 | 15102486 |
| Paper + four | 658771 | 222883 | 281317 | 0 | 3382561 | 19662513 |
| Seven + four | 595091 | 165511 | 281317 | 0 | 2745761 | 18279150 |
| Five + four | 574384 | 146387 | 281317 | 0 | 2538691 | 17804536 |
| Old + four | 525183 | 97002 | 187512 | 87489 | 2327936 | 14749404 |

The full seven and mixed rows use measured fixed-body prices extrapolated to the common workload. The raw [ledger](evidence/ledger.log) additionally charges one reuse per session, increasing five + four to 583,608 assignments and 148,957 turns, and old + old to 551,599 assignments and 93,936 turns. For assignment minimization on this menu choose Dwire at six and the replacement at eight when the six input need not itself be transported reversibly. For minimizing issued turns the old pair wins. If all transports must be reversible words, the graph and full contracts require different choices as proved.

The [optional process benchmark](bench.py) used 25 randomly interleaved repeats per body after warmup, U at $(21,4,8)$, writing files beforehand and timing a complete `run` subprocess and collection of its output. [Samples](evidence/benchmark.json) give median milliseconds 14.45 old, 17.57 paper, 17.67 full seven and 15.44 five at six, then 20.72 old and 18.24 four at eight. Process startup, parsing and JSON are included. These are local observations with scheduling variance. No claim of universal timing, hardware latency or energy follows.

## Negative controls and current limit

- The same-value clone pulsed **instead of** an unchanged monitored slot, a miss and a pulse undone before capture each fail. Moving the monitored path too, or replacing both uses by an equal profile after the pulse, passes. A stopped command only tests mounting.
- Wrong fixed end, missing last or middle, swapped returns and duplicate coverage fail pilot tests. A damaged transport return fails release. The internal correction corruption gives an accepted wrong value as proved in the report.
- Changing the first endpoint **after calibration** breaks the stable path assumption. The controls give accepted ones instead of zeros on U6 at $(3,1,2)$ and U8 at $(1,1,2)$. No pilot can guarantee that an adversary does not change future wiring.
- The previous learner receives a scalar only after acceptance. Native `prove force` in these files evaluates a deliberately stated finite observation of the packet, including the admitted wrong-answer controls. The corresponding `refute` must fail individually. This checks exactly what was asserted.

For larger calibrated ranks, displacement length is at most $r$, and $d\le r$. A dense list of actors can be built in $O(r^2)$ XORs from the chart axes. Once available, a fixed number of transports plus a full echo uses $O(r)$ turns per scalar, with $O(r^2)$ explicit guard comparisons. A guarded setup uses $O(r^2)$ turns and comparisons. Thus after $O(r^2)$ scalar calls the guarded service can use $O(r^3)$ turns and $O(r^4)$ explicit comparisons, plus re-preparation, placement, controller and the actual costs of any wide words. These are upper bounds under the profile-access model. They are not end-to-end quadratic execution time.
