# Two uses test the carrier without knowing its motion

Can we identify a replacement when the device need not reveal which rotation it was supposed to perform? **Yes, given two independent uses of a fixed channel.** The same protocol certifies reversible transport up to an unknown frame in a prescribed group. All numbers below are worst-case guarantees derived on the original 16-level port.

| Intended unknown motion | One use | Two uses, guaranteed detection of complete replacement | Best two-use detection of any measure-and-prepare process |
|---|---:|---:|---:|
| Real O(16) | 0 | **17/18** | **15/16** |
| Quaternionic Sp(8) | 0 | **31/32** | **15/16** |
| Complex U(16) | 0 | **17/32** | **1/2** |

All entries are sharp among testers that never reject a promised motion. The two right columns optimize separately. For quaternionic and complex control one test simultaneously attains both. The real case has an exact tradeoff. A stronger control promise can help a verifier. These probabilities answer a different question from [choosing the private intervention](BRACKET.md), where *more* control helps the verifier.

## 1. The interface and the collision

The device acts twice by the same completely positive trace-preserving map N on two 16-level inputs. Its two-use process is the product channel. A classical choice of such a process, fixed throughout a pair, is allowed when the conclusion is applied conditionally on that choice. The unknown ideal is a single unitary channel in the specified group, used twice. Overall phases do not matter. A complete replacement means N(X)=tr(X)σ for an arbitrary fixed state σ. The width-k alternative means the normalized Choi state has Schmidt number at most k. This is the convex hull of pure states of Schmidt rank at most k. At k=1 this includes every measure-and-prepare device. Charge queries to the device. The verifier can have arbitrary auxiliary systems and can be adaptive.

Apply [the algorithm](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) with acceptance on all ideal processes required, seeking a reading that separates the remaining cases at least in probability. Uniform native Jₓ implement complete depolarization on one use. For the quaternionic row multiply them by i when they anticommute with T=J₃₉. All then commute with Θ=T K, K complex conjugation. Their ordinary channels are unchanged. Thus an exact one-use ideal test accepts the same statistics as a complete replacement, even with entangled probes. The repair is a second use, plus the physical reset assumption made explicit below.

## 2. Two elementary experiments with the same Bell reader

Write Φ for the normalized maximally entangled vector and |x⟩=(I⊗Jₓ)Φ. These 256 vectors are orthonormal. Exchange acts with sign (−1)^q(x). Use these experiments.

* **Line Lₜ.** Prepare |t⟩. Accept exactly the same Bell label t after both operations, one per half. Use t=0 in the real case and t=39 in the quaternionic case. The equation U Jₜ Uᵀ=Jₜ protects the line.
* **Exterior W.** Prepare a uniform native charged |a⟩, using all 120 directions. Accept any charged label at the output. The input mixture is maximally mixed on the antisymmetric space. U⊗U preserves it for any complex unitary.

Use L₀ with probability 8/9 and W otherwise for the real replacement test. Use L₃₉ alone for quaternionic and W alone for complex. These only need four Bell pairs between the two sets of data wires, grade preparation and a Bell readout. **All verifier gates can be real Clifford gates** even with the quaternionic promise. The underlying physical hypothesis is the symplectic constraint on the motion, not a non-real gate in the tester. [Circuit plans](twice_circuit.py).

For a replacement σ set s=tr σ² and rₜ=tr(σ Jₜ σᵀ Jₜ†). The acceptances are

    Lₜ = rₜ/d,                 W = (1−s)/2,                 d=16.

Cauchy gives rₜ≤s. The real mixture is therefore at most 1/18 for every σ and equals that on every real σ. The complex acceptance is at most (d−1)/(2d), attained at I/d. In the quaternionic case r₃₉≤1/2. In an eigenbasis of σ the matrix of squared overlaps with its Θ-images is doubly stochastic with zero diagonal since Θ²=−I. For i≠j use λᵢλⱼ≤(λᵢ+λⱼ)/4, by λᵢ+λⱼ≤1. Summing gives the bound. Equal weights on a unit vector and its Kramers partner attain it. This is the point where the signed quaternionic square changes the physical answer.

## 3. The finite native converse, even for adaptive testing

An arbitrary two-use acceptance functional is positive and linear on the joint Choi matrix. In an ordinary circuit one can see this by purifying preparations and adaptive operations. Each final amplitude is linear in the tensor of the two inserted Kraus matrices. Squaring, summing and including the positive verdict gives a positive operator on that tensor space. Thus if an alternative's averaged Choi matrix dominates c times an ideal averaged Choi matrix, every tester accepting all ideals accepts some alternative with probability at least c. We use unnormalized channel Choi matrices in this subsection.

