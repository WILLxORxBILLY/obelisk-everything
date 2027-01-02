# Can every transmission actually change something without a first change?

Keep the act identity model. Work on a connected binary explanation tree as in [Limits](LIMITS.md). Every vertex has a different nonzero label, and each label occurs. For an assigned positive pair a,b→z, the original native operations give two candidate routes

    turn(b,a) = z
    turn(a,b) = z.

Each is a strict change. Each takes one input profile and a fixed operator. Neither operation requests the two ancestral readings on an unknown probe. Both produce the same child. No addition of simultaneous changes is used. An ability to apply the indicated operator to that input is an interaction and must be accounted for.

## The fully moving solution uses just the acts themselves

Consider the general consistency test on profile values vₓ,

    v_z = T_b(v_a) = T_a(v_b).

These are two separate equalities. They require agreement if both descriptions are used. They do not merge two observed answers. This test is a way to challenge an asserted first-act necessity. The primitives do not mandate execution of all edges, a carrier technology or a particular assignment of parents.

The assignment **vₓ=x** satisfies both equations at every vertex by the native hot-pair identity. No extra starting case is needed to write this solution. Every route changes its input. For example at a→z,

    B(a,a) = 0,  B(a,z) = 1.

The locally tested distinction flips. Every arriving strict change has another arriving strict change at its input, indefinitely. Retaining only one of the two incoming routes at each vertex would still give no first change. The equality of outputs means the route need not read the other route's result. No claim is made that the algebra selects one route.

**Rigidity.** In any fully moving solution, at the first displayed route v_z=v_a+b while z=a+b. Therefore v_z+z=v_a+a. Likewise it equals v_b+b. Connectedness makes vₓ+x a constant w. As every operator b is used, being hot on v_a and on a implies B(b,w)=0 for every b. Separation gives w=0. Thus the acts themselves are the **unique** fully moving solution on this complete tree. The only entirely fixed solution is vₓ=0, since all incoming values would coincide and be silent to all operators. These uniqueness claims require the operator set to separate the ambient profiles. In a smaller family, an invisible constant shift can survive.

The zero assignment describes the optional carrier test. It is **not** the identity interpretation vₓ=x. Even when that alternative is excluded, the fully moving, nonrepeating, source-free example survives. This directly attacks firstness without relying on silence.

## What the routes conserve

Choose any reference vertex r merely to parameterize all consistent assignments. Give it any value v. The underlying graph is a tree and each turn is an involution, so the unique finite path to each other vertex determines its value. The reference is not a first vertex. For every split,

    B(z,v_z) = B(T_b a,T_b v_a) = B(a,v_a) = B(b,v_b).

One bit is constant over the entire tree. Every case with constant bit one has **exactly one** moving incoming route at every vertex. Indeed the two flags, read separately, are B(b,v_a)=B(b,v_z) and B(a,v_b)=B(a,v_z). Their XOR is B(z,v_z). Following the unique moving route always finds an earlier moving route. In the zero-bit class the count is either zero or two. The fully moving identity assignment has constant bit zero by self-silence. This is why a zero *self-reading* cannot be used to infer no movement.

There is also a global converse for the full separating family. If two assignments give the same movement flags on all routes, their difference is constant along edges because each edge adds the same operator or neither adds it. That constant is silent to all operators, hence zero. The whole flag pattern determines the field. Reading the whole pattern is **not** a local ability.

## Finite native checks

[carrier.py](carrier.py) enumerates all 256 coherent assignments on the 101-vertex finite witness, using mask 211 as the reference label. The 100 route operators span the cube. Exactly the zero reference gives complete silence and exactly the identity reference 211 gives movement on all 100 routes. At its top split 64 reference values give no incoming movement, 128 give exactly one and 64 give two. The longest single-mover path in this finite audit has eight edges and ends at a truncation leaf. Its continuation in the infinite proof is mathematical.

[Coherent.obl](data/Coherent.obl) checks the two-direction identities, both field controls and the reference basis for every route. [Sectors.obl](data/Sectors.obl) uses native force to distinguish the one-moving sector and reject both unconditional outcomes. [Pattern.obl](data/Pattern.obl) recovers a reference from eight selected movement bits and refutes each deletion. [Assignment and path data](data/carrier.json).

A persistent signal, physical launch or chronological least element is not proved by these consistency equations. What follows is sharper than a stationary countermodel. Even if one insists on change at every allowed route and grants no access to a pair of ancestral readings, firstness still fails.
