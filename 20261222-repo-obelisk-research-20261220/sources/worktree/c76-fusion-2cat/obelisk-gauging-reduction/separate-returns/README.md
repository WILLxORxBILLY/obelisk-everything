# C76 from separately addressed boundary returns

**One coherent return on a pair of wires with its two dual wires parked detects C76.** The minimum is one such address and four live wires at the cut. The observable is one binary cap probability. It requires no private phase mask, chosen simple summand, external reference or phase alignment between devices.

The word “addressed” matters. If a device can only choose which complete, previously closed experiment to run, every schedule still collides. The positive result needs a coherent vacuum return on a closed subword while the rest of the wire state remains live. That is the added operation tested here. The old whole-word calculus cannot synthesize it. A rotation of raw labels without the coherent site return is insufficient justification for this operation.

[Main Lean proof](Returns.lean) · [Channel proof](Channel.lean) · [Guarded theorem](Probe.lean) · [Native results](verify.txt) · [Original chart replay](raw.txt) · [Audit](audit.log) · [Manifest](SHA256SUMS)

![One addressed cut of a four-wire cup](wires.png)

## The operation being priced

The target is the bit t for the untwisted or C76 bulk on the odd central crossing of the quaternion graph boundary in Q₈ × C₂. The guarded local product is (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e ⊕ f). Probe.lean uses the actual CosetTransport decoration hypotheses and dual count. There is no product-table query in the measurement.

Retain free induction and restriction, adjunction, monoidal and projection comparisons, ordinary duals of the free wire R, tensor, composition, shared vacuum averages, cyclic turns and the previously admitted separately multiplicative coherent interactions. Keep the unknown simultaneous exchange relabelling. Remove the private phase vectors, local quarter turns and two-use key memories of the [previous study](../phase-reference/README.md).

An address lets one closed segment of the current circle execute a boundary return, including its own coherent vacuum average, while the other closed segment is left alone. The returned segment must rejoin at its original site. Charge one use for that cut. Count the total number of wires present at its input, including every parked wire. Whole-word operations cost no addresses. One address can operate on the first half of a single joint preparation. It is a different cost from two separately completed trials with private random settings.

In the upper bound the new operation is used once. The local map is the site component of an ordinary RR vacuum return. Explicitly, take the normalized group average on the closed pair, apply the mixed interaction and cyclic turn, and keep the matrix block returning to the original starting site. We normalize the four compatible transports by 1/4. Equivalently, map the four-element signed orbit at the input site onto its vacuum line, carry that line to the output orbit and embed it at the same site. With an unrescaled whole-group average the coefficient is 1/8, both probabilities are four times smaller and the separation persists. No independent dual of a vacuum vector space or arbitrary operation on such a space is used. Access to the local average with a live spectator is explicit.

## Why three wires never suffice

In the enlarged lower-bound grammar Address.Route, any old SR.Pathway on a closed active forest u can run next to a closed spectator r. This grants all the individual paths in an average for the impossibility direction. The raw construction later sums them with fixed coefficients. An old history can have arbitrarily many nested intermediate steps. Width is imposed only at each new cut. Composition permits arbitrarily many cuts.

On a closed forest, σ is the XOR of X on the exchange wires after flattening their induced tags. The empty preparation has σ = 0. SR.identity preserves σ and gives the twist exponent along an old path u → v as

    correction(u) XOR correction(v) XOR (σ(u) AND lift parity).

At σ = 0 the correction reduces to the local induction cost. At a cut the two sectors must agree because their XOR vanishes. If at most three wires are present, one of the two closed parts has at most one wire. Such a part has no exchange wire, so its sector vanishes. Both parts then have sector zero. The active path contributes exactly the difference of its endpoint costs. Adding the unchanged spectator to each endpoint preserves this difference.

