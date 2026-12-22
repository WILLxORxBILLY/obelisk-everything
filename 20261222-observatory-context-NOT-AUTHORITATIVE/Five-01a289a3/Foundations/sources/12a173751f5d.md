# Does a biased comparison remember its order?

[Proof](Probe.lean) · [Axiom audit](audit.log) · [Exact calculations](arithmetic.log) · [Previous self-reproducing family](../recursive/README.md)

**Answer under fixed-window reproduction.** If the conditional laws of all future finite return words are identical after the two initial histories AB and BA, the entire source is fair. In particular all finite exhaustive erasures preserve future weights. Only this one pair of histories is tested. Their probabilities may initially differ. The proof obtains their equality.

**Boundary.** Equality of possible continuations is weaker than equality of conditional laws. Every biased member of the previous recursive family has full support. The same labeled graph, return menu and both elapsed counts can occur after AB and BA. These observations alone cannot force erasure. A physical interpretation requires specifying how the state determines future experiments.

## The experiment and the exact change of assumption

Use the [three-position exchange](../actual/Native.lean), beginning at a path. A is a direct unchanged return and B is a change to a triangle followed by a compulsory change back to a path. On raw words the two letters spell 0 and 11. From the indicated starting boundary group the return letters in disjoint pairs. Read AB as A, BA as B, and drop AA and BB. The phase, the grouping and the convention for reporting order are supplied. The argument uses a normalized splitting law with positive mass on every legal finite word. It assumes neither independent returns nor a clock variable in the dynamics.

Write F(x) for the return cylinder mass of x. Let S(n,F,x) be the sum of all masses of 2n-letter words that emit exactly x. The recursion in **score** simply partitions those words by their first pair. A tie consumes a pair and preserves the request x. Otherwise the pair must encode the first requested letter. Only the output and its length are retained. The locations and values of the ties are hidden.

**Reproduces** requires that for every n and every k ≤ n there is a positive c(n,k) with

    S(n,F,x) = c(n,k) F(x)       for every x of length k.

