# A canonical abelian-blind quaternionic anomaly on the entire native signed bank

2027-01-02. New written cohomological construction and exact finite classification in the original rank-eight bank. This is a substantive answer to the open extension problem in [Quaternionic Foundations](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8617441ddff49afae8bb94cacc7b855b59668194/new/joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md), extending the earlier [v6 QuaternionClass Q8 anomaly](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/core/ObeliskV6/Bridges/QuaternionClass.lean) from each local quaternion plane to the entire signed grade group. Not formal Lean, physical anomaly, antiunitary coefficient result or verified worldwide priority.

## 1. Canonical extension on every charged grade

Let V be an F2 vector space with quadratic q and polar B, and let G_q be the signed central extension with elements (v,s) and multiplication (v,s)(w,t)=(v+w,s+t+η(v,w)), where η bilinear, η(v,v)=q(v), η(v,w)+η(w,v)=B(v,w). Let z=(0,1); it is an abstract central sign. Let π:G_q→V. In any ordered coordinates X_i∈H¹(V;F2), write the homogeneous quadratic Q=Σ q(e_i)X_i²+Σ_{i<j} B_ij X_i X_j. The extension is classified by Q (reverse mixed order differs by a coboundary). Explicitly the central-coordinate cochain on G_q has coboundary π*η, so π*Q=0 in H²(G_q;F2).

Define the homogeneous cubic
```
F_q = Σ_i q(e_i) X_i³ + Σ_{i<j} B_ij X_i² X_j.
```
Its value as a Boolean polynomial on a binary vector is exactly q(v). Use coefficient map F2→Q/Z, 1↦1/2, and define
```
β_q = π* [F_q/2] ∈ H³(G_q; Q/Z).
```
This gives an explicit sign cocycle on the entire group, using only current comparison form, q and original basis. Formula at cochain level: sum q(e_i) X_i(g) X_i(h) X_i(k) and B_ij X_i(g) X_i(h) X_j(k), modulo2 then divide by2. Each term is a cup of characters; hence it is closed.

### Basis independence and naturality

For two homogeneous binary cubics with identical Boolean evaluations, their difference has no X_i³ or distinct-index triple coefficients, and the coefficients of X_i²X_j and X_iX_j² occur in equal pairs. This follows by independence of squarefree Boolean monomials of degree≤3 (evaluate on coordinate subsets by Möbius inversion). Each such pair half is a coboundary over Q/Z: for characters x,y, take the quarter cochain η(g,h)=x(g)y(h)/4 where x,y in {0,1}. Its coboundary is (x(g)x(h)y(k)−x(g)y(h)y(k))/2, identical mod1 to the desired sum. Thus two cubics with identical Boolean function induce exactly the same class. Cup graded commutativity in characteristic two permits commutative polynomial substitution in cohomology; no cochain-level equality of differently ordered factors is assumed.

A q-isometry changes F_q to a cubic of the same Boolean evaluation. More generally for any quadratic isometric subspace the restriction is its own construction; this proves naturality and removes basis-choice ambiguity. The class is invariant under the induced isometries of G_q, whenever they lift (all isometries of the stated signed extension lift up to central cochain, and only π is used in formula). No physical isometry is assumed.

## 2. Restrictions distinguish quaternionic and dihedral planes

On an anisotropic 2-plane (q(a)=q(b)=q(a+b)=1), the group is Q8. In coordinates x,y the restriction of F has coefficients of x³,y³ equal one, and sum of mixed coefficients equal one. On Q8 the extension relation x²+xy+y²=0 in H²(Q8;F2) implies, after multiplying by x and then coefficient mapping, x³/2 is zero because the two mixed terms cancel using the quarter-cochain identity. Similarly y³/2=0. Thus the restricted half cubic equals x²y/2, exactly the nontrivial v6 class β. Its nonzero pairing is certified in v6 on an eleven-term 3-cycle. Independent replay below checks the actual global cubic on all 6,720 oriented Q8 generator pairs: pairing numerator always odd (2056 have +1, 2608 −1, 2056 −3, over denominator2). Hence β_q is nonzero whenever an anisotropic 2-plane exists, of order exactly two.

On a hyperbolic plane choose two singular generators with B(a,b)=1. The group is D8; its extension relation xy=0 after inflation. The restriction has pure cubic coefficients zero and mixed sum one, and both mixed terms inflate to zero. Hence β_q vanishes on every hyperbolic 2-plane lift. This is an exact cohomological distinction, not merely different generator orders.

## 3. All abelian subgroups fail to observe the global class

