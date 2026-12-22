# C76 at three returns · Does the boundary enact its own test?

[Interactive experiment](index.html) · [Combined Lean file](Joined.lean) · [Kernel reports](Joined.log) · [Force logic](Authority.obl) · [Integer witness](balanced.json) · [Verification](verify.log)

**No execution law follows from the static boundary record.** The same contractions admit a reader that reports both ports, a reader that merges them, a connected second test, a discarded complement and a vetoed second test. An interpreter that only sees the common record cannot tell these apart even with its entire infinite state trajectory. On the actual fixed-prefix native experiment there is a stronger obstruction. Every finite admitted classical transcript has the same support in both worlds, including adaptive reuse of fresh trials.

**There is an exact way to eliminate setting selection.** In the enlarged model, one common strip and two terminal tests give an erasure channel with the same success probability in both worlds and at every turned start. Both verdicts are unambiguous. No setting is selected in response to a draw, start or guessed world. A coherent strip, a retained coherent failure branch and a way to expose its outcomes are extra physical resources. The linear extension tests what a law could implement. Static comparison cannot supply the law.

![Circuit](ports.png)

## 1 · Inputs and operations

Use the [prior three-return conventions](../three-returns/README.md) and the [two-return interference experiment](../noncommuting-interference/README.md). World 0 is untwisted and world 1 is C76. Label Q₈ by 1,i,j,k,−1,−i,−j,−k in that order, with X,Y the least and next bit. The verifier addresses triples by 64g+8h+k. Only outcomes are public. Distinct triples contribute separate squares, while terms within one history interfere.

Eight alternating wires carry a tag and an offset bit e. At position r the initial site is Y(tag) XOR ((r mod 2)e) and the final site differs by e. Matched endpoints agree in tag and offset. At cut (a,l,b), rotate left by a, translate the first l tags on the left by the fresh draw and move the first b of those positions to the end of the active block. Require active offset XOR zero and prefix XOR equal to Y(draw). The sign exponent is t X(draw) times the sum of e X(tag) over the original active interval. The amplitude factor is one half.

The fixed prefix prepares nested L₁₃, uses (0,4,2), the original A strip and (2,4,0). The folded A numerator starts with D₁₄₂₆ and uses reflection numerators 4I−E on bonds 0,1,6,7. Its denominator is 4⁴ 8². Append the second strip and a final (a,4,2) for a in {0,2,4,6}. D indexes the 1,430 planar matchings of sixteen endpoints, reversed input then forward output. L indexes the 14 planar caps. Both are zero based in [recursive partner order](../strip-intersection/census3.py). A native strip uses identities, matched cups and caps and adjacent R = I−E/4 with E² = 8E. Auxiliary pairs close inside the strip. The external comparison assumes the sampled instrument. This study does not derive it from a bulk path integral.

The native success channel is a single terminal vacuum event with all losses pooled. The [inherited modular sweep](../three-returns/meet.log) and [independent scan](../three-returns/scan.log) agree on 55 appended families, 2,027,025 projective pairings per family. Every entry has a common live history. This includes all 40 appended cut types with a fixed A prefix. The all-reflection-depth interpretation uses the [modulo-five crossing reduction](../strip-intersection/README.md). We checked the inherited counts, seed order and native receipts. We did not rerun the C++ sweep. The very first active interval splits all four nested pairs. Half the independent offset assignments have odd active parity and are lost in either world. Subsequent contractions cannot restore lost mass. Thus both click and miss are possible in either world for every trial of this family.

## 2 · Removing the execution law

Start from [D6](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md), [F19](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md), [F20](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md), [F21](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md). The equation Qₕₐ(t) = Qₕ(at) gives a successor for an admitted interaction and a fixed view. It says nothing about which interaction is admitted or selected. The distinction matters even if every requested comparison can be evaluated.

Let K(h,a) allow a move at public history h. It may encode any common policy and arbitrary memory. Let Sₜ(h,a,r) mean report r has positive support. A transcript is admitted recursively when each step is allowed and its report possible. [Execution.firstDifference](Probe.lean) proves at arbitrary finite depth that a transcript exclusive to t exists **iff** there is a common reachable history, a common admitted action and a report possible only in t. Take the first unsupported step in the other world for necessity. Append that step for sufficiency. This remains exact when S depends on the whole history, including conditional states. To apply the full-support obstruction to resets we use the fresh-trial premise above. A circuit carrying unclosed quantum memory between trials would need a separate conditional support calculation.

Execution.sameAllDepth and Execution.native prove that arbitrary common reporting and history-dependent selection cannot turn equal supports into exclusion. Applying a deterministic terminal decision to a common transcript preserves the collision. A physical trial whose rate differs can still support statistical inference. A veto that depends on the world and is directly visible would itself be a new observation.