Address.short proves the result by induction. Every ket and bra prepared from the empty input and traced at a common output have identical twist exponent. Address.blind identifies the entire history profile before summation, for each lift. Address.obstruction applies Obelisk.recovery_iff_constant_on_fibres to the two different bits. The identity history inhabits every width. This covers arbitrary common weighting, finite classical postprocessing and any shared environment retained to the final trace in this grammar. Address.scheduling separately proves that postprocessing the complete original linked record cannot supply an address.

## The actual wire sum

Use quaternion order 1,i,j,k,−1,−i,−j,−k. The two low bits X,Y are the i and j parities and z = −1. R carries one arrow label a, with starting site Y(a) and offset to the next site. The ordinary coevaluation of RR prepares each raw path together with its reversed dual. A path has labels a,b, first offset e = Y(a) XOR Y(b), and independent final offset f. There are 128 terms, including the paths with f different from e. The cap is the corresponding wire evaluation. Together their normalization contributes 1/128. The same result follows at either starting site separately with 64 terms. The factor does not rely on interference between distinct starting sites.

Only f = e enters the addressed closed branch. For each g with Y(g) = e, translate the active pair, apply the mixed central shift on its first leg and rotate its two legs. Leave the two dual labels alone. With l the lift bit, the term is

    (a,b) ↦ (gb, z^e ga)
    sign = (−1)^[ t e X(g)(X(a) XOR X(b)) + l e ].

The mixed action is TC.mixed, a single tensor-coherent rule conditioned on offset. The other lift multiplies the exchange branch by −1. The physical prescription uses the equally weighted classical mixture of these two rules. Changing the exchange generator permutes the alternatives. They can also be replaced by uniform sampling of all 16 coherent codes. No phase is programmed as a function of the individual quaternion label. No outcome identifies g.

Address.action constructs this term from the old vacuum, SR.binary and the two-leg cyclic rotation inside the cut. Address.site checks the seam. Address.realized and fourWires exhibit every nonzero cap term as one cut between an ordinary wire cup and cap. The cap requires

    a = gb,     b = z^e ga,     hence g² = z^e.

For example, g = k, a = 1, b = −k gives a genuine negative contribution with C76. This label is used only in the proof. The device sums all labels.

![Individual transport contributions to the measured amplitude](transport.png)

The numerator is the sum of the active entries over 128 paths and all g. By Address.row, each closing g contributes eight signs. The coherent site average and wire normalization give denominator 4 × 128 = 512. Address.raw_sum identifies this wire calculation with eight times the old cyclic scalar. In each row the two lifts are averaged after squaring.

| Bulk | Lift 0 amplitude | Lift 1 amplitude | Cap probability |
|---|---:|---:|---:|
| Untwisted | 3/32 | −1/32 | 5/1024 |
| C76 | 1/32 | 1/32 | 1/1024 |

The test reads C76 exactly when the probability is below 3/1024. The gap is 1/256. The two finite-sample distributions overlap. These are probabilities per attempted normalized cup, with failure counted as no click. There is no conditioning on successful projection. Address.minimum combines the lower bound, active path witnesses and recovery.

Under uniform sampling of all 16 rules the probabilities are 3/1024 and 1/1024 for either lift. Address.uniform uses SR.no_code. For this variant the Walsh expansion in TC.inverse_walsh and the branch sum give the same factor 1/64 on the old scalar. The independent replay checks the entire menu. The uniform distribution on operations is supplied. If only individually invariant elementary interactions are permitted, this construction does not follow from that smaller set.

## Physical normalization and independent frames

Write d = a⁻¹b. At fixed site p and d, there are four choices of a. Restoring the seam takes these four inputs to the four outputs with label P(d) = z^Y(d) d⁻¹. In the output orbit, c = gb. For each input a and eligible output c there is exactly one g = cb⁻¹. Address.moving checks the output coordinate and transport sign. The block matrix has entries y(c) conjugate(x(a))/4 where x and y are unit phases from the two orbit basis functions BE.basis, with the constant lift and output sign absorbed in y. P is an involution by BE.unitary.

