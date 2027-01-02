# A moving reference for the cubic

A signed grade action and its associator require different tests. Here is an exact comparison using the **same** chart and the [published ordered cubic](../joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md). See [the signed-lift obstruction](SIGNED-DESCENT.md) for the degree-two problem.

## What is forced

Let g=(a,s) be a signed occurrence label in G, with grade a, and let h,k have grades b,c. The name g records a group element. It does not identify a historical source event. Define F(a,b,c)=η(c,a AND b), where AND is bitwise in the original eight coordinates. The associator is (−1)^F. Require a nonempty finite set X of classical reference labels, a right G-action, and scalar junction phases κ(r,g,h), in additive quarter units mod 4, with

    κ(r·g,h,k) − κ(r,gh,k) + κ(r,g,hk) − κ(r,g,h) = 2 F(a,b,c).

This is the associativity comparison for two ways of composing three actions at a moving boundary. It does not postulate that an associative matrix product has acquired a nontrivial associator. With ordinary unitaries alone and one global phase gauge this equation would demand that β vanish. The nonzero eleven-term cycle is a direct obstruction.

| Contract | Exact minimum labels | bits |
|---|---:|---:|
| Arbitrary U(1) junctions | 8, attained in fourth roots | 3 |
| Real sign junctions for the ordered F | 16 | 4 |
| Also covariant **labels** for the ten settings | 256, signs suffice | 8 |

The last condition says each setting permutes X intertwining the G-action with its lifted automorphism, so projected stabilizers move by Tₐ. No invariance of the cochain values is built into that row. That stronger demand is discussed below.

**Lower bound.** At any frame r the ordinary restriction to H=Stab(r) must be a coboundary. Put W=πH. If H omits z, W is totally singular since squares land in H, and |H|≤16. Otherwise H is the whole preimage. W cannot contain an anisotropic plane by the Q₈ cycle. If the polar rank is at least four, a nondegenerate four-space contains such a plane. In the split case with hyperbolic bases e,f and u,v take e+f and e+u+v. In the nonsplit case use the anisotropic summand. In rank two only a hyperbolic complement can survive, and a charged radical vector would turn both hyperbolic generators into charged ones by adding it to each. Thus the radical must be singular, of dimension at most three inside the complementary rank six. Rank zero allows dimension at most four. Hence |W|≤32, index at least eight. Equality requires a hyperbolic plane plus singular radical of dimension three.

**Real strengthening.** Such a W contains two totally singular four-spaces meeting in dimension three. Each lifts to an elementary abelian group with a section, where a real primitive would make F zero in mod-two cohomology. On a basis uᵢ of a singular space, its polynomial is Σ η(uⱼ,uᵢ) Xᵢ²Xⱼ. This follows by expanding F, since terms with unequal first two indices cancel after commuting the variables. Thus η must vanish on each four-space. Write B(x,Ay)=η(x,y). The chart satisfies A²+A+I=0, checked on all 256 inputs. Any such four-space equals its own perpendicular, hence is A-stable. The intersection would be A-stable too and therefore a vector space over F₄, impossible in odd binary dimension. Orbit lengths are powers of two. The next is 16. The enumeration in [frames.py](frames.py) independently finds 27 compatible four-spaces with no such intersection.

**Covariant labels.** For a nonzero W as above, take the singular part of its radical. If nonzero this is a canonically determined totally singular subspace of dimension 1 to 4. Its orbit under the ten turns has size respectively 135, 1,575, 2,025 or 270. The replay builds all singular subspaces by adjoining the minimum of a new coset above the last pivot, then verifies transitivity by a separate search. Every subspace occurs by its increasing binary echelon basis. If the singular part is zero, W is a charged line or a hyperbolic plane. The charged line orbit has size 120 by charged closure and connectivity. Each hyperbolic plane has exactly one charged point, giving at least 120 images as well. Each distinct projected stabilizer requires a separate G-orbit, since inner conjugation fixes V. Thus nonzero W costs at least 120·8 labels. W=0 costs at least 256, attained on V with translations by grades, linear setting permutations and κ(r,g,h)=2F(r,a,b). Trilinearity proves the equation. At equality the only orbit is regular on V.

## Actual minimum primitives and cleanup

