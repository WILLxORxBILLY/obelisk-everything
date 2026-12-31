# Parity resource theorem in arbitrary carrier dimension, with exact protected payload

The one-qubit theorem in [Qubit-Decision](Qubit-Decision.md) extends to a general dimension budget. Relevant established work includes [Ben-Aroya–Regev–de Wolf's matrix Fourier hypercontractivity](https://arxiv.org/abs/0705.3806), [Knill–Laflamme's exact quantum code conditions](https://arxiv.org/abs/quant-ph/9604034), and [memory cost of quantum protocols](https://arxiv.org/abs/1112.3853). Those address related but distinct task classes. The following deductions concern a uniform affine switch source, independently chosen parity questions, a shared finite carrier, no unpriced side information, and exact payload recovery. No novelty-priority claim.

## 1. Arbitrary dimension parity budget

Uniform p∈F2^a is encoded before the requested parity b·p is announced into a density matrix ρ_p on a carrier of dimension D. Use one encoding for all questions, with no prior entanglement, correlated side register, or exterior query to p. Each b may have its own arbitrary POVM; only one question is demanded. Define

    R = E_p ρ_p,  A_b = E_p [(-1)^{b·p} ρ_p],
    v_b = E_outcome [E((-1)^{b·p}|b,outcome)^2],  (b≠0),
    I_b = 1 − H(b·p|b,outcome).

All states lie in supp R; inverses below are on that support. For effect E of the measurement, the outcome likelihood is Tr(ER) and mean numerator Tr(E A_b). Hilbert–Schmidt Cauchy–Schwarz gives

    |Tr(E A_b)|² ≤ Tr(E R) Tr(E A_b R^{-1} A_b).

Indeed use the two factors R^{1/2}E^{1/2} and R^{-1/2}A_b E^{1/2}. Summing the ratio over all effects yields v_b≤Tr(A_b R^{-1} A_b). Fourier orthogonality gives

    sum_b Tr(A_b R^{-1} A_b) = E_p Tr(ρ_p R^{-1}ρ_p)
                            ≤ E_p Tr(R^{-1}ρ_p)
                            = rank R ≤ D,

because ρ_p²≤ρ_p. Note A_0=R and its term is exactly one. Therefore

    sum_{b≠0} v_b ≤ D−1,    sum_{b≠0} I_b ≤ D−1.

The second follows from 1−h₂((1+m)/2)≤m², as in Qubit-Decision. Also 0≤I_b≤v_b≤1. These are simultaneous budgets over incompatible measurements, not product bounds obtained by optimizing individual tasks independently.

If query weights are w_b, both entropy reduction and mean signed variance reduction from their no-record values are at most the sum of the largest min(D−1,2^a−1) nonzero-parity weights. Optimal prediction bias on a nonzero parity is at most sqrt(v_b) by conditional Jensen; this gives a weighted water-filling bound maximizing sum_b w_b sqrt(v_b) subject to the budget. This last bound need not be attainable, as the same encoded states must serve all queries.

## 2. Exact equal-weight frontier, sharp beyond powers of two

Suppose every nonzero parity has equal question weight w=(1−w0)/(2^a−1). Then for any integer 1≤D≤2^a the exact optimum for residual Shannon entropy and mean signed variance is

    (1−w0) [1−(D−1)/(2^a−1)].

Proof of attainment: recursively split the full parameter cube along any free coordinate until it is partitioned into exactly D nonempty affine subcubes. Store the cell label in D mutually orthogonal states (or D classical labels). Conditioned on the label every parity is constant or perfectly balanced. For a cell C, summing the squared parity mean over all b by Parseval gives 2^a/|C|. Average over C to get D; remove the zero parity. Consequently exactly D−1 total units of variance reduction and entropy reduction are realized. This proves no quantum enhancement of either objective under this **specific equal-weight single-question contract**; no assumption of D being a power of two. In contrast prediction has a different objective and can improve, as the rank-eight example already shows. For D≥2^a full exact recording is possible.

## 3. Nonuniform weights: independent-question obstruction to saturating the budget

For D=2^k≤2^a with a strict gap γ between the (D−1)-th largest nonzero weight and the next (if such a next weight exists), write S for the highest D−1 indices. A bound attaining equality would have v_b=1 (respectively I_b=1) for every b∈S, because the cap is one and reallocating any weight outside S costs at least γ. Hence the encoded states must perfectly distinguish all joint values of those parities. If two inputs disagree on some b∈S their supports are orthogonal (a perfect two-class measurement separates them). The span rank m of S forces at least 2^m dimensions. Since |S|=2^k−1, m≥k; equality is possible exactly when S is the set of nonzero vectors in a k-dimensional linear space. If so, store that subspace's k basis answers as orthogonal labels, which attains both objectives.

Quantitative gap: choose m linearly independent indices T⊆S. Their answers are independent uniform bits. The Holevo bound plus independence and strong subadditivity gives sum_{b∈T} I_b≤log₂D=k even if decoded by different measurements: each classical information is at most I(bit:Q), and the sum of these is at most I(all independent bits:Q). As 1−h₂((1+sqrt(t))/2)=φ(t) is an increasing convex function of t∈[0,1] (its power series has nonnegative coefficients), conditional Jensen gives I_b≥φ(v_b). Thus if m>k,

    entropy reduction ≤ sum_{b∈S} w_b − γ(m−k),
    variance reduction ≤ sum_{b∈S} w_b
                           − γ m [1−φ^{-1}(k/m)].

Proof: the D−1 budget caps outside compensation by the next weight, so the loss relative to the top sum is at least γ sum_{b∈S}(1−I_b) or γ sum_{b∈S}(1−v_b). Restrict to T and apply Holevo/Jensen. There may be sharper gap bounds. Where weights tie at the cutoff this strict-gap statement is silent, but the independent-bit inequalities still constrain every feasible vector. For an entire weight layer of independent Bernoulli queries, average these inequalities over coordinate permutations of any basis of that layer. If its binary span rank is m_j, average I_b on the layer≤min(1,k/m_j) and average v_b≤φ^{-1}(min(1,k/m_j)). For weight 1≤j<a, m_j=a for odd j, a−1 for even j; the terminal j=a layer has rank one (span generated by its one vector). To prove the rank claim, differences of weight-j supports generate all e_i+e_l (take common j−1 coordinates), and an odd weight vector supplies the missing parity direction exactly when j is odd. These all-layer constraints are an explicit route toward a stronger joint optimization under the actual bias 21/64.

## 4. Exactly preserved unknown quantum payload: effective dimension theorem

Let independent payload A have Hilbert dimension b0. Let the actual memory dimension be C, with encoders E_p taking A to the same memory and one common recovery channel R0 whose output payload equals A exactly for every p and every state including an arbitrary reference. If question-specific receiver maps return the payload, fixing any allowed question and ignoring its answer gives such a common recovery. There is **no** additional surviving side register or exterior input beyond the new question.

Choose a Stinespring isometry V for R0 from memory into A⊗E. The composite channel V E_p has payload marginal identity. On half of a maximally entangled input, the reference–payload marginal is pure, so the entire joint Choi state factors as that pure state times σ_p on E. Choi injectivity gives

    V E_p(τ) V† = τ⊗σ_p

for every payload state τ. All these outputs lie in the range of the same V. Let S be the span of the supports of all σ_p. Then A⊗S lies in range V, so C≥b0 dim S. The effective parity carrier has dimension at most floor(C/b0). For any allowed measurement use a fixed payload state and push the effect through V; averaging over that fixed state induces a POVM on S. Its parity statistics agree. Therefore all the arbitrary-dimension budgets and exact equal-weight optima apply with

    D_eff = min(2^a, floor(C/b0))  for the attainable objectives,

with the raw dimension bound floor(C/b0) used in the proof. Conversely put an independently preserved payload next to an optimal D_eff-dimensional classical/quantum code and return the payload unchanged. This gives equality of the task's optimized performance with that of a stand-alone D_eff-carrier, for each objective under the stated common recovery and arbitrary-reference assumptions. If C<b0 no such recovery exists.

The direct-product penalty is an exact structural consequence of a common recovery, not an unsupported multiplication of separately optimized resources. The theorem excludes borrowed exterior memory or an extra correlated register; those require separate contracts and can change the result. It also does not infer provenance, clean inverse of a preparation, or per-call physical service from the dimension bound. Relaxing exact payload recovery motivates [continuity of Stinespring and information-disturbance](https://arxiv.org/abs/quant-ph/0605009) and [approximate quantum error correction](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.104.120501), but is not claimed here.

## 5. Actual next hypothesis for the geometry-induced weights

For r=8k, a=2k independent 4-block switches, encode each pair by the optimal one-qubit state from Qubit-Decision. For any fixed multi-pair parity its Fourier operator is a tensor product of local Fourier operators; the trace norm is multiplicative. Product measurements therefore attain the optimal prediction for this encoded ensemble. With independent ambient queries, average signed prediction bias is exactly B_Q^k, where B_Q=w0+sqrt(2ρ²(1−ρ)²+ρ^4). The per-pair optimal classical two-label product scheme has bias B_C^k with B_C=(1+w0)/2; any k-linear-bit record has bias at most (1−ρ)^k by the sharp force law. Thus the proposed product qubit code gives exponentially larger **bias** than the specified classical product code and all linear records. This is not a general exponential quantum advantage over arbitrary nonlinear k-bit codes, not a constant advantage in success probability, and not an optimal arbitrary-qubit encoding theorem. All biases vanish as k grows. Conditioning on independent quotient triples changes the bias to 1−(1−B^k)/P_{8k−1}, since dependent triples are guaranteed zero questions. Exactly protected payload multiplies the needed carrier dimension by b0 as above.

The frontier is now an explicit mathematical optimization, not an analogy: solve the biased-parity retrieval problem for arbitrary finite carrier/record budget and compare with the composition-affine exact force law. Distinguish entropy, prediction and disturbance, then add the physical service and sequential reuse constraints.

Proof status: written deductions with named prerequisites, not a Lean or physical certificate. The [parity-budget replay](parity-budget-check.mjs) verifies exact affine-cell Parseval examples, the product bias bounds and gap constants.
