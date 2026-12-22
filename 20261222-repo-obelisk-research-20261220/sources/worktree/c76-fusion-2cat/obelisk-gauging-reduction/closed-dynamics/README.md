# Closed C76 dynamics

**An irreversible reservoir is unnecessary.** There are three distinct conclusions.

1. **Detection in the previous sampled-return experiment.** An elementary vacuum reflection needs no stored amplitude. The fully pooled probability gap is 2⁻²⁹. This keeps the existing sampled returns and replaces the sinks by unitaries.
2. **Exact reproduction of the survival amplitude.** A strict contraction cannot be the entire evolution of the original system, even with a helper returned perfectly. One orthogonal direction of the same energy per independent vacuum direction is necessary and sufficient. One ordinary extra cup supplies it locally. Below is a finite pulse construction using adjacent vacuum projectors.
3. **A fully reversible detector.** If the moving returns themselves can be run as coherent signed permutations with inverses and identity on incompatible inputs, three ordinary cups suffice for an ideal one-shot test. The final return probabilities are 1 and 0. This is a stronger operation set than the sampled partial returns. It does not follow from energy conservation alone.

[Interactive experiment](index.html) · [Echo proof](Echo.lean) · [Dilation proof](Dilation.lean) · [Guard](Probe.lean) · [Native results](verify.txt) · [Audit](audit.log) · [Receipts](SHA256SUMS)

![Three cups give an exact signed cancellation](triangle.png)

## The closed detector

The target t is 0 or the C76 twist, encoded by the same two-site quaternion path model as the [moving returns](../moving-cuts/README.md). The multiplication and sign bridge are checked in Cups.multiplier and [Probe.lean](Probe.lean). An ordinary block U = R R* is a tile u = (a,b,m). The tags a,b are quaternions in order 1,i,j,k,−1,−i,−j,−k. X and Y are the two low bits of the index, respectively. Consecutive tiles compose at matching sites. Write ⊕ for XOR.

    endpoints(u) = Y(a), Y(b)                 u* = (b,a,m)
    e(u) = Y(a) ⊕ Y(b)                        gu = (ga,gb,m ⊕ Y(g))
    A(u) = (Y(a) ⊕ m) X(a) ⊕ (Y(b) ⊕ m) X(b)
    A(gu) = A(u) ⊕ X(g)e(u)                 A(u*) = A(u).

At one source site a cup is the normalized sum of (u,u*) over 64 choices. There are 32 choices for each e. Place three cups in cyclic order, each at that same site. The input has 64³ equally weighted words per site. The calculation works separately at either site, so a superposition of different source sites is unnecessary.

### A four-step echo on one edge

Use the last tile w of one cup and the two tiles v,v* of its neighbor. Write a=e(w), b=e(v). The following rules operate on all their inputs. There is no observed branch.

* L acts on w,v if their bits agree. Translate both by i and multiply by (−1) raised to t[A(w) ⊕ A(v)]. Otherwise leave them unchanged.
* R acts on the second and third tiles if both bits are one. Translate both by j and exchange them. There is no X(j) sign. Otherwise leave them unchanged.
* In temporal order apply **L, R, L†, R†**. The inverse translations use −i and −j. The gate action has the same prescription for both theories. The native transport carries the t-dependent sign, so the controller never queries t.

These are coherent completions of the compatible actions. They require no recorded test, external control qubit or chosen simple line. They **do** require preserving amplitudes between a compatible and an incompatible input. The instruction to leave an incompatible input unchanged is a physical assumption about a block of the unitary. Treating a rejected return as a classical failure would change this experiment.

Both predicates stay fixed along the edge. Every scalar phase attached to an activation block cancels against its own inverse, provided the phase is stable and the inverse is genuine. Echo.matched proves the binary lift versions directly. General unit phases cancel by multiplication with their conjugates. A phase varying with the individual raw path need not cancel.

If one predicate is false, the other operation cancels with its inverse. For a=b=1 the first tile is restored. The two remaining tiles just before the last inverse are (−i j v*, j i v). They are dual partners since −i j = j i. After R† they are (i v, i v*). The two L exponents differ by one because A(iw)=A(w)⊕1 and A(jv*)=A(v). Hence the exact mutation is

    (w,v,v*) → (w,v′,v′*) · (−1)^(t ab),       v′ = i v if ab=1, otherwise v.

