# Evidence and physical cost

[First activation](First.md) · [Main theorem](../REPORT-51.md) · [Live experiment](index.html) · [Plates](evidence/plates.pdf) · [Research snapshot](heads.tsv) · [Pinned checksums](pins.tsv)

## Two distinct lower bounds on opening access

**Resident support.** A positive witness is any set of observations of the current cut sufficient to allow that hit. The commuting-square proof in Section 5 of the report covers every stationary, anonymous, arbitrary-order implementation retaining the first pair across different second hits. It applies to positive decision-tree leaves as well. A read of an aggregate depends on all residents used to obtain it. Assume the actual pair is available. Each of the six remaining residents must matter. The proof would fail if an external arbiter secretly ruled out one order or held the missing information.

For the specific rule, an independent calculation enumerates every induced subgraph with distinguished ordered proposal. Sort the auxiliary vertices by their two adjacencies to the pair and their induced degree, then minimize the triangle of adjacency bits over all remaining permutations. For each permitted positive proposal ask whether *some* choice of k residents including the pair gives a pattern never seen on a refused positive proposal. In the 35 representatives there are 140 positive grants. For k from 2 through 8 the numbers with **no** such witness are 140, 140, 140, 140, 134, 87, 0. A single success via a small witness cannot be extrapolated to the whole service. [Checker](aperture.py) · [Counts](evidence/aperture.log).

**Scalar evidence.** Promise that the offered pair hits and that the current cut is a reachable shape of this service, in unknown order. Charge one per selected unordered adjacency entry. Ask for the smallest certificate of acceptance at an opening instance. The verifier must also reject every refused hit on every other reachable cut. The three answers are:

| Type | Minimum | One witness in local coordinates |
|---|---:|---|
| E | 10 | 03 05 12 14 17 24 27 36 47 56 |
| U | 13 | 02 03 05 06 07 12 13 14 23 34 35 36 56 |
| V | 13 | 02 03 05 06 07 23 24 25 35 45 56 57 67 |

Local coordinates list the actual candidate endpoints first, then the remaining slots in increasing order in the printed example. In V this order is 0,7,1,2,3,4,5,6. Use the opening values at the indicated entries, including zeros. Any permutation of the evidence with the corresponding test works. The bound concerns the size of a sufficient witness for that input, without free knowledge of its location in a real acquisition procedure.

**Proof.** Write the upper triangle of the opening as m. Form every refused positive example q with its candidate in positions 0,1 and with all 720 orders of the rest. There are 451,935 distinct strings. A proposed support certifies iff it intersects every support of $m+q$ over the binary field. Remove supersets. The three remaining families have 1,181, 7,818 and 7,827 members. For each budget take one uncovered set, branch over its possible first selected entries excluding earlier siblings, and remove the covered sets. An empty family accepts. Zero residual budget with an uncovered set fails. These cases partition all possible witnesses. The first feasible budgets give the table. The [exact code](certificates.py) additionally rechecks the witnesses against every original difference. [Results](evidence/certificates.log). Without the promise of a hit, an explicit test of the offered incidence suffices in addition. No assertion of optimality in that variant.

## What the interpreter actually computes

Let $d(u,v)=T_u(v)+v=B(u,v)u$. With $D=d(u,v)$, $a=T_{v+z}(D)$ and $r=a+D$, the expression $a+T_{z+r}(D)$ equals $B(u,v)z$. If D vanishes this is immediate. Otherwise $D=u$. If $B(u,z)=1$ then $a=u$ and $r=0$. If it vanishes then $a=u+v+z$ and $r=v+z$. Either case returns z. This is the [earlier relay](../attachment/internal.py).

The [compiler](emit.py) takes its actual proposed actor x and recipient y as the first two arguments. The other six operands have interchangeable positions. Represent bit b by $bx$. Disagreement implements sum. On a hit the Boolean product of two encoded bits u,v is $d(u,d(y,v))$. Integer addition uses the binary carry $(p+r)(q+r)+r$. The rows for lengths 1, 2, 3 fit 3, 6, 9 bits. Only the low nine bits of each length-four count are used. In the packed triple $(w_4(i)\ll11)+(w_4(j)\ll1)+c_3$, selecting positions 0,1,2,3,4,5,7,11,13,14,15,16,17,19 is sufficient. The search in [walk.py](walk.py) hits all positive versus negative bit differences. It excludes every smaller subset in this packing on the reachable support. The full integer triple is the mathematical policy. The truncated circuit need only agree on that support.

Let A be the encoded acceptance bit. Output $T_{d(A,y)}(y)$ for that very y. Even on a miss all constructed bit values remain zero or x, so the last actor vanishes. No separate accept flag is passed to another writer. A hardware substitution after this point defeats attachment. Ordered slots in source files express input wiring. They do not specify which resident should be selected next.

