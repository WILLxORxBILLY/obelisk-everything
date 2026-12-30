# 05E · Which machine is being allocated?

[Composed controls](examples/compose.rs) · [Exact data](evidence/compose.json) · [Verified growth](evidence/audit.txt) · [Peer identities](evidence/peers.tsv)

## 1. The order of compilation

**Fix the legal joint control.** A supplied input must determine all mandatory moves from the recorded live label. Include required private controls, enabled actions and outcome obligations. Reachable zero-mass states still count. A missing command under a promise has no row. An observable refusal needs its prescribed result and successor. Account for the same supplied input on reversal. If a joint command hides an actor needed to choose a move, the actor must be present in the live interface or supplied externally under the actual contract.

**Carry enough population information.** For a fixed legal transcript and affine views of the surviving history space, retain the earlier keep equations. Restrict the left and right observation maps $A,B$ to the direction space of this fibre. The common row-space dimension
$$ h=\operatorname{rank}A+\operatorname{rank}B-\operatorname{rank}[A;B] $$
is exactly the number of shared bits needed for full opposite-side incidence queries, by [04D](../blueprint-binary/SEPARATOR.md). Include every required future view, then recompute after a pin or reuse. Keep local coordinates and offsets that enact the action. The label alone need not be an executable state. On an inconsistent keep there is no surviving history. Arbitrary guards or weights require their own representation. Never infer occurrence support by dropping a zero-mass edge.

**Use the spectral pair on the resulting graph.** For a proposed radix use the [verified right-neighborhood policy](../blueprint-binary/SPECTRAL.md). The rounded cumulative all-start minimum has log size
$$ T\log_2\lambda + d\log_2(T+1)+O(1) .$$
Only $(1,0)$ permits a stationary finite allocation. At two letters and radix two an incoming leak on a saturated fibre gives $(1,1)$, and every other case has $(1,0)$. For a fixed undersized receipt alphabet report the horizon cost. With permission to vary the externally saved radix, use the least-feasibility test. At radix two select an exact structural case from [05B](WIDTH.md) if available, otherwise the [guard algorithm](GUARDS.md). The provided CLI uses the guard algorithm with optional relative refinement. The structural shortcuts are mathematical alternatives.

## 2. A sufficient product bound with a joint lower certificate

Suppose the true input supplies each local command, guards are checked, and local interval programs use vectors $u^{(i)}$ and receipt radices $r_i$. On the actual reachable joint domain $D$ a valid allocation takes the product of local copies at each admissible label tuple. The allocated size and receipt alphabet are
$$ U_D=\sum_{x\in D}\prod_i u^{(i)}_{x_i},\qquad R=\prod_i r_i.$$
Proof. On a legal command take componentwise steps. Undo each component from its own digit and reject a reconstructed tuple violating the joint guard or domain. The component inverses imply the joint injection. As usual arbitrary padded tuples must never become legal inputs. Pair digits by mixed radix. This result presupposes that the resources actually provide $R$ values. Two separate one-bit streams cannot be silently charged as a single bit.

For the *same* graph and receipt contract, any certified joint lower total $L_D$ gives a one-bit certificate if $U_D\le2^{1+\lceil\log_2 L_D\rceil}$. One can use a stronger explicit joint allocation instead, or take the componentwise minimum of both feasible vectors and **rebuild intervals**. Simply switching between the old dispatch tables can collide. A restricted menu need not preserve the independent product's least radix or its least capacities.

**Compact pricing.** If the indicator of $D$ and the local copy terms factor on a supplied tree decomposition, evaluate the sum by multiplying local terms once and summing private variables into separator tables. Each partial table conditioned on one separator value sums products over that subtree alone, by induction on the tree. If bags have at most $w+1$ variables of domain at most $q$, each bag requires at most $q^{w+1}$ assignments times local factor and incoming message count, with $q^w$ entries per proper separator. Contract duplicate bags first. Intermediate integer bit lengths are bounded by the sum of all factor bit lengths plus the sum of log domain sizes, rounded up, for nonnegative integer factors. To rank a tuple globally sum over smaller possible next values with its preceding coordinates fixed, then use mixed radix within the final tuple. Unrank by reversing those comparisons. At most $\sum q_i$ conditioned sum evaluations suffice in either direction, without listing the product. This is decomposition width of **supplied domain factors**. Bounded state-graph width of an unknown optimal capacity problem is a different condition. A compact upper price can coexist with an expensive joint lower-bound search.

## 3. Replays and memory ledger

The [Rust composition example](examples/compose.rs) tests two synchronized reset bits. Both commands send every state to 00 or 11 respectively. With all four legal starts, the diagonal targets use every slot at radix two before the two off-diagonal arrivals. The growth pair is $(1,1)$, and three digits give the least vector $(2,1,1,2)$. With only diagonal starts and that invariant domain, the pair is $(1,0)$ and two digits suffice at $(1,1)$. The checker verifies the policy certificates and Rust reverses every supplied test move. The domain restriction is explicit. Zero weights on the off-diagonal starts would not change the four-state answer.

In [Sync.obl](../blueprint-binary/native/Sync.obl) the two displayed values on input 11 are $U$ and $U\oplus E$. The active common dimension is zero with those two views alone. Include later recovery of $E$ on the right and it rises to one. Keep $U=1$ and it falls to zero. The observer still has that keep. Undo restores the two displays and reuse still needs the actor. Counts at right values 0 and 1 are $(1,1)$, masses $(0,3)$, count parity $(1,1)$ and both answers remain supported. Normalized probability one is insufficient to infer Force. No operation chooses a history.

| Resource | Charge |
|---|---|
| Live code | $\lceil\log_2\sum c_i\rceil$ bits globally packed, plus any separately retained actor absent from the labels |
| External saved digits | $T$ bits at radix two through $T$ unreversed moves, or $\lceil T\log_2R\rceil$ for a fixed-length packed stream |
| Supplied input | Known to inverse by contract. If stored, charge its actual stream, up to $T$ bits for arbitrary binary words. The shift example recovers it from the rank and receipts |
| Depth or time | Stationary maps use no public phase. Count a variable-depth stack pointer or explicit clock separately, up to $\lceil\log_2(T+1)\rceil$ bits for a bounded counter |
| Codebook | One interval per defined edge, plus capacities, label prefix sums, action indexes and any inverse checks |
| Population | Occurrence, mass, parity and keep equations reside in the observer unless the machine must carry them. Exact weighted inference has a separate complexity boundary |

## 4. Cross-checks

[Integration 05](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8870d122d40866769816af8286df8cfd1f970e9f/new/integration/report-05) permits compatible profiles in its deterministic discounted transport theorem. Its columns reduce to the radix-one comparison for incompatible singletons. A command may otherwise route a profile to several overlapping supersets. Its mixed bank example at positive response error has $2^{\Theta(\sqrt T)}$ dimension. That closed, response-approximate contract is outside the sharp all-start recurrence used here. All our approximations preserve exact responses.

[Hidden-return 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6fcd103c01c7d57f0946db4dae1bbcb7009957b/new/hidden-return/05/REPORT-05.md) §7 gets $5/8$ on reuse versus $1/2$ after a redraw. Its Theorem 05.1 rules out a computable preparation cutoff in the specified guarded closed realization problem. Here the input already gives finite live control, with supplied commands and external receipts. Neither the LP nor the spectral test extracts a finite controller from arbitrary response laws. [05D](CERTIFICATES.md) handles the additional distinction between feasible certificates and optimal ones.
