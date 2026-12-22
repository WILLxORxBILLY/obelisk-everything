# The exchange forced by actually making a record

This is the operational step. A static incidence operator alone causes no event. Requiring an apparatus to produce a classical record of the sign of a return does have consequences for its physical output, even when the state update, ancillas and available memory are completely free.

Use the [return incidences](Return.md) on the section space, now with ordinary quantum probabilities. Assume a **single classical report** made before anyone names which installed interval to read from it. For each installed interval e, classical postprocessing must reproduce the two probabilities for the sign of J_e on every input state. There may also be an arbitrary residual quantum system, available in full for subsequent attempts to recover the initial orientation. The report is classical, so its different outcomes cannot later be recombined coherently. No update law is prescribed.

## Perfect sign recording

Let A be the binary span of the installed masks and d=|A|=2^(n−c). Write Λ for the channel to everything retained, including the report. Then

    Λ(ρ) = Λ(J_u ρ J_u)  for every u in A.

In particular the apparatus loses **all** ability to distinguish the d different section inputs in one orbit. The exact optimal minimum probability of reading the original section correctly afterwards is 1/d, even with arbitrary memory.

**Proof.** Replace any stochastic classical decoders by sampling their answers together conditional on the common report. This does not discard any of the old output. Each refined outcome effect is dominated by the corresponding sharp sign projection for every edge. A Kraus operator of an outcome therefore vanishes outside the joint sign space it reports. Right multiplication by J_u changes that Kraus operator by just a sign. It cancels in the output density matrix. Tracing out the sampled answers gives the claim. This proof also applies to implementations with a hidden environment. It concerns every system left available after classical recording.

Consequently any final guess, or actual reread of a section on the output, has the same distribution on all d inputs of an orbit. The minimum success is at most 1/d. If every input is to meet that bound, each member must be returned with probability 1/d and no mass can go elsewhere. Measuring the commuting joint sign projections with the usual projective update attains it. Conditional on forgetting the answers, the resulting channel is the uniform mixture of the d translations, by the orthogonality of binary characters.

**One interval.** The least disruptive exact implementation must return either the original section or its reversal on that interval, each with probability 1/2 on every definite section. This is a constraint on a reread or recovery distribution. It does not assert a hidden random unitary history in every implementation. An arbitrary reset can privilege one input at the expense of its partner, but the two inputs still have identical outputs.

**One interval, with repeatability instead of optimization.** If the record can be read again with certainty on the returned system by the same sharp test, the conditional state is supported in its sign space. Every incident comparison then has mean zero. Preserving all intervening comparisons and all exterior sides restricts the output of a section to the pair of return partners. Each has probability 1/2 without any optimization. This implication uses only one return sign, even if its implementation is global.

**All gaps.** The best exact reread is uniform on all 2^(n−1) sections. The number of classical orientation bits erased from a uniform word equals n−c. It is the same number as the coherent qubits required for exact delayed access when comparison and return tests must *both* remain available. These are distinct tasks. One commits to a classical return record. The other defers the choice of which kind of question to ask.

## Arbitrarily inaccurate or biased records

Allow a separate tolerance ε_e in [0,1/2] on the positive probability of each installed return, uniformly on all states. A single report still suffices for all answers. Let S be the maximum worst-case probability of recovering a definite input section afterwards. Then

    S = (1/d) max_q (Σ_s √q_s)²
        s ranges over characters of A
        q is a probability distribution
        Σ_{s : s(u_e)=1} q_s ≤ ε_e  for every edge e.

Here s is a binary linear functional with sign (−1)^s. The optimization is entirely classical. It allows dependencies between the errors of different questions. The optimum holds for arbitrary quantum instruments and readers, even if their output guesses sometimes violate the algebraic relations between interval signs. Readout errors are absolute probability errors on all states. Survival is evaluated only on definite sections.

### Upper bound for any instrument