For a record R and permission relation A, a uniform allowed choice exists exactly when each attained fibre has an action in the intersection of all its A(x). This is Execution.uniformChoice. If the input is fixed by an exchange that swaps two actions, no deterministic equivariant choice exists at the fixed input. A supplied orientation bit suffices for this two-action problem. The two actual caps need not be exchange symmetric. The symmetry statement is a separate conditional theorem.

A more direct counterexample to self-enactment keeps the whole numerical apparatus fixed. Change only permission from granted to vetoed after the first port. The static record, including every signed amplitude, is identical. The set of attainable verdicts differs. Join76.noStaticRun allows arbitrary internal state and a decision on the entire infinite deterministic trajectory. It still cannot recover both laws. A random seed common to both completions can be fixed in the same argument. This refutes necessity across compatible completions. A rule that ties permission to a specified physical resource would reduce the completion set and needs its own evidence.

## 3 · One apparatus, two mutually exclusive verdicts

Let P be the projection onto normalized matching L₆ and Q = I−P. Use P as the first terminal test. On its Q branch, retain the state, apply R on zero-based bond 1 and test L₁₃. All remaining outcomes are erasures. The second effect is Q R† |L₁₃⟩⟨L₁₃| R Q, bounded by Q, and the two effects are orthogonal. Merely recording a pooled miss cannot enact this operation.

The Gram numerators in order L₆,L₉,L₁₃ are

    4096   512    64
     512  4096   512
      64   512  4096

Divide by 4096. Each closed paired component contributes 8. Acting on L₁₃ by E₁ gives L₉. Hence the reflected bra has overlap 1/64 − 1/32 = −1/64 with L₆. The sign after projecting away the first port is positive. Write Mᵢ for the raw amplitude map ending at Lᵢ. The two rows of maps are

    first, C76           P₀ = M₆
    second, untwisted    W/64 = (64 M₁₃ − 16 M₉ + M₆)/64.

Here P₀ denotes a raw amplitude map, distinct from the projection P. For every start stack the wrong-port maps P₀ in world 0 and W in world 1. Their combined rank is 262. Appending the two right-port maps raises rank to 265. [space.py](space.py) checks the full joint row relations, with [integer certificate](space.json). [The full check](checkspace.py) also verifies duplicate rows. The three free coordinates are a = W at start 0 history 137, b = W at start 2 history 137 and d = P₀ at start 0 history 136, each in its right world.

Write T = {±i}, O = {±j,±k}, J = [g∈O][h∈T], B = J[k∈T], D = J[k=−1], Z = J(−1)^Y(k). On the simultaneous kernel of the wrong ports the **entire** signal is

| Start | Raw W in world 0 | Raw P₀ in world 1 |
|---|---|---|
| 0 or 4 | a B | d Z |
| 2 or 6 | b B + (64/95)(b−a) D | (d + (31/95)(b−a)) Z |

There are 371 distinct rows. A nonzero minor modulo 1009 certifies the lower bound. The remaining 106 rows have exact rational dependence relations checked over all 1,430 columns using arbitrary precision integers. The chosen independent rows imply arbitrary pivot values over characteristic zero. This also explains the earlier extra support on −1. The same difference b−a changes both channels. **Setting b=a cancels both start dependences at once.** The U channel still cannot be uniform in the third draw in this architecture.

[balanced.py](balanced.py) solves for a=b=128q, d=q by exact elimination and clears denominators. The [245 nonzero coefficients](balanced.json) are shared by all starts, ports, worlds and histories. No claim of shortest sum is made. After the factor 64 the two nonzero amplitudes are 2q B and q Z. This recovers the earlier pointwise filtered history support in both directions, with a sign on the fresh draw in the C76 channel. It gives

| World | First test | Second test | Squared numerator in common units |
|---|---:|---:|---:|
| Untwisted | 0 histories | 16 histories at 2q | 64 q² |
| C76 | 64 histories at ±q | 0 histories | 64 q² |

![Addresses](histories.png)

A conservative contraction normalization takes K = 8192 times the sum of the absolute integer coefficients. Each unnormalized matching has at most 2·8⁸ unit matrix entries by assigning the eight pairs and the initial site. Its operator norm is bounded by its Frobenius norm, below 8192. Scaling the sum by 1/K suffices. This norm bound does not realize the sum with native gates. With H = 8192 · 4⁴ · 8² · 2³ · K, including both normalized ends, the first strip and three draws, the success probability is 64q²/H², approximately **3.65171 × 10⁻²⁸** for either world. See [exact fractions](result.json). This is a very weak success probability. No optimization of the scale is claimed.

The channel therefore returns the true world with probability p and an erasure with probability 1−p. Pooling the port names hides even the rate in this construction. With independent replay authorized, the probability of only erasures after n trials is (1−p)ⁿ. There is no finite perfect deadline. The geometric limit requires continued execution, fresh preparation and an available reset.

