# Make a relative anchor on an unmarked body

[Occurrence boundary](BOUNDARY.md) · [Native cases](token.obl) · [Exact checks](anchor_token.py) · [Lean](Token.lean)

The first physical distinction can be a **correlation that survives across the disputed interval**. No readable name, pre-existing grade on the object or second addressable object is required. A private two-valued record suffices to obtain nonzero statistical power. The physical meaning of a pass depends on how much correlation a substitute could have carried across the cut. We can price this exactly, even allowing partial transfer of quantum information.

## 1. The cut

Follow [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at acquisition and enactment. A verifier can write an arbitrary joint state ρ of a 16-level body S and a retained reference R. The body was initially unmarked. The verifier can sacrifice the old payload. The honest case delivers S in the same frame, or in a known frame which can be undone. The verifier tests the presented body together with R by any binary effect E. No information from the initial preparation survives at the verifier outside R. Every persistent setting, private seed and prearranged correlation available at readout counts. Later independent randomness is free.

Let R have at most c classical values, each with at most k quantum dimensions. That is, states on R are block diagonal. Take k=1,2,4,8,16 and any integer c≥1. Define

    N = k min(16, ck).

The target is high pass on genuine return and low worst pass on a substitute. Fix genuine pass at least p in [0,1]. The substitute may deliver **any** joint state θ with θ_R=ρ_R and I(S;R)_θ≤b bits. The information budget is on the returned state, with all its accessible correlations. At b=0 this is arbitrary independent replacement. At larger b the spare may receive some of the payload. Neither physical isolation nor the value of b follows from a score.

**Exact minimax theorem.** The least possible worst false pass is

    p · t,    t = max { u in [1/N,1] : D₂(u ‖ 1/N) ≤ b }.

Here D₂ is binary relative entropy with logarithms to base 2. Take t=1 at N=1. A single apparatus attains the curve for every b. The converse uses a channel acting only on the disputed body.

| Retained classical values c | Quantum dimension k per value | Independent false pass at p=1 | Correlation budget for unrestricted imitation of this optimal score |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 bits |
| 2 | 1 | 1/2 | 1 bit |
| 1 | 2 | 1/4 | 2 bits |
| 16 | 1 | 1/16 | 4 bits |
| 4 | 4 | 1/64 | 6 bits |
| 1 | 16 | 1/256 | 8 bits |

The last column is log₂ N. This is mutual information, not the number of transmitted qubits. For example sending half a 16-level Bell pair intact transfers eight bits of mutual information in four qubits.

### Necessity with no dimension cap on the substitute

For every preparation there is a state σ on S such that, with ω=σ⊗ρ_R,

    ρ ≤ Nω.

First ρ≤k I_S⊗ρ_R by expanding in pure states in each classical block and applying Cauchy to each Schmidt decomposition. This gives 16k with σ=I/16. For the other bound, whiten R on its support, writing X=(I⊗ρ_R^−1/2) ρ (I⊗ρ_R^−1/2). In block j put Z_j=tr_R X_j. The same Schmidt argument in the other direction gives X_j≤k Z_j⊗I_j. Sum the Z_j to Z. Then tr Z=rank ρ_R≤ck and X≤k Z⊗I. Undo the whitening and take σ=Z/tr Z. This gives ck². Use the better bound. This proof works also for other integer widths, without asserting the following construction attains them.

Assume N>1. Decompose ω=ρ/N+(1−1/N)ν with ν a state. Both components have marginal ρ_R. For any t in [1/N,1] form

    θ = tρ+(1−t)ν = λρ+(1−λ)ω,      λ=(Nt−1)/(N−1).

The first expression gives I(S;R)_θ≤D(θ‖ω)≤D₂(t‖1/N) by comparison to a product and data processing from the binary mixture weights. Also tr(Eθ)≥tp. The second expression is an actual local channel. With probability λ transfer the original state to a spare by exchange, otherwise discard and prepare σ. No manipulation of R or control of the verifier's measurement is necessary. The state ν need never be prepared. At N=1 the retained record is trivial and independent replacement always reaches p.

### Native attainment including leakage

Let r=min(c,16/k). Pick a uniform j in 0,…,r−1 and retain that value. Inside the j-th block of k computational states on S prepare a Bell pair of rank k with the quantum register. Thus, conditional on j, the vector is

    Φ_j = Σ_{i=0}^{k−1} |jk+i⟩_S |i⟩_R / √k.

Return passes the block-specific rank-one projection onto Φ_j, followed by a coin of success p. Before the coin an independent σ gives probability

    Σ_j tr(P_j σ)/(r k²) ≤ 1/N,

where P_j projects onto block j. For general θ let u be pass before the coin. Comparing θ to θ_S⊗ρ_R by this same measurement gives I(S;R)_θ≥D₂(u‖1/N) whenever u≥1/N. Thus u≤t. This proves equality with the converse. Exactly log₂ r bits of entropy are used for the retained block value, with a log₂ k qubit reference. The verifier never assumes an unpriced shared setting.

Use [the actual hyperbolic pairs](calibration.py) (6,33), (9,18), (105,106), (151,255). Each supplies one X,Z pair up to signs. Pin the high wires to the block label using Z comparisons. On the low log₂ k wires read both paired X⊗X and Z⊗Z equalities. These commute, and their joint positive subspace inside the block is precisely Φ_j. The signs of each doubled operator cancel. The native grade error g passes exactly when its flip profile X[g] is zero and its low phase profile Z[g] is zero. All 256 cases for 85 memory settings are checked in [the replay](anchor_token.py). A grade readout is never identified with a physical label for the body. Calibrated preparation and measurement are physical services.

### What must be supplied even to start?

For a *fixed* preparation and no leakage, some effect strictly beats every independent replacement iff I(S;R)_ρ>0. If zero, ρ itself is a replacement. Otherwise ρ lies outside the compact convex set {σ⊗ρ_R}. Strict hyperplane separation, followed by shifting and scaling its Hermitian observable into [0,I], gives the test. With leakage b the corresponding exact criterion is I(S;R)_ρ>b. For fixed ρ_R the budget set remains compact and convex by continuity and convexity of mutual information with the input marginal fixed (equivalently use joint convexity on θ and θ_S⊗ρ_R).

If acceptance on genuine return must equal one, the smallest effect is the support projection of ρ. An independent replacement passes it perfectly iff this support contains |v⟩⊗supp ρ_R for some nonzero v. This distinguishes detectable information from information accessible under a strict no-miss rule.

Thus correlation can be *created* on an unmarked system. The unavoidable premise is an asymmetry in causal access. The verifier retains something that can be related to what crossed, and replacement is restricted in preserving that relation. Even the optimal four-qubit test accepts an ideal exchange of S onto a spare with certainty. The relative anchor certifies transfer of protected information. It cannot establish identity under exchanges that preserve the information. [Continuity](CONTINUITY.md) instead screens a sequence of commanded interventions. [Excursion](EXCURSION.md) prices transmitting a stopped state with a supplied external reference. Here all storage on the verifier side of one cut is charged and the body is writable.

## 2. What if the old data must remain untouched?

A different primitive is stable local response. Suppose there are N₀=256 candidate bodies with distinct response grades, known only in a common unknown translation of the address system. Let x denote the grade of the object encountered initially and y that of the one later exposed. The target x=y is invariant under simultaneous translation. Translating either time independently destroys it. Stable distinct responses tied to the bodies are now a premise. This section measures exactly what must be retained and how much it costs to delay choosing the comparison.

For a controllable charged address a, let the response be χ_a(x)=(−1)^B(a,x). The phase oracle has exactly the 120 charged addresses with no bypass. One physical realization uses a body-local grade operation J_x and its inverse in

    J_a J_x J_a† J_x† = χ_a(x) I.

This is an oriented word commutator. The input is returned unchanged for every address. Every J_a can be obtained up to scalar by a double positive rotation. The supply of a coherent comparison, reversible order and control of the two actions is separate from evaluating its columns. We count one invocation of this entire response as a query. The acquisition order is all old queries first, then all new ones. All information distinguishing old cases at the verifier crosses this cut as one token. The candidate oracle receives no information about the old queries except through its grade.

* If y were declared in advance, a verifier that already knew x could retain just the comparison result. With arbitrary y announced later, exact comparison requires a different perfectly distinguishable token for each x. For x≠x′ use the query y=x. Hence a 256-dimensional token is necessary even for a one-bit answer. Orthogonal encoding suffices. Measuring the cut token to identify x with a d-dimensional code has average success at most d/256 by summing the traces of the measurement effects.
* Even for noisy comparison, suppose the pass probabilities at equality are at least p>0 and false passes are at most f. Write ρ_x for cut states, S=Σ_xρ_x, and h_x=tr(S^−1ρ_x) using the support inverse. Then ρ_x≤h_x S and Σ_x h_x=rank S≤d. Pick x with h_x≤d/256. Apply the effect used at y=x and write p_x for its pass on x. This gives p_x≤(d/256)(p_x+255f), hence f≥p(256−d)/(255d).
* With one old and one new coherent query the exact optimum is f=p/225. Start uniformly over the charged bank, apply both phases and project onto the uniform vector. Apply a final coin of weight p. Character summation gives Σ_a χ_a(z)=128[z=0]−8(−1)^q(z) on the charged bank. Therefore the pass amplitude off equality has modulus 1/15. The token uses exactly 120 dimensions. It attains the memory converse. In this code the optimal uniform probability of identifying x is only 120/256, attained by the measurement with effects (120/256)|u_x⟩⟨u_x|, u_x(a)=χ_a(x)/√120. Tightness follows by orthogonality of all the characters.
* For the query converse fix y and purify a strategy using one old question. Its acceptance amplitude is Σ_a χ_a(x)v_a for fixed vectors depending on y. Summing its squared norm over x gives 256Σ‖v_a‖². At x=y this sum is at least (256/120)p_y by Cauchy. Thus p_y+255f≥(256/120)p_y even with arbitrary workspace and unlimited later queries. The same proof works with the roles reversed, holding x fixed. Classical mixtures of fixed schedules obey the same inequality for a side limited to one invocation. Coherent controlled skipping would change the spectrum of the oracle.
* Perfect comparison therefore needs at least two calls on **each** side. Express every z as the sum of two charged addresses as in [Lift](LIFT.md). Compute the address pair reversibly on a uniform superposition of z, apply both response phases on the old body and erase the temporary pair. This leaves the complete character vector of x in 256 dimensions. Repeat on the candidate and project onto the uniform vector. The response is now exactly [x=y]. There is no absolute name or external scalar sign in this comparison.

The same comparison holds for 256 addresses with any physical permutation, provided the grading follows the bodies throughout and is injective. Changing the correspondence at only one time can give any answer. A command that reassigns the grade to the substitute restores the original obstruction.

## 3. Cost of reducing the access to two separate preparations

Give the referee only u_x and u_y above as independent pure preparations. It cannot feed the old token through the new phase oracle. Even with all joint measurements the optimal worst false pass under perfect genuine acceptance rises from 1/225 to **47/3375**.

The least effect accepting every equal pair is the projector onto the span of u_x⊗u_x. Fourier inversion separates the orthogonal vectors uniform on pairs a,b of charged addresses with a+b=s. All 256 sums occur, once per such vector. Their block sizes are 120 for s=0 and 56 otherwise by the native table. For z=x+y, the acceptance is

    1/120² Σ_s (Σ_{a charged, a+s charged} χ_a(z))² / n_s,

with n_s the block size. For z≠0 the s=0 term is fixed. The sum of the squared numerators is also constant by Parseval, since it is 1/256 times Σ_w F(w+z)² F(w)² for F the charged character sum above. Therefore all unequal pairs have equal acceptance. The average state over independent labels is I/120², so the unconditional mean is 256/120². Removing equal pairs yields (256²/120²−1)/255=47/3375.

With a **common unknown arbitrary unitary frame** acting on the two token preparations, the equal inputs span the entire symmetric square. Its projector gives optimal false pass (1+1/225)/2=113/225. With independent unknown unitary frames the equal inputs span the entire space and false pass reaches one. The common translation ambiguity of §2 acts within the known codebook and costs nothing. These losses exhibit how much work the shared comparison service performs.

## 4. Replay and provenance

Run `python3 -B anchor_token.py "$OBELISK_LANG"` and `lean Token.lean`. [The native script](token.obl) extends the [32-word plane execution](native-plane.obl) byte for byte. It tests shifted labels, a copied return and each missing coordinate on all 64 cases. The second part of the replay uses the [full native comparison rows](balanced.obl), including the actual produced actors, to check all 256 discrepancies, the pair counts, the monitor and the memory constructions. Lean verifies delayed injectivity, the copied-record obstruction and the scaled arithmetic of the converse bounds. The channel and information proofs are above.

The 120-dimensional character code and 1/225 equality service have a precedent in [Integration 30.3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e37c88049b6289e2d25350993ea6556d6049fd6f/new/integration/report-30/03-price.md) and [Robust §5](ROBUST.md). The anonymous two-preparation test uses the standard [comparison of unknown pure states](https://arxiv.org/abs/quant-ph/0202087) principle of rejecting orthogonally to the equal span. The pure-state overlap argument also relates to [quantum fingerprinting](https://arxiv.org/abs/quant-ph/0102001). The sharp partially correlated substitution game here is about an explicitly priced physical cut. No laboratory data are used.
