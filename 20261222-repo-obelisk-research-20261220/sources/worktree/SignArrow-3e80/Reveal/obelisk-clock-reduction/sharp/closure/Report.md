# Two-Port Visibility | Escape at fixed edge leakage

## 1. What the record forced

### The Fixed-Leakage Theorem

Use the six rank-d sites, alternating move blocks, unitary routing and exclusion of permanent single-edge subspaces of [the visibility proof](../Proof.md). Count the initial site. Each recorded history is monitored at every step, so distinct histories contribute probabilities. Write Eₙ for the fourth-site effect, S for the permanent three-site sector and

    G = (T₀²ᵈ)† T₀²ᵈ + (T₁²ᵈ)† T₁²ᵈ
    η = 1 − ‖G‖.

This choice measures the minimum probability of a switch by 2d over unit inputs. For a given starting site the two constant words use the two possible first edges. The first routing maps have orthogonal initial spaces by the lift property, and different starting sites end at different sites within each word. Thus this is also the worst leakage after selecting a realizable first edge, with the first move included. A one-step minimum would be zero by the same lift property.

For **exact** η, minimize ⟨ψ,E₂𝑑₊₁ψ⟩ over such devices and unit ψ in S⊥. The sharp infimum is

    d = 1       1    (only η = 1 occurs)
    d ≥ 2       0    (every 0 < η ≤ 1).

At d=1 two different sources adjacent to a destination overlap only there. Orthogonality of the columns forces at most one nonzero entry in each row. Unitarity therefore gives a permutation with phases. Excluding two-cycles leaves a directed hexagon, so every input exits by step three. For d≥2 the upper witnesses below have S=0. Positivity gives the matching lower bound. Strict positivity for each fixed fair device on S⊥ at this horizon uses the written visibility theorem. The infimum calculation itself does not require that theorem.

### The Two-Rotation Construction

Use the following basis slots. A label in the second row is the vertex occupied by that slot.

    slot       0  1  2  3  |  4  5  6  7  8  9  10 11
    site       0  1  2  1  |  0  5  4  3  2  3   4  5
    successor  1  2  3  0  |  5  6  7  8  9 10  11  4

Append d−2 disjoint clockwise hexagons. Before taking successors, rotate the ordered slots (0,4) and (7,9) by matrices with rows (c,−s),(s,c) and (b,−a),(a,b) respectively. Choose 0<c<1, s=√(1−c²), 0≤a<1 and b=√(1−a²). Both rotations stay in a site, so this is a routed unitary.

A run of four or more moves on one edge can occur only between sites 3 and 2. To see this, sites 0 and 4 have no successive return along the same edge after a round trip through either neighbor, and the edge 1–2 allows at most a single round trip. Equivalently inspect the successor table with the two rotated columns allowed either output. On 3–2 the input b|7⟩−a|9⟩ goes to slot 8 with certainty. Then 8 goes to 9. Each further pair costs amplitude −a. Starting on site 2 only slot 8 can survive and its first pair already costs −a. Hence G is exactly

    a^(2d−2) |b·7 − a·9⟩⟨b·7 − a·9| + a^(2d) |8⟩⟨8|.

Here numbers in kets denote slots. Choose a=(1−η)^(1/(2d−2)). The entire operator G is independent of c.

No vector is permanently confined. First localize at a nonzero site component, since each monitored word permutes the sites. Within each rotated pair the next destination separates the rotated coordinates. Slots 1 and 3 also have distinct destinations, as do 6 and 10. At 2 the two slots go to slots 3 and 9, in different sites. At 5 they go to slots 6 and 4, also in different sites. Thus some single move selects a nonzero multiple of one slot in the twelve-dimensional block. Follow successor edges on the long cycle, or first leave the short cycle at slot 0 using s. All these amplitudes are nonzero, and each destination choice from a single slot selects one output. This gives an escaping continuation. The extra hexagons remain orthogonal.

On slot 0, each circuit staying in the short cycle takes four steps. Departures are possible on steps 1,5,9,… . A first-step departure visits sites 0,5,4,3 by step three. A later departure immediately adds site 5 to the previous 0,1,2. The probability of remaining unescaped at any N≥3 is exactly c^(2⌈N/4⌉). Consequently

    Pr(escape by N) = 1 − c^(2⌈N/4⌉).

Taking c up to 1 gives the claimed infimum. In fact every value strictly between zero and one occurs at the prescribed horizon. Even a longer finite deadline depending only on d and η has zero uniform lower bound. At c=1 the short cycle becomes a genuine permanent sector, explaining why compactness cannot yield a positive bound.

## 2. What it did NOT force

### The Identical Edge Record Theorem

For fixed d and a even recording G in full and the initial slot fails to determine the escape probability. With d=2 and a=0, take c=(m²−1)/(m²+1).

