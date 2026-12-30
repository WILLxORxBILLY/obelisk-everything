# Report 05 · How many exclusion calls must fail?

[Proof and replay index](README.md) · [Interactive atlas](atlas.html) · [Source data](atlas.json) · [Report 04](../sensitivity/REPORT.md)

**The main result is a restriction on reductions.** Suppose a deterministic program tries to exclude a colour from a smaller alphabet using exclusions from a larger one. In the model where the source is a hidden table, even adaptive access to the larger exclusion oracle has a cost. Any successful polynomial-resource reduction needs, on a single legal source and admissible run, $\Omega(n/\log(n+2))$ separate batches each introducing a circuit that actually emits two different nonblank colours. Here $n$ is the seed length. A reduction making only single-colour calls cannot work in that model, even if those calls sometimes fail density. No such lower bound is proved for a fully disclosed input circuit.

The other main result concerns actual encoded CNF lists. Conditional on $\mathrm{NP}\ne\mathrm{coNP}$, a sound total omission verifier must meet a nearly $H/(m-1)$ combined product and width bound at **every integer input length** in arbitrarily long intervals. This rules out some globally small verifiers. Polynomial-time verification and the intermediate cap remain unresolved.

## 1. Exclusion in both directions

[Full proof](ROUNDS.md) · [Budget figure](figures/rounds.png) · [Trace figure](figures/trace.png)

$D_m$ concerns a circuit with $m+1$ possible colours and a distinct blank symbol. On promised inputs at least half the seeds are nonblank and all such seeds agree. Exclude one colour different from that common value. For $j<m$, $D_j$ implies $D_m$ by one legal fixed recoding. The opposite implication, even for $j=1$, remains open here on explicit inputs.

For the reverse simulation let $J=j+1$, $D$ be direct hidden-table probes, $s$ table probes per target seed, $T$ distinct targets and $C=D+2sT+s^2$. The controller must tolerate every valid choice of answers, including arbitrary replies on invalid queries. The following sufficient obstruction tests each compare to $2^{n-1}$.

| What is bounded | Reduction impossible when the following is at most half the table |
|---|---|
| All targets single-colour or empty | $D+JTs^2+2s$ |
| $r$ batches of at most $b$ targets, arbitrary legality | $(1+Jb(2s+1))^r C$ |
| At most $k$ batches with a fresh actual colour conflict per run | $(1+JT(2s+1))^{Jk+1} C$ |

In the first case, different output traces must disagree on a common address. Blanking two disagreeing traces costs at most $2w-1$ at residual width $w$ and drops the width of all remaining traces. In the unrestricted case two different traces may coexist. Either a small set of blanks shrinks every such collision or the adversary can save one for later. The proof realizes the saved collisions backwards, avoiding all later blanks and conflicting assignments. The last bound charges a stage to one source colour only when a new collision has to be saved. Many stages then charge the same colour. The obligations can all be realized on a single legal table. This is why the count measures actual conflicts. Computational hardness of the ordinary circuit is a separate question.

## 2. A bound across consecutive raw lengths

[Construction and proof](LENGTHS.md) · [Guard figure](figures/guards.png) · [Cost figure](figures/cost.png)

The $m$ proposed suffix fixes must survive as $1^r0^{m-r}$. A verifier must have some accepted rank and never accept $r$. This is a premise about all nested inputs. A failed commitment has no answer. Under the stated complexity hypothesis the earlier missed-negative argument applies simultaneously to a polynomial range of legal layouts. Each ordered literal of a long guarded clause can vary all but one of its bits. A single pin makes exactly one word kill the clause on positive sources. On the selected negative sources all base model sets are unchanged. After choosing an accepted rank at the common origin, one fixed proof accepts that origin and no other word on the associated face. All other words may be indistinguishable.

Two types of tautology fill the gaps between lengths. With $H$ counting only the gamma-framed base list and implicit switches, there exist $N_j\to\infty$ and $\epsilon_j\to0$ with
$$
 \forall H\in[N_j,N_j^j]\cap\mathbb N,\qquad
 w(H)\ge1,\quad s(H)+w(H)\ge (1-\epsilon_j)H/(m-1).
$$
This concerns implementations of the same verifier at each length, including after specializing the certificate. The bound is sharp for the corner readout in the number of independently varied bits. The exact coefficient for arbitrary verifier constructions is unknown. A syntax-dependent omission works on the constructed family alone. It does not satisfy a demonstrated global contract.

## 3. What is uniform on fully given inputs?

[Derivation, circuits and primary sources](PROMISES.md) · [Profile figure](figures/profile.png)

At fixed $m$, $D_m$ is equivalent to deterministic joint enumeration of at most $m$ words for polynomial-length zero-error promise outputs. All questions in the proof are legal. The entire output shares one list. A verifier of the word itself lets us select a valid candidate even when other valid words exist. To obtain binary recovery under $D_m$ it would suffice to lift the dense binary task to a sampler of a single canonical checkable certificate for the correct bit. Conversely binary recovery trivially supplies that lift. A uniformly successful arbitrary seed need not be a fixed certificate.

The original [cap iff](../sensitivity/COLOURS.md) gives $c\le m$ exactly when $\mathrm{NP}=\mathrm{RP}$ and $D_m$. An intermediate minimum would therefore separate prZPP from prP, even as it implies $\mathrm{NP}=\mathrm{RP}$. The argument supplies no unconditional class separation. The promise need not extend to a self-reducible total problem and a verified prefix need not carry a complete witness.

## 4. Packed-bit witnesses

[Blueprint comparison and proof](PACKED.md) · [Packed figure](figures/packed.png)

On the actual two-letter, radix-two reduction at `76337dd1` a geometric rounding correction leaves at least one unit of slack at the hub. Lowering a prefix of the delay chain yields at least $Q+1$ distinct certificates at the **optimal packed bit width** for each allowed lifting value in the specified interval. The three-label control has three accepted vectors at two bits. The seven-clause source with unique assignment 100 has a symbolic image with $Q=2^{42}$ and optimum 83 bits. The large graph is counted from the published construction. Its trillions of labels were not instantiated. The relative approximation theorem is compatible with this multiplicity.

## 5. Verification and boundary

[Lean log](rebuild.log) · [Native evidence](native/verify.log) · [Exact calculations](build.log) · [Render checks](render.log)

Lean checks the finite trace, allowance, counting, padding, mask and capacity arguments specified in the index. The complexity reductions and quantifiers over machines, circuits and asymptotic intervals are written mathematics. Native Obelisk checks the four-index-bit control and its reversals. The signed extension has separate exhaustive Python checks. The original dictionary lacks one unused import, with both certificate routes documented in the [native notes](native/README.md). All proofs here extend the study from `35dd66849f303464364d5025ab595e9f7a8d2b83`. No new foundational rule or reconstructed historical claim is used.

The outstanding questions are unconditional $D_m\Rightarrow D_1$ on explicit circuits, a general deterministic isolation implication, and a sound total polynomial verifier without the bounded-size restriction. The lower bounds in this report do not settle any of them.