## 4 · Exact prices and proof boundaries

![Ranks](ranks.png)

* **Single terminal cap, no start access.** For each of 14 unreflected planar caps, stacking all four starts makes every untwisted row a linear combination of twisted rows. One reflection before L₁₃ raises rank 214 to 217. [U](U.json) attains an untwisted-only click at every start. [V](V.json) attains the reverse already with L₁₃. Thus the terminal reflection minimum for a uniform-in-start untwisted herald is one with a freely weighted second strip and a single planar cap plus terminal reflections. This removes the geometry bit required by the previous nested-cap calculation. A reflection changes the allowed measurement.
* **Fixed sequential ports L₆ then L₁₃.** Without the reflection the second numerator is 64M₁₃−M₆. In the stated verdict assignment, the forbidden rows already have rank 148, the whole joint rank. With verdicts exchanged the rank is 146 and the whole rank remains 148. Two directions survive on the second port alone. The first port cannot herald world 0. Thus neither assignment supports two conclusive labels without a reflection. One suffices. This is a fixed-pair minimum. [Relations](lower.json) and [check](lower.py) cover both assignments. For the displayed assignment a native second strip also fails because its first L₆ event has a common live row. Exactly one freely weighted strip suffices in the extension charging whole strips. This is not a gate count.
* **Reporting.** With one shared erasure, any deterministic reporting of these three raw symbols preserves both exclusions iff it is injective. Two labels necessarily merge one verdict with the erasure or with the other verdict. Three suffice. This is a single-trial reporting cost. Two different probes with an externally remembered setting change the model.
* **Actuation.** For the explicit three switches O,C,P, reporting either exposes the symbols or erases them all, the coherent connection either carries Q forward or dumps it, and the veto either permits or blocks the second test. These are independent alternatives used to probe what is forced. C76 has an exclusive transcript iff O. Untwisted has one iff O AND C AND P. The [joined proof](Joined.lean) derives this from the signed data at every start. The three switches are a countermodel family, not a claim that all possible physics has three fundamental bits.

![Law table](laws.png)

The verdict “both now” has two classes. The visible set of verdicts has three. Enabling any missing subset produces eight distinguishable futures. To query one switch, grant the other two. Thus less than three bits cannot preserve all enabling repairs, and the three bits suffice. This uses ObeliskSearch.memory_iff for the three singleton requirements. In the candidate Boolean cost model the conjunction takes exactly two shared change gates from the three flags. The flags as a panel take none. A status bit about success cannot itself authorize a use. The nonempty Q state in both worlds is witnessed by the three additional cap tests in [the audit](audit.py). If permission only means that a Q branch can physically survive, its availability is common. If permission means a controller allows the branch to be used, this is an independent question.

## 5 · Keeping Q while stripping the weighted sum

![Complement test](sieve.png)

Return the second strip to the native grammar and grant the coherent complement of L₆. The second output uses W = 64M₁₃ − 16M₉ + M₆. Require a single click to exclude the wrong world at **every** turned start. A single nonzero residue at any start in that world prevents it. The same criterion applies if a fresh hidden start has full support on every trial.

The [new test](jointq.py) stacks the four starts before eliminating a pairing. At port 00, every one of the 2,027,025 projective pairings has at least one common history at some start modulo five. The start and history can depend on the pairing. Thus **the coherent complement alone cannot give even a one-sided universal click at this port**. The same result holds at port 01, with the final reflection removed. A single positive support witness per world suffices, and the computation found simultaneous ones. Because the omitted factors are powers of two, a nonzero residue implies a nonzero exact amplitude. A first-port L₆ click already has common support. Early loss supplies a shared erasure. For fresh full-support starts this gives equal support at arbitrary classical reset depth as well.

The [generalization](complement.py) runs over all planar end caps with zero or one adjacent reflection and projects away L₆. Discard the identically zero functional and identify proportional integer vectors by gcd and sign. [The 56 directions](complements.json) each give four separate tests and one joint test using the same [pairing engine](../three-returns/meet.cpp). Of the joint tests 44 exclude a universal herald. The other 12 leave 168,466 pairing and direction combinations undecided out of 113,513,400. The [joint log](jointq.log) and [fixed-start log](q.log) count representatives, with no probability weighting. For each total line the first two numbers are the start index (5 for the stacked test) and direction, followed by the counts dark in both residues, live only in U, live only in C76, live separately without a common history, live together, and the work count.