Let H≤G_q be abelian. Its projected space W=πH is isotropic for B since commutator=z^B. The restriction q|W is linear, call it λ. F_q|W and λ³ have the same Boolean evaluation, so the quarter-cochain argument identifies their U(1)/Q/Z classes. If λ=0 we are done. Otherwise H contains an order4 element h with h²=z, and every element in H has square either 1 or z. Since H is abelian, H=⟨h⟩×C2^d for some d: multiply every element of order4 by h to make it order2, choose a complement to ⟨z⟩ in the order2 subgroup. The character λ∘π lifts to a homomorphism H→Z4 (h↦1, other generators↦0). Its mod2 Bockstein is therefore zero: explicitly the high bit of that lifted character has coboundary (λπ)(g)(λπ)(h). Hence (λπ)²=0, and its cube half vanishes. Thus
```
β_q ≠0,    β_q|_H=0 for EVERY abelian H≤G_q,
β_q|_{each Q8 plane}=β,   β_q|_{each D8 plane}=0.
```
This is a simultaneous global hidden noncommutative distinction over an entire charged bank, not a collection of unrelated local Q8 anomalies.

## 4. Original-eight uniqueness in the inflated cubic class

Using actual original row masks (22,41,73,134,97,146,148,104), q(e_i)=1, there are 135 nonzero singular grades and 1120 anisotropic planes. A degree≤3 Boolean function f with f(0)=0 has 8+28+56=92 coefficients. The requirements for the half cubic to restrict trivially on each singular cyclic subgroup C2 and restrict to β on every Q8 plane imply
```
f(v)=0 on all 135 singular grades;
f(a)+f(b)+f(a+b)=1 on all 1120 quaternionic triples.
```
Justification: the cubic on a singular lift C2 is f(v) times its nontrivial half-cubic (the elementary cycle [g|g|g] detects it), and the Q8 restriction depends only on sum of the three nonzero evaluations by the mixed-term relation above. These are necessary conditions for any inflated cubic candidate that is abelian blind with the desired Q8 restrictions.

Exact GF2 elimination using bitset rows gives rank84, nullity8. All eight functions q(v)·X_i(v) solve the homogeneous system, since q1 on every positive triple and characters add to zero there. They are independent because evaluation on the original odd basis recovers each coefficient. They span the kernel. Thus every such candidate has f=q+qℓ for a linear ℓ. The difference has homogeneous cubic lift Qℓ (same Boolean evaluation); it inflates to zero already in H³(G_q;F2) as π*Q=0. Therefore **β_q is the unique inflated binary cubic class with these prescribed restrictions on the actual original eight.** This is not uniqueness among all H³(G_q;Q/Z) classes and does not claim no other cohomology sectors.

`quaternionic-global-anomaly-check.js` is exact bitwise provenance for rank84, kernel8, all 6720 oriented cycle pairings, and the following independent nappe count. No fresh Lean compilation.

## 5. Why the original nappe cannot collapse to one common grade character

The local Q8×C2 subspaces constructed in Quaternionic Foundations have singular radical axis r. Every nonzero singular axis r occurs in exactly 56 of the 7560 such sectors, replay confirms (224 choices of quaternion plane divided by 4 sections). A group homomorphism χ:G_q→C2 factors through V in the nondegenerate rank8 case because the central sign is the commutator. Every nonzero linear character is B(t,·). Of the 135 nonzero singular grades, exactly 64 are marked by a singular t and 72 by a charged t. This follows by the finite Walsh sum of q or direct exact census; zero χ marks none. Therefore any single common internal character marks at most 72·56=4032 of 7560 sectors, and can never mark every independent nappe axis. Indeed even a character required to vanish on all Q8 planes would vanish on all original basis grades. An externally supplied independent central/nappe direction remains a different extension. This is an exact obstruction to globalizing the older nappe graph-marking by one grade-character shortcut, not an impossibility of more general relative-category marking.

## 6. Significance and next proof

A single canonical cubic sign coherence law, derived from the declared native quadratic refinement, now consistently restricts to every one of the 1120 quaternion planes and is invisible on all commuting subgroups of the whole 512-element group. The old v6 local anomaly and the new original-eight native algebra can no longer be treated as separate research curiosities. Under current real signed extension the anomaly is fixed by q up to the specified inflated-cubic equivalence; bare otherness does not select q or enforce a physical coherence coupling.

Next: determine whether its higher relative/spin transgression and independent nappe factor can be transported to Master III/IV's moving protected reference and marked noninvertible seam with actual native operations. For the antiunitary case compute with the orientation-twisted coefficient action separately (not the same untwisted class by assumption); classify restrictions and explicit witness cycles. Determine whether a source-bound native measurement protocol can detect the noncommutative cycle, not just its individual turns. Extend the exact finite classification beyond inflated cubics and distinguish the independent geometric class. Provide Lean using v6's existing bar-chain machinery as proof precursor, robust visualization/replay and original interpreter. No proof of physical occurrence, no claim of a new universal anomaly theorem in external literature without review.
