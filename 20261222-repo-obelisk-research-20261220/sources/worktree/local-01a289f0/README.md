# What the four-case reduction preserves

Companion to [Obelisk from one comparison](../foundations-01a289f0/README.md). The earlier proof concerns the sign obtained **by exchanging two operands**. The sign obtained **by repeating one operand** is a separate datum. The distinction matters for the fermion, for geometry and for deciding what can safely be forgotten.

## 1. The local algebra on the smallest obstruction

On a minimal four-case cancellation S the free columns are precisely the even subsets A of S. Reversing the answer replaces A by its complement. The pairing on their classes is

$$
B(A,C)=|A\cap C|\pmod 2.
$$

On the initial two-probe construction this agrees with the inherited comparison under the displayed two-bit code. Keep the [repository's coordinate order](../../obelisk-v7/core/ObeliskV6/Bridges/RefinementTable.lean), X = 01 and Z = 10. Use the [Swift operators](../obelisk-core/Sources/Sign.swift) as named axes, so the written word for code (a,b) is XᵇZᵃ. Reversing the coordinate order preserves B but exchanges the names.

For ordered Majoranas γᵢ satisfying γᵢ² = I and γᵢγⱼ = −γⱼγᵢ for distinct indices, let Γ(A) be their ascending product. Reordering the two strings produces |A||C|−|A∩C| interchanges of distinct generators. On even sets this gives **exactly B**. This is the commutation rule of [Bravyi, Leemhuis and Terhal, §4](https://arxiv.org/pdf/1004.3791#page=7) and the workspace [Majorana algebra](../../obelisk-v7/core/Obelisk/Readings/Pairing/Majorana.lean). The physical interpretation adds modes, a scalar field and an operator representation. The comparison itself has a binary realization without physical particles.

Now square the ordered product. Reversal costs k(k−1)/2 swaps for k = |A|. At even k this gives

$$
\Gamma(A)^2=(-1)^{q(A)}I,\qquad q(A)=|A|/2\pmod 2.
$$

Its polarization is B by counting the size of the symmetric difference. For four cases the nonzero classes are 12|34, 13|24, 14|23. Every representative of these has size two and square −I. Both representatives of zero have square +I. This realizes the repo's symmetric quadratic refinement. In fact if no active charge may be preferred, transitivity makes their quadratic values equal to one common c and polarization gives c=c+c+1, hence c=1. [NoPreferred theorem](../../obelisk-v7/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean#L800)

| Squaring convention | X | Z | XZ | Group of signed lifts |
|---|---:|---:|---:|---|
| Ordered even Majorana strings on four cases, cone rotation lifts | −I | −I | −I | Quaternion, order 8 |
| Involutive signed words | +I | +I | −I | Dihedral, order 8 |

On an unquotiented four-mode algebra complementary strings differ by total parity up to phase. To identify the operators projectively, restrict to one total parity sector. To see the quaternion subgroup directly choose two bilinears U = γ₃γ₄ and V = γ₂γ₄. They anticommute and each squares to −I, just as in the [cone's rotation lift](../../obelisk-v7/core/ObeliskV6/Bridges/ConeSign.lean#L27). With complex scalars X = iU, Z = iV are Hermitian involutions. The chosen pair changes the square signs by the character a⊕b and keeps the commutator. This is the precise bridge. It does not identify the two real signed groups. In the toric interpretation of [the words](../../obelisk-v7/core/ObeliskV6/Bridges/ToricGenerators.lean), XZ carries the fermionic twist. The other two are bosonic. The cone's tangent rotations have a different meaning from those word operators.

**Limits.** For |S| = 2m, q(S∖A) = q(A) + m modulo two. The unsigned pairing always descends on the even columns. The raw square sign descends precisely for even m. At six sites a pair and its four-site complement square oppositely. The four-case identification cannot silently be used at every size. This is a statement about the indicated phase convention.

## 2. Locality and the price of opening a boundary

The [locality contract](../../obelisk-v7/core/Obelisk/Readings/Locality.lean#L24) requires a zero ordinary commutator on disjoint supports. Even strings meet this requirement. Two odd generators on disjoint sites anticommute, so the full odd algebra fails that contract. A graded bracket changes the contract. The repository also has a [Pauli realization](../../obelisk-v7/core/Obelisk/Readings/Pairing/PauliInstance.lean). A local realization still needs the sites, allowed interactions and the map to the two fields.

**Exact test for using the four local classes in a larger system.** Let external probes T be even on the whole system. Comparing two complementary local representatives with T gives

$$
B(A,T)\oplus B(S\setminus A,T)=|S\cap T|\pmod2.
$$

Thus the local quotient is valid for these comparison replies iff every allowed probe meets S evenly. For S = 1234, the alternatives 12 and 34 have identical internal profiles. The legal global even probe 15 distinguishes them. For a record already carrying the local class, exactly one extra bit per local representative suffices and is necessary once that test is allowed. This prices the overlap replies alone. If the task also asks for operator phase, the representative bit by itself is no guarantee. For future commands apply the same test to all pulled-back observations and verify update closure.

This links the physical locality question to [participation and history](../blueprint-01a288cc/README.md). A choice of support can become visible through a later encounter even when it is invisible to the current local menu.

## 3. Recovering the exact meridian and its envelope

With two anticommuting Hermitian involutions represented on a two-dimensional sector, use the real two-direction state slice, normalized positive states ρ = (I+xX+zZ)/2, invariant reference ω = I/2 and linear comparison ρ−hω. Set d=1−h, r²=x²+z², r≥0. The cross terms cancel in (xX+zZ)². Consequently twice the remainder has eigenvalues d±r. Positivity of ρ gives r≤1.

For r>0 put μ=(xX+zZ)/r. At r=0 use the chosen meridian direction. Since μ²=I,

$$
\mu(dI+r\mu)=rI+d\mu.
$$

This is the actual meridional mirror (r,h) ↦ (1−h,1−r). Its fixed locus below the apex is exactly the nonzero rank-one boundary d=r. The norm d²−r² changes sign under the swap. On this plane multiplication is (d,r)(e,s)=(de+rs,ds+re), so it gives the meridian algebra directly. The axis maps to height 1 where exterior sites are excluded. See [PrimitivesBridge](../../obelisk-v7/ObeliskV6/Analysis/Substrate/PrimitivesBridge.lean) and [ThreeOrders](../../obelisk-v7/core/Obelisk/ThreeOrders.lean).

| Predicate below the apex, 0 ≤ h < 1 | Exact condition |
|---|---|
| Interior | 0 ≤ r < d |
| Interface | r=d |
| Exterior site | d ≤ r |
| Admissible exterior cell | d ≤ r ≤ 1 |

The horizontal setpoint is (d,h), the vertical setpoint (r,1−r). The second lands in the finite closed cone iff 0≤r≤1. Every r=1 at these heights is attained. This derives the cylinder independently of the matrix calculation and explains why normalized state positivity reproduces that very same cap. At the apex the remainder vanishes. The interface belongs to the cell set. [ImpliedBoundary](../../obelisk-v7/core/Obelisk/ImpliedBoundary.lean) · [TwoSetpointForm](../../obelisk-v7/core/ObeliskV6/Bridges/TwoSetpointForm.lean)

**Premises that remain.** The locked [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) already specify the unit profile. [ScaleGauge](../../obelisk-v7/core/Obelisk/ScaleGauge.lean) derives straight rays under common contraction but permits varying meridian slopes. [ConstitutiveDistinctions](../../obelisk-v7/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean#L734) recovers the predicates in a frame under the reading hypothesis. With the same two operators and positive states, subtracting h²ω changes the profile in the original h coordinate to r=1−h². The affine meaning of height matters. A choice of a common round two-direction slice matters too. On a full complex qubit an additional Y direction is available. A set of unnamed meridians alone carries no circle topology.

## 4. Which state makes the dynamics Markovian?

For a deterministic machine and available input a, a record R is sufficient to predict its own evolution iff R(s)=R(t) implies R(fₐ(s))=R(fₐ(t)) for every allowed a. Current replies and permissions must agree as well. A quotient by all future replies has that property by shifting words. The free bank or its full cancellation space also has it for a specified paid-gate choice. A selection policy that remembers additional facts needs its own state. A stochastic law requires equality of the transition probabilities into each retained class for a Markov reduction valid for all initializations.

The [original screen result](../rust-lean-review-01a288cc/initial-lean/replay/CoreInvariants.lean#L376) assumes agreement preserved by every common reply. In its [two-port machine](../rust-lean-review-01a288cc/initial-lean/replay/CoreInvariants.lean#L717), both initial commands return 0. Following with the same command 1 gives +1 after 0 and 0 after 1. The last reply alone fails. The last input and reply together do suffice after the first step in this specific example. A zero reply means the named port is primed and a nonzero reply means rest.

For coherent evolution set J=XZ, U=(I+J)/√2. The squared entries of U give two identical uniform probability columns. Yet U²=J swaps the two basis states up to sign. No stochastic continuation from the uniform columns can restore distinct columns. Measuring and discarding coherence at the intermediate step instead keeps both columns uniform. These are different experiments. [ShadowFunction](../../obelisk-v7/core/ObeliskV6/Bridges/ShadowFunction.lean) · [fixed measured-port result C70](../../obelisk-v7/THEORY.md#L2147)

## Evidence

[verify.py](verify.py) and [output](verify.log) cover even strings on 2, 4, 6, 8 and 10 labels, the external split, signed generator squares, 2,300 rational chart samples and the two-step return. General statements above are written deductions. The cited historical Lean files were read without rebuilding them. Nothing here supplies a universal physical model or a theorem-by-theorem audit of the entire project.