Thus each successful block has rank one. Its adjoint times itself is the projector onto the input line. Channel.gram and Channel.complete exhibit the complementary failure branch I−P on each input block. The unclosed input sector fails outright. The Python check also multiplies all pairs of raw columns directly for both twists and lifts. For the uniform code variant the intermediate coherent interaction is unitary on the vacuum space, so the same input projection applies.

At the source, a basis phase multiplies a wire by u and its dual by conjugate(u). The factor is one. This cancellation independently holds for an unrelated phase v at the cap. Channel.independent isolates the identity. The cup and cap are ordinary categorical duality maps. No matched external coherent line is required. A physical phase error on only the wire without its dual would be extra noise, not a coordinate change.

The normalization uses canonical wire duality, without a pure state supplied on the vacuum coordinates. One can also independently add classical noise at both endpoints. For example, prepare the wire cup with probability 1/2 and an orthogonal empty flag otherwise. Count the empty flag as a miss. Independently reverse the recorded output with probability 1/3. These choices implement a mixed flagged preparation and an unsharp readout with click rate 1/3 + p/6 and gap 1/1536. The retained quantum branch still needs ordinary wire duality. This affine consequence is separate from the kernel calculation.

![Expected cap counts with one operation removed at a time](controls.png)

## Where the information is lost

There are three distinct ways to forget information.

* **Forget the lift after recording probabilities.** The two probabilities above separate. Averaging amplitudes first and then squaring gives 1/1024 for both bits.
* **Classically sample a compatible g.** The four Kraus amplitudes have coefficient 1/2 each. The two probabilities become 3/512. This is a collision for this experiment.
* **Let an environment mark g inside the coherent return.** Retain coefficient 1/4 per amplitude. Equal pointer values have identical states and distinct values have orthogonal states. A fully distinguishing pointer gives 3/2048 in both worlds. The success normalization differs from classical sampling.

Only ±1, ±j and ±k reach the cap. Define W to count equal pointer labels on the three pairs (1,−1), (j,−j), (k,−k). Define C to count equal pointer labels on the four pairs between {j,−j} and {k,−k}. In units of 1/8192, Address.leakage proves

    Untwisted     12 + 4W + 4C
    C76           12 + 4W − 4C.

For a fixed pointer, recovery holds exactly when C ≥ 1. The probability gap is C/1024. Even if the pointer pattern is unknown, transitivity of equality implies W ≤ C whenever C ≥ 1. Address.dominance and universal prove a common decoder. Read C76 if and only if the probability is at most 12/8192, under the promise that some cross pair survives. If that promise is dropped, a fully distinguishing pointer is already a counterexample. Address.onePair attains the exact minimum with just j and k indistinguishable and all other labels distinct. Its two scores are 16 and 8. This witness does not require the observer to select j or k in the working detector.

![All ways an orthogonal environment can group the six closing labels](leakage.png)

### General phase leakage

For a finite-dimensional unobserved environment, keep the same coefficient 1/4 per compatible g. Suppose each term carries a unit environment vector v(g) depending on g, fixed across lifts and bulk candidates. This is a contraction on each offset block by the triangle inequality. Define N = v(1)+v(−1), J = v(j)+v(−j), K = v(k)+v(−k). The branch vector after the cup and cap is

    [N + (−1)^l (J + (−1)^t K)] / 64.

Averaging its squared norm over l gives the contrast

    p₀ − p₁ = Re ⟨J,K⟩ / 1024.

Channel.contrast and Channel.exact prove that a fixed such experiment recovers t exactly if this real overlap is nonzero. The unknown-pointer threshold does not extend to arbitrary unknown complex phases. For example, leave both J alternatives at phase 1 and both K alternatives at phase i. The complex overlap is nonzero but its real part vanishes. With unit neutral amplitudes the two probabilities coincide at 3/1024. The [rational phase check](complex_check.py) evaluates the original signed paths on 625 nonorthogonal phase settings, including collisions and reversed contrasts. It also tests the cancellation of independent cup and cap frame changes.

