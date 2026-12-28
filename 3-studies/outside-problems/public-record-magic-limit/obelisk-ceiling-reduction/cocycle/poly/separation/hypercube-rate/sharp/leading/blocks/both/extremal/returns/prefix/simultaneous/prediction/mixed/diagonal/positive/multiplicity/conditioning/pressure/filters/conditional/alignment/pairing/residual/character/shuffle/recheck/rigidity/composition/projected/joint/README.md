# The signed record, its exact cost and its statistical limit

[Interactive guide](index.html) · [32 words and 20 complexity entries](Dictionary.md) · [Mathematical argument](Proof.md) · [Language and assumptions](Grounding.md) · [Sixteen threads](Threads.md) · [Verification](verification.txt)

**The unrestricted $1/e$ bound remains open.** This study gives the exact cost of composing arbitrary signed prefixes, a classical description of a growing random panel of the weighted quantum law, and the sharp order of Boolean cost for detecting dependence. The panel theorem and general circuit bounds are written proofs with specific Lean checks.

![Joint law, majority test, finite computation and remaining uncertainty](figure.png)

## Scope of the session pass

The refreshed snapshot includes 59 distinct open Codex rollout files and six related earlier segments. They belong to 16 parent and 43 child threads. The snapshot uses open file descriptors and session IDs. Twelve threads had a start as their latest task event. Some open transcripts were idle. The [manifest](census.json) records paths, byte limits, digest, event status and counts. The [parser](census.py) processed 349,275 complete JSONL lines, identifying 752 user-role messages after filtering context, 4,842 assistant commentary messages and 680 final answers. It fingerprinted the messages in [turns.tsv](turns.tsv). This is programmatic coverage, with selected detailed reading and one model checked per parent. The 680 answers have not each undergone independent proof review. Other machines, unrelated closed threads and activity after the snapshot are outside that count.

The [session ledger](here.tsv) contains the openings and locations of 45 user messages and 42 completed answers across two segments. The [prior reconciliation](../../Lineage.md) maps the first 40 answers and their corrections. The next two are [the shared cover](../../Cover.md) at continuation line 4949 and [the multiplicity comparison](../Proof.md) at 5366. The user messages at 5373, 5857 and 6212 lead here. The [thread table](Threads.md) identifies the point of contact with each open parent. [Receipts](Runs.json) include 127 judgments in 16 programs run twice each and checked for identical outputs. Shared.obl is a local translation of the port issue. The other thread examples are representative finite checks.

The [development transcript](/Users/will/Downloads/arkenos%20.obl.pdf) and [specification](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/README.md) distinguish the comparison calculus from its implementation. The [dictionary](Dictionary.md) gives the 32 signatures, rules and uses. F12 fixes cases, readings, target, authorized operations and costs. Each change to that formulation requires its own inference.

## 1. What the record forced

The public-record LP at eight sites and crossover 1/5 has exact value 13148/78125. The later three-qubit 91% rule gives about 23.807681%, with 23.80078% a certified strict lower threshold. The [six-size replay](rational.txt) and [model reconciliation](../../README.md) state the scope. At fixed crossover the unlimited limits are $4\epsilon^2$ and $4\epsilon(1-\epsilon)$. Moving from exact readback to the zero-register cocycle problem supplies a positive failure allowance. For the optimized doubled cube, $E_r/(1+12E_r)\le G_2\le E_r$ with $E_r=B_r/\sqrt r$ on the odd incidence reduction. The amplitude question survives optimization. The operational model differs from Zamora’s measurement problem.

At $h=N\lceil\log r\rceil$ each signing is sampled by its physical trace power. The weighted state is one direct sum. Its signed Fourier component on a mask equals a net sorted-word multiplicity times a known Pauli word, divided by a common normalization. The [computation](joint.py) uses sign readouts from [Words.obl](Words.obl) and arithmetic returned by [Column.obl](Column.obl) and [Carry.obl](Carry.obl). At $r=3,h=24$ the joint energy is 0.9705669753620481. The individual Pauli effects are fair. Their product predicts the parity of a specified induced edge pair with probability 0.6634111657252516. These are finite numbers.

