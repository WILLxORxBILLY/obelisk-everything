# A closed boundary trace without a kernel character

**The square is detectable.** In the two-site module block, take any invertible simple line F that exchanges the two sites. Compose it with itself and close the projector onto module-natural maps from the identity to that composite. The scalar is **1 without the twist and 0 with C76**. The construction needs neither a choice of kernel character nor a lookup of the product label. It gives a counterexample to factorization of every closed boundary operation through the scalar comparison class.

[Complex calculation in Lean](Closed.lean) · [Guarded C76 calculation](Probe.lean) · [Numerical replay](verify.txt) · [Axiom logs](closed.txt) and [guarded log](probe.txt)

![Opposite site transports, naturality projection and closed trace](trace.png)

## Which boundary and which operations?

Write G = Q₈ × C₂ with extra generator t, and i,j the usual quaternion generators. Distinguish the group element i from the complex fourth root of unity **ι**. There are two closely related experiments.

* In the gauged dual C(G,H,π,ψ), take H = Q₈ × 0, the t block and the cyclic stabilizer L = ⟨i⟩. There are two sites in H/L and eight simple endomorphism lines. The guarded proof also treats each quaternion graph in G and each cyclic axis.
* In the central t sector of the center model take the acting group G and L = ⟨i,t⟩. The two-site object with the zero stabilizer decoration gives the 16-line tables from the previous study. This is a different sector. We do not gauge all of G using a trivialization of C76. The finite check also uses zt and both stabilizer decorations for each of the three axes.

The observation is a closed complex-linear contraction in the module presentation. A simple line is applied twice, the finite symmetry action on the two candidate components of a 2-cell is averaged, and the vector-space input and output are contracted using the ordinary trace. Equivalently the result counts independent 2-morphisms from the identity line to F². No product label, kernel eigenvalue, test-availability flag, basis of the solution space or known vacuum multiplicity enters the contraction.

The interpretation uses the block decomposition of Lin–Wang–Zheng, *Fusion rules for group-theoretical fusion 2-categories*, local fusion-rules.tex lines 70–103, especially eq:block-decomposition and eq:stabilizer-cocycle. The module endofunctor calculation uses vertical composition in the resulting module 2-category. Their Theorem 3.1 concerns multiplication of objects. The trace used here is ordinary finite-dimensional linear algebra. No pivotal trace on an arbitrary fusion 2-category is being assumed. The reduction to the module presentation is a mathematical input. Lean verifies the equations in that presentation, without a formalization of the whole paper.

## Derivation from the module equations

Use b = 0,1 for the bulk choice. Let x and y record the i and j bits in Q₈ modulo its center. The local cocycle exponent is x(g)x(h)y(k)a(l), with a the extra C₂ bit. Inserting t leaves only the last term. The sign is unchanged under negation. The loop associator therefore has exponent b x(g)x(h)y(k). In the two-site coordinates p = 0,1 with section 1,j, the site action is p ↦ p ⊕ y(g). A module decoration in quarter turns is B(p,g,h) = 2b p x(g)x(h) modulo four for the base axis. Its groupoid differential supplies that loop associator. The difference between the decorations at the two ends of an exchange is 2b x(g)x(h). See Closed.slant, Closed.comparison and the imported CosetTransport.decoration, multiplier and wall_input. The exact finite replay separately computes the stabilizer prism from the original group data.

An equivariant matrix representing F has one nonzero one-dimensional entry in each row and column, on the exchange graph. Invertibility forces permutation support since the matrix of nonnegative integral dimensions has an inverse of the same kind. Write fₚ(g) ∈ ℂ× for its transport. Comparing successive transports gives

    f_{p ⊕ y(h)}(g) f_p(h) = (−1)^{b x(g)x(h)} f_p(gh).

This is the hypothesis Closed.Line. Closed.exists_line exhibits fₚ(g) = ι^{b x(g)}. The proof of the output quantifies over every such f, including arbitrary changes of the two entry bases. The composite F² is diagonal in support, with equivariance

    A(g) = f₁(g) f₀(g).