**Produce the averaging operation.** On the paired data apply the same grade mask J_b in each copy. Its action on |x⟩ is multiplication by (−1)^B(b,x) up to a common phase. Uniform masks kill every cross term. The pulse with skew generator Jₐ for charged a, or iJₐ for nonzero singular a, acts up to scalar by

    Fₐ(x) = x + (1+B(a,x)+q(a)) a .

Indeed on vectorized matrices one now acts by U Jₓ Uᵀ. For a skew real generator this is the ordinary turn. For a symmetric Jₐ the i-rotation acts on silent grades and fixes hits. The extra grade translation is exactly other after turn. For a quaternionic pulse q(a)+B(39,a)=1, so Fₐ is translation by 39, ordinary turn, then translation back.

Take the finite permutation group generated by the admitted Fₐ and average uniformly after the masks. This is an ensemble of valid unknown motions, since any word representing each permutation works. [Rust](twice.obl) compiles the full polar action and witnesses the extra affine step. [Replay](twice.py) verifies the affine permutations and their orbits.

| Menu | Orbits in ordinary Bell grades |
|---|---|
| R | the identity line, 120 charged, 135 nonconstant singular |
| H | line 39, the other 119 charged, all 136 singular including zero |
| C | 120 charged, all 136 singular |

In particular the two-copy mean ideal channel is precisely

    D(X) = Σ_r tr(Pᵣ X) Pᵣ/nᵣ,

with Pᵣ the orbit projector and nᵣ its rank. This uses neither a continuous random group oracle nor an assumption that every Clifford extension is a design. For the complex case F_{x+y} even joins any two distinct elements of the same type directly.

**Comparison lemma.** Let Λ be an allowed alternative and randomly compose it before and after with independent ideal draws, applying the same two choices in both copies. For every draw the single-use channel still belongs to the alternative class. The two-use average is D ∘ Λ^⊗2 ∘ D. It measures the input sector, sends r to s with probability

    p(s|r)=tr[Pₛ Λ^⊗2(Pᵣ/nᵣ)],

then prepares Pₛ/nₛ. Hence its Choi matrix dominates min_r p(r|r) times the ideal average, term by term. Mixtures of alternatives work by averaging the transition probabilities before taking the minimum. The random composition here is an adversary ensemble for a lower bound. It incurs zero tester cost.

For replacements p(r|r)=tr(Pᵣ σ⊗σ). In R choose a real σ with purity 8/9, obtainable by interpolating from I/d to a pure real state. The line and exterior each have mass 1/18 and the remaining sector has 8/9. In H use the rank-two Kramers pair above. The three masses are 1/32, 7/32 and 3/4. In C take σ=I/d. Its smaller sector has mass 15/32. These prove every optimal replacement number in the table. If the tester may instead reject an ideal with probability at most α, multiply the optimal miss probability by 1−α, attained by an independent rejection coin.

## 4. The exact price of surviving entanglement

Write ρ for the normalized channel Choi state and σ=N(I/d). Let p=tr ρ², s=tr σ². Define the antiunitary Cₜ on vectorized matrices by sending A to Jₜ A̅ Jₜ†. It squares to +I even for t=39. For a general channel the two scores are

    Lₜ=tr(ρ Cₜρ Cₜ⁻¹) ≤ p,
    W=1/2 + d(p−s)/(2(d−1)).

For the first identity substitute Kraus operators Aᵢ into the line test. The squared moduli of tr(Jₜ† Aⱼ Jₜ Aᵢᵀ)/d sum to the displayed overlap. For the second, expand the antisymmetric projector as (I−swap)/2. The two output swap traces from I and swap on input are d²s and d²p, respectively, by expansion in matrix units.

At Schmidt number ≤k each pure component satisfies |v⟩⟨v| ≤ k ρ_R(v) ⊗ I by Cauchy on its Schmidt expansion. Summing and using the fixed reference marginal gives ρ≤ kI/d and p≤k/d. Since s≥1/d,

    Lₜ ≤ k/d,           W ≤ wₖ = 1/2 + (k−1)/(2(d−1)).

For **k=1,2,4,8,16** these are optimal worst-case acceptances for R or H using the line, and for C using W. In particular passing above the k=8 ceiling forces Schmidt number greater than eight under the identical-use assumption. This conclusion concerns the fixed channel, with a population probability and calibrated controls.

**Sharpness.** Take the channel that projects onto successive blocks of k computational basis states and forgets the block outcome. Every Kraus operator has rank k. This pinching is invariant under the real structure and under Θ, since J₃₉ flips the low bit up to signs. The two line returns equal k/d. The exterior and symmetric returns are wₖ and 1/2+(k+1)/(2(d+1)). Removing the protected line from a sector requires accounting for transitions to and from it. Replay computes every entry exactly as follows. For each Bell vector write its 16 signed pairs (i,j) of amplitudes 1/4 in magnitude. Pinching both sides keeps coherence exactly within the same ordered pair of blocks. Its surviving original swap-type mass is (16+number of pairs in the same block)/32. If a line must be removed subtract the sum over block pairs of squared signed overlaps with that line inside the block pair. Average over the input sector excluding the line. Results for the complementary sectors are