| m | η | Exact fifth-step escape |
|---|---|---|
| 3 | 1 | 369/625 |
| 12 | 1 | 23889024/442050625 |
| 100 | 1 | 8000000080000/10004000600040001 |

[Exact replay](leak.py) checks 24 rational instances including a=3/5, d=2,3,4,6. It checks unitarity, support, both rank-one block traces, full escape rank and the probability formula. On the three displayed rows native quantum evaluates the precomputed effect and independently evolves five monitored moves. Only here the escaping endpoints are exactly slots 5 and 9. Four inactive padding slots make width 16. Native finite and local recovery and analyze check the three-row collision with m supplied as a possible extra readout. Each core job runs again with its expected digest.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres an auxiliary readout suffices precisely when equal augmented records give equal targets. For these three rows the minimum is three symbols. For fixed d and η on the whole family the chance is strictly decreasing in c. Hence every successful auxiliary readout is injective on (0,1), requiring continuum cardinality. Recording c attains this by the displayed formula. This concerns exact recovery from device data. A single random outcome is a different record.

## 4. Next foundational reduction

### The Maximal Commutator Theorem

The spectral part can dispense with contour integrals and the simple-spectrum hypothesis. For a finite-dimensional unitary family choose U maximizing the rank of C(U) on endomorphisms, where C(U)F = UF − FU. A maximum exists because the attained ranks are a nonempty finite set. Along a perturbation Uₙ→U with scaled differences tending to UP, every F commuting with U satisfies

    [UP,F] ∈ range C(U).

Indeed take preimages of a basis of the range. If the claimed element were outside, the basis together with that element would be independent. Independence of a finite tuple is open. For all sufficiently large n the corresponding images under C(Uₙ), together with the scaled commutator of Uₙ with F, would still be independent. All lie in the new range, contradicting maximality.

Let E project onto the λ-eigenspace. Then E[U,W]E=0. For y a nonzero eigenvector and x arbitrary, use the commuting operator F(v)=⟨y,Ev⟩Ex. Applying the compressed identity to y and cancelling λ gives

    E P E x = (⟨y,E P y⟩ / ⟨y,y⟩) E x.

This works simultaneously for both derivatives at the same maximum. For positive P the scalar is real and nonnegative. Its vanishing forces P E = 0. This supplies precisely the compressions required by the divided-difference argument of [Horizon.lean](../Horizon.lean).

### Verification scope

Run `sh rerun` in this study folder to check the Lean files and saved native receipts in order. Use the local check script with the shared 4.36.0 cache in this directory. Compile Scalar, Spectrum, Tangent, Ports in order with local output, for example `sh check -o Scalar.olean Scalar.lean`. Check Probe and Escape separately. Run `python3 verify.py` for the saved native receipts or `python3 leak.py` to regenerate matrices. The SVG is generated from the closed formula by plot.py.

[Escape.lean](Escape.lean) verifies the scalar infimum, strict positivity and exact repair for a fixed positive number of opportunities. Derivation of that scalar formula from the slots is written mathematics with an independent exact replay. [Scalar.lean](Scalar.lean) and [Spectrum.lean](Spectrum.lean) construct the filter and frame. [Tangent.lean](Tangent.lean) checks the range argument with the two commutator limits as hypotheses.

[Ports.lean](Ports.lean) links scalar compression and positivity to Sharp.bondSeparation. Its splitPorts result assumes the centered letters, mark conditions, positive generators, commutator conditions and short mixed-word tests. It removes the supplied spectral frame and scalar-compression hypotheses. The d=1 kernel equality is a specialization of the existing fourVisibility theorem.

**Remaining formal gap.** The all-d hexagon equality is still a written proof. It requires constructing the four-site subspace from a live first branch, constructing the two feedback maps with their commutator limits, deriving the short centered tests from physical histories by splicing, and translating the resulting splitting back to the escape effect. The operator identities in this report do not certify those transitions.

![Exact probabilities at maximum leakage](Escape.svg)

### The Directed Branch Criterion

For **every** length N≥1, equality of the escape kernel and S is equivalent to the following statement on the same device. Take any input x localized at vertex i with its opposite move zero, T(!b)x=0. If x passes the N-step test then

    T(b)x ∈ trap(i) + trap(step(i,b)).

Necessity follows by projecting each permanent arc to the source and taking the move. A surviving arc must contain both ends of the edge and hence must be centered at one of them. For sufficiency subtract the permanent component of any input in the kernel. Localize at one site and lift each first move separately to a pure outgoing input. The lift still passes because its only possible first move has the original amplitude. The displayed inclusion makes that amplitude permanent. Invariance of the orthogonal complement also places it perpendicular to S, hence it vanishes. Unitarity and the site resolution finish the argument.

[Directed.lean](Directed.lean) is the final file in the local compilation order. At N=2d+1 the remaining physical implication reduces to proving this inclusion. The existing bridge lemma allows the two output pieces to be tested for safety in their respective arcs for just 2d+1 moves each.
