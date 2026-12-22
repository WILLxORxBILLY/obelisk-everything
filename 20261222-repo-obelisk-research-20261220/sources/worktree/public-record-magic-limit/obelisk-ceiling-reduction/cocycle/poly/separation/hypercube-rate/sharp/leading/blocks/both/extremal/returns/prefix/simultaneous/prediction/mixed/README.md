# Sparse prediction on a signed Pauli prefix

**The unrestricted $1/e$ bound remains open.** The strongest new result is a necessary delocalization condition for any persistent advantage. It holds for scattered sets of outcomes. It also allows more adaptive reads than the single-ball argument. A separate, finite experiment finds a gain from choosing the final commuting measurements after the first three answers.

[Proof and definitions](Proof.md) · [Interactive explorer](explore.html) · [Lean](Probe.lean) · [Kernel audit](audit.txt) · [Native checks](native_mix.txt) · [Prediction table](menus.txt) · [Concentration](concentration.txt)

![Loss and two branches of the optimal three-read rule](overview.png)

## A test for the unrestricted constant

For odd $r$, one incidence component has $M=2^{r-1}$ sites and $M$ centers. For edge $(i,j)$ write $P_{ij}=X_i Z_{B_j\setminus i}$ where $B_j$ is the star at center $j$. The real operator is $T=\sum\sigma_{ij}P_{ij}/(M\sqrt r)$. Take a signing maximizing $B=\|T\|$ and the prefix $\rho=T^{2Mr}/\operatorname{Tr}T^{2Mr}$. The [previous conditioning theorem](../../../Prefix.md) gives maximum scaled absolute far-pair correlation $B^2+o(1)$. Product states give the benchmark $B\ge (1-1/r)^{(r-1)/2}\to1/\sqrt e$.

A list consists of $Z_i$ for sites and $R_j=Y_{B_j}$ for centers, with no incidence between the two selections. It covers $M-o(M)$ coordinates. Let $S=M(\log r)^\gamma/r$ with $0<\gamma<1/10$. Write $p_{(a)}$ for the list probabilities in descending order.

**If $B\ge 1/\sqrt e+\delta$ along a subsequence**, for any fixed positive $A,C$, eventually on that subsequence every such list satisfies
$$
 \sum_{a\le \exp(C S\log r)} p_{(a)}\le \exp(-A S).
$$

Thus a lower bound $\exp(-O(S))$ on this sum for one suitable list and one maximizing signing in every large odd dimension suffices to prove $1/e$. The same follows from list entropy $O(S\log r)$. These conditions are sufficient. We have no converse from equality to prediction.

