# The cost of keeping the next comparison available

Start with the [HC₄ shift experiment](../hc4-obl-compose/README.md). Its input here is the supplied shift. Its common nonlinear reading is Q. The question is how much work a circuit must do before a future comparison is specified if every subsequent turn and reading must be affine.

## Reduction for any finite deterministic system

Fix a state set S, total turns T and one bit q. A word acts in execution order, including the empty word. Form V by starting at span{1,q} over F₂ and repeatedly adjoining f ∘ T for every current basis element and generator. Stop when the span stops growing. Pullback is linear, so at that point induction on word length gives exactly the span of all future readings and 1. This uses one common closure under all generators. A plateau under one generator alone would be insufficient.

1. Equal rows of the resulting table are precisely states that agree under every continuation. A single differing column supplies a separating word.
2. The minimum number of stored bits for affine updates and affine readout is dim V − 1. Every future reading must be affine in any implementing bank, even if the initial encoding is nonlinear. Conversely store a basis modulo constants. Pullback of each basis element gives its next value by an affine rule. This argument permits any valid encoding and arbitrary behavior away from reachable records.
3. Given raw input bits on S, let A be their affine span including 1. The minimum AND count of initialization, allowing XOR, constants and reuse, equals the simultaneous AND complexity of a basis of (V+A)/A, using representatives in V. Any bank yields all columns by free postprocessing. Conversely the basis outputs and raw bits give every bank coordinate from step 2. This also attains minimum affine width. The dimension of this quotient is a lower bound, sometimes strict.

The command is externally fixed at each step. A multiplexer controlled by input bits would have its own cost. These statements concern all initial states and all words. They do not charge each occurrence of a reused gate.

## Exact theorem for matched comparisons

Take n = 2m positive, raw x in F₂ⁿ, and Q = Σ x₂ᵢ x₂ᵢ₊₁. Allow the original turns xᵢ ← xᵢ + x_partner(i) for every i. Add any collection of coordinate permutations. Let P be the group they generate. Draw the original matching and all its images under P. Let k be the number of two-vertex components. Set

    D = sum of |C|(|C|−1)/2 over components C of size at least four.

Then the following minima hold.

| Resource | Exact value |
|---|---:|
| Bits distinguishing future behavior | n |
| ANDs for any one fixed word from raw bits | m |
| Stored bits for affine turns and readout | n + D + [k > 0] |
| ANDs for initialization of that bank | D + k |

### Proof

**Separate.** XOR Q before and after turn i. Only its matched term changes, by x_partner(i)² = x_partner(i). Every coordinate is recovered. There are 2ⁿ distinct rows.

**Transport.** Inverse permutations are positive powers in a finite group. Conjugating the original turns supplies both directed shears along every drawn edge. Three such shears swap endpoints. Edge swaps along paths generate every permutation within a component, hence every internal shear by conjugation. Each component is a union of original pairs. P permutes whole components.

**Isolate.** In a large component choose i and j from different original pairs. The shear i ← i + j changes Q by exactly x_partner(i) xⱼ. Internal permutations therefore give every pair product there as an XOR of future readings. Subtracting the large components from Q leaves the sum R over the k isolated pairs. Conversely, internal linear substitution never introduces a cross-component product. On an isolated pair, each shear preserves its product modulo linear terms, and P only permutes the isolated pairs among themselves. Thus the constant, n coordinates, D individual products and R when present span V. Independence follows by evaluating at zero, singletons and two-coordinate inputs. This proves the affine width.

**Price one.** Write W(f) = Σₓ (−1)^f(x). For a circuit on n bits with s ANDs, 2^(n−s) divides W when s ≤ n. Eliminate the last product ab in the output using

    (−1)^(ab) = (1 + (−1)^a + (−1)^b − (−1)^(a+b))/2.

Each resulting sign sum uses one fewer product. Affine sums are 0 or ±2ⁿ. Induction proves divisibility. Q has sign sum 2ᵐ by factoring into pairs. All turns are bijections, so every fixed word retains this sum. Thus s ≥ m, attained by applying the linear word first and multiplying m pairs. Even an arbitrary bijective n-bit state encoding retains the lower bound by preserving the sign sum.

**Price all, allowing arbitrary intermediate mixing.** Let H be the span of all product wires modulo raw affine functions. Its dimension is at most the number of paid gates. Restrict to the subcube where every large component is zero. The kernel on H contains the D independent large-component monomials. The image has dimension at least k. Indeed one can retain only the earliest independent restricted product wires in circuit order, substituting affine combinations of inputs and earlier retained wires for every dependent one. This gives a circuit for R using at most the image dimension in products. The sign-sum argument on 2k bits forces k products. Rank-nullity gives D+k even with unrestricted mixing, cancellation and fan-out. Computing the D products and k isolated products once attains it. The stored bank needs only their isolated sum.

## The one-output boundary

For any invertible linear turn T, write B(x,y) = Q(x+y)+Q(x)+Q(y). The future Q ∘ T is affine in (x,Q(x)) exactly when T preserves B. The coefficient of Q must be one since the future is nonlinear. The difference has zero polarization exactly when it is additive, hence linear over F₂. This criterion concerns access to the single completed output plus raw bits. Access to internal wires is a different resource.

For the matching theorem, a single extra permutation breaking the original matching forces a large component. Every such component of size c contributes c(c−2)/2 extra products above the fixed-word price. A one-position rotation gives a connected graph for n ≥ 4. The ratio of joint to scalar cost is then n−1. Consequently there is no constant-factor transfer from this bank lower bound to a fixed decision across this family. The same scalar and state count coexist with both extremes. The example leaves open lower bounds for circuits with a variable command input.

## Evidence and scope

* ArkenOS .obl, pp. 40–41 and 51, gives continuation equivalence and the F22 stopping point. Affine implementation is an explicit additional constraint here. Volume VIII, p. 9, lists Comp15's HC₄ construction and Comp16's Krylov stabilization separately. The closure argument above proves the multi-turn version directly.
* [Local dual-polar Probe.lean](../../../open-probs/conceptual-proof-dual-polar-space-structure/Probe.lean#L51) defines Q₀ = ab + u·v. Interleave the paired coordinates. Setting a=b=0 gives the six-bit Q exactly. The eight-bit tests use the whole form. No octonion multiplication or incidence theorem is assumed. Added permutations are test permissions, with no assertion of physical admissibility.
* The [prior 18-slot result](../hc4-obl-compose/closed.py) requires permutation updates on designated readings and pair-XOR decoding. Here arbitrary affine updates and readout are allowed. The current theorem prices the shift model, with reference function supplied. It does not establish an HC₄ gate minimum or an asymptotic separation.
* Run `python3 -B verify.py` here. [Results](results.json) record basis words in execution order, zero-based turns, extra permutation last, and replay hashes. Each .obl file constructs a basis of actual future readings from the product bank. Python closes the span and checks each table entry, including zero. The pinned Core runs the Boolean DAG twice with receipt checking. [Pair6 certificate](Pair6.cert.json) checks seven finite covers judgments in Lean. The general proof above is on paper.

[Diagram](comparison.svg) · [Permutation sweep](sweep.py) · [Counts](sweep.json) · [Lean certificate source](Pair6.cert.lean)

Run `python3 -B sweep.py` after the main check. For each single added permutation on six coordinates it compares the graph prediction to independent elimination on the induced degree-two maps modulo affine functions. The sweep verifies dimension. The proof supplies the AND minimum. The first panel represents the identity addition.
