# What must have crossed the boundary after 39 button presses?

[Encoder and replay](finite_cut.py) · [Threshold arithmetic in Lean](FiniteCut.lean) · [Rigidity at minimum memory](FINITE-RIGIDITY.md) · [Unlimited reachable memory](BUTTONS.md)

**A finite dimension witness without a calibrated local gate, state, binary detector or a space-like separation between the two final readers.** A controller issues one of 65,536 histories. Each contains 22 copies of a and 17 of c. Only after these 39 calls does it choose one of 270 questions. No trial uses more than 81 calls. The ideal realization uses eight active qubits. The required dimension is exactly 256 at perfect prediction, even given unlimited passive entanglement and arbitrary postprocessing after the cut.

For average pass probability p≥1/2, if the entire changing message has dimension k,

    k² ≥ 65,536 · [1 − (270/128) (1 − (2p−1)²)].

In particular, even a large uncalibrated apparatus cannot explain a population score above 0.9990750269485 by changing only a 255-level system. The bound is useful at high scores. We do not claim the optimal noisy curve.

## 1. The cut and the native challenges

The cases are complete implementations. The retained observations are classical joint answers to late questions. The target is capacity across the cut, charged separately from number of calls and amount of passive memory. The boundary hypothesis on the prefix is particularly weak. For a uniform private message t the state available at the cut has the form ρₜ on C⊗F, dim C=k, with the same marginal ω on F for every t. All systems are finite dimensional. Count in C every relevant route by which a record of t can pass this cut. Include changing clocks, controllers and paths through the environment. The later joint binary decision can be any measurement for that question on CF. In particular the two readers may communicate after the cut. There is no requirement of stationary dynamics for this inequality.

The later question is drawn independently and only after that state is secured. The readers do not receive the answer key. The verifier includes any known fixed sign for the question in the binary decision. An independent transcript of the prefix delivered later would violate the hypothesis. The theorem is a lower bound on any proposed such cut. A k-dimensional input on which prefix operations act, leaving a passive partner untouched, is one implementation.

1. Use the [original production and signed multiplication](NATIVE.md), the [packed signs](packed.obl) and [positive control table](buttons.json) of [Buttons](BUTTONS.md). Number the two slots 0 and 1, low byte first. Write Jₜ here for the tensor of their two grade matrices. With chronological words, start from the 19-letter sequence B = `ccccccacacccccccccc`. Insert ten copies of the pair aa in its twenty gaps, allowing repetitions. The resulting operator is U_B Jₜ up to a scalar. Inserting aa after an initial segment P multiplies on the right in the input frame by U_P† J₁ U_P. Several insertions multiply these grades, and their scalar signs disappear at channel level.
2. The twenty comparisons against the terminal orbit give the following input columns, in order.

       1 56576 221 12544 49 21248 83 83 6912 6912
       27 35584 216 3584 21 58624 229 7424 78 23552

   The [encoder](finite_cut.py) obtains these by decoding the polar signatures of the actual inserted words, checking all 270 questions per gap. Dynamic programming retains a minimum-size subset for each XOR and each parity of subset size, starting at (0,even). At each column either take it or omit it. This is exhaustive by the last choice. Every t has an even representative of size at most ten. Pad by double insertions at the beginning since a⁴ is identity as a channel. All 65,536 issued words are distinct. The replay also pulls sixteen basis questions back through every entire word and compares all signs. The table takes at most 2·65,536 entries per stage. This is a bounded finite compilation, with no general complexity separation implied.
