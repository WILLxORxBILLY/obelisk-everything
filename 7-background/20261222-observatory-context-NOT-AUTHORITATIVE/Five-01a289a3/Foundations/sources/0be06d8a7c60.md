# Orientation from overlap

[Rotate the example](Orientation.html) · [Lean](Orientation.lean) · [Core results](orientation-finite.log)

**A configuration can distinguish two endpoint roles intrinsically. Deterministic composition respecting a symmetry of its complete input cannot break that symmetry.** Here orientation means assigning different roles to the ends of a positive pair in a way that survives relabeling. A drawing convention puts the arrowhead at the odd endpoint. The mathematics supplies the roles, leaving the reverse convention equally available. There is no temporal interpretation.

## A hidden probe in a finite set

Use the V6 alternating pairing B over the two-element field. A configuration C is a finite set of distinct vectors. Its membership is data. The sum s(C) of all its members is independent of enumeration. Bilinearity gives

    B(v,s(C)) = Σ over u in C of B(v,u) = degree of v modulo two.

Thus graph adjacency suffices to read the bit. Every internal turn preserving C fixes its sum and preserves these bits. The same conclusion follows for any graph automorphism from degree alone. If the bits differ on a positive edge then the sum supplies a separating probe, and no automorphism of the configuration can reverse this edge. Equal bits by themselves do not generally imply symmetry.

A smallest graph example is a three-vertex path. Take vectors 0010, 0001, 0110 with the adjacent-bit alternating pairing. The middle vertex alone has even degree. In an isolated positive pair both degrees are one and the transvection along the sum swaps the endpoints. The three-vertex path is not the triangle formed by composing that pair.

## Two individually symmetric components

For B(x,y)=1 the three-element set {x,y,x+y} sums to zero. For any two zero-sum sets A and D, inclusion-exclusion in characteristic two gives

    s(A ∪ D) = s(A ∩ D).

In particular if A and D meet only in h then s(A ∪ D)=h. No participant has to identify h before forming the sum. Taking set union is material. Counting the shared element twice instead gives total zero, so the same sum argument disappears. The union already has a pattern of overlap that its separate parts do not display.

For two distinct canonical triangles with common h, the four remaining vertices come in pairs u,u+h and v,v+h. Each pairs positively with h and with its own partner. Exactly one of B(u,v), B(u,v+h) is one, and likewise for the other vertices. Thus h has degree four, each other vertex degree three. Four edges acquire two distinct endpoint roles. The four rim edges remain interchangeable at their ends by reflections of the square in the pairing graph.

## Why full internal closure destroys this orientation

A turn is T_q(v)=v+B(v,q)q. Suppose C is closed under every turn whose axis and input belong to C. For each positive edge x,y in C, the turn T_y sends x to x+y. So x+y belongs to C. Its turn sends C into itself and is an involution, hence preserves C exactly. It exchanges x and y. Any invariant directed relation on the unmarked configuration must consequently give the same answer in both directions. This holds even for infinite C. It rules out directing positive edges, without requiring all vertices to be alike.

In the interactive example the triangles are {1,2,3} and {1,6,7}, using binary vector codes. The closure adds 5. The sum becomes 4, which pairs to zero against the whole set. Keeping the initial five as a marked subset changes the symmetry problem. The lost distinction is recoverable with that memory.

More generally if f commutes with relabeling and g fixes its input, then g fixes its output by f(gz)=g f(z). This holds through any composition of equivariant maps, including maps changing the type of configuration. A symmetric rule may produce the set of both possible orientations. To single out one requires some input or law that fails to preserve the swap. No assumption of execution, causality or global direction follows from the distinguished roles.

## Evidence and limits

Run bash verify-orientation.sh and python3 orientation.py with the environment described in README.md. Lean checks the general symmetry obstruction, closure, fixed sum, parity, triangle and overlap identities and the separating bit. The graph degree argument and example above are written deductions. The finite script exhausts canonical triangles and unordered pairs meeting in one vertex for dimensions 2, 4 and 6. Its six Core cases use only the illustrated configurations. For each candidate root the script canonicalizes adjacency over all permutations of the other vertices, or supplies just the sum pairing. The target asks whether the root is vector 1. The overlap identifies that root intrinsically. The triangle and closure admit collisions. The label 1 belongs to the scoring target and is absent from the observations. This checks recovery in specified models. No claim of physical evolution is involved.
