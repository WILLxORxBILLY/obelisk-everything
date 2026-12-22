# C76 with a shared coherent reference

**A reference carried by the boundary under one shared closure cannot detect C76, at any finite depth.** Intermediate interactions may change under relabelling. Only the final signed scalar must be invariant. The proof lets a reference retain phase, interact repeatedly, and be entangled with the active wires.

**Two separately closed returns coupled to the same live reference suffice.** Their mean product is 20 for zero twist and 4 for C76. Resetting the reference gives 4 for both. A uniform comparison across all 16 coherent interactions also works, giving 12 and 4. These constructions add a way to close a boundary word while keeping a reference open. The single-closure obstruction proves that the earlier boundary operations cannot realize the resulting measurement.

[Lean proof](SharedReference.lean) · [Guarded input](Probe.lean) · [Main audit](reference.txt) · [Guard audit](probe.txt) · [Exact computations](verify.py) · [Native checks](checked.json) · [Replay](replay.log) · [Manifest](SHA256SUMS)

![What changes when a reference survives independent returns](reference.png)

## Regime and target

The target t is zero or C76 on the guarded two-site quaternion boundary with odd central crossing. Probe uses CosetTransport.end_iff, the actual decoration hypotheses, and the eight-simple product

    (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e ⊕ f).

For the reduction we use the free wire R, free induction and restriction, their unit and counit, matched duality, canonical monoidal maps and projection comparisons, tag-free seed maps preserving offset, tensor, adjoints, cyclic return, and the average of a translation on the **entire current closed word**. Finite continuations and common scalar coefficients are allowed. No independently closed vacuum subword, chosen simple summand, chosen group translation, or orientation readout is available. A separate experiment may be run after a scalar is obtained. All such scalar records are identical in the two worlds.

A boundary-generated reference means any auxiliary wires and coherent memory created, coupled and discharged using those resources. All live boundary wires participate in the same shared translation. The old [invariant-composition study](../invariant-composition/README.md) required each elementary gate to be fixed. Here we grant **all** separately multiplicative coherent signs in arbitrary order, in any context and inside induction. We allow arbitrary intermediate orientation dependence, including sums over correlated choices. No prefix has to be invariant. The global requirement concerns the linear signed return before any processing. A chosen device that emits a non-invariant number and then applies a label-insensitive decision is a stronger resource.

On simple grades (x,e) and (y,f), x and y denote rotation parities, e and f denote offsets. The earlier TC classification included in the main proof gives all signs

    (−1)^(p x y ⊕ q x f ⊕ r e y ⊕ s e f).

The simultaneous shear sends x to x⊕e and y to y⊕f. It comes from changing the exchange generator by a rotation. Probe.exchange_orbit checks both parity values and their return after two steps. This is the only nontrivial action on these grades of the eight simultaneous changes of generators. The action on full labels can have order four.

## How the reference enters the proof

**A concrete boundary control.** Let (a,d) be the central parity and offset of a reference wire. A relative interaction can act by the phase with exponent

    x f d ⊕ a e f d.

For an exchange reference this controls the mixed interaction by its own lift. On a neutral reference the rule is idle. This expression is unchanged when all grades are sheared together. In free tags the detector turns by the central element if fd, and the reference turns if efd. The two contributions to shifted exchange parity cancel. SR.relative_law, relative_control and internal check the two coherence laws in the detector arguments, the actual dependence on a and the paired action. SR.cup_sector checks that adding a matched reference pair adds zero sector. This example is granted for the upper bound on accessible operations. Its physical synthesis is unnecessary for the negative result.

**Memory of arbitrary size.** A Fourier component with shifts i,j transforms under shear by the sign with exponent ie ⊕ jf. SR.shear_weight checks the coefficient identity for all codes, offsets and shifts. Hence opposite parities may appear at different locations in a correlated circuit. In a covariant description a reference has involution S and a component T of parity n satisfies ST = (−1)^n TS. Composition adds the parities. If input and final functional are fixed by S, a component of odd net parity contracts to its own negative, hence zero. SR.Frame, compose, neutral and memory_loop prove the argument with an abstract carrier, negation and integer-valued contraction. The two-component swapFrame is inhabited, and swap_covariant checks its controlled Fourier operators. No step assumes readout of either component or a classical measurement in between.

