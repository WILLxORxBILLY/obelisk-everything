# Preparing the cyclic cup with two binary measurements

A boundary that can measure a **joint predicate of two vacuum sectors without resolving the alternatives inside each answer** can prepare the cyclic ray exactly. Two four-wire helpers and two accepted yes/no tests suffice. Detection costs less. A single joint test, with its answer discarded, already separates the two C76 theories.

The resource is the state update. This is a conditional construction and a strict extension of the [shared-wiring model](../cyclic-preparation/README.md). That model still forbids exact cyclic preparation at any finite depth. The new measurement cannot be inferred from the existence of a cup and its cap, from a detector with the same click rates, or from a change of cut alone.

[Lean extension](Flow.lean#L5065) · [Kernel output](flow.txt) · [Guard](Probe.lean) · [Python](verify.py) · [Obelisk results](verify.txt) · [Audit](audit.log) · [Manifest](SHA256SUMS)

## Preparation

![Two sharp measurements on the main sector and two small cups](synthesis.png)

Use the [moving-cut boundary](../moving-cuts/README.md). Its labels are 1, i, j, k, −1, −i, −j, −k in that order. X and Y are the low two bits of the index, respectively. A block U = R R* has labels (a,b,m) with middle site m and endpoints Y(a), Y(b). Duality swaps a,b. There are 64 outgoing blocks per site. A nested cup N sums (u,v,v*,u*) over composable words. D sums (u,u*,v,v*) with a common source. Turning N once gives D. Both have squared norm 8192, overlap 128, and their sum has squared norm 16640. One can work at a fixed starting site by halving all three counts.

On the first two blocks WX, let P be the local vacuum projector. It kills x ≠ w* and otherwise replaces (w,w*) by the sum of (r,r*) at the same starting site divided by 64. The other two blocks remain fixed. This normalized all-ones matrix on each vacuum slot is a self-adjoint projection. Write Q = I − P. Within N only v = u* contributes. Replacing that pair produces every term of D exactly once. Thus

    P N = D/64         P D = D         Q N = N − D/64.

For any yes/no projector E the added **Lüders** measurement has branches E and I − E. Keeping one answer applies its projector. Discarding the answer adds the two output density matrices. No instrument coherently adds the two *answers*. Within one answer all unresolved alternatives retain their relative amplitudes. The latter condition supplies precisely the resource at issue.

On the two-cup plane repeated sharp local tests and turns have only four nonzero rays. They are N, D, 64N−D and 64D−N. Their squared fidelities to the normalized cyclic sum are 65/128, 65/128, 63/128 and 63/128. Every conditioned history stays in this list up to scaling. Classical mixtures cannot improve the maximum. This smaller menu has a sharp bound of 65/128. The earlier 7/13 bound was for a different relaxation by parity support. The new complement Q actually breaks that support. Neither bound orders the two operation sets.

A positive filter bP + aQ on N has equal N and D coefficients exactly for b = 65a. Supplying P + Q/65 by hand gives success 1/2080. We can derive the ratio without a tunable filter.

Take two independent small nested cups, each of type R R* R R*, based at the same site. Measure vacuum on their first elementary pairs only through predicates. Denote the vacuum bits by A and B. At a fixed site each orientation has eight outgoing wires. The 64 terms of a small nested cup include eight matched inner choices for the first two wires. The projection takes it to the disjoint small cup divided by eight. The vacuum probability is therefore 1/64. A normalized return to the original small cup contributes amplitude 1/64 in vacuum and 63/64 in its complement. These are overlaps with a projector, so the coefficients are probabilities, not square roots of probabilities.

1. Keep the yes outcome of **P OR A**.
2. Keep the no outcome of **A AND B**.
3. Return both helpers to their original cups with the normalized caps.

The projectors commute. They need no private phases, controlled change of wiring, or choice of a simple line. Their physical implementation requires a joint instrument. The amplitudes below have common denominator 4096.

| Helper bits AB | Weight | Kept for P | Kept for Q |
|---|---:|---:|---:|
| 00 | 3969 | 3969 | 0 |
| 01 | 63 | 63 | 0 |
| 10 | 63 | 63 | 63 |
| 11 | 1 | 0 | 0 |
| Total | 4096 | 4095 | 63 |

The returned state is exactly

    (4095 P + 63 Q) N / 4096 = 63 (N + D) / 4096.

The success probability with normalized input, including both cap returns, is **257985/536870912**, about 0.0481%. The algebra scales. With d outgoing elementary wires and d² = m outgoing blocks, the same overlap identities give (m²−1)/(m−1) = m+1 for m > 1. This algebraic observation assumes the same cup geometry. The checked case is d = 8.

Across all [256 predicates](predicates.json) on P,A,B, only the displayed rule and the helper swap work. The 256 include arbitrary three-input Boolean acceptance tables. Both successful rules depend on all three inputs. Hence two helpers and two gates are minimal when each accepted branch is a conjunction of tests on at most two of these bits, with fixed initial cups, a single final return to each cup, and no intervening basis changes. A tree of adaptive classical answers amounts to such a conjunction on each path. Producing a pure ray requires every contributing path to lie on it. An arbitrary ternary measurement can implement the whole predicate in one gate. This is a different cost model.

## Which information may leak?

![Every partition of the four histories](leak.png)

For the winning rule the four surviving histories in order are P00, P01, P10 and Q10. Give them arbitrary unit environment vectors a,b,c,d including possible phases, leaving their magnitudes unchanged. The output is proportional to

    P N ⊗ (3969a + 63b + 63c) + Q N ⊗ 63d.

Exact cyclic purity requires 63a + b + c = 65d. Taking the real inner product with d bounds every term by its coefficient. Equality forces all three unit vectors to equal d. Conversely their equality suffices. This includes phases. An environment that merely hides its log from the observer does not erase it. The vector argument is analytic. Flow.rigidity checks its scalar saturation step for common integer units. The [15 classical partitions](leaks.json) give one pure output, four vanishing cross terms, and ten other impure outputs with nonzero cross terms.

For example, resolve A and B privately and accept the same Boolean rule without resolving P further than needed. The surviving system branches are proportional to P, P and I. Each has zero matrix entry between the exclusive words n and d of Cyclic.entries. The coherent rule has a nonzero entry there. Even different instruments with the same Boolean outcome statistics can therefore disagree on the returned state.

## A cheaper detector

![Folded joint measurement and probabilities](joint.png)

The C76 bit t is 0 in the untwisted theory and 1 in the twisted theory. Two classically sampled moving returns act on the first register. Write e(u) = Y(a) XOR Y(b) and A(u) = (Y(a) XOR m) X(a) XOR (Y(b) XOR m) X(b). The action gu = (ga,gb,m XOR Y(g)) uses quaternion multiplication. Here A(u) is the charge of a block, separate from the helper bit A above.

The first return translates WX by g with Y(g) = 0. The second translates XY by h and turns those two blocks. The seam requires e(w) = e(x) = e(y) = Y(h). The phase exponent modulo two is

    t [ X(g)(A(w) + A(x)) + X(h)(A(gx) + A(y)) ].

Each draw contributes amplitude 1/2 on compatible terms. Rejections count as zero success. In the old rotated coordinates the result is (hy,hgx,z,gw). Let M be its matrix of unnormalized contractions with N,D as inputs and caps. Moving.components proves M = diag(64(−1)^t,64) at (i,j).

**Fold the cap into a second register.** Prepare N on register one and D on the second, at the same site. Perform a single nondemolition measurement asking whether WX on the first and the middle pair XY on the second are both vacuum. Discard its answer. The true projector maps N ⊗ D to D ⊗ N divided by 4096. The complementary projector subtracts exactly that term. Park the second register. Apply the two returns to the first, omitting the final rotation. Its output (gw,hy,hgx,z) still has the initial site. Contract it with the parked register by ordinary matched evaluation, using the dual orientation for the parked word. The unrotated D cap equals the old N cap, and conversely. Thus the two branch amplitudes, after multiplying by 4096 and suppressing the common normalization, are

    M_DD                  4096 M_NN − M_DD.

The factor in front of M_NN comes from the two projections. It is fixed by the number of outgoing blocks. The two squares add. In units of 64 the (i,j) row gives 1² + 4095² versus 1² + 4097². With no extra joint instrument the all-depth obstruction Moving.sharedZero forces every closed shared history to contribute a twist-independent sign. This proves a minimum of **one** added joint measurement in this model. The cost counts measurements of a joint predicate, with shared operations free and the two sampled returns retained. It does not equate a joint test with a measurement on a single pair of adjacent blocks.

For normalization, at one starting site the two initial cups each have squared norm 4096. Use the ordinary **full** cup of four blocks as the matched evaluation. It includes all 64⁴ composable words per source, with arbitrary final site, paired with their reversed duals. Half of these words return to the starting site. Only those closed words contribute to the contraction here. We do not renormalize the cap on that subset. At each site the raw contractions are M/2. Equivalently, the two-site initial sum has 2 × 4096² terms and the cap has 2 × 64⁴ terms. The probability denominator with the full two-site M is

    16 × (2 × 4096²) × (2 × 64⁴) × 4096².

The exact enumeration checks every draw at each site separately. The [32 folded probabilities](folded.json) are in [draw order](draws.json). The final contrast is tiny. These are exact probability records, with no guarantee of single-shot discrimination or experimental feasibility.

## Local tests and calibration

![Local endpoint controls and changing draws](local.png)

Here use N at each end in the original rotated geometry. Instead of a joint test, independently insert the channel L(ρ) = PρP + QρQ just after preparation and immediately before the cap. It is self-adjoint on operators. In the nonorthogonal N,D coordinates, the output on normalized N is

    [ 4096   −64 ]
    [  −64     2 ] / (4096 × 8192).

These are outer product coefficients. In particular the forbidden matrix entry between the exclusive words is −1/524288. Flow.leak checks the support violation. At (i,j) each end contributes vectors (0,1) and (64,−1) in units of 1/64. Squaring the four contractions separately and adding yields a probability difference of 1/2²⁸. Eight draws contribute equally. The other 24 contribute zero.

| Device | Untwisted success | C76 success | Difference, untwisted minus C76 |
|---|---:|---:|---:|
| Neither endpoint | 3/32768 | 3/32768 | 0 |
| Cap only | 5/65536 | 5/65536 | 0 |
| Source only | 6113/67108864 | 6113/67108864 | 0 |
| Both local tests | 2610673/34359738368 | 2609649/34359738368 | 1/2²⁵ |
| Joint test on two registers | 6288385/2⁶⁰ | 6290433/2⁶⁰ | −1/2⁴⁹ |

If return labels can be compared, the (−1,j) draw is a reference with matrix diag(64,64) at either twist. For a classical mixture of endpoint switches independent of the labels and the twist, let d be the fraction where both are on. The reference probability minus the (i,j) probability is exactly t d / 2²⁸. A zero test recovers t for every unknown d > 0, even for correlated switches. For independent strengths λ,μ, d = λμ. With d = 0 the record collides. This version uses label information. The pooled comparison with fixed devices does not require recording either label.

A source instrument can instead output the original normalized N after reporting the same yes/no probabilities Tr(Pρ), Tr(Qρ). This resets the entire source register. It has the same effects on every input. Even with the ideal cap device, the reset experiment reduces to the cap-only row. A click law alone cannot certify the update.

## Verification and scope

Run `bash audit.sh` here for receipt, fixture-log, normalization, axiom and frozen-input checks. Run `bash replay.sh` for the full replay on this host with its read-only caches and both native binaries. It verifies prior results, checks each Lean file separately with Lean 4.36.0, -j1 and -DwarningAsError=true, recomputes the Python and Obelisk outputs, redraws the charts using macOS Core Graphics, and rechecks the manifest. No builds are involved.

- [Flow.lean](Flow.lean#L5065) contains the prior proof followed by 33 new theorems. Flow.nested and disjoint compute the large local projector on raw words. Flow.four and noPlus cover integer-scaled sharp branches. Flow.exact proves both local switches necessary and sufficient for the selected return. Flow.uniform and blind check calibration after clearing common denominators. Flow.classification, unique, binaryMin and synth certify the finite filter calculation. Flow.base, foldCap and oneJoint check the site, cap identities and recovery for the distinguished folded draw. Obelisk.recovery_iff_constant_on_fibres supplies the collision direction. Both proof logs use only standard axioms.
- The reduction from physical measurements to these projector rules is specified here. Lean checks the elementary degree and arithmetic. Python enumerates the small helper wires and contraction at both sites, the independent endpoint controls, all 32 draws and all classical leak partitions. The two-register contraction is evaluated by factoring the two cup sums and checking their site counts. The full Hilbert-space instrument, the analytic norm argument and experimental realization have no separate formalization.
- [Native request](request.json) · [Receipt](checked.json) · [Probe names](cases.json). Both native engines check nine records. The final record asks how many of the two aggregate weights are needed to recognize successful predicates. This separate feature count is two. The gate minimum comes from the dependency proof in Lean. The calibration grid covers rational switch rates in quarters. The integer theorem handles arbitrary common denominators.
- The old guarded model and its identification of t with the C76 choice are inherited in [Probe.lean](Probe.lean) and Cups.multiplier. No classification of other boundaries or unrestricted physical measurements follows from the two-theory recovery test.

## What the record forced

The equal-site folded return separates the theories with a single discarded joint measurement. Two local tests give a larger exact gap. A nonzero joint activation rate suffices for a calibrated probability test.

## What it did NOT force

The boundary rules that share all wiring remain blind. Reset and Lüders source instruments have exactly the same click probabilities, yet reset followed by the ideal cap has success 5/65536 for both theories. The joint operation is an added assumption. Neither group data nor outcome statistics alone establish its availability.

## Exact minimum repair

One extra joint Lüders test suffices for detection against zero in the shared grammar. Preparing the pure cyclic ray in the fixed Boolean filter model requires two helpers, two binary questions and no residual distinction between four accepted histories. Detection and preparation have different minima.

## Next foundational reduction

Determine whether a microscopic boundary interaction can measure a conjunction while leaving every state in its three-sector complement undisturbed. A device that measures the elementary bits and only reports their conjunction fails that test. The concrete experimental check is preservation of off-diagonal entries between different sectors giving the same answer.
