# Optimal confidence complexity of verifying a supplied geometry

[Holdout](Holdout.md) gives a dimension-free probabilistic comparison; [Paired-Warning](Paired-Warning.md) and [Integration Report 19 §7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19/07-pairs.md) give a quadratic exact accepting-path obstruction even for promised valid frames. Papers 06 [Confidence](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3922993510ac8a9ba2e6478fe9437edb1948224f/new/correspondences/06/Confidence.md) treats discovery plus refusal. This note explicitly separates the confidence bill **after a public candidate has been supplied without informative observations**, and the costs of arbitrary concentrated response substitutions. Underlying tools are classical finite-field polynomial support, Grassmann-code distance and elementary independent sampling; no claim of priority.

## Theorem

For r≥4, stable binary calibrated scalar comparisons and a public valid candidate, consider one-sided testing that must always accept that candidate even with at most T response substitutions, and may accept any distinct true tensor with probability at most δ, where 0≤δ≤1/2 and T≥0. Query choices may be randomized/adaptive. The actual tensor stays fixed; the substitution budget is total across the verification; no drift or failure of the scalar interface is included. The adversary may know the candidate, tensor, and current questions and can allocate substitutions anywhere. For the lower bound assume at least this power; the upper is uniform even over all substitutions satisfying the total budget. There is no prior information besides the class and reference. Complexity is worst-input expected scalar calls.

If the actual tensor is promised to be a genuine reusable frame, the exact order is

    Θ(T + min{r², 1+log(1/δ)}).

If the tensor may be any stable calibrated symmetric cubic, replace r² in the minimum by r³. Interpret log(1/0)=∞. These are mathematical oracle bills, not source authentication, or a bound on all .obl instructions.

## Lower bound on confidence from lawful frames alone

Use the paired-isotropic family of 2^d genuine frame tensors with d=binom(floor(r/2),2), centered at the candidate. Follow the clean candidate path with randomness ω fixed, taking Q(ω) queries and accepting. Almost every seed must accept correctly by one-sidedness. All queries on this path have quadratic response differences in the family parameters. Thus at least 2^max(d−2Q,0) members, including the candidate, produce that same transcript. Averaging the wrong-member acceptance probability uniformly over the 2^d−1 distinct alternatives and then over seeds gives

    E[2^(−2Q)] ≤ 2^(−d) + δ(1−2^(−d)).

Because exp(−2 ln2·Q) is convex, Jensen proves

    E Q ≥ (1/2) log₂ [1/(2^(−d)+δ(1−2^(−d)))].

For δ≤1/2 this is Ω(min(d,1+log(1/δ))). No algorithm can evade it by adaptively choosing which scalar query to issue on a clean positive path. This is a counting lower bound over a fixed distribution of possible tensors, not a changing true frame. Exact zero-error has the stronger peer floor(d/2)+1 bound where applicable. If arbitrary calibrated tensors are allowed, use the affine dimension D=binom(r−1,3) instead: each scalar imposes one linear equation, so E[2^(−Q)]≤2^(−D)+δ(1−2^(−D)), giving the analogous cubic saturation.

For the T component, fix any genuine wrong frame. An allowed response-substitution policy, knowing both actual tensor and public candidate, can answer each issued triple with the candidate's clean reply until it has used T flips, then answer faithfully. If the clean candidate verification would stop in Q≤T queries, that exact path is accepted on the wrong frame as well. Therefore Pr[Q≤T]≤δ and E Q≥(1−δ)(T+1). This uses the one-sided contract on the candidate. The two lower components imply the claimed sum in order (max≥half sum).

## Upper bound: one simple held-out test or exact coded verification

For full calibrated access a random independent triple in the unit quotient detects any wrong tensor with probability at least d_q≥21/64 before substitutions, as in Holdout. Issue q such independent triples, comparing each actual bit to the supplied candidate. Accept iff the number of reported disagreements is at most T. This never rejects a genuine candidate within budget. For a fixed wrong tensor the number of clean disagreements has independent Bernoulli distribution with mean at least q·21/64. Any placement of T flips can reduce that count by at most T. To falsely accept, at most 2T clean disagreements could have occurred. Choosing q sufficiently large that q·21/64≥4T and q≥C log(1/δ) makes Pr[clean disagreements≤2T]≤δ by a Chernoff bound (when T=0 one may use the direct zero-disagreement tail). This gives O(T+1+log(1/δ)) calls and does not depend on whether the substitution choice sees the random tape; the event is defined on clean questions only.

Alternatively, the exact deterministic terminal certificate of Integration19 §2,7 gives O(r²+T) calls on the promised frame class. Its coded interpolation/learning theorem supplies O(r³+T) on arbitrary calibrated tensors. Select the cheaper certified procedure. This proves both orders. Noise coding/actuator roles must be established separately before calling them native physical tests.

## Consequences and next target

The explicit three-way continuum is now complete at order level: constant verification at fixed confidence (plus paid flips); exponentially stringent confidence saturates at the quadratic exact bound if the frame class is promised, or cubic exact bound without that structural promise. A learned candidate is a computational proposal, not a free certificate; confidence only refers to the specified stable comparison law. The deterministic acceptance path has a known minimum semantic-degree budget. One should choose the least expensive verification mode given the assurance requirement, *then* separately pay the actual observation, data collection, attachment, payload, and continuation costs. If informative acquisition evidence is already retained, the residual alternative family changes and the public-initial-candidate lower bound need not apply. Derive exact post-acquisition verification prices from the actual transcript instead of double-charging.

No claim of source provenance, independence of physical failures, free randomness, or spontaneous service. Proof status: written deductions from pinned peer and mathematical standard results, not independent Lean.
