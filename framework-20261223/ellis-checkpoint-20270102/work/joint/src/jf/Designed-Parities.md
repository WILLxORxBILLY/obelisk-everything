# Within a certified affine continuation family, every parity is a real comparison

This is a synthesis of [OBL Report18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0adea8ee8430301615be40b533c85650a8c6545b/new/fork-beal/after/normal/REPORT.md) §§2–4, [Force-Grassmann](Force-Grassmann.md), [Parity-Budget](Parity-Budget.md) and [Confidence-Budget](Confidence-Budget.md). The OBL result independently proves the maximum changing-family dimension floor(r/4), and goes further: it gives an explicit polynomial normal-form compiler and shows *every parity* of its effective switches is realizable by one actual cubic scalar comparison (assuming the arbitrary-triple interface). This is a stronger premise than a randomly sampled ambient triple or a mere abstract linear decoder. The theorem is conditional on actual membership in that certified family. No source-provenance claim.

## 1. Known legal question design

Let the effective switch count be a, with the uniform unknown p∈F2^a. The constitutive family consists of a common orthogonal splitting into fixed axes and two disjoint frame choices in each changing component. OBL's theorem constructs, for any linear functional b·p, a triple (x_b,y_b,z_b) with computed public offset whose actual scalar response equals that functional. Choose one component witness per independent switch and directly sum the three legs across the orthogonal components; mixed terms vanish. Thus the query menu of all nonzero b is physically expressible under the declared arbitrary native scalar-comparison interface. A separate OBL vector result packs all switches into one actual vector response; this is not one scalar reply, and actual readout/access is charged.

Choose b uniformly from the 2^a−1 nonzero rows. For every pair of distinct family members, precisely 2^(a−1) of these questions separate them. The one-call minimax detection probability is therefore

    2^(a−1)/(2^a−1).

Upper bound by averaging over the nonzero difference p−p0: any nonzero linear row accepts exactly 2^(a−1) wrong differences. This is the simplex/Hadamard code, a known coding object, not a new minimum distance. The operational link is the constructively available scalar triple.

This is different from the Grassmann code on arbitrary calibrated forms. OBL's examples explicitly show that a valid out-of-family source can pass all selected family rows. Hence no family-relative test alone establishes membership or physical binding.

## 2. Exact force–entropy–capacity law on the native-designed menu

Condition on a consistent affine record leaving a residual j-dimensional linear uncertainty space of p. A parity is forced iff its row annihilates that space. Among the nonzero menu the exact unforced fraction is

    (2^a−2^(a−j))/(2^a−1).

Under uniform fibre, the outcome of every unforced parity is balanced. This fraction is exactly conditional entropy in bits and mean squared signed prediction residual (variance); half is the minimum expected error when the receiver must guess without another call. It is unrelated to an arbitrary physical frequency distribution unless the declared query sampler is implemented.

More generally, allow any classical D-label or unassisted D-dimensional quantum memory before the next question. For an unknown payload of dimension b0 returned exactly via one common recovery, replace D by min(2^a,floor(C/b0)) for actual total carrier C as in [Parity-Budget](Parity-Budget.md). The minimum conditional entropy and minimum variance on this same uniform nonzero menu are both exactly

    (2^a−D)/(2^a−1).

The upper is obtained by partitioning the parameter cube into D affine subcubes and storing its cell, and the lower follows from the all-parity budget ≤D−1. At D=2^k a simple k independent parity record attains it; no more general quantum encoding can beat it. But optimal average prediction error is a different objective (Qubit-Decision and OneBit-Spectrum); the formula does not constrain receiver reuse after an incompatible destructive measurement.

This furnishes an actual question-design theorem, not an assumed uniform distribution over some undefined possible facts. Any element of the full row space may be asked with the installed product and a single scalar reader when the OBL contract is satisfied. It joins the 32-word force semantics, fixed-family algebra, acquisition, entropy, exact protected payload and decision game on one experiment.

## 3. Exact, probabilistic, and noisy family-relative verification costs

For a supplied member p0 and only alternatives within the known a-dimensional affine family, deterministic exact equality requires a independent scalar rows on the positive transcript. This is achieved by a basis of switch rows; adaptive queries cannot reduce that count on the positive path. Exact identification also costs a queries by counting, or the one vector product plus paid independent scalar readout.

Under up to T substitutions, deterministic exact equality needs at least a+2T scalar queries in the worst case. For the first a−1 clean queries there is a nonzero surviving difference; alternate the answers to both candidates on subsequent disagreements for 2T more comparisons. Both input histories can still be consistent, so one more query is required. An O(a+T) upper follows by using the rows of an explicit positive-rate, positive-relative-distance binary linear encoder (for instance the scalar axis encoder of [Blueprint18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/noise/README.md)). Repeat its entire generator-row panel enough to get distance >2T, and accept only within T disagreements of p0. All rows are realizable by OBL's scalar-triple construction. Decode the code if actual p must be identified. This proof does not assume a free codeword oracle.

For one-sided confidence 1−δ, T bounded substitutions, a uniform fresh parity yields a clean mismatch probability d=2^(a−1)/(2^a−1)≥1/2 against every fixed wrong family member. The same mismatch-threshold or exact-code choice as Confidence-Budget gives O(T+min(a,1+log(1/δ))). A matching order lower follows from the affine accepting-transcript counting argument (replace D by a) and the clean-prefix T obstruction. Exact family-relative and global promised-frame tests therefore have different rank dependence: a≤floor(r/4) versus Θ(r²) for the unrestricted frame orbit. That saving is legitimate *only* after actual membership in the affine family has been independently established, not inferred from its own rows.

## 4. Joint next test

Implement the same common fixture with (i) deliberately selected uniform nonzero parity questions, (ii) natural product-weighted questions, (iii) restricted actual legal menus; compare exact force, Shannon entropy, signed variance, prediction, carrier dimension, actual scalar and local read bill, holdout confidence, and later reuse. The new objective-dependent difference occurs on one reusable family without changing the source or data. Combine with the actual-root model and price the family-membership certificate, source commissioning, and recurring service separately. This is the theorem-level route to a native common resource experiment.

Status: written deductions from OBL's published theorem and standard coding/math, not an independently implemented native row encoder or Lean proof here. No publication-priority claim.