3. Choose z=(s,x) uniformly from the 270 single-slot nonzero singular grades. The desired bit is χ_z(t)=b(tₛ,x), with b the original polar comparison. To realize this ask Alice for a setting containing z and ask Bob for the shorter signed suffix measuring U_B J_z U_B†, correcting its known sign. The first listed occurrence suffices. These two instructions and the correction depend on z alone. Their decoded XOR is the prediction. In the [Bell realization](BUTTONS.md#2-the-ideal-deployment-that-generates-the-tests), conjugation by Jₜ changes the sign by exactly χ_z(t). The suffix needs at most 42 more buttons. No prefix letter or timing is supplied to the decoder through the question.

The call `draw(send_prefix)` issues the prefix via the supplied callback before drawing the question. Its ticket is private. For this test issue only the returned suffix to Bob, and only the indicated setting to Alice. Use `verdict` on the answers. The prefix has already been issued. No physical callback is provided. Count losses as failures. Any replacement of losses by binary guesses can only improve the score for purposes of the upper bound.

## 2. One hypothetical measurement suffices for all the bounds

For one slot the sign vector of a nonzero difference has weight 64 on 135 questions when the difference is singular and 72 when charged. This follows by summing the native comparisons. The two-slot weights add. Two different messages therefore disagree on at least **64 of 270** coordinates. This relative minimum distance is optimal for any weighting of these same questions. Average over differences supported on the less frequently queried slot and uniform on its 135 nonzero singular grades. Symmetry of b gives average disagreement at most (1/2)·64/135. Uniform questioning attains it.

Write N=65,536, Dₜ=ρₜ/N and R=Σₜ Dₜ. On its support define the square-root measurement Mᵤ=R^(−1/2) Dᵤ R^(−1/2). This is a mathematical decoder, never requested of the box. The pair (t,u) has joint probabilities tr(Dₜ Mᵤ). Denote its exact agreement probability by Q.

For one question use signs fₜ=(−1)^χ_z(t) and Δ=Σ fₜ Dₜ. The actual bias on this bit is tr(AΔ) for a Hermitian contraction A. Hilbert–Schmidt Cauchy gives

    tr(AΔ)² ≤ tr[(R^(1/4) A R^(1/4))²] · tr[(R^(−1/4) Δ R^(−1/4))²]
             ≤ E[fₜ fᵤ].

The first factor is at most tr(R A²)≤1 by pairing the eigenvalues of R and using their arithmetic mean to bound their geometric mean. The second is exactly the displayed correlation by expansion. This is the binary square-root measurement argument. Crucially the pair law (t,u) is the same for all questions. Jensen and the distance calculation give

    (2p−1)² ≤ 1 − (128/270)(1−Q).

For any decoder, Q≤k²/N. Indeed ρₜ≤k I_C⊗ω by pinching into k diagonal blocks and bounding each diagonal block by their sum. Multiply this inequality by the decoder effect for t, take traces and sum. Combining the two inequalities proves the bound. The [Lean check](FiniteCut.lean) verifies the scaled integer arithmetic for the distance and strict threshold implications, and a rank saturation lemma. The operator arguments are written proofs.

**Information and model dependence.** With C purely classical, the pinching factor k can be omitted, giving Q≤k/N. The same bound holds for a k-level quantum message independent of passive side information, since ρₜ≤I⊗ω then. At perfection these models need sixteen bits or unassisted qubits. Storing t suffices in the unrestricted encoding model. This is not a streaming synthesis claim for a fixed pair of letters. For general k and small error, put δ=(270/128)(1−(2p−1)²). When δ≤1−1/N, Fano's inequality applied to the same decoder gives mutual information at least 16−h₂(δ)−δ log₂(N−1) bits. No energy or thermodynamic erasure cost follows without additional assumptions.

**Prospective finite decisions.** Condition on all prior history and require the cut hypothesis each time with fresh private choices. At k≤128 the success ceiling is at most 0.90138648596. At k≤255 it is at most 0.9990750269485. Respectively 29/29 and 3,238/3,238 in preselected runs exclude these nulls at 5% with zero allowance for implementation error. The replay checks both integer thresholds by enclosing the radicals. These are different trials from the fourteen-setting classical null of Buttons. A finite sample does not prove a perfect law.

See [the ledger](GROUND-SOURCES.md) for the square-root measurement and dense coding precedents. The next question is whether the changing system at this exact minimum has to perform the intended actions. [Six extra relations](FINITE-RIGIDITY.md) resolve the remaining freedom after testing the grade relations.