A is derived from composition. No character is supplied to the experiment. The two multiplier factors cancel, so A is multiplicative. The equality ij = ji⁻¹ gives f₁(i) = f₀(i⁻¹) by comparing the two paths from site zero. Applying the equation to i⁻¹i forces A(i) = (−1)^b. Commutation with t and t² = 1 force A(t) = 1, and j² = i² gives A(j)² = 1. These are Closed.character, forced, extra and involutive.

### The closed contraction

Before imposing equivariance, a candidate map from Id to F² is a vector v = (v₀,v₁) in ℂ². Naturality means v_{p ⊕ y(g)} = A(g)vₚ. Put R_g v(p) = A(g)v(p ⊕ y(g)). Each arrow acts by an involution on this component space. With K the acting group, contract

    P = (1 / |K|) ∑_{g∈K} R_g
    Z = ∑_{p=0,1} eᵖ(P eₚ).

Here eₚ and eᵖ are dual coordinate bases. This expression has no external vector legs. A basis change conjugates the projector and leaves the trace invariant. The dual-basis sum can be evaluated without knowing whether any natural map exists. The trace is a scalar made entirely from module transports, their composite and evaluation against the dual basis. The individual R_g need not themselves be module 2-cells. The average imposes precisely that constraint.

Closed.averaged proves both group averages equal the same two-generator contraction. In the indicated coordinates

    P = (1 + A(i))/4 · [[1, A(j)], [A(j), 1]].

Closed.linear, image, fixed and idempotent prove that this is a linear projector with exactly the required image. Closed.vacuum_basis describes the untwisted solution space as the span of (1,A(j)). For C76 there is only the zero vector. This proves agreement of three ways to compute the output in this model, namely the closed trace, the dimension of the natural subspace and the coefficient of the identity simple in F². The last identification uses semisimplicity and is cross-checked with the independent orbit-character composition algorithm.

Closed.pull and restrict relate the two-site equations over Q₈ and G. Every Q₈ line extends by pullback, and imposing the extra arrow on the composite changes no naturality conditions. Closed.redressed cancels arbitrary nonzero module-basis ratios. Closed.rebase and invariant cover complex changes of line bases. The separate Probe.lean proof uses the guarded reduction for arbitrary admissible rational decorations. It proves existence of exchange transports and the same vacuum criterion for every one. The rational statement and the complex statement have distinct domains.

### Why scalar rephasing does not contradict the trace

For the sixteen-line example the visible coordinates are rotation parity, exchange and the extra bit. Write X = (x₁,x₂,x₃). The scalar table is (−1) to the exponent

    (x₁ + x₂)y₁ + b x₂y₂.

The cochain r(X) = ι^{x₂} takes the untwisted scalar table to the twisted one. Thus any invariant of that scalar table modulo arbitrary normalized U(1) rephasing gives equal answers. Closed.quarter and nonfactor convert the collision into a failure of recovery on attained fibres. Closed.carries, scalar_from_product, solves_angle, loop_data, loop_unique and site_two link these coordinates to the guarded group law and loop transports. The finite check verifies every product against both saved 16 × 16 tables.

The distinction is between rephasing a chosen comparison of simple labels and changing the bases of a module functor. A comparison scalar can absorb the quarter turn. Multiplying the transports at both sites by a quarter turn at i changes the actual module equation unless the bulk multiplier changes too. It does not give an allowed change of bases of the same line. Rephasing the comparison maps cannot create a nonzero map in a zero-dimensional Hom space.

### Every repetition count

Closed.chain composes the actual transport entries with the intervening site exchanges. Closed.ReturnsAt requires a nonzero vector on the diagonal support satisfying every naturality equation. The allowed continuations here append copies of this same exchange line and close to the identity. This is the complete response for that family of words.

| Passes modulo four | Untwisted return | C76 return | Separates |
|---|---:|---:|---|
| 0 | 1 | 1 | No |
| 1 | 0 | 0 | No |
| 2 | 1 | 0 | Yes |
| 3 | 0 | 0 | No |