| k | R symmetric excluding line | H exterior excluding line |
|---|---:|---:|
| 1 | 79/144 | 135/272 |
| 2 | 125/216 | 71/136 |
| 4 | 23/36 | 281/476 |
| 8 | 41/54 | 173/238 |
| 16 | 1 | 1 |

In all rows the R complement is at least wₖ and the H complement at least k/d. The comparison lemma now proves the converse for arbitrary two-use testers.

**Real Pareto boundary.** Write A for worst-case replacement acceptance and Bₖ for worst-case width-k acceptance. For k<16 in the table,

    A ≥ 1/18,        Bₖ ≥ k/d,         d(wₖ−k/d) A + Bₖ ≥ wₖ .

To prove the last inequality add d(wₖ−k/d) times the averaged **pure real replacement** alternative to the averaged pinching alternative. The replacement sectors have masses 1/d,0,1−1/d in line, exterior, complement order. The first two diagonal coefficients of the weighted sum are wₖ and the third is at least wₖ. Apply the positive comparison argument. Conversely use L₀ with probability a from 8/9 to 1 and W otherwise. A=a/d by the pure real example and the upper bound from §2. Bₖ=a k/d+(1−a)wₖ by pinching. The entire efficient frontier follows. For k=1 the optimal replacement test permits measure-and-prepare acceptance 1/9, while the dedicated line test permits only 1/16.

## 5. What perfect and near-perfect scores force

If Lₜ=1 the Choi state is pure and invariant as a ray under Cₜ. Purity and trace preservation force a unitary. Choose the scalar making its matrix fixed by Cₜ. It is real orthogonal for t=0 and quaternionic unitary for t=39. At W=1 the formula forces p=1 as well. Thus each replacement-optimal protocol at perfect success forces exactly the stated motion, including for arbitrary channels outside both alternatives.

For stability put ρ′=(ρ+Cₜρ Cₜ⁻¹)/2. Its purity (p+Lₜ)/2 is ≥Lₜ. A top unit eigenvector of ρ′ can be chosen Cₜ-fixed. For top eigenvalue λ≥Lₜ write the corresponding scaled vector as the normalized vectorization of A, so tr A†A/d=λ. The input marginal of ρ′ gives A†A≤I. Polar decomposition supplies a group unitary U with tr U†A/d=tr|A|/d≥λ. Complete the polar isometry on its kernels in real or Kramers-paired bases. The Choi fidelity of N with U is therefore at least λ²≥Lₜ². Indeed the fixed unitary ray has the same expectation on ρ and ρ′. For W alone the same polar proof without the symmetry average gives a complex unitary with fidelity at least max(0,1−2(d−1)(1−W)/d)². In the real mixture the line failure is at most 9/8 times the overall failure.

## 6. Strip the reset and identify the obstruction

An apparatus can pick **one** uniform hidden native grade and reuse it in all tests. Each one-use marginal completely replaces the state by I/d. All repeated observations coincide with an honestly sampled fixed reversible motion in all three menus, so any tester accepting every such motion passes with certainty. More generally no number of uses can certify the marginal without controlling common causes. This example is not a product replacement. An actual device can also send the entire input to a spare and undo the exchange between exposures while acting ideally at both. To test that possibility use [material controls](LOCATOR.md), [a private interior stop](EXCURSION.md) or [a comparison of the handles themselves](HANDLES.md). The irreducible premise here is the meaning of independent uses of the same motion.

## Replay

Run `python3 -B twice.py "$OBELISK_LANG"`, `python3 -B twice_circuit.py` and `lean Twice.lean`. The finite tests use [the original signed bank](NATIVE.md). The circuit examples are simulations. No test of an external quantum device was made.

For a new prospective schedule use `python3 -B twice_circuit.py --new /tmp/two --group H --shots 100`. Options R, H and C implement the three replacement-optimal tests. Between the first and second barriers replace the example body on wires 0–3 by the first invocation. Between the second and third replace the example on wires 4–7 by a fresh invocation. Keep the other register isolated. Neither use can learn the selected state or the other use's history except through its own four input wires. Seal all raw outcomes, one row per scheduled pair. Use `python3 -B twice_circuit.py --score /tmp/two --csv raw.csv --allow 0`. Columns are trial,out starting at zero. Supply all eight bits in order out[7] through out[0], preserving leading zeros, or lost. Loss counts against acceptance. The scorer computes the conditional binomial upper tail for a complete replacement at every trial. The allowance is an additive bound on pass probability at every prior history. The plan and strings cannot establish reset, isolation, calibration or provenance. Rejecting this null by itself does not certify a unitary.
