# When can a bracket act by composing its parents?

[Study](README.md) · [Obelisk run](Run.md) · [Interactive example](index.html)

## 1. What formation supplies

Use [F3](../witness/sources/F3.md), [F4](../witness/sources/F4.md), [F7](../witness/sources/F7.md) and [F8](../witness/sources/F8.md). Work on the binary space V of comparison profiles after identifying equal rows. The comparison B is alternating, bilinear and nondegenerate there. Use + for XOR. All dimension and counting claims assume finite rank. The Lean statements use the finite dictionary and, where needed, equality of comparison rows even in redundant coordinates.

The result of forming [x,q] is z=x+q, with B(z,w)=B(x,w)+B(q,w). The derivation can retain both original roles. Neither this equation nor the expression requires a target w to be updated. A turn by u on w, when called, returns Tᵤ(w)=w+B(u,w)u.

To give the operational reading the strongest test, consider an update U on every w, and ask that it satisfy

    B(Uv,Uw) = B(v,w)       for all v,w
    Q_U(w) = B(w,Uw) = B(z,w)     for all w.

The first test preserves the full table. The second uses the before-and-after observation of [TraceReading](sources/TraceReading.lean#L118). Both are conditions on possible representations. The register does not require a bracket to call such a map. [F21](../witness/sources/F21.md) by itself allows a specified view. In particular Q_U here is one complete table indexed by input, not an assertion that all future continuations are equivalent.

## 2. The exact error in replacing XOR by two turns

Let l=B(x,w), h=B(q,w), g=l+h and e=B(x,q). Write A=T_z, C=T_q T_x with x first. Then

    A(w) = w + g(x+q)
    C(w) = w + l x + (h+el) q
    Q_A(w) = g
    Q_C(w) = g + e l h.

The second actor sees the first actor's change. On a positive pair e=1, the target w=z has l=h=1. The bracket is silent on itself and the composite reads one. This is an obstruction even to equality of the specified observation. For this positive pair the conjugate word T_x T_q T_x does equal T_z by [F19](../witness/sources/F19.md). It remains a distinct trace.

Therefore C gives the right readout for every target **if and only if** x and q are mutually silent. [SumAction.lean](SumAction.lean) proves this for the actual dictionary. [Crossing.obl](Crossing.obl) tests the smallest positive plane.

For the hidden difference of the [witness study](../witness/README.md), x and q are distinct, locally active and mutually silent. Assume these hypotheses through Section 4. Over the binary field distinct nonzero profiles are independent. In particular there exists an input a hitting both, and an input b hitting the sum. The first exists by adding separate witnesses if neither already hits both. The second exists by nondegeneracy.

| l | h | A(w) | C(w) | Common self-read |
|---:|---:|---|---|---:|
| 0 | 0 | w | w | 0 |
| 1 | 0 | w+x+q | w+x | 1 |
| 0 | 1 | w+x+q | w+q | 1 |
| 1 | 1 | w | w+x+q | 0 |

In this case the difference of the maps is

    A(w)+C(w) = h x + l q.

It has image L=span{x,q} and kernel L⊥. Exactly one quarter of inputs have the same output. When the sum hits, C yields the unique hitting parent's product. A always adds the whole sum in that case. Both preserve comparisons, commute with exchanging the two roles and fix both parents. Neither the readout nor either of those symmetry checks selects C.

## 3. Exactly two maps in the profile language

Give an update only the three profile values x,q,w. Allow any expressions made from other, turn and produce, with any choices among their results. This is a bound on available profile values. Additional ambient profile constants, a capability creating fresh profiles, or additional actors change the problem. Boolean postprocessing alone supplies no new direction.

Every possible output lies in span{x,q,w}, by induction. If U preserves the full table it is injective, maps L to L and maps L onto L. An input outside L therefore goes to w+L. Inside L its displacement is also in L. Let N(w)=U(w)+w.

An isometry in this finite space is onto. Comparing sums against its images proves additivity. Polarizing the equality Q_U(w)=B(z,w) gives B(Uv,w)=B(v,Uw). Consequently U²=I, N²=0 and

    B(a,Nw) = B(Na,w).

For the common positive probe a above, B(a,Na)=B(z,a)=0, hence Na is zero or z. For any b hitting z, B(b,Nb)=1. Thus Nb is either z or the one parent that hits b. The comparison B(a,Nb) is zero for z and one for that parent. Reciprocity gives a global answer to all these choices.

* If Na=0, every witness b receives displacement z.
* If Na=z, every witness b receives the matching parent.

The witnesses of z span V. In fact for any silent t and one witness b, both b and b+t are witnesses. Additivity therefore determines U on every input. The two cases yield precisely A and C. Both are existing terms, so the bound is attained. [TwoChoices.lean](TwoChoices.lean) proves this even when raw masks have redundant coordinates. It derives the relevant support restriction from expression closure. It needs no two-output menu hypothesis of the kind used in [the preceding completion theorem](../witness/Completion.lean).

**One additional bit is necessary and sufficient.** For a fixed witness b of z and a common positive probe a, compare B(a,Ub) to B(a,b). A leaves this reading unchanged and C flips it. The lower bound is the identical self-read of both maps. In the earlier example a retained common parent can provide this probe. Availability of the witness b is a separate condition. The test distinguishes implementations that already act. It never commands one to act.

**Retaining only the sum.** With just z,w as profile values the same support argument confines displacements to span{z}. Every witness must move by z. Additivity then forces T_z everywhere. A demand that the action depend on the bracket's meaning alone, using only that binary profile grammar, excludes C for independent silent parents.

**Degeneracies.** If x or q is zero, C=A. If x=q, both equal identity. A one-dimensional permitted displacement cannot yield any further readout-preserving isometry here. If B(x,q)=1, L is a nondegenerate plane. Locality implies U fixes L⊥ pointwise and acts within L. On L the silent input z must be fixed because its only orthogonal vectors there are 0,z, and the update is injective. The other two nonzero inputs must change, hence are exchanged. This is precisely T_z.

## 4. What survives future tests

For a fixed list of offered turn labels P, retain the original input w. Read a continuation H after U by the bit B(w,H(Uw)) for every w. This specifies the observation used for this F22 test. It differs from observing only a single fixed target.

Let U,V preserve the table and give the same linear readout B(z,w). For any label p,

    B(w,T_p Uw) = Q_U(w) + B(p,w) B(p,Uw).

The two post-turn answers agree everywhere iff B(p,Uw)=B(p,Vw) for every w hitting p. Since those inputs span V when p is active and both sides are linear, this is agreement for all w. The zero label is automatic. Self-adjointness gives the equivalent condition U(p)=V(p).

Agreement on all single-letter suffixes is already sufficient for every finite word of offered turns. At each step the two current images have equal readings on every offered actor and on the original w. A common next turn adds the same actor to both or neither. These equalities persist by induction. Thus

    all such futures agree  ⇔  U(p)=V(p) for every offered label p.

For A,C this means exactly P ⊆ L⊥. A single offered turn that hits either parent separates their full input tables on some input. If P is confined to L⊥ no longer turn sequence can help. [Continuation.lean](Continuation.lean) proves the general criterion and [Futures.obl](Futures.obl) also gives a fixed-input example. With only internal inputs, internal probes and an internal gap in the radical, a shift by that gap remains invisible. The separating claim used the full input domain.

## 5. Can formation consistently mean composition?

Suppose each profile u in a subspace W has some comparison-preserving representative Aᵤ with Q_{Aᵤ}(w)=B(u,w). No restriction to the three-value grammar is needed here. Ask whether

    A_{u+v} = A_v A_u        for all u,v in W

is possible. Equality is of full maps on the ambient profiles.

**Necessity.** A linear self-read forces a self-adjoint isometry by polarization. If the composite A_v A_u has any linear self-read, it too is self-adjoint. Its adjoint is A_u A_v, so the two maps commute. Since A_u preserves B, evaluating v's readout at A_u w yields

    B(v,A_u w) = B(A_u w,A_v A_u w) = B(w,A_v w) = B(v,w).

Consequently A_u fixes v. It follows that B(u,v)=B(v,A_u v)=0. For a positive pair, even composing arbitrary isometric representatives in one order cannot give any linear profile as its self-read. In particular the adopted F2 witness rules out the proposed global identity.

**Sufficiency.** If W is totally silent, choose a basis and represent each basis vector by its turn. For any sum use the product of the corresponding turns. They commute, square to identity and do not change each other's readings, so the readout is the desired sum and composition respects addition. The choice of basis is supplied. On the silent plane, using x,q as basis gives C for z. Using z,x gives A. Existence of a representation therefore does not force a canonical choice on this plane.

**Even a global law for silent pairs alone fails** when the ambient space contains two independent mutually silent profiles. Such a law would make A_u commute with every A_v for v silent to u. The argument above forces A_u to fix u⊥ pointwise. An isometry with that property and the required readout must be T_u. Compare the image of any hitting target w against all silent profiles, then against w itself. These probes span V and give precisely the readings of w+u. Applying the law to x,q now contradicts A≠C. [Composition.lean](Composition.lean) proves the obstructions. The basis construction is a written proof using the route identity of [RouteByTwos](sources/RouteByTwos.lean).

This conclusion respects [TraceReading.every_query_is_a_trace](sources/TraceReading.lean#L118). A suitable word can exist for each query even when concatenation does not implement XOR and no word is automatically performed.

## 6. How much information is lost by keeping only the sum?

Fix a finite menu P of distinct nonzero, pairwise silent profiles. Count words made of the original turns, with repetition and any order. Set d=dim span P. Write p in coordinates on this d-dimensional space, and let t be the dimension of the span of the symmetric matrices ppᵀ. For a word with parity coefficients cₚ, the summary and action are

    z = Σ cₚ p,       M = Σ cₚ ppᵀ,       U(w) = w + M λ(w),

where λ(w) lists the comparisons of w with the chosen basis, and Mλ is interpreted as a displacement in that basis. All basis readings are attainable because the ambient form is nondegenerate. Thus different matrices give different maps. Each p has binary coordinates, so diag M=z. Diagonal extraction is a linear surjection from a t-dimensional space onto a d-dimensional one.

**Exactly 2^(t−d) different actions have each attainable sum.** A supplemental label distinguishing those actions requires t−d bits and a choice of coordinates on the kernel attains this minimum. This counts full maps, without observing the trace order.

The sum determines the turn product precisely for an independent menu after removing duplicates and zero. Independence gives unique parity. Conversely a minimal dependency p₁+⋯+pₖ=0 among distinct nonzero actors has k≥3. Choose w hitting p₁ and silent against p₂,…,pₖ₋₁. Those k−1 readings can be assigned independently. Then w also hits pₖ. The word has zero sum but moves w by p₁+pₖ≠0.

For the entire silent space t=d(d+1)/2. The basis outer products span the diagonal and adding those of pairwise sums gives every symmetric off-diagonal pair. The extra information is exactly d(d−1)/2 bits. A plane already loses one bit, illustrated by [Factors.obl](Factors.obl). [menus.py](menus.py) compares the formula to enumeration of actual turn words, reducing repetitions by parity.

## 7. What if other profile values are allowed?

For any isometry U with a linear readout, let N=U+I and M=image N. The polar identity from [the geometry study](../turn/Geometry.lean#L94) gives B(Nu,Nv)=0 for all u,v. Equivalently N is self-adjoint with N²=0. Its kernel is M⊥. Thus it factors as

    N(w) = E H λ(w),

where E is a basis matrix of the totally silent subspace M, λ(w) lists B(eᵢ,w), and H is an invertible symmetric matrix. Indeed λ is onto with kernel M⊥, so the induced map into M is invertible. The symmetry of H follows by comparing B(Nu,v) and B(u,Nv) on arbitrary basis readings. The self-read is λ(w)ᵀ H λ(w), which equals B(E diag H,w) in characteristic two.

Conversely these data define an isometry I+N with exactly that readout. The two cross terms in its pairing cancel and B(Nu,Nv)=0. This classifies all isometric representations of z by requiring E diag H=z. For z=0 include the identity with M=0. This is a written classification using the Lean-checked [polar and adjoint steps](SumAction.lean).

For nonzero z in four dimensions, displacement rank one gives T_z. Rank two gives one map per totally silent plane through z. There are three such planes, indexed by the three nonzero classes of z⊥/span{z}. In a basis beginning with z the required invertible symmetric two-by-two matrix has diagonal (1,0) and its off-diagonal must be one. These are the four outputs of [Factors.obl](Factors.obl) at input d.

In dimension six the rank-one count is again one. There are 15 possible planes. For rank three choose a totally silent plane in the four-dimensional quotient z⊥/span{z}. There are 15, since each ordered basis can be chosen in 15×6 ways and each plane has six ordered bases. The three-by-three symmetric matrix with diagonal (1,0,0) is invertible exactly when its (2,3) entry is one. This leaves four choices. The total for a given nonzero z is 1+15+60=76.

The [independent enumeration](evidence/audit.json) generates symplectic basis images and uses comparisons to recover every other image. It checks all 720 maps in dimension four. In dimension six it enumerates all 1,451,520 basis assignments preserving B and rejects candidates with a nonlinear reading on any basis pair before evaluating the remainder. The extra profiles available in these larger classes are exactly why the restriction to x,q,w matters in the two-map theorem.

## 8. What can actually be inferred about performance?

Forming the bracket is itself a derivation step. The [isolated prefix](evidence/dispatch/Prefix.obl.txt) contains four positive productions and the bracket construction. Both interpreter passes end after computing z without dispatching any turn. The [controlled program](SameBit.obl) explicitly invokes the rival transformations. The evaluator also computes the same action as C through two nested production formulas without dispatching a named turn there, following [Grammar.synthesized](../turn/Grammar.lean#L102).

If the only permitted actions were the two parent turns and the requested outcome were C, both parities would have to be odd, since one can hit either parent alone. Even this fixes neither execution order nor an occurrence. [F13](../witness/sources/F13.md) and [F14](sources/F14.md) separate agreement on outputs from trace equality. [F20](../witness/sources/F20.md) allows an empty suffix after a performed prefix. Nothing in this argument denies the adopted earlier witness or imposes a new scheduling rule.