The residual relabelling is a bijection within the same cup, preserving both sites and the sector bit. It disappears on the uniform sum. This derives a controlled sign on the hidden sectors from the guarded tile operations. A controlled sign is never supplied as a gate.

### Three edges

Use the edges AB, BC, CA once each. On hidden bits a,b,c the exponent is

    t (ab ⊕ bc ⊕ ca).

For t=1 this is the majority function. Complementing all three bits flips the sign. Half the 524,288 raw words over the two sites have each sign. The output remains normalized. Its overlap with the prepared vector is zero. At t=0 the overlap is one. Close with the three ordinary cap tests, declaring success if all return. The output bit is the negation of success.

The same calculation works for either i or −i on each L and any h with Y(h)=1 on each R, using their true inverses. The [raw checker](raw.py) tests all 16 group choices including g=1 and −1. If g is drawn independently and uniformly from all four Y=0 choices per edge and reused for the inverse, each edge is active as a sign with probability 1/2. Forgetting those labels gives 1 versus 5/16. Perfect discrimination requires the three nontrivial sign edges, for example fixed i,j. Ordinary resampling of a fresh inverse is outside the calculation.

### Energy bookkeeping

An elementary forward wire has exchange bit Y(a)⊕m and a dual wire has Y(b)⊕m. Give their energies the values E₊(bit), E₋(bit). Common translation preserves both bits. A turn permutes whole blocks. Thus every completed gate commutes with this additive Hamiltonian even on superpositions. The gate is a bijection of basis states with phases of unit modulus. It can also be generated by a Hermitian logarithm on each energy eigenspace. This is an existence statement, with the controls and timing supplied.

Choose E₊(e)=Δ+δe and E₋(e)=Δ−δe, with Δ>|δ|>0 if positive energies are desired. Every elementary matched pair has energy 2Δ. Each cup of U has energy 4Δ, and the entire triangle has sharp energy 12Δ. Cap projections commute with the same Hamiltonian. This is nonconstant on the ambient wire space. We start with the allowed cups at their specified energy and measure the return projector. No claim is made that one can create 12Δ from an empty zero-energy state for free.

![Number of echoes and leaked records](controls.png)

## Minimum and collision analysis

| Edges used | Untwisted return | C76 return | One shot |
|---|---:|---:|---|
| None | 1 | 1 | Collision |
| Any one | 1 | 1/4 | Ambiguous |
| Any two on the triangle | 1 | 1/4 | Ambiguous |
| Three | 1 | 0 | Perfect |

One edge suffices for a difference of exact probabilities. Three are necessary and sufficient for a guaranteed answer in this echo and ordinary cap menu. Echo.oneShot uses the support of the outcome distributions. With any number of extra independent cups, two edges can only coincide, share a vertex, or be disjoint. Their twisted return probabilities are 1, 1/4, 1/16 respectively. This last extension is checked by [enumeration](leak.py). The bound does not cover arbitrary unitaries, entangled inputs or different final measurements.

For a private record f(x) of the sector x, the return probability is

    (1/64) Σ_y |Σ_{x:f(x)=y} (−1)^(t majority(x))|².

| Information that remains after the inverse | Untwisted | C76 |
|---|---:|---:|
| Nothing | 1 | 0 |
| Only the three seam equalities | 1/4 | 0 |
| One inner bit | 1/2 | 1/8 |
| All three inner bits | 1/8 | 1/8 |

For a binary linear log, **exact probability discrimination survives precisely when the log is noninjective**. If x,y collide, all common translates collide. Echo.derivative proves that some common translate changes the majority sign, giving strict cancellation in that fibre. An injective log eliminates every cross term. [All 128 subsets of the seven nonzero linear tests](leak.json) were evaluated. Perfect one-shot discrimination requires no nonconstant log in this model, because even the untwisted outcome then has a nonzero failure probability.

## Keeping the earlier sampled returns