**Named-panel theorem.** Sample up to $c r\log r$ uniform edge names for fixed $0<c<1/e$. Keep their identities. For predicting the selected signs from one copy, the conditional states are equivalent up to vanishing mean trace distance and explicit encoding and decoding to a binary channel. One fair hidden orientation sets the sign of a common bias $B_r/\sqrt r$. Conditional on it the errors are independent. The proof controls a growing family of collective operators by Gaussian measurements, uses symmetry to bound nonconstant modes and applies the physical response bound to every posterior. The conclusion concerns typical random panels. It does not extend to arbitrarily chosen overlapping stars. See [§§1–4](Proof.md).

## 2. What it did NOT force

[Weights.obl](Weights.obl) exhibits 6/8 versus 4/8 agreement with identical supports. [Restricted.obl](Restricted.obl) and [Shared.obl](Shared.obl) show another change. On three attained input pairs 10, 01, 11 the triple-attachment test equals XNOR. Adding the missing 00 by allowing a singleton costs exactly one change. This domain correction came from the [port model](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/Games/Hypergraph.lean).

Classical channels with amplitude 1 pass the support and posterior budget checks and exceed the proposed amplitude ceiling. They supply no simultaneous overlapping-star Pauli realization. The panel-length coefficient $1/e$ in the sufficient estimate comes from an earlier response budget. It does not prove $B_r^2\le1/e+o(1)$.

## 3. Exact minimum repair

| Specified task | Cost or state that survives |
|---|---|
| Unsigned versus signed return under arbitrary suffixes | $2^N$ versus $2^{N+1}$ future classes |
| Signed linear response of a distribution to every suffix | one net signed mass per parity mask |
| Encode an exact conditional density table, odd $r\ge7$ | $N-1$ bits, two signings per density related by global sign |
| Sort n binary choices between two conflicting letters | $\lfloor n/2\rfloor$ shared changes for the inversion sign |
| Compose arbitrary signed prefix records in the best real sign convention | exactly $M-1$ shared changes |
| Distinguish joint from independent on $2r$ random named edges | $\Theta(r)$ shared changes for nonvanishing advantage |

The concatenation upper bound eliminates the last coordinate of an even Z mask. The lower bound uses two orders of concatenation. Their XOR is the gauge-independent commutator of rank $2M-2$. [Fusion.obl](Fusion.obl) supplies the compressed calculation, [Fusion.lean](Fusion.lean) checks the sign and coordinate identities, and [ranks.txt](ranks.txt) verifies all $2^{24}$ mask pairs at dimension three. The rank and affine-subspace arguments are in [§§6–7](Proof.md).

## 4. Next foundational reduction

For a sample of $2r$ signs compare the two majorities of the agreement bits in two halves. Along any subsequence with $B_r\to b$ the signed agreement contrast tends to $\operatorname{erf}(b/\sqrt2)^2$. The unrestricted conjecture is therefore equivalent to an upper bound of approximately **0.20779** on the limsup of this one Boolean test under the actual physical law. A fixed excess would be a genuine advantage. Independence has contrast zero and is an easier null hypothesis.

The remaining condition is simultaneous extension of these random-panel statistics to the same state on overlapping stars. Keep the joint Pauli Fourier table in (1) of the proof. For any collection of signed monomials $V_i$ and any subset of observed signs, the conditional Gram matrix of $V_i^*V_j$ must be positive. The same coefficient must be used wherever masks coincide, with the sorted-word phase. The next test is to append both arms of a matched edge to a typical panel and bound the two-vote statistic using these linked positive matrices. Independent fits to each commuting panel discard precisely that constraint.

Reproduction uses [verify.sh](verify.sh). The archive census uses fixed byte cuts. Proof checks use preexisting dependencies, single-file Lean 4.36.0, one job and warnings as errors.