Summing over x shows that c is exactly the probability of k emissions in that window. No equalities between different output words are imposed. In particular, a nonfair example satisfies this assumption. This is weaker than conditioning separately on every specified schedule, and stronger than [generated](../recursive/Probe.lean#L422), which requires just one feasible window for each length. For the present test, n counts pairs. Odd leftover returns integrate out by splitting. The condition concerns finite windows, with no assumption of eventual emission, asymptotic frequencies or invariance under moving the initial boundary.

For a positive history h let Q(h,x) = F(hx)/F(h). **Forgets** means Q(AB,x) = Q(BA,x) for each finite return word x. No equality of the denominators is assumed. This is a statement about continuations, with no direct observation of the weight of either past.

## From one erased order to every erasure

Let a = F(A), b = F(B) and E(x) be the concatenation obtained by substituting AB for A and BA for B.

1. **Transfer through mixed pairs.** The shortest input producing x is uniquely E(x). In a one-pair window F(AB) = ta and F(BA) = tb for some positive t. Applying the same shortest-window identity to Ax and Bx and testing the forgotten order on E(x) gives b F(Ax) = a F(Bx). Thus the first letter is independent of its entire remaining tail. This independence is derived.
2. **Compare the four first pairs.** Test that identity on Ax and Bx, and reuse forgetting on x. It follows that F(AAx) = F(ABx), F(BBx) = F(BAx), and b F(ABx) = a F(BAx). The second letter is fair and the tail law is independent of the first pair. The first letter can still be biased at this stage.
3. **Allow a tie to change position.** F(AA) = F(AB). The all-mixed two-pair window now gives F(ABAB) = F(ABBA), and similarly F(BAAB) = F(BABA). In the two-pair window with one emission, the contribution with a tie first is therefore the same positive number S for output A and output B. The contributions with a tie last have ratio a to b by step 2. Reproduction requires the total to have that same ratio. Hence S(a−b) = 0 and a = b. This is **six**. Only suffixes through length six were needed in these three steps. Consequently a bias between AB and BA is exposed by some test of at most six returns (**shortWitness**). This is an upper bound.
4. **Propagate to every word.** All four first blocks now have the identical unnormalized tail g(x) = F(ABx). Thus

       S(n+1,F,bx) = 2 S(n,g,bx) + S(n,g,x)

   for either letter b. Induct on output length, maintaining that F and all S(n,g,·) are constant at that length. The zero-length claim is immediate. For the next length first take the shortest window. The first term vanishes and the second is constant by induction. Reproduction forces F to be constant at the new length. Then use the same equation in arbitrary windows to solve for the first term. This proves **flatAll**.
5. **Return to raw physical steps.** Normalization and splitting imply F(x) = 2 to the power −|x|. Legal unfinished excursions have the same weight as their compulsory completion. The entire raw law is determined. [Erasure of exhaustive tests](../recursive/Refinements.lean#L746) and [calibration](../recursive/Elapsed.lean#L327) follow. Conversely erasure implies equal conditional futures by applying the swap law to the suffix and to the empty suffix. See **rigid**, **erasure** and **calibrate**.

## Relating the proof to a physical memory

The record is the exact labeled graph at the end of the selected legal schedules, the entire possible-suffix menu and the pair of elapsed counts. Allowed observations for the prediction target are all finite future return cylinders. On the path with center 0, contact (1,0) leaves the graph unchanged and (0,1) twice restores it exactly. Both histories end in this graph after three raw events and two returns. **sameView** proves equality of the records. **sameSupport** uses the guarded Obelisk future theorem.

**physical** and **repair** invoke `Obelisk.recovery_iff_constant_on_fibres` directly. Within the two-history experiment a nonfair reproducing law requires a tag with distinct values on AB and BA. One bit attains the bound by selecting the corresponding conditional law. This result concerns forecasting distributions. It does not assert perfect identification from a realized sample or a one-bit bound for the whole process.

More generally, **stateLaw** allows any state space and prediction function. If every history's conditional continuation law is determined by its current physical state, and the AB and BA histories reach the same such state, erasure, calibration and the fair law follow. If the state is latent, equality of the posterior distributions over sufficient states suffices by averaging. The graph calculation alone supplies neither completeness of the state description nor equality of such posteriors.

## Two adversaries with the same initial bias

Fix any p strictly between zero and one, and put q = 1−p. Both of the following laws give AA, AB, BA, BB the respective weights q/2, q/2, p/2, p/2. Both have the same possible interaction support and no detectable difference at the level of these four masses.

**A recursively biased source.** Use the [previous expansion](Bias.lean) that inserts AA with probability q/2, inserts BB with probability p/2 and otherwise consumes the next parent letter to emit its mixed pair. The previous study proves the consistent fixed law F. The present **expandedScores** proves directly by recursion that for any parent function the output mass for x in n pairs is the parent mass of x multiplied by the binomial coefficient for |x| out of n divided by 2ⁿ. Consequently **rivals** gives reproduction in all windows for the entire family. **fairScores** and **fairExample** give the same constants for fair independent returns. Tie counts alone therefore omit the difference.

**A biased start.** Use P(B) = p only for the initial return. Every later return is independently fair. This uses a distinguished start, with no retained order information after the first pair. Every post-AB and post-BA future agrees. In the shortest window of k pairs producing k outputs, each desired x has the unique preimage E(x) and the raw weight is F(x)/2ᵏ. Thus this is an exact counterexample to deriving erasure from order forgetting plus one feasible conditioning window per length. The shortest windows can also be iterated at arbitrary finite depth. In two pairs with one emission, the first emitted B has probability (p+1/2)/2, since the sole mixed pair can be in either position with equal probability. The failure at p ≠ 1/2 is formalized by **weakBias**. See also **startLaw**, **weakReproduction** and **startForgets**. This change of regime is material to any inference from the previous generation criterion.

## Where the order is stored in the recursively biased example

The first one-letter marginals after A or B are both fair. On the two-letter suffix AA the conditional masses instead equal q/2 and q/4+1/8. The difference is (1−2p)/8. Define h₀ = A and j₀ = B. Recursively set h at the next level to E(h), and do the same for j.

For p ≠ 1/2, the two conditional laws at depth d agree on **every** test through length 2ᵈ and differ on at least one of length 2ᵈ+1. To prove this, **encodedFuture** shows that passing to an encoded history expands the old conditional law once. The expansion needs only k parent letters for a 2k-letter request. If the parent laws differ first on xb with |x| = k, then E(x)b distinguishes the children. The term involving the mass of x cancels and the difference on xb survives multiplied by 2 to the power −(k+1). This is **stretch** and **hierarchy**.

The test at depth one is ABA. In the p = 1/4 example, after AB it has probability 3/16 and after BA it has probability 11/64. **exactTest** gives the general gap (1−2p)/32. Repeated encoding gives successive tests AA, ABA, ABBAA, ABBABAABA and so on. Iterating the factor above gives signed difference (1−2p)/2^(2ᵈ+d+2) for this particular witness. The closed expression is a written induction and checked separately by rational enumeration. The depth-dependent statement concerns successively different input histories. It does not weaken the six-return bound on the original pair AB and BA.

### Infinite predictive dimension

**noFiniteStates** rules out any finite catalogue of forecasts selected deterministically by history. There is a stronger result, **hiddenBound** and **noFiniteMixture**. Suppose a finite collection of functions V_s on future words spans all conditional laws. Permit even signed, history-dependent coefficients. For any N, subtract the coefficient vectors at h and j for the first N depths. If their linear combination vanishes, take the shallowest index with a nonzero coefficient and evaluate the combination on its distinguishing suffix. Every deeper difference is still zero on that suffix. Every earlier coefficient is zero. This contradicts the nonzero difference at the selected index. There are at least N independent vectors, for arbitrary N.

A finite hidden-state process with fixed future distributions given its hidden states would supply exactly such a representation using the history-dependent posterior probabilities. The result excludes that realization even when states are unobserved. The conclusion is specific to this family and to exact prediction. It does not exclude approximate finite models, infinite states, a changing external environment or a finite nonlinear parameterization. It does not settle whether some other biased all-window fixed point has finite predictive dimension.

## Reproduction and scope

Run `bash replay.sh` in this directory. It replays the prior calculations, compares saved logs, checks both prior recursive modules, and then runs [Probe.lean](Probe.lean) with Lean 4.36.0 and `lean -j1 -DwarningAsError=true`. The axiom checker compares every new declaration against the printed list. [Prior receipts](inputs.log) · [Kernel output](probe.log) · [Exact tests](check.py) · [Control checks](visual.log).

This is a probability and prediction study of the return language, using its existing legal exchange witnesses. The nearby unsigned-framework obstruction concerns indivisibility, the rotation witness concerns a directed term in a different dynamics, and the classical action and leakage witnesses concern other targets. None supplies a stochastic state-completeness assumption here. No native geometry experiment or claim of historical priority is involved.

The remaining physical question is whether histories with identical interaction records must admit a single sufficient prediction state, and whether reproduction must hold in every window. The two adversaries show why these need justification. A difference in conditional weights is a predictive distinction. Identifying each such distinction with a retained physical variable is an additional modeling step.