The [previous experiment](../local-cup/README.md) already supplied the two sampled cuts. On each elementary pair let P=C†C be the orthogonal projector defined by the normalized vacuum cap. The real involution R=I−2P is its own inverse. It is a phase pulse generated by P, for example exp(−iπP). The nontrivial real choice is unique among operators fixing the complement and acting by one scalar on the vacuum line.

The pair Hamiltonian commutes with P exactly when the eight matched labels at that site have equal pair energy, as in the choice above. The identity and R are both energy-conserving. The identity produces 1 versus 1. R gives the exact pooled probabilities 42487863939/2³⁶ and 42487863811/2³⁶, a gap of **2⁻²⁹**. This evaluates the [prior 32 raw matrices](../local-cup/draws.json) with coefficient −2 on each occupied projector. The source and readout layers are closed. The earlier cuts still use their sampling rule. No deterministic bypass is assumed for this calculation.

## Exact survival with one ordinary helper

![Conservation, the storage direction and pulse sequence](dilation.png)

Suppose we insist on the original amplitude Kₛ = I − (1−s)P with 0 ≤ s < 1. For a unit vacuum vector d, its surviving component has squared norm s². Any unitary realizing this as a compression must therefore leave squared norm 1−s² orthogonal to the success space. If d has sharp energy, commutation forces the entire remainder to have that same energy. For several orthogonal attenuated inputs the remainder vectors are mutually orthogonal by preservation of inner products. No depth of unitary evolution with a perfectly returned helper can supply a strict contraction on the whole input space.

Here is a source of precisely the missing direction. Keep the number of wires fixed throughout the interaction. Append one ordinary matched pair in the vacuum at the right endpoint of the system pair. In a fixed outer endpoint block let A, B, C denote the **projectors** on the adjacent pairs 12, 23, 34. Now success means projecting the helper back with C. The initial space is im C. On it A is the desired system projector. The double vacuum D=AC=CA has rank one for matching outer sites and zero otherwise. Direct summation over the eight labels gives

    ABA = rA,   BAB = rB,   CBC = rC,   BCB = rB,   r = 1/64.

[The integer calculation](slots.py) uses 8 times each projector and checks these relations, symmetry, idempotence after normalization and energy on all 16,384 basis columns across both sites and orientations. For a unit d spanning im D one has ⟨d,Bd⟩=‖Bd‖²=r and ABd=CBd=rd. Thus

    n = (Bd − rd) / √(r(1−r))

is unit, orthogonal to im C and has the energy of d. A plane rotation taking d to sd + √(1−s²)n and acting identically on the orthogonal complement compresses exactly to Kₛ. This proves sufficiency at the level of available states. We still need to generate its compression with local interactions.

### Generating the compression with adjacent pulses

Assume we can time the local projector Hamiltonians, giving R_P(z)=I+(z−1)P for unit phases z. The next construction uses only A, B and C pulses. It requires neither a joint projector pulse nor a transition between different wire numbers.

Set τ=2 cos(π/12)=√(2+√3), choose z on the upper unit semicircle with z+z⁻¹=32τ−62, and take

    U = z⁻¹ R_A(z) R_C(z) R_B(z),       W = U²⁴.

The prefactor is a global phase and cancels in the conjugation below. For x in im C with Ax=0 put b=Bx and q=(A+C)b. Then Db=0 by CBC=rC, Bq=2rb and (A+C)q=q. The vector x−q/(2r) is fixed by U. On the columns (q,b) the coefficient update first replaces y by y′=zy+(z−1)2r x₀ and then sends (x₀,y) to z⁻¹(zx₀+(z−1)y′,y′). This matrix has determinant 1 and trace 2+2r(z+z⁻¹−2)=τ. Its coordinates satisfy the recurrence vⱼ₊₂+vⱼ=τvⱼ₊₁. Since τ⁴−4τ²+1=0, doubling the recurrence gives vⱼ₊₁₂=−vⱼ and vⱼ₊₂₄=vⱼ. Hence W fixes **every** input outside the attenuated line in im C.