Odd powers have disjoint support from the identity. Four powers restore identity transport because A(g)² = 1. Theorems period, profile and first_and_all prove the result for every natural number. The finite script independently composes all exchange lines for lengths zero through twelve. Two is minimal within this word family. We do not assert a lower bound on the number of laboratory gates.

![Full return spectra on the two selected objects](support.png)

## Verification and limits

Run `bash replay.sh` in this directory. It checks frozen hashes, executes Lean 4.36.0 on each file individually with `-j1 -DwarningAsError=true`, checks all new theorem axiom sets, replays the earlier fixtures and reruns the exact calculation. No build or generated library is needed. [Replay log](replay.log), [source hashes](sources.sha256), [manifest](SHA256SUMS).

* [Closed.lean](Closed.lean) contains 47 new theorems. [Probe.lean](Probe.lean) adds six using Obelisk, C76Gauging, CosetTransport and guarded continuation results. The only nonempty axiom sets are subsets of propext, Classical.choice and Quot.sound.
* [verify.py](verify.py) imports the read-only parent verify.py by path. It computes B with Fiber, obtains stabilizer data via arrows and reconstructs entries by transporting along a section. It verifies the full groupoid equations before composing. The trace is computed before looking up any product. Each matrix numerator uses integer residues modulo X²⁰⁴⁸+1 for a 4096th root of unity. Matrix idempotence is checked before division. Parent compose supplies an independent character inner product for comparison. [Exact projectors](projections.json) store numerators with denominator 8 or 16.
* All 4 quaternion graphs × 8 boundary coordinates × 3 cyclic axes × 2 twists passed. All 2 central representatives × 3 axes × 2 stabilizer decorations × 2 twists passed. This is 216 object and twist cases. Matching the two saved 16-line tables uses the zero decoration at t on the i axis. The display uses those representative labels and the corresponding eight-line subset.
* The [eight-line](checked0.json) and [sixteen-line](checked1.json) native finite requests were rerun with their SHA-256 digests supplied as expected. Each checks exchange recovery, a collision for an unrestricted unknown simple, and a one-bit aggregate threshold. [Local recovery](recovery.json) checks 24 exchange inputs together. [Previous fixtures](replay/fixtures.log) include the original scalar collision and both earlier proof controls. The scalar gauge is tested on all 64 ordered visible pairs. The interface logic is checked by test_ui.js against every stored output and each displayed exchange matrix.
* The continuation and numerical checks do not derive a hardware implementation, a preferred vacuum postselection probability or a path-integral normalization. The observable is a closed categorical multiplicity calculated by a finite trace. If operations are restricted to scalar product comparisons and their gauge invariants alone, this contraction is unavailable.

## 1. What the record forced

In this boundary model a closed trace of the module naturality projector detects the square without a supplied kernel sign. Every exchange line gives the same binary result. Success at length two rules out C76. Failure rules out the untwisted case under the exchange condition.

## 2. What it did NOT force

The two scalar records are gauge equivalent. Transport on sites alone is the same swap. A square of an arbitrary unidentified simple also collides. Line 0 returns to the vacuum under either twist, and line 1 fails under either twist. We supply the two-site block, the ability to compose a line with itself, and the finite linear closure. The single-line procedure further needs exchange support. A microscopic realization of these preparations from a specified gate set remains outside this calculation.

## 3. Exact minimum repair

One binary trace outcome is necessary and sufficient for the two twists, given the exchange support. The scalar collision proves the lower bound even with arbitrarily many scalar-invariant readings. The trace attains it. With a complete sweep over simples, the label-independent predicate that more than half of the lines return also works. The counts are 6 versus 2 of 8 and 12 versus 4 of 16. That aggregate costs one reported bit and multiple line preparations.

## 4. Next foundational reduction

Remove the ability to select exchange support and to sweep all simple lines. Determine what a fixed unlabelled preparation and a specified local measurement can recover when the line type is hidden. A single arbitrary line can stay in the identity sector at every length. Any deterministic protocol restricted to repetitions of that input has this exact obstruction.
