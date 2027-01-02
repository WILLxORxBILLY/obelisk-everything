# From a signed history to a repeatable linear reading

[Native production and readout](probe.py) · [Returned schedules](data/trigger.json) · [Pulse table](data/flag.json) · [Replay](logs/probe.log) · [Source state](parity/README.md#2-the-same-calibrated-contact)

## 1. The result

The square-sign query in [Core CIV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/509223441896bd3ed68d2659207d62f045417d42/new/joint-acquisition-frontier/core-concordance-v1/core-civ-arf/CORE-CIV-ARF-ENTROPY-DECISION.md) becomes a repeatable measurement on the 2N returned waste shares of this contact. For a fixed reference refinement, a change by B(a,b) is read at a by measuring this bit and applying the known reference offset. This realizes the finite decision game on a physically specified encoding of b. It does not supply an oracle for an unrelated unknown device.

On one protected flag, a skew query costs **two positive quarter turns per share**, a nonidentity symmetric query **four**, before one X read of the flag. Both prices are minimal for the specified local controlled operation. Price the entire query in units of 4N turns. Then a charged question costs one and a nonzero uncharged question two.

**Weighted decision theorem.** On a plus quadratic space of dimension 2m, m≥1, the minimum worst cost of reading q exactly by such adaptive linear questions is **m+2 units**. The minimum expected cost for a uniform label is **m+1 units**. One tree attains both. The count charges each isolated query at its full price. Joint gate compilations across queries, arbitrary POVMs or direct reads of the raw address are outside the lower bound. At m=4 the costs are 24N worst and 20N mean physical turns, with at most five binary flag reads. The all-size theorem is about weighted queries. The installed pulse counts are verified for the original two charts.

## 2. Pay for the oracle

Write J_a for the real signed representative. On one waste share apply the two-block gate diag(±J_a,I), coherently controlled by a protected two-level factor. Use identical phase convention on every share. Initialize the factor in |+⟩ and carry it across all 2N shares before reading X. The foreground action is J_a to the even tensor power. On Π_b it is scalar χ_a(b)=(−1)^B(a,b). The output flag is the X eigenstate of this sign. Every eigenvector, its entanglement with other registers, and earlier comparison eigenvalues survive. The resulting measurement on superpositions is the Lüders comparison. Reprepare the flag after reading or restore it using the recorded sign. The individual J_a on skew grades need never be measured as real observables.

**Production.** Supply the extra coupled actor Z⊗J₁, where Z is the flag diagonal. Under original turns the flag label remains fixed. The original part moves as a charged grade. The [E](data/FlagE.obl) and [U](data/FlagU.obl) banks grow from 1 to 57 to 120 coupled labels. The same hit permits production by addition. We require positive quarter pulses on the resulting labels with the stated signed convention. Native grades alone do not calibrate phases. There must be actual coherent access to every waste share and isolation of the flag in transit.

* If J_a is skew, quarter turns about I⊗J_a and Z⊗J_a commute and give diag(J_a,I). Their action on operator labels is the product of two transvections at independent orthogonal grades, with displacement rank two. Thus two are necessary.
* If J_a is symmetric and nonidentity, choose charged c orthogonal to a. Such a c exists for each of the 135 choices in each chart. For c and c+a perform the preceding two pulses. The foreground product is ±J_a. The [controlled phase lower bound](TWIN.md#full-coherent-payload) applies to every nonzero singular a. Four are necessary.

The [integer replay](logs/probe.log) verifies both signed blocks and 65,280 Bell eigenvalue identities per chart. These are local gate prices. Shipping the flag, preparing each share, disposing of outcome histories, access delays and physical coupling calibration are separate. No space or clock law follows.

## 3. Achievability

Write d=2ᵐ. Take a Lagrangian L on which q is a **nonzero linear** form. For q=u·v choose the span of e₁+f₁ and e₂,…,e_m in a hyperbolic basis. Add the first vector to the others to obtain a basis of m charged vectors. Read those m comparisons. The input now lies on a coset b+L. The remaining variation on it is the linear function q(l)+B(b,l) of l∈L.

Exactly one coset has zero variation by nonsingularity. Its answers are all ones, and its constant value is zero, since every nonconstant coset contributes zero to the sign sum and the total is d. For any other coset take a query vector z inducing the remaining variation on L, then add a known answer offset. The possible z form a coset of L. Replacing z by z+l changes its charge by q(l)+B(z,l)=B(b,l). If b is outside L this allows a charged query. On the zero-answer coset L the possible z instead form the all-ones coset. Every such z is singular. In cost units this gives one coset at m, one at m+2 and the other d−2 at m+1. The unweighted mean is m+1−1/d, as in CIV.

The common choice 1,7,8,97 is an independent subset of the very first simultaneous eight-frame in the [twin search](pair.py). It is charged and pairwise orthogonal in both charts. [Trigger](data/TriggerE.obl) checks force separately on all sixteen replies. Only 15 is determined. The host tests continuations by cost and the [final native derivation](data/PredictE.obl) rechecks coverage and the reconstructed bit on the original 256 cases. On cell 0 the next actor is 144 in both charts. The other nonconstant cells use chart-dependent charged labels. The two controls are [U trigger](data/TriggerU.obl) and [U answer](data/PredictU.obl).

## 4. Lower bounds

Remove redundant questions on each path, since the answer is already known. A leaf at depth h is an affine space of dimension 2m−h. Its direction must be totally isotropic for the polar form, so h≥m. A cost-m leaf uses only charged questions and has a Lagrangian direction which equals the span of its questions. Constancy then requires the raw answer B(a,b)=q(a)=1 on every queried basis vector a. There is at most one such path. Its mass is at most 1/d. Offsets in a reading are removed before calling a reply zero or one.

Follow the all-zero path through the first m independent questions. It cannot have stopped earlier. If any of these is singular, the prefix pays at least m+1. If its direction K is Lagrangian then the zero coset can only be constant when q vanishes on K. In that case all m questions are singular, costing 2m. Otherwise it needs another question. For m≥2 this gives a mass of at least 1/d paying at least m+2. For m=1 the single singular question costs two and the other branch requires another question, also giving the required mass. A non-Lagrangian K cannot be constant.

It remains to consider m charged questions on the zero path. If K is Lagrangian, q on K is linear nonzero. Every question that can finish it in one step lies in the all-ones coset of this Lagrangian basis and is singular by the same sign-sum argument. Hence the entire zero prefix of mass 1/d pays at least m+2.

If K is not Lagrangian, use **both** children of the length m−1 zero prefix. Their directions after the same mth question are K. On each coset the polar form of the remaining quadratic is nonzero. After one more linear split at least one child still has nonconstant answer. Otherwise the target on that coset would be a function of one bit, hence affine. Thus at least half the mass on each of the two cosets costs at least m+2. Together they again give 1/d.

The mass costing m+2 or more compensates for every possible saving below m+1. This proves both bounds. Randomizing a zero-error strategy cannot improve them, since on the finite case bank almost every seed is correct on all inputs.

## 5. What this closes

The uniform prediction values in [our branch comparison](intake/SELECTION.md#equal-success-under-two-observation-contracts) agree with CIV. [Core CV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/509223441896bd3ed68d2659207d62f045417d42/new/joint-acquisition-frontier/core-concordance-v1/CORE-CV-ARF-MINIMAX-GAME.md) separately treats randomized worst-case accuracy. Its adaptive linear questions can be issued on these same shares using the controlled flag. A finite comparison budget and a finite pulse budget need different optimizations. An affine symmetrization may change a requested grade's charge and hence its physical cost. Exact acquisition above is one case where the second optimization closes.