Use L=⟨6,9,96,144⟩ for signs or W=L+⟨145⟩ for quarter phases. Choose a coordinate complement D by greedily extending with original axes. Split a=u+d, b=v+e into subspace and complement. The reference is r∈D and advances to p=r+d then p+e. In the stabilizer the first input has sign σ=s+η(r,a)+η(u,p), obtained from the transversal product (r,0)g(p,0)⁻¹. These corrected inputs compose because the two middle transversal factors cancel.

Take local phase zero for L, where F vanishes even as a cochain. On W denote coordinates on 9,144,145 by i,j,k on u and I,J,K on v. Use

    C = kI + 2[iIK + ikJ + (σ + ik + jk)K + kJK].

The bracket uses binary arithmetic. To check the boundary, use 1,3,4 for the coordinate indices i,j,k and concatenate indices for cups. Restricted η has terms 14+34+41, so σ+ik+jk has boundary 43. The five summands give respectively (441+411), (114+141), (143+413), 434 and (434+443), in half units. This sums to F restricted to W. Finally use

    κ = C + 2[F(r,a,b) + F(u,p,b) + F(u,v,p+e)].

Expanding the last three boundaries gives the telescope F(d,b,c)+F(u,e,c)+F(u,v,proj_D c). This is exactly the missing difference. [verify_frames.cpp](verify_frames.cpp) checks both entire tables including signed products, reducing the last input modulo its irrelevant central bit. The 3,221,225,472 equations include zero and off-generator inputs. This is an independent boundary check of the constructed tables.

Frame return is equivalent to zero accumulated complement grade. Every displacement occurs. An inverse prefix separates any two distinct displacements for a future return query, so the state count is exact also for this deterministic monitor. Uniform grade increments randomize the frame in one step, with entropy log₂|D| conditional on a fixed launch but zero conditional on the issued word. No thermodynamic energy follows from label count. The phase table can be queried reversibly by adding its value to a temporary register and uncomputed by subtraction after use. Reversing the word restores the reference. Copying the displacement to an inaccessible record prevents coherent erasure for superposed histories with different displacements. Distinct orthogonal records set the cross term to zero on tracing them out.

## Where covariance breaks

Changing coordinates while keeping only q is safe for the **ordinary unitary class**. It can cost quarter phases. Indeed L above is η-null. Any charged transvection carries L to another singular four-space meeting it in dimension three (no charged actor belongs to L). This image cannot be η-null. Consequently F and its pullback differ in binary cohomology on the split lift of L. **No charged turn preserves this ordered real associator even up to an ordinary global sign 2-cochain.** This is stronger than failure of literal invariance. It does not preclude frame-dependent gauges. A quaternionic scalar chosen in one fixed complex slice can implement the fourth roots, but a central scalar of ℍ must be real. These are different junction conventions.

There is a second incompatibility at the 256-label minimum. The kernel K of signed word lifts over the grade group consists of all 256 characters [by descent](SIGNED-DESCENT.md). Identify it with V by B. Suppose the same regular translation register must faithfully record this kernel by its translations, and the lift group itself acts on the register respecting conjugation of those translations. The resulting permutations are affine, since they normalize translations, and their linear parts are the grade actions. Every lift can then be translated by a unique kernel element to fix the origin. Its stabilizer would give a homomorphic section of the lift group, contradicting the charged parity obstruction. This rules out that common register even before asking for a physical central-sign read. It leaves larger registers, selected histories and state-dependent encodings distinct.

## Reproduce

From this directory compile with `g++ -O3 -std=c++17 verify_frames.cpp -o /tmp/verify_frames`, then run `python3 frames.py /tmp/verify_frames`. The formulas are mathematical controls adjacent to the native machine. Neither the scalar phase gate nor a G-action on prepared physical references is a new .obl instruction.

**Convention control.** The real price is genuinely section-sensitive. For the *same* q choose hyperbolic coordinates and the cohomologous U(1) representative Σ xᵢ²yᵢ/2. On the five-space consisting of the first hyperbolic pair and the other three x-directions it restricts to x₁²y₁/2. The binary product x₁y₁ vanishes in the lifted group because it is the restricted extension class. Thus a real sign primitive exists on that stabilizer. The same transversal telescope extends it to eight frames. The order-eight lower bound is unchanged. The move from the pinned formula to this one is allowed in the U(1) equivalence, but not as a global binary rephasing, as witnessed by the different minima.
