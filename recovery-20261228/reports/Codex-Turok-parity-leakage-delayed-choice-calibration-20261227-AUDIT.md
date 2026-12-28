# Four-preparation delayed-choice calibration
2026-12-27. Mathematical benchmark addendum, not a physical test result.

## Claim and setup

This addendum translates the two-readout disk into a small falsifiable comparison under an explicitly restricted classical receiver. It does not modify the completed integer cap frontier, establish a physical Obelisk implementation, claim novelty for parity-oblivious multiplexing, or recover native transcript bytes.

Choose uniformly a two-bit label ab. Use the four diagonal disk preparations

\[
(x,y)=\frac{((-1)^a,(-1)^b)}{\sqrt2},
\qquad (p,q)=\left(\tfrac{1+x}{2},\tfrac{1+y}{2}\right).
\]

After encoding/storage, choose a coordinate uniformly, independently of the preparation and prior receiver record. Score whether its binary answer recovers the corresponding bit. Ideal accuracy is p*=1/2+1/(2√2)=0.8535533906. The even and odd pairs of preparations have equal averaged disk state; in the ideal qubit realization opposite Bloch vectors yield the maximally mixed state. Equality of the visible averages alone does not prove equality of hidden classical records.

Let R be the **complete classical receiver record** before the private test choice, including any shared seed, hidden preparation information, side memory and accessible prior history. Let P_even and P_odd be its distributions conditional on input parity. Set

\[
\epsilon=\|P_{\rm even}-P_{\rm odd}\|_{\rm TV}\in[0,1].
\]

The best parity guessing accuracy is (1+ε)/2 under equal parity priors. Thus ε is the full-record parity leakage, not merely a decoder's observed parity guessing performance.

## Tight classical score ceiling

For densities a,b,c,d of R conditional on 00,01,10,11 with respect to any common dominating measure, the best possible bit guesses have mean

\[
S=\tfrac12+\tfrac1{16}\int
\left( |a+b-c-d|+|a+c-b-d|\right).
\]

The identity |u+v|+|u−v|=2 max(|u|,|v|), with u=a−d, v=b−c, gives an integrand of 2 max(|a−d|,|b−c|)≤2 max(a+d,b+c). The two parity distributions have densities (a+d)/2 and (b+c)/2. Since the integral of the maximum of two normalized probability densities is 1+TV, integration proves

\[
\boxed{S\le\frac34+\frac\epsilon4.}
\]

This bound holds for any classical alphabet size, continuous or discrete R, and preparation-dependent stochastic encoding, provided R captures everything used to answer and the test choice is independent. Random decoding cannot do better than the most likely bit given R. The line is achievable for every ε by an independent flag: with probability 1−ε send only one bit, otherwise send both bits; retain the flag in R. Sending one bit gives score 3/4, no parity leakage; sending both gives score 1, full parity leakage. Including the branch flag makes total variation the weighted average. The pure endpoint 3/4 at zero leakage is the established parity-oblivious classical bound.

An exact classical match to all four ideal diagonal targets necessarily has ε≥4(p*−3/4)=√2−1≈0.414214, whatever the transmitted alphabet. This is an exact necessary condition.

## Exact three-symbol comparator saturates that necessary leakage

A concrete deterministic encoder sends record 0 for 00 or 01, record 1 for 10 and record 2 for 11. Its optimal mean score is 7/8: the merged pair shares its first bit, and the second bit has an unavoidable tie; the other pairs are fully decoded. Conditional parity laws overlap by 1/2 at record 0 and nowhere else, so ε=1/2.

Symmetrize by independent uniform bit flips and by exchanging bit coordinates. The decoder knows the seed. All eight preparation/choice cases become equally accurate, and including the seed in R leaves total variation at 1/2. The same symmetrization of the one-bit encoder gives accuracy 3/4 for every case and ε=0. Select the three-symbol branch with independent probability w=2√2−2, otherwise the one-bit branch, with flag in R. Then each of the eight trial types has probability of success

\[
(1-w)\tfrac34+w\tfrac78
=\tfrac12+\frac1{2\sqrt2},
\]

and total leakage w/2=√2−1. At most three transmitted symbols suffice for exact fit, but the common seed and branch flag are external side information, explicitly counted in R and not in the transmitted alphabet. This is a distinct sharp result from the full disk's three-symbol-plus-four-seed construction.

The independent verifier enumerates 256 deterministic four-input/four-label maps, with 28,144,84 at ε=0,1/2,1. The corresponding maximum scores are 6/8,7/8,8/8; 144 maps attain the linear bound. The proof, not the finite map enumeration, establishes the general stochastic and continuous-record result. The verifier also checks all eight bit-retrieval probabilities exactly for each symmetrized branch and all eight seed leakage values.

## Conditional preregistration example

If an independent method really certifies ε≤0.08 for the **full** classical receiver record, then the null ceiling is p0=0.77. Choose 400 independent uniform trials with private delayed choices and a prespecified cutoff of at least 330 successful bits. The binomial upper-tail calculation yields

\[
\Pr_{0.77}(X\ge330)=0.004370042648017225\ldots,
\]
\[
\Pr_{p^*}(X\ge330)=0.951381069187923880\ldots.
\]

The latter is ideal independent power, not an empirical prediction. Exact finite sums evaluated with 75-decimal precision in receipts.json produce these probabilities. Null dominance follows from monotonicity in success probability. Independence is a sufficient assumption; the same upper-tail bound also holds if every trial conditional on the entire past has success probability at most 0.77, by sequential Bernoulli domination. A marginal average leakage ceiling by itself does not imply that conditional bound.

A valid experimental use must predefine the allowed receiver record and prove or justify the leakage cap, including any accessible seed, metadata and timing. A finite set of failed parity decoders can only yield lower bounds on the optimal distinguishability; it does not certify a total-variation upper bound over unseen information. Observationally equal averages alone are insufficient unless the model enforces the operational preparation equivalence. If an independent leakage certificate has failure probability α_leak, the unconditional false-positive budget can be bounded by α_leak+0.004370043, assuming the score bound holds when the certificate is valid. The leakage uncertainty must be separately justified; the example does not establish it. Without these constraints the experiment is not device-independent.

## Connections and provenance

- Pinned cone statement: [SizeInput.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/SizeInput.lean), Git blob 4e51329e79b5d25efd98d0a0e031829a3d0ab423.
- Related historical direction on preparation assumptions and shared randomness: [Dec 11 review](https://chatgpt.com/c/6b1c0f7d-4b48-83ea-a44d-88ef3be9f8b4?messageId=fb136d04-a361-4148-854c-aca823cd0f7a).
- Established prior context: Spekkens et al., *Preparation contextuality powers parity-oblivious multiplexing*, Phys. Rev. Lett. 102, 010401 (2009), [arXiv:0805.1463](https://arxiv.org/abs/0805.1463). The abstract and publication metadata were checked. This addendum gives a derivation of the full-record total-variation calibration; no priority claim is made.
- Read alongside Codex-Turok-classical-label-and-affine-controls-20261227.zip and the complete circle/disk integer cap frontier. No hardware was accessed, no new benchmark was run, no repository modified.

Replay: python verify.py; compare stdout to receipts.json.
