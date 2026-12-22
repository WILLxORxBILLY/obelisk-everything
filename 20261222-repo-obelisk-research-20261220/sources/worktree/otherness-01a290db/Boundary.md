# From finite boundary multiplicities to the square

[Main theorem](Report.md) · [Figure](Study.html) · [Direct enumeration](native/kw.py) · [Lean on flags and the reference](proof/Probe.lean#L194)

## 1. Use the exact inputs of the Kramers–Wannier study

The [source proposition](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/BoundaryMultiplicity.lean) excludes a simple loop. Its [interpretation, section 3](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/POST.md) concerns a finite nonnegative integer multiplicity matrix X on simple labels, an involution P and the two orientations of a defect. Take

    X Xᵀ = I + P,      diag(Xᵀ X) = diag(I + P),      X P = X.

These are the weaker row and column hypotheses used in the source proof, with P involutive as in the proposed application. Keep row and column vertices separate, even if the same names index both. A positive entry joins one row to one column. This construction concerns label incidence. No identity about spin-basis matrix entries or existence of a physical gauging is presumed.

**Classification.** Every component is a path of length two. Its center has a fixed label and its leaves are a P-pair. If there are k exchanged pairs there are exactly k fixed labels, 3k labels in total and 2k components in the bipartite incidence graph. At a fixed P the number of such matrices is (k!)².

**Proof.** The norm squares force binary entries, with degree one for exchanged labels and two for fixed ones. A moved row shares its unique column with its mate by the row Gram equation. This saturates a fixed column. Conversely a fixed column has two incident rows, whose overlap forces them to be mates. Thus fixed columns and exchanged row pairs correspond bijectively. An exchanged column is identical to its mate by absorption. Their common incident row must be fixed and both its edges are now taken. This gives the second bijection. Both bijections are arbitrary and suffice. For symmetric X the two agree after reversing direction, giving k! choices and k undirected three-label components when the two copies are identified.

The enumeration uses only the stated equations, modulo simultaneous renaming of P. For sizes 1 through 9 only 3,6,9 pass, with 1,4,36 matrices respectively. This deduction goes beyond the zero-diagonal test, but the count is specific to these hypotheses.

## 2. What reversible realization forces

On one component name the center C and the two leaves L and R. Require a current state to determine its source and the destination of a reversible crossing, with every directed edge represented. Then the four distinct ordered pairs L→C, R→C, C→L, C→R require at least four states. Taking the pairs themselves attains this minimum. The center alone gives a collision, with two next exits, repaired by exactly one bit. [Native minimum](native/next.receipt.json)

At this minimum, if the crossing is its own inverse, its only possible implementation is reversal M. The only nonidentity permutation preserving the source on this component is S, which exchanges the two center exits. Its execution requires allowing a local change of exit. Write p=1 for source C and s for the leaf of the incidence, on either end. Then

    M(p,s) = (p+1,s),       S(p,s) = (p,s+p).

This derives the earlier balanced four-state action without providing a four-state register. In particular M S M S flips the leaf on every directed incidence and preserves its source type. It is precisely the action of P on both endpoints. The entire statement is invariant under exchanging the leaf names. A choice of first leaf is needed only for printing bits.

The raw undirected adjacency also defines a symmetric silent-diagonal F2 table on these three vertices. It has two equal leaf rows and rank two. Its four generated profiles are a different realization of the same size. Exchanging the two leaves acts trivially there and freely on directed incidences. Mere equality of cardinalities cannot identify the two realizations equivariantly.

## 3. Why an anonymous crossing needs a relative reference

On the directed incidences leaf relabeling is Z(p,s)=(p,s+1). A deterministic single-record bridge respecting relabeling commutes with Z. Such a bridge cannot send opposite signs to opposite marks, since Z leaves the mark fixed. This obstruction holds for arbitrary functions. It survives any amount of extra memory on which the leaf exchange acts trivially.

More precisely let h be the relabeling on the auxiliary space H. Suppose the bridge respects simultaneous relabeling (Z,h). At any fixed point t of h the inputs (p,s,t) and (p,s+1,t) are related by that relabeling. Their outputs must have identical marks. This rules out universal switching even if the bridge can overwrite the auxiliary state. [Lean obstruction](proof/Probe.lean#L253)

A second current incidence on the same component supplies a leaf t which changes under the same relabeling. Only this leaf is used. With XOR written +, set

    relative(p,s,t) = (p,s+t)
    G(p,s,t) = (s+t,p+t,t).

The two expressions p and s+t determine the entire orbit under simultaneous relabeling. G exchanges them, is its own inverse, returns t unchanged and commutes with simultaneously flipping s,t. Let Z act only on the first incidence. Then G Z G = M on the first incidence, with the second untouched. Both values of t work, with no preparation in a preferred state. No auxiliary set with one state can do this, so two auxiliary values are minimal for this equivariance problem. [Lean reference identities](proof/Probe.lean#L265)

For a finite nonempty auxiliary set and an involution h, absence of fixed points is also sufficient. Decompose into pairs, use the two-value construction on each pair, and retain the pair index. This existence argument chooses coordinates in the auxiliary pairs. A second incident leaf shares the original pair and needs no additional identification.

Changing the choice between crossings has an exact price. For G_t(p,s)=(s+t,p+t),

    G_i Z G_j = M when i=j, and Z when i≠j.

A fresh independent reference can therefore return the original powerless sign. If only the endpoint survives, the bit i+j is necessary and sufficient to recover the intended M endpoint across all inputs. The mismatched case is corrected by toggling both coordinates. [Matched control](native/linked.receipt.json) · [Independent control](native/frame.receipt.json)

A reversible model with all eight joint inputs has 76 involutions equivariant under simultaneous relabeling. Exactly 32 switch the mark for a change of the first sign, four implement the full conjugation and two additionally leave the auxiliary leaf unchanged. The relative exchange above is one of those two. It fixes the relative blank. This resolves an apparent conflict between naturality in the profile proof and the failure on one flag. The relabeling acts differently on the two carriers. The relative pair restores the four-state exchange on invariant answers.

The second incidence must be available jointly, with its relabeling tied to the first. The label fusion rules alone supply no second occurrence. This is the precise added resource in this application.