On (d,Bd) the update instead uses y′=zy+(z−1)x₀ and returns z⁻¹(z²x₀+(z²−1)r y′,y′). [Exact polynomial arithmetic](pulse.py) checks both updates to power 24, including the nonorthogonal Gram matrix, and isolates the real root by 240 rational bisections. The [certificate](algebraic.json) gives

    λ = |⟨d,Wd⟩|²,       0.945 < λ < 0.946,       4λ(1−λ) > 1/5.

Now G=W† R_A(exp(iφ)) W still fixes the unattenuated inputs. On the plane (d,n), A projects onto d, so the transition probability of G is 4λ(1−λ) sin²(φ/2). Choose θ=arccos(s)/4. Since sin²θ ≤ sin²(π/8) < 1/5, a real φ realizes sin²θ. Left multiply G by an A pulse making its first diagonal entry cos θ. The second entry then equals exp(iδ) cos θ for some δ. Another left A pulse of phase exp(iδ) gives exp(iδ) times an SU(2) matrix with both diagonal entries cos θ. Its fourth power has first entry exp(4iδ) cos(4θ). One final A pulse of phase exp(−4iδ) produces exactly s there. The phase of the stored component is unrestricted.

This implements the required success block with one ordinary helper per local use. A sequence of such blocks can defer all helper tests to the end if each helper is isolated after use and later operations act only on the system and fresh helpers. That composition assumes the corresponding access to wires. There is no reset or irreversible disposal during the interaction. Deterministic attenuation with every helper restored would violate the norm calculation above. The reflection experiment needs no such access to extra wires.

## Verification and scope

Run `bash audit.sh` here to check the receipts and inherited hashes. For a full replay on this host use `bash replay.sh` with the existing read-only Lean caches. The scripts use single-file `lean -j1 -DwarningAsError=true` and no builds.

* [Echo](echo.txt) audits 33 theorems, including the guarded multiplier, edge and triangle actions, the discrete recovery and one-shot criteria and the private-log argument. [Dilation](dilation.txt) audits 15 covering norm, energy, the storage bound, real phase choices, recurrence and rotation identities and the mixing window. [Probe](probe.txt) audits 22 guard theorems. The logs contain only standard axioms.
* [Native results](verify.txt) compare the two Obelisk engines on 15 records. [Fixture replay](fixtures.log) covers 160 fixtures. [Raw paths](raw.txt), [helper columns](slots.txt) and [leakage](leak.txt) give independent finite checks. [Interactive controls](index.html) show how changing the edges or the retained record changes the probabilities.
* The full Hilbert-space interpretation, matrix decomposition and continuously tunable phase synthesis are mathematical arguments above. The algebraic 24-cycle calculation is exact Python. The last five angle examples in [pulse.txt](pulse.txt) are floating-point diagnostics. These steps and the pooled matrix contraction are outside the Lean kernel. No microscopic Hamiltonian for a specific material is inferred.

## What the record forced

A closed energy-conserving interaction can detect C76 in the supplied sampled geometry. The vacuum reflection gives a nonzero probability gap with no extra wires. Even exact local attenuation as a success amplitude can be realized reversibly with one ordinary cup and timed nearest-neighbor projector phases.

## What it did NOT force

Energy conservation, the vacuum and duality alone do not specify a time evolution. Identity and reflection obey the same conservation law and yield different records. Identity gives 1 versus 1. Keeping all three inner activity bits in an inaccessible record gives 1/8 versus 1/8 for the echo. The coherent completion of failed returns, stable inverse access, timing and the initial cups are supplied separately. The result establishes possibility and an obstruction to inference from the weaker data.

## Exact minimum repair

Zero storage suffices for the reflection contrast. Exact strict survival requires one orthogonal same-energy direction per attenuated input and one ordinary helper pair realizes the local minimum in directions. In the coherent edge menu one echo separates exact probabilities and three give a guaranteed single-shot answer. The three-edge minimum concerns that menu and its cap readout. No universal gate lower bound is claimed.

## Next foundational reduction

The interaction question is settled for the stated resources. To distinguish their physical implementations, measure whether the elementary vacuum acquires a relative phase against its complement and whether incompatible returns leave a private record after inversion. The identity, reflection and recorded-activity controls give distinct checks on those two properties. The ideal triangle prediction applies only when the corresponding coherent return operations are available.
