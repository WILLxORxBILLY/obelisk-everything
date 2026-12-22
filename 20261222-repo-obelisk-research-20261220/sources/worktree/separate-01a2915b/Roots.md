# Braid-compatible roots of the crossing

[Boundary application](Proof.md) · [Lean source](Probe.lean) · [Axiom reports](proof/lean.log)

This is a mathematical generalization. The three-symbol crossing is obtained from the live turn table in [the preceding study](../order-01a2915b/Proof.md). Here the carrier is deliberately broadened. No claim of historical priority is made.

## Statement

Let A be an abelian group on which doubling is bijective. Let C(a,b)=(2a−b,a), and let k be a positive integer. An arbitrary map R on A² satisfies both

    Rᵏ = C
    R₁₂ R₂₃ R₁₂ = R₂₃ R₁₂ R₂₃

if and only if

    k²x = x  for every x in A,
    R(a,b) = (a+k(a−b), b+k(a−b)).

In particular the root, when it exists, is unique for that k and equals Cᵏ. No affine, componentwise bijectivity or difference-preserving hypothesis on R is required. The braid equation refers to equal maps on A³. Compositions below act rightmost first.

## Proof

Write R(a,b)=(f(a,b),g(a,b)). Since C is bijective, R is bijective. Since C is its power, they commute. The last coordinate of RC=CR gives

    f(a,b)=g(2a−b,a).                                             (1)

Let X=R₁₂ and Y=R₂₃. Move a generator through the other two by the braid equation, then repeat k times. This gives YX C₂₃=C₁₂ YX and XY C₁₂=C₂₃ XY. Comparing coordinates yields

    f(g(a,w),b) = f(a,b),                                         (2)
    g(a,f(b,w)) = g(a,w),                                         (3)
    g(2a−b,w) = 2g(a,w)−g(b,w).                                  (4)

In the first identity, use the middle coordinate at (a,b,2b−w). For (3) use the last coordinate of the second mixed equation. For (4) use its middle coordinate and (3). These are Incidence.conjugate and Incidence.identities.

For each c, x ↦ g(x,c) is bijective. For injectivity an equal g value forces equal f values by (2), then equal inputs by injectivity of R. For surjectivity take (a,b) with R(a,b)=(c,z). Then g(a,c)=z by (3).

Set d=g(a,a)=f(a,a). We have

    g(2d−a,a)=g(2d−a,d)=f(d,a)=f(a,a)=g(a,a).

The first equality uses (3), the second (1), the third (2). Injectivity just proved and cancellation of doubling give d=a. Now (1) and (4) give f(c,x)=2c−g(x,c).

Define D(c,z)=g(c+z,c)−c. Equation (4) implies that the increment g(x+z,c)−g(x,c) is D(c,z) for every x. To see this, take m with 2m=x+z+c, and apply (4) with middle arguments c and x. Subtract the resulting identities. Also D(c,z)=f(c,c−z)−c by (1).

For fixed z, D is unchanged by either of the following substitutions.

* Replace x by f(c,x). The entire function g(·,x) is unchanged by (3).
* Replace x by g(x,c). The entire function f(x,·) is unchanged by (2). Its decrement f(x,u−z)−f(x,u) equals D(x,z) at every u by the increment identity and f(x,u)=2x−g(u,x).

For arbitrary t choose 2c=t, then choose x with g(x,c)=0. Now f(c,x)=t. Both substitutions start at x, so D(t,z)=D(0,z). This is the key step removing dependence on the reference position.

Put B(z)=D(0,z). We obtain

    R(a,b) = (a+B(a−b), b+B(a−b)).

Equation (2) at (x,0,0) gives B(x)+B(B(x))=x+B(x), hence B²=id. This reaches Incidence.form without assuming linearity of the update.

Both entries shift by the same element, so the difference stays fixed and k repetitions shift both by kB(a−b). Consequently kB(x)=x for all x. Substitute B(x) to get B(x)=kx, and then k²x=x. This proves necessity as Incidence.classify.

Conversely if k² acts as identity, k iterations of the displayed map give C. To check the braid relation directly put u=a−b, v=b−c. Expanding either word gives

    (a + ku − v, b + ku + kv + u − v, c + kv + u).

The reduction uses k²u=u and k²v=v. Incidence.realize checks both identities. ∎

## Scope and sharp examples

* For the live ternary chart, k≡1 or −1 modulo 3. Only C and its inverse survive. In particular the unique braided square root is the inverse. The calibrated six-cycle has the right square but fails 14 triples.
* For a finite group of odd exponent n the criterion is k²≡1 modulo n. On the cyclic group of order 15, k=4 gives a root distinct from both C and its inverse. It acts forward on the order-three component and backward on the order-five component. The [finite checks](native/extra.log) test every triple for the valid residues on eight examples.
### Outside the unique-half regime

On the additive group of four elements of exponent two, C is the swap. Choose a permutation h of order three on the alphabet. Define R(a,b)=(h(b),h(a)). The two braid words both give (h²(c),h²(b),h²(a)). The third power of R is the swap, while C³ is just the swap and R differs from it. Thus dropping the doubling hypothesis in general would be false.