* [§1](Proof.md#1-a-channel-estimate-with-no-common-list) shows that any adaptive tree of $q$ single-bit Pauli reads, including incompatible reads and repeats, changes the signed mean by at most $2\sqrt{2q/M}/p_r$. The central algebraic step combines the before and after Gram matrices prior to applying the matching sweep. Individual mixed terms need not have the required zeros.
* [§2](Proof.md#2-transfer-to-actual-prefix-prediction) allows an arbitrary new list at every leaf. Positive success at $O(S)$ actual mistakes after $o(M)$ reads suffices. At $O(S)$ reads even $\exp(-O(S))$ success suffices. This smaller-budget test reduces to a single ball.
* [§3](Proof.md#3-a-coherent-example-requiring-a-growing-number-of-final-lists) constructs a coherent benchmark state requiring $n-o(n)$ bits of list choice for positive success where $n=2^{\lfloor\log_2 r\rfloor}$. Reading $n$ physical markers succeeds with probability tending to one. This state attains the benchmark and is not known to be a maximizing prefix.
* [§4](Proof.md#4-scattered-outcomes-and-a-logarithm-more-probes) proves the displayed estimate. Low entropy pays for a short sample and the deletion of high-error coordinates. The localized norm then bounds evolution from arbitrary small sets. Combining the translated acceptance sets before taking their probability allows $O(S\log r)$ reads with $\exp(O(S))$ possible final lists, at the same rare success scale.

## Finite experiment

Use **flat signs**, $r=5,M=16,k=80$. Norm optimality of these signs has not been established. Choose an inclusion-maximal compatible list with exactly ten coordinates. All distinct reads must belong to the final list. Predict all ten answers and charge expected wrong fraction including the read positions. This finite protocol uses compatible reads only. Its loss differs from the large-dimension tail event.

Exhaustion gives 16 balanced lists and 160 lists split eight and two in either order. For each transcript, the last decision minimizes the sum of minority masses of the unread bits over admissible completions. Earlier decisions minimize the sum of the two successor costs over queries that preserve a completion. All masses remain unconditional in the recurrence. With a preselected list there is still adaptive choice of read order. The first read may be fixed to $Z_0$ by cube translations and transpose symmetry of the exact flat prefix.

| Reads | Best preselected | Choose list after reads |
|---:|---:|---:|
| 2 | 25.9921% | 25.9921% |
| 3 | 21.8256% | 17.9688% |
| 4 | 16.9724% | 14.7070% |
| 7 | 6.3047% | 5.2528% |

[Full recurrence](menus.py) · [Independent depth-three search](policy.py) · [All eight forecasts](policy.json). Read $Z_0,Z_1,R_{14}$. If the Z answers agree, take sites $0,1,2,3,4,5,8,9$ and centers $14,15$. Otherwise take sites $0,1$ and centers $6,7,10,11,12,13,14,15$. Retain the read answers and copy the first answer of each type to the other unread bits of that type. This rule minimizes the numerical surrogate with the fixed first probe. The certified intervals establish the strict gain and threshold for the true state. They need not distinguish policies tied to working precision.

### Numerical controls

[The propagator](mixed5.py) rounds each step of $(K/27)^{160}$ with scale $2^{54}$, using 151 symmetry representatives and two parities. The [Rayleigh certificate](five.json) gives $\|K/27\|=b>1$. Integer assertions protect matrix multiplication from overflow. The Frobenius norm of one full rounding error is at most $32768/2^{54}$, hence the accumulated error is at most $160 b^{159}32768/2^{54}$. Trace norm costs a factor of at most 256. Divide by true trace at least $b^{160}$. The joint weights are obtained by summing entries for each product of R masks on the chosen Z rows and Walsh inversion. Odd products vanish by parity. The reconstructed weights are positive. The absolute sum of measurement errors is bounded by trace norm by duality, even if the rounded matrix lacks symmetry. Renormalizing adds at most the same absolute sum. Dividing by two for total variation gives $\eta=5/67108864$ per list.

For any policy, group transcripts by their terminal list. With a given list their events are disjoint, so the contribution is a function in $[0,1]$ on that list. The full error is at most $176\eta<0.00001312$ in fractional loss, uniformly through minimization. [Marginal checks](frontier.txt) agree with the independent diagonal calculation within $1.2\cdot 10^{-14}$. The top-$k$ mass is a maximum over events of size $k$, so it costs only one list radius. [Exact rational comparisons](concentration.py) give minimum half-mass set sizes 93 for five plus five, 90 for eight plus two and 1,087 for all sixteen Z outcomes. The last uses the [inherited diagonal estimate](../README.md) with radius rounded up to $10^{-9}$. Entropies in [the table](concentration.txt) are floating estimates.

### Verification boundary

Run `bash finish.sh` in this directory for the new computations using the saved [inherited replay](replay.log). The optional `replay` argument repeats that longer pass here. The inherited floating orthogonality check reproduced its receipt with warnings and the independent integer control passed. [Canon search](canon.txt) and [signatures](sig.txt) document the Obelisk scope. [Native tests](native_mix.py) run the local engine on compressed parity states and the pinned core on a rational control and finite recovery problem. The [core receipt](mix-native/parity-replay.out.json) is separate from the numerical propagator. The matrix checks include 32 incompatible query trees.

[Lean 4.36.0](lean.txt) ran with `lean -j1 -DwarningAsError=true` and local output only. [25 new declarations and two imported checks](probe.txt) use standard axioms only. Lean checks the supported array estimate, scalar energy and probability transfers, first-hit budget arithmetic, recovery, counting and norm inequalities, entropy truncation, cheap-stage selection and numerical implications. The quantum realization, entropy chain rule application, localized and spectral arguments, marker construction and limits are written mathematics. The finite search is checked by Python. There is no end-to-end Lean proof of the unrestricted statement. No Lake builds or changes to earlier studies.

The [explorer](explore.html) includes the full budget curve, eight transcripts, a rotatable projection onto three orthogonal sectors of the initial purification, and probability concentration by rank. The omitted squared norm is displayed. [Controls](visual.txt) were exercised in a mock DOM.

## 1. What the record forced

A fixed advantage would force vanishing mass even on sets of exponentially many scattered strings at the stated rates. Sparse prediction can also be used with incompatible probes and a final choice of list. The finite gain of about 3.857 percentage points measures prediction at three reads only.

## 2. What it did NOT force

Separate marginal tables fail to fix the joint answer. For the balanced list, keep both full marginal distributions and compare the actual law to their independent product. The parity signs on sites 4 and 8 and centers 7 and 11 each have mean about 0.350199 under both laws. The mean of their product is about 0.026811 versus 0.122639. The independent control exists as a diagonal mixture in the joint eigenbasis, since the ten commuting masks are independent. It is a supplied control, with no assertion that it is a prefix. The chosen loss cutoffs are illustrative. The prefix experiment leaves both unrestricted alternatives unresolved.

## 3. Exact minimum repair

On the two supplied laws, one bit reporting whether the exact joint parity mean exceeds 0.07 separates the colliding marginal records. Zero bits cannot do so. [Local](mix-native/repair.out.json) and [core](mix-native/parity-replay.out.json) recoveries certify the finite distinction. This is a statement about distribution records, with no single-shot guarantee. Separately, the minimum reads at 20% expected loss are three with final list choice and four if the list is preselected. For the prescribed balanced list and a 7% cutoff, adaptive order needs seven reads and a predetermined mask needs eight.

## 4. Next foundational reduction

Bound the sum of the largest $\lfloor\exp(C S\log r)\rfloor$ diagonal weights on a nearly complete compatible list for the **actual norm-maximizing** $T^{2Mr}$. It suffices to find one list capturing $\exp(-O(S))$ of its trace, eventually for each odd $r$. Alternatively, an explicit family with $B\ge 1/\sqrt e+\delta$ would give an advantage. Failure of this sufficient concentration test would not supply such a family.