**Global symmetry alone.** The main proof goes further. It permits cancellation between different paths, requiring no covariant reference factorization. Expand any fixed finite protocol in its central shifts. For each history the simultaneous relabelling contributes the product of the Fourier signs, even when the internal labels are summed coherently. Reference amplitudes common to both worlds are part of the coefficient. For controlled choices one can expand in all control indices before contracting. For intrinsically graded reference wires include them in the same word. This is why arbitrary correlation and coherent addition remain covered. The proof does not assume that the coefficient of each odd history separately vanishes.

## The all-depth identity

A tag a in Q₈ is numbered 0 through 7 in the order 1,i,j,k,−1,−i,−j,−k. Use its three bits X,Y,c from low to high. Multiply the nested tags of each wire in order. Write P(F) for XOR of F on the flattened exchange-wire tags, and set

    A = P(X),  B = P(Y),  C = P(c),  D = P(X Y).
    Φ = A (C ⊕ (1 ⊕ B) D).
    K = cost ⊕ Φ.

The cost is the XOR over exchange wires of d([])=0 and d(g::s)=X(g)X(product s) ⊕ d(s), computed before flattening. This accounts for all nested induction signs. Let N be the XOR of the offsets of every centrally shifted block along a history, counting repetitions.

SR.Op includes arbitrary lists of block shifts, even an odd shift in isolation. For any function with constant difference F(−a)⊕F(a)=d, the change in P(F) is dN on local operations. SR.locality proves this through tensor, composition, adjunction, induction and mates. In particular local operations keep A fixed and change Φ by AN. A common translation on a closed word preserves A because there are evenly many exchange wires. Its extra twist exponent on flat tags is X(g)A, exactly the change in Φ. These facts give SR.identity for arbitrary paths and SR.holonomy for closed returns,

    b(u → v) = K(u) ⊕ K(v) ⊕ A N
    b(u → u) = A N.

Here b is the exponent of the relative twist sign. For one term with common weight w and lift bit l the contribution is w times (−1)^(t b ⊕ l N). If N=0, b=0. If N=1, adding both lifts cancels the contribution for either t. The same argument holds for products of returns with one common A, even if A varies across terms. Consequently

    S(0,0) + S(0,1) = S(1,0) + S(1,1).

The final scalar is invariant under l in each world. Cancelling the factor of two gives S(0)=S(1). SR.all_depth proves function equality on the full Test record. SR.impossible applies Obelisk.recovery_iff_constant_on_fibres. SR.continuation preserves the collision under any common processing, including adaptive choices based on closed scalars. A nonempty example with two odd histories is SR.live.

Lean works with integer coefficients. Common rational denominators may be cleared. The same linear cancellation for arbitrary complex weights follows by the displayed term calculation. The interpretation of the categorical operations as typed paths inside this enlarged grammar and the complex extension are written deductions. No claim is made for extraneous reference operations that inspect t, non-grade-dependent gates beyond the stated menu, or unmodelled measurement hardware.

![Reachability in the single-sector and independent-sector models](sectors.png)

The finite walk enumerates all 128 even masks and reduces them to 16 profiles A+2B+4C+8D. With arbitrary odd shifts there are eight possible starting profiles for an odd negative return. An even negative return never occurs. Pairing independently closed histories permits 64 ordered profile pairs with even total parity and negative product. These are reachability results in a quotient. A signed path is never supplied as a selectable experiment.

## What can cross the obstruction?

SR.necessary proves a constraint at every depth. A term with even total N and negative relative sign must include at least one odd return in sector A=0 and at least one odd return in sector A=1. In particular the second interaction on the same word cannot substitute for the second independent closure. The matched j and k cycles are explicit Lean inhabitants. Their shared translations are j and k, each followed by a central turn on the first exchange wire and a cyclic rotation. Both are odd. Their C76 signs are opposite.

![Exact contribution of each group translation before averaging the two orientations](trace.png)

For an attaining test use the complete cyclic trace on RR with the mixed gate controlled by the lift. The trace sums the neutral contribution 2 and the contributions of the ±j and ±k pairs. The ±i terms vanish. SR.full_trace checks their sum against the previously derived quaternion trace. The two orientations yield amplitudes (6,−2) or (2,2). Prepare the symmetric superposition, apply the diagonal return twice with separate closures, and contract against the same symmetric state. Denote the two diagonal entries by u and v.