Fixing the start before searching is more permissive. At direction 00 the four modulo-five runs leave 15,467, 10,427, 15,467 and 15,467 representatives respectively. The [joint modulo-three and modulo-five screen](bothmod.log) leaves 14,327, 5,698, 14,327 and 12,752 without a two-world certificate. The modular image is a quotient. It cannot detect the difference between every pair of integral representatives of the same pairing. [The exact lift](lifting.py) therefore expands the entire larger modulo-five remainder by both conventional uniform choices of crossing numerator, 4I−E and I−4E, in recursive insertion order. In [the lift log](lifting.log) each row gives the leading numerator coefficient, start index, then counts for neither, only U, only C76, both and sample exclusive words. All **113,656** exact lift checks had live support in both worlds. This covers those particular integral words only. Inserting a word trivial in the modular quotient can change the integral result. In particular a fixed hidden start reused across many trials cannot be moved inside a per-trial existential quantifier.

## 6 · Language and reproducibility

The [candidate dictionary and complexity definitions](../concordance/Ontology.md) retain their prior scope. The [.obl evaluator](../../../fundamental-9d56c052/.local/target/debug/obelisk-lang) checks finite judgments. None is a complexity class separation. The roles of the six programs are distinct.

| Program | Preserved claim |
|---|---|
| [Signed](Signed.obl) | 8,192 addresses compressed to 128 assignments. Three bit planes for +128q, +q, −q with direct zero-discrepancy force checks. |
| [Physical](Physical.obl) | Pooled support over all draws at each start and twist. These are verifier facts. |
| [Outcomes](Outcomes.obl) | The two conclusive fibres, free miss, infeasible symbol and information lost by pooling. |
| [Authority](Authority.obl) | Profiles generated with other and comparison. Each missing switch collides. Shared cost checked at budgets one and two. |
| [Repair](Repair.obl) | All eight enabling suffixes and both directions of partition recovery. |
| [Continuation](Continuation.obl) | Extra turn operations on a comparison plane. Compile and reuse are relative to that supplied alphabet. |

The [rival continuation laws](../../../necessity-29078/Read.md) and [executable history](../../../history-replay-29159/README.md) supply independent checks on the difference between a common actor, a chosen schedule and a view. The four peer programs were replayed separately. The geometry and rank results here use the boundary tensor, independent of those examples.

[Joined.lean](Joined.lean) concatenates [Probe.lean](Probe.lean), the body of [Balanced.lean](Balanced.lean) and [the connecting statements](bridge.part). Lean 4.36.0, one thread, warnings as errors, zero builds. The combined run prints 26 standard-axiom reports including the imported recovery criterion. The signed dot products use a packed exact polynomial evaluation at radix 2²⁵⁶. Row i is the coefficient at degree i. [pack.py](pack.py) bounds every absolute coefficient by the sum of absolute weights times the maximum path entry, below 2²⁵⁵. Adding half the radix to each digit therefore produces no carries. The kernel checks the packed sum, every address, the herald equivalence and matched energies. [audit.py](audit.py) and [the JavaScript check](test.cjs) also evaluate the uncompressed integers. Diagram generation, packing correctness relative to the paths, exact rank certificates and the inherited modular census are external checks. Join76.blocked proves the elimination implication given the linear consequences. Lean does not replay the large rank calculations.

Run `source env.sh && python3 -B verify.py` for fast checks, `bash replay.sh` for the local calculations and single-file Lean runs, or `RECOMPUTE=1 bash replay.sh` to regenerate all 14 contraction tensors and the new complement sweeps. The default also recomputes the three caps used by the balanced witness. The inherited C++ logs remain fixed inputs in each mode. Use the existing macOS tools, Python with NumPy, Node and the indicated read-only cache. [Inputs](INPUTS.sha256) · [Native requests and receipts](native.json) · [Study hashes](SHA256SUMS).

## What the record forced

The first exclusive step criterion applies at every finite depth. The augmented linear model admits one start-independent, rate-balanced observation with two unambiguous verdicts. The detector produces a definite continuation on Q once that channel is connected and allowed.

## What it did NOT force

Visibility, retention and authorization do not follow from the static amplitudes. The laws 111 and 110 in O,C,P order agree on all static reads and differ after Q. Muting or dumping gives the other two single-resource collisions. Native closed trials retain click and miss in both worlds. Unequal rates elsewhere remain possible. The argument does not cover arbitrary coherent networks spanning multiple unfinished trials.

## Exact minimum repair

For the fixed pair, grant the common weighted strip, retain Q, allow one terminal reflection and keep three distinct reports. No setting bit is required. The execution criterion on the stated completion cube is O·C·P. Its full future needs three status bits. Different choices of physical implementation may enforce dependencies between those bits.

## Next foundational reduction

At fixed start, determine whether the integral strip words represented by each unresolved modular pairing all have equal two-world support after the retained complement. The joint-start theorem settles direction 00 for a single universal click. For the wider cap menu there are twelve unresolved directions. A proof must handle the whole inverse image of a pairing or supply an exact separating word. None of these arithmetic permissions grants a physical wire that preserves Q.