| Quantity | Cost and scope |
|---|---|
| Installation | Eight actual grades in the supplied bank and actual directed proposal, all on the same cut |
| Positive plant | 10 writes to first complete return, 11 through use, 22 through undo, no extra persistent residents |
| One compiled proposal | 4,618 other and 2,412 turn values including the gated write, even on refusal |
| Ten evaluated proposals | 70,300 expression results without inter-call optimization, plus 7,030 per extra attempt |
| One-output circuit | Peak 162 live grade values in the named-value evaluation, original inputs counted, inputs discarded at last use |
| Keeping seven other outputs | At most seven additional retained values by that convention, plus any copies, dispatch or installation hardware |
| Plant-only native words | Peak nine values counting fresh result before releasing old recipient, eight stored between hits |
| Scheduling and progress | No bound on attempts, stalls, backtracks or apparatus time |
| Verification | Eight terminal scalar readings per claimed grade against the original basis, then independent Boolean force judgments |

This named-value metric allows repeated operand use. Neither free fanout nor an in-place allocation of the guard is proved physically. In particular, the 22-hit native undo tests the grade path. Reversibility of **permission** on every actual edge follows from the finite edge check. Reversible uncomputation of expression scratch is an additional engineering problem. The [native ledger](evidence/native.json) gives distinct encountered grade counts, byte counts, judgments and SHA-256 for each file.

**Evidence levels.** [Lean](formal/verify.sh) checks 30 local results about the isolated exchange and outward links, then five about the square and the path criterion. [Log](formal/verify.log). Python exhausts the policy graph, shortest-path lower bound and scalar supports. Bit-sliced evaluation checks the compiled circuit on all 35 times 56 proposals, 1,092 incident. Permuting the last six positions permutes contributions to exact sums. The [Rust interpreter](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) executes [27 actual source files](controls) and 167 individual reversed verdicts. Every intermediate comparison profile is checked against independent arithmetic. The long controls concatenate a literal plant prefix with one compiled decision. Exhaustive circuit evaluation is separate from the representative Rust executions. [Native log](evidence/native.log).

## Dependency map

| Supplied | Derived | What fails when removed |
|---|---|---|
| Common cut and F18 | Six-step grade identity | A history-sensitive permission can distinguish the cuts |
| Backtrack and independent-triangle identifications | Geometric interpretation from Report 50 | The unsigned result still holds |
| Continuous third contact with two writes | Conditional conversion in eight hits | Extra final write can erase it |
| Anonymous grants with either order possible | All eight residents necessary for first-pair recovery at two hits | An external order breaks the square |
| E/U launch and present graph rule | Reversible use, wound returns, exact shortest uniform length | Bypasses restore all grades with wrong history |
| Actual same-input write | Correct next effect on the involved residents | Shadow wiring and stale grants |
| Effective forward selection | Finite forward completion | Waiting and arbitrary inverse alternation |

**F-rules and vocabulary.** D1–D3 and F1–F4 support distinctions and questions. F5–F8 are used with supplied comparison tables. D4–D7 and F9–F11 distinguish disagreement and nonlinear formation. F12–F14 concern joint cases, charges and observations. The positive grant and bypass tests are F15–F17 fibre tests. F18 gives the invoked update. F19 supplies no progress requirement. F20–F22 require continuation compatibility, realized here by the edge equations. See the [primitive audit](../attachment/ATLAS.md) and [algorithm](../quantum/peer/ALGORITHM.md).

| Dictionary words | Exact use or boundary |
|---|---|
| model, port, line, case | Supplied finite service, input positions, actual contact, reachable history |
| word, bit, read, compare | Printed trace, Boolean carrier, terminal test, graph entry |
| other, change, branch, turn | Grade sum, nonlinear Boolean product, no data branch needed, invoked contact |
| braid, produce, witness, compose | No signed braid assumed, actual grade output, sufficient observations, common launch and edge rule |
| compile, enact, covers, force | Source generation, occurrence supplied, exhaustive reachability, implication on each fibre |
| switch, perp, cancel, derive | Proposal substitution, silent pair, inverse, relay identities |
| reuse, reversible, build, encode | Newly effective turn, inverse path, supplied controller, distributed grade record |
| decide, perp_inf, prove, refute | Permission decision, persistent blindness on identical full cuts, native verdict and reversal |

**Relation to parallel work.** [Origin 91](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3f2d344766a88c07b5568ca13008cf9a9458459b/new/relational-origin/HANDOFF-91.md) separates chart recovery from role assignment and gives an unsafe snapshot example. Here orientation can be unrecoverable even when the unordered engaged pair is known. The [socket analysis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/OCCURRENCE.md) adds an independent physical input path. Our rule allows every pre-evaluation substitution and grants no claim about an external command source. [Board and contact notes](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d450e54a08be14d03136a34afb99c293b3080a37/new/joint-acquisition-frontier/core-concordance-v1) are pinned for comparison. The contact law here acts on current grades. The return quotient enters only the audit. No scalar quantum extension or protected phase is used.

## Replay

Run `bash REPLAY.sh` at the root of the extracted release. The archive includes the interpreter, stand-in core, locked Rust sources, raw peer excerpts, comparison data, all checks and figures. System prerequisites are listed in README.txt. To replay from the repository, set B to the absolute path of the pinned obelisk-lang executable and run `bash verify.sh` here. With all source objects present, `CHECK_REFS=1` additionally compares the pinned copies against Git. The interpreter version and source provenance are those of the previous observer experiments. The replay checks the new results using the pinned Report 50 root data. It does not rebuild the earlier root classification or claim physical execution.