| Available contraction | Formula | Zero | C76 |
|---|---|---:|---:|
| One scalar | (u+v)/2 | 2 | 2 |
| Two with reset | ((u+v)/2)² | 4 | 4 |
| Two with the same live reference | (u²+v²)/2 | 20 | 4 |
| Same uniformly averaged code on two returns | mean over k of scalar(k)² | 12 | 4 |

These numbers are signed trace contractions, not probabilities. The diagonal witness also admits a shared classical random-variable description at the level of moments. Its success does not certify uniquely quantum memory. No raw oriented scalar is furnished to the decoder.

SR.Budget counts separately closed factors in one term before the invariant scalar is emitted. SR.lower excludes any budget up to one, with unbounded depth per factor. SR.expansion and SR.attained implement the symmetric two-return test with both orientations summed and all trace contributions kept. SR.minimum proves that a recovering test exists iff the budget is at least two. This counts closure factors, not elementary gates, physical shots, or postprocessing operations. One extra output bit testing equality to 4 suffices.

### Removing the code choice in the enlarged experiment

Average the same code over all 16 choices on both factors. Orthogonality leaves exactly the comparison of the two four-bit signatures (xy,xf,ey,ef). This comparison is unchanged by simultaneous relabelling. SR.comparison, comparison_invariant and no_code verify the identity and 12 versus 4 result. It still needs a correlated operation across the two closures. Choosing the two codes independently destroys the correlation.

There is also an exact result if one fixed non-invariant device is available but the code is unknown. Combine the direct and neutral-helper returns as direct + helper − 2, then take the same symmetric second moment. SR.hidden proves the mean is always 2 and the second moment equals 4 iff the device is invariant or the twist is C76. This test uses a linear combination of settings. The earlier minimum in a menu of separate settings is unaffected.

## Verification and reproducibility

Run `bash replay.sh` here with the existing read-only caches. It checks archived hashes and 43 prior fixtures, invokes Lean 4.36.0 on one file at a time with `-j1 -DwarningAsError=true`, checks the printed axioms, recomputes quaternion phases, repeats both Obelisk engines, checks the interactive data and checks hashes again. No Lake builds. Static figures can be reproduced on macOS with `python3 -B figure.py`.

* [Main kernel log](reference.txt) covers 236 earlier and 41 new theorems. [Probe log](probe.txt) covers 14 theorems. Axiom dependencies are contained in propext, Classical.choice and Quot.sound.
* [Frozen phase solver replay](boundary.txt) recomputes 192 gauged rows and 24 auxiliary rows, with 18,432 equivariance checks and 73,728 return terms. The auxiliary order-16 scale is divided by two per return. [Independent check](verify.txt) enumerates the cyclic trace, profile transitions, Walsh signs, correlated comparisons, and all 216 rows with both lifts.
* [Native request](request.json), [expected digest](expected.json), [checked response](checked.json) and [local collision](blind-result.json) distinguish the finite checks from the kernel proof. The [joint](pair-result.json) and [hidden](hidden-result.json) results count added scalar probes, whereas Lean counts separately closed factors. [Sources](sources.sha256) and [study hashes](SHA256SUMS) preserve provenance.

## 1. What the record forced

Inside the single shared boundary closure, the signed invariant record has one fibre containing both targets. Global lift invariance in both theories suffices. The all-depth result permits transient odd parity and arbitrary coherent correlations between insertions.

## 2. What it did NOT force

Native rows 0 and 24 have the same graph, coordinate and axis and different twists. One symmetric return gives 2 and a reset pair gives 4 for both. The record does not force equivalence of the theories. The odd crossing, boundary preparation, signed linear closure, allowed tensor-coherent interactions and the shared translation are supplied. A protected external reference left open across independent contractions changes the operations.

## 3. Exact minimum repair

No depth on one closure suffices. Allow two separate closures with a common unobserved reference. The single bit “joint result equals 4” then recovers C76. The detector cannot be synthesized by the old closed record or its continuations. A fresh reference for each scalar still collides.

## 4. Next foundational reduction

Determine which boundary measurement instruments, if any, physically implement the two independently averaged factors. In particular, derive the doubled contraction for an invariant effect on a retained reference from a specified preparation and measurement law. A norm or probability may pair an amplitude with its conjugate. The current signed scalar model supplies no such independent second factor. The next question is whether that factor is forced by the measurement law itself.
