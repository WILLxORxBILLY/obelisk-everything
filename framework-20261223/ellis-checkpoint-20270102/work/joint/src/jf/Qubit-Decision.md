# Exact qubit decision advantage without entropy advantage on the reusable rank-eight geometry

This extends [Force-Grassmann](Force-Grassmann.md), §4. Prior art: weighted parity prediction is a prepare-and-measure random access coding/one-way inner-product task. See Ambainis et al., [Improved Classical and Quantum Random Access Codes](https://arxiv.org/abs/1607.02667), and Chailloux et al., [Optimal bounds for parity-oblivious random access codes](https://arxiv.org/abs/1404.5153). Our task permits all parities and has a geometry-induced biased query distribution, not the uniform single-bit or parity-oblivious contract. No priority claim on the abstract coding inequality.

## 1. Exact qubit prediction law

Uniform p in F2² selects a member of the same two-independent-four-block rank-eight reusable family. The receiver prepares a single qubit depending on p *before* the question B is known, with no other retained register or prior entanglement. The requested answer is B·p. Independent ambient triples give independent coordinates of B with probability ρ=21/64. Define w1=w2=ρ(1−ρ), w3=ρ² for the two singleton and one parity question; w0=(1−ρ)². For independently sampled quotient triples conditioned on independence, each nonzero weight is divided by P_7 and the zero-question weight is adjusted to sum to one. Zero questions are always correct. Below write all formulas unconditioned unless otherwise specified.

Represent the possibly mixed prepared qubit state for p by Bloch vector v_p, length≤1. For b in F2² define the vector Fourier coefficient u_b=E_p[(-1)^{b·p} v_p]. The average Bloch vector is u_0. For every nonzero b, label b·p is balanced. The optimal binary discrimination bias is |u_b| (trace distance between its two equally likely conditional states divided by two in trace-norm convention). Parseval gives sum_b |u_b|²=E |v_p|²≤1. Hence the total nonzero-question bias, weighted by their occurrence, is at most s=sqrt(w1²+w2²+w3²) by Cauchy–Schwarz.

Attainment is explicit. Take three mutually orthogonal real spatial axes e_b and pure Bloch vectors

    v_p = sum_{b≠0} (-1)^{b·p} (w_b/s) e_b.

All have norm one; their average is zero. After learning b, measure along e_b and use its sign. Then all three coefficients have norms w_b/s, giving exact equality. Thus

    minimum qubit prediction error = (1−w0−s)/2.

This extends to arbitrary nonnegative weights on the three parity questions, including zero. It is the globally optimal single-qubit code for the declared problem, not a suggestion to assume physical quantum controls already exist in .obl.

## 2. Stronger general no-advantage law for entropy and mean projection defect

The following bound applies to uniform p in F2^a for any a, query distribution w_b on parities and one qubit, even with arbitrary POVMs chosen after learning b. Let m_b(o)=E[(-1)^{b·p}|b,o] be the posterior signed mean. The mean conditional variance is E[1−m_b(o)²]; the Shannon entropy is E h₂((1+m_b(o))/2). Outcomes o may have more than two values.

Set v=u_0, with |v|<1 unless the source prepares the same pure state for every p, which gives no information. Every finite-outcome qubit POVM effect has representation E_o=t_o(I+s_o·σ), t_o≥0, |s_o|≤1, sum_o t_o=1, sum_o t_o s_o=0. The same proof holds for general POVM by integration. For a nonzero parity the outcome probability is t_o(1+s_o·v), and its posterior mean is s_o·u_b/(1+s_o·v). Let G=I−v v^T positive definite. Cauchy–Schwarz in the G metric gives

    (s_o·u_b)² ≤ (u_b^T G^{-1}u_b)(s_o^T G s_o)
               ≤ (u_b^T G^{-1}u_b)(1−(s_o·v)²).

Thus

    E_o[m_b(o)²] ≤ sum_o t_o(1−s_o·v) u_b^T G^{-1}u_b
                 = u_b^T G^{-1}u_b.

Crucially the **same encoding** supplies every parity. Parseval yields

    sum_{b≠0}|u_b|² ≤ 1−|v|²,
    sum_{b≠0}(v·u_b)²
        = E_p (v·v_p)² − |v|^4
        ≤ |v|²(1−|v|²).

Since G^{-1}=I+v v^T/(1−|v|²), summing over all nonzero b proves

    sum_{b≠0} E_o[m_b(o)²] ≤ 1.

This is a simultaneous one-qubit parity budget, valid for differing measurements, arbitrary model dimension a of the input, and mixed states. It is sharp by encoding one parity in orthogonal states.

Now h₂((1+m)/2)≥1−m² for |m|≤1: the series for 1−h₂ has nonnegative even-power coefficients summing to one at |m|=1, so each power is bounded by m². Consequently both the total entropy reduction and the total reduction of mean conditional variance from their no-record values are at most max_{b≠0} w_b. The classical one-bit record of the most likely parity attains both upper bounds, also achievable with orthogonal qubit states. Therefore

    min H(answer|B,outcome) = min mean conditional variance
       = (1−w0) − max_{b≠0} w_b,

for classical capacity one bit or one unassisted qubit, with any distribution of parity questions independent of p. These minima need not be attained by the prediction-optimal encoding. This is an application of the named Fourier/Bloch framework; it does not hold without the stated uniform input, one-qubit/no-side-memory assumptions.

## 3. Concrete geometry-induced three-way separation

For the rank-eight fixture, conditioned independent quotient triple law, P_7=(1−1/128)(1−2/128)(1−4/128), and ρ=21/64:

| Encoding (one capacity bit or one unassisted qubit) | Optimal prediction error under that encoding | Conditional entropy | Mean signed variance |
|---|---:|---:|---:|
|Best linear classical, also entropy/variance-optimal qubit|0.1733976801|0.3467953603|0.3467953603|
|Optimal classical predictor (singleton vs other three)|0.1449496232|0.3993199055|0.3865323286|
|Globally optimal qubit predictor|0.1155937741|0.4068721414|0.3594969812|

For the qubit predictor's projective measurement, the posterior signed means have magnitude w_b/s; entropy and variance follow by their defining functions. The global minimum in each column is proved above or in [Force-Grassmann](Force-Grassmann.md). This is a sharp *objective mismatch* on the same native mathematical frame family: quantum coding wins prediction but cannot improve the best entropy or variance with the same one-qubit limit. The prediction-optimal state even has greater residual Shannon entropy than the classical optimum for prediction.

These results distinguish optimal decision performance, Shannon entropy, squared conditional prediction residual, physical source identity, and repeatable execution. The last two are not inferred from the first three. Under the original December signed compression model the mean variance equals the averaged defect D; physical quantum realization or disturbance requires separately specifying and proving a register/channel contract. No assertion that a one-qubit memory is available for free, or that the destructive measurements can be reused.

## 4. The next problem

Generalize the exact weighted prediction optimum to a independent 4-block switches and k qubits, including protected payload, physical preparation/reset and actual sequential continuation. The one-qubit variance budget already holds for arbitrary a; for a=2 the three Bloch axes saturate the prediction bound simultaneously. For larger a the Fourier coefficients may be geometrically incompatible, and merely applying the Cauchy bound does not establish attainment. For k>1, dimension and accessible-information inequalities alone do not settle the joint frontier. This is the concrete bridge between finite-field force, entropy geometry, resource theory and quantum game value. The prior art on QRACs, XOR games, information disturbance, combs and contextuality is relevant; the geometry-induced parity distribution and reuse/service contract are the specific problem.

The accompanying [qubit-decision-check.mjs](qubit-decision-check.mjs) checks the exact weights (integer numerators), four pure-state Bloch norms, all Fourier vectors, and the quoted predictions/entropies; [output](qubit-decision-checks.json). Written proof, not a Lean or physical-native attestation.