Fix one orbit. Its word basis x and character basis s have overlap magnitude 1/√d. Combine the refined classical report of all guessed bits a with the later word guess x. They form an ordinary joint measurement with positive effects F_(a,x). Wrong guesses outside this orbit may be reassigned inside. Put p_(a|s)=Σ_x ⟨s|F_(a,x)|s⟩. The chance of an incorrect edge bit given s is at most ε_e.

By positivity the x diagonal entry in the word basis is bounded above by (Σ_s √⟨s|F_(a,x)|s⟩)²/d. Sum over x using the triangle inequality for Euclidean lengths of the vectors of square roots indexed by x. Worst-case survival is at most its uniform average, hence

    S ≤ d⁻² Σ_a (Σ_s √p_(a|s))².

Choose λ₀>0 and λ_e≥0. Write L_a(s)=λ₀+Σ_e λ_e [a_e≠s(u_e)] and L=L_0. Crucially

    Σ_s 1/L_a(s) ≤ Σ_s 1/L(s)   for every a, including inconsistent a.

Indeed expand each reciprocal geometrically with denominator λ₀+Σλ_e and numerator Σ_e λ_e [a_e=s(u_e)] in the series ratio. Each monomial counts solutions to a list of binary linear equations, possibly with repeated rows. An inhomogeneous system has either zero solutions or the same number as its homogeneous version. Every coefficient is nonnegative. This is the step that prevents an advantage from violating a cycle relation.

Apply weighted Cauchy–Schwarz to each sum of square roots, then sum over a. This gives

    S ≤ (λ₀ + Σ_e λ_e ε_e) (Σ_s 1/L(s)) / d.                     (1)

### Why the bound is sharp

When every tolerance is positive there is a strictly feasible positive distribution, by concentrating almost all mass at the trivial character. The optimum of Σ√q_s is positive in every coordinate because introducing a missing positive coordinate gives a square-root gain against a linear loss. Finite-dimensional Lagrange multipliers with the inequality constraints give

    1/(2√q_s) = λ₀ + Σ_e λ_e [s(u_e)=1].

The trivial character gives λ₀>0. Complementary slackness gives equality in (1) with the displayed classical value because q_s is proportional to L(s)⁻² and Σ_s q_s L(s)=λ₀+Σ_e λ_e ε_e. Zero tolerances follow by decreasing positive tolerances to zero and using compactness of the simplex.

For attainment let P_s denote the joint sign projector for character s across all orbits. Use the single Kraus operator for report a, now itself a character,

    K_a = Σ_s √q_(a+s) P_s.

These operators have squared sum I. On each sharp character the report has the desired additive noise. The uniform probability bound follows on every state since the effects are diagonal in that joint decomposition. On each definite input word the probability of rereading it correctly is (Σ√q_s)²/d. The entire distribution of changes is independent of the word. The probability of the translation u is

    (1/d) (Σ_s (−1)^s(u) √q_s)².

This proves attainability by an actual channel and supplies a directly measurable distribution.

## Predictions and strict comparisons

* **One edge.** The minimum worst-case probability of disturbing a definite side is ½−√(ε(1−ε)). Any uniform accuracy strictly better than guessing forces nonzero disturbance somewhere. With no error the optimum is exactly 1/2.
* **Two successive gaps.** At ε=13/58 for each, q=(36,9,9,4)/58 is optimal. The reciprocal square roots are proportional to 1,2,2,3, which certifies (1). The actual probabilities of no change, first only, second only and both are (49,4,4,1)/58. Survival is 49/58, greater than [½+√(ε(1−ε))]² from applying the best symmetric one-edge instruments separately.
* **Add the closing interval.** The triangle has the same d=4. With common tolerance ε the optimum uses q=(1−3ε/2,ε/2,ε/2,ε/2). Every nontrivial character violates two edges, so total nontrivial mass is at most 3ε/2 and equality with equal weights is optimal by concavity. Survival at 13/58 drops to (194+6√1001)/464. At ε=0 the two graphs again coincide at 1/4.

The raw cancellation proof, the normalized reading problem and this channel problem each give a different reason an interval can matter. The distinction between a distribution known through repeated preparation and an answer that must be available on one sample is essential.
