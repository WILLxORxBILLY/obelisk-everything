# What survives a recursive comparison, and what happened during it?

**A new synthesis of H31, H32, H33, H34 and H39.** On the full domain of finite words, every exact completion profile permits every prescribed finite sequence of first-pair decisions. This holds even when the earlier profile is fully specified. There are exactly six joint possibilities at each pass, and every combination occurs above each nonempty final word. The proof distinguishes the retained state from the events one would have to log separately.

[Explore the construction](Explore.html) · [Lean source](Joint.lean) · [Axiom report](lean.log) · [Independent enumeration](check.log)

## 1. The two records

Use the [existing scanner](../order-memory/Reader.lean#L9). It compares aligned disjoint pairs from a specified left boundary. AA and BB emit nothing. AB emits A. BA emits B. An unmatched letter remains pending. Let C(w) denote the emitted word, and define

* r(w) ∈ {–, A, B}, the blank or unmatched final letter.
* f(w) ∈ {0, 1}, whether the first pair emits. We use zero for an absent pair, though all the prescribed events in the construction have actual pairs.
* D(w), the completion answer, true exactly when no pass ever has a pending letter.
* R(w), the function sending every finite appended suffix v to D(wv).

The choices of pairing boundary, admitted suffixes and event are part of the experiment. One pass is the act of comparison. The emitted word is fed to the next pass. There is no random law.

[H31](../addresses/README.md) proves that R(w) is completely classified by the sequence r(w), r(Cw), r(C²w), … with blanks after termination. This is a claim about *all continuations*. The immediate answer D(w) alone is just one bit. [H32](../unresolved/README.md) shows that preserving these remainders remains necessary for a larger class of nonconstant reversal-symmetric recursive replies. A richer reply may distinguish more.

## 2. The new product theorem

For any positive integer d and any nonempty final word y, prescribe d pairs

    (pending letter or blank, first pair ties or emits).

There exists a word w producing exactly those pairs in order and satisfying Cᵈw = y. In particular, all 6ᵈ records are attained above the very same final word.

**Construction.** Write E(A) = AB and E(B) = BA, extended by concatenation. Encode a blank r as the empty string, and otherwise write its single letter. For a nonempty remaining word u, take

    W(r,0,u) = AA · E(u) · r
    W(r,1,u) = E(u) · AA · r.

Both emit u and leave r pending. In the first preparation the first pair ties. In the second it emits because E(u) begins with unlike letters. The output of each constructed stage is the entire required input of the next stage. Start with y and apply the requested layers from last to first. This proves the result by induction. No choice is needed between passes. [layerLaw, firstDecision, productLaw](Joint.lean#L21)

For fixed r and u both rows have the same counts of A, B and each aligned pair type. The construction preserves those counts at each level as the event sequence varies for a fixed pending sequence and final word.

**Example.** All six words below emit AA in one pass. Each row has a different full suffix profile. The two entries within each row have exactly the same full suffix profile.

| Pending | First pair ties | First pair emits |
|---|---|---|
| Blank | AA AB AB | AB AB AA |
| A | AA AB AB A | AB AB AA A |
| B | AA AB AB B | AB AB AA B |

Reading D without a suffix separates the blank from both occupied cases. Appending A separates a pending A from a pending B. In the former case the final pair ties and AA remains. In the latter it emits B, leaving the odd word AAB.

## 3. The split is exact for every complete profile

H31's canonical form and separation yield the one-pass equivalence

    R(x) = R(y)  iff  r(x) = r(y) and R(Cx) = R(Cy).

Iterating gives

    R(x) = R(y)  iff  the first d remainders agree
                       and R(Cᵈx) = R(Cᵈy).

[responseHead and profileSplit](Joint.lean#L66) prove both claims with no input length bound by choosing sufficient depth for each pair. It follows that the operation on completion profiles is the left shift on eventually blank ternary sequences. Every such sequence occurs by encoding its finite portion. Each profile therefore has exactly three immediate predecessor profiles.

Now fix any word x. Prescribe its first d remainders exactly and choose any d event bits. Use the construction over the tail Cᵈx if it is nonempty. If it is empty, use AA, which has the same complete right-context profile. The constructed word w satisfies R(w) = R(x) and exhibits all the chosen events. [nonemptyRepresentative and everyProfile](Joint.lean#L107)

**This upgrades H39 from one invisible family to every completion profile.** For any d the joint report consisting of R and the first d event bits has precisely 2ᵈ values above every R. The event variation is real inside the scanner. No appended continuation of the old test can detect it. Permitting observation of the original branch or changing the alignment changes the interface. The [shifted-boundary witness](../closure-verdict/README.md#4-a-complete-external-answer-can-miss-every-one-of-these-events) exhibits this directly.

### Infinite rank within one fixed prediction state

Hold R(x) fixed. For any proposed finite linear relation among the delayed first-pair decisions, choose a coefficient at index i. Use the construction to prescribe a one there and zeros at every other index in the relation. Evaluation forces that coefficient to vanish. This works for every coefficient, on the very same profile fibre. Evaluating first on an all-zero pattern also allows the constant function to be added to this independent family. The [unrestricted and independentWithin proofs](Joint.lean#L177) certify arbitrary finite prefixes and independence of the delayed tests.

The whole infinite trace of a finite word must eventually be zero. Every such eventually zero trace is attained within any fixed R. Choose a depth after its last one and after the last occupied remainder of R. Use AA as the common tail. Its profile is empty and its remaining decisions are all zero. This is a written consequence.

## 4. Sharp recovery costs

Every claim in this table applies **Obelisk.recovery_iff_constant_on_fibres** directly. A tag must separate all distinct target values inside each fibre of the stated record. The construction supplies every combination above a fixed nonempty tail. Recording the listed digits attains the lower bounds.

| Record already available | Requested answer | Minimum additional values |
|---|---|---:|
| R(w) | First d event bits | 2ᵈ |
| R(Cᵈw) | R(w) | 3ᵈ |
| R(Cᵈw) | R(w) and all d event bits | 6ᵈ |
| R(Cᵈw) | Which of the constructed 6ᵈ inputs over a fixed y occurred | 6ᵈ |

The second and third upper bounds follow from the exact profile split. The [Lean repair theorem](Joint.lean#L130) proves the necessary and sufficient tag condition for joint digit recovery on the fixed-tail family. [sharp](Joint.lean#L148) proves its cardinal lower bound and gives an attaining decoder with the identity tag on the tapes. Since the joint digits on that family vary bijectively with the original profile and events, this also supplies the lower bound on the unrestricted domain. The table's remaining cardinal corollaries are written deductions. Values are alphabet sizes. Exact fixed-width binary costs are their base-two logarithms rounded up. Full raw-word recovery is a different problem. Even AA, AAAA, AAAAAA, … all give the same first decision and empty successor.

## 5. Two additional consequences

**Sharp word length for the fixed-tail experiment.** Let εⱼ be one for a nonblank remainder at level j and zero otherwise, counting j from zero at the input. The matched construction has length

    2ᵈ |y| + Σ_{j=0}^{d−1} 2ʲ (2 + εⱼ).

The longest constructed word has length 2ᵈ |y| + 3(2ᵈ−1). This is the minimum worst-case length for realizing *all* the joint targets with this fixed nonempty y. Demand all first pairs tie and every level have an occupied remainder. Each layer then needs at least two letters per required emission, two more for its first tie and one pending letter. Iterating that lower bound gives the formula. This concerns independently specified traces at fixed y. H31’s shorter canonical words only had to reproduce the profile. For y = AA the minima are 7, 17, 37, 77, … . [Exhaustive small cases](check.py)

**The price of running the loss reversibly.** Restrict the visible state to d digits with a permanently blank tail. A comparison pass shifts out the first digit and appends a neutral digit. Taking pending letters alone gives k = 3. Taking the joint record of future remainders and event decisions gives k = 6. All states are realized using y = AA. The joint visible state is an enriched specification. We do not assume the original completion reader can inspect it.

With d ≥ 1, the map has kᵈ states and image size kᵈ⁻¹. Under the [H34 fixed permutation model](../four-sessions/REVERSIBLE.md), the minimum total simulator states through T passes is

    kᵈ + T (k−1) kᵈ⁻¹.

Indeed the number of slots required over visible output z at step t+1 is the larger of one and the sum of the previous requirements over its predecessors. Injectivity forces distinct slots by Obelisk.recovery_iff_constant_on_fibres applied to the old simulator state as target. Summation counts each old slot once and adds one for every state outside the image. H34's nested injections attain the result with one fixed permutation. At d = 2 and T = 3 the two specifications cost 27 and 126 simulator states. This is a total cardinality, distinct from the additional tag size for a single retrospective question.

## 6. Verification boundary

The Lean file imports the cached Address module. Its source [Address.lean](../unresolved/Address.lean) matches [the original H31 proof](../addresses/Probe.lean). The constructions, profile decomposition, universal result and fixed-tail repair were checked using Lean 4.36.0 with one job and warnings as errors. See [verification command](verify.sh), [log](lean.log), [input hashes](inputs.sha256). The length and permutation results are written proofs. The [independent program](check.py) checks all six-way tapes through depth five for three tails, brute-forces every raw word through the first two sharp length bounds for AA, and checks 80 finite horizon counts. [Results](check.log)

The theorem makes no claim about physical preparation, copying, autonomous selection of a desired trace, a unique prior probability, or a universal six-state physical substrate. Independence means all combinations are possible under the specified construction.