![Continuous phase error and the loss of real overlap](phase-error.png)

## Reproduction and evidence

Run `bash audit.sh` to check receipts and the study manifest. Run `bash replay.sh` from this folder for the full sequential replay. It uses the read-only cache, with Lean 4.36.0 and `lean -j1 -DwarningAsError=true` on each source separately. There are no builds. The three reports are [Probe](probe.txt), [Returns](returns.txt) and [Channel](channel.txt). Every theorem is audited, with only propext, Classical.choice and Quot.sound permitted. Returns.lean retains the inherited development so its new Address namespace composes directly with the previous proofs. Probe.lean is a separate guarded check. Channel.lean verifies the block algebra and probability identities separately. The exact mapping of the physical primitive to these blocks and the interpretation of the Born readout are described above. This is a proof in the specified wire language. It is not a theorem that every physical boundary or arbitrary tensor category supplies a coherent partial return.

* [Native core request](expected.json) and [checked receipt](checked.json) use SHA-256 `cf5efdf148374ac096c5a4686a4668456f880f13f50fb9cae761d039965aa3c8`. The finite and local recovery engines independently agree on all 13 tests. Each finite probe is an equality-coded probability column. The one-column minima on finite fixtures complement the unbounded Lean result. The [log](fixtures.log) records all 90 earlier adversarial checks.
* [verify.py](verify.py) enumerates both sites, all columns of the partial return, all lift signs and all 4,140 partitions of eight transports. Exactly 2,446 full partitions separate. Removing the unused ±i labels gives 203 distinct restrictions on the six closing labels, of which 133 separate. [pointers.json](pointers.json) lists the canonical class string in order 1,−1,j,−j,k,−k, then W, C, the two scores and the number of extensions to eight labels. [test.js](test.js) checks all 406 displayed probabilities.
* [raw.py](raw.py) calls the original frozen solver and recomputes both lift amplitudes directly from its phases. The 192 gauged rows span four graph boundaries, eight coordinates, three axes and two twists. The 24 additional sixteen-arrow central cases give 5/4096 versus 1/4096. They check this operation only. The width theorem here uses the two-site quaternion grammar. See [raw data](raw.json) and [controls](controls.png).
* [Source hashes](sources.sha256) preserve the original inputs. [Query ledger](queries.txt) records the canon and closed-route checks. The heat-flow counterexample concerns a cochain-dependent quantity. This experiment uses the wire probability with the lift forgotten and checks all stated phase charts.

## What the record forced

A coherent separately addressed boundary return suffices to expose the twist with ordinary wire duality. The cap probability is sensitive to interference between j and k alternatives. All cuts of width at most three preserve a common phase correction, hence every profile in that regime contains the two-bulk collision.

## What it did NOT force

Mere scheduling of separate finished experiments remains blind at every depth. Sampling a transport classically or averaging the two lift amplitudes before squaring collides in the tested circuit. No universal impossibility for all adaptive partially dephased circuits follows from these last two controls. The extension supplies a coherent subword return that restores the seam while leaving the spectator untouched, plus the stated distribution of coherent interactions and a normalized cap event. No per-tag phase control is supplied.

## Exact minimum repair

One local address, four wires at its input, and one scalar probability attain recovery. Zero addresses or any number of cuts of width at most three fail. For pointer leakage in this return, one surviving opposite-sector pair is necessary and sufficient. For general fixed complex leakage the criterion is nonzero real overlap. No lower bound on shots or unique optimal circuit is asserted.

## Next foundational reduction

Strip the local coherent vacuum average while retaining the power to address the two segments. Specify a physical seam operation that samples compatible transports and discards or exposes its outcome. Determine whether repeated uses with the same wire operations can regenerate real j–k interference. The explicit one-use classical collision is the control for that reduction.
