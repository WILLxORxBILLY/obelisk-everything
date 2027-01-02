# How the ten positions were found

[Source](audit.py) · [Exact witness](witness.json) · [Log](audit.log) · [Earlier diagonal theorem](../../price25/CODES.md)

These are new finite constructions for Report 32. The input columns are those obtained from a loop and all fifteen ordinary edges on six vertices, retaining the terminal and three independent sites of each type. The route, input letters and full output bank are handled in the parent study. Here we derive and test the ten-product part. All bit numbers start at zero, with low bit first.

## 1. The diagonal obstruction suggested the target

Write U for any putative labeling by n positions, of rank six, and C for its binary kernel, dimension t=n−6. A nonzero target h has three disjoint recoveries precisely when

    h = U(p ⊙ q),   p,q ∈ C,

where ⊙ is pointwise product. From disjoint masks a,b,c take p=a+b, q=a+c. Conversely the three masks are pq, p(1+q), (1+p)q. Since U(p²)=0, the right side is an alternating bilinear map, hence a linear image of the exterior square of C. The target span requires six independent images, so t≥4. At t=4 the map must be an isomorphism. Every recovered h then pulls back to a decomposable two-vector, a zero of the Pfaffian

    P(v)=v₀v₅+v₁v₄+v₂v₃    in order 12,13,23,14,24,34.

The columns in terminal and five incidence coordinates are (1,y) for every five-bit y of weight at most two. A quadratic vanishing at these points vanishes throughout that entire affine hyperplane, by evaluating constants, singleton monomials and pair monomials in order. Its polar must vanish on a five-dimensional subspace. This is impossible for the pullback of P, whose nonsingular alternating polar in six dimensions has isotropic subspaces of dimension at most three. Hence **every diagonal labeling needs at least eleven positions**, even with an arbitrary change of basis.

## 2. Turning the fourth residual coordinate into a matrix

The search began from the preceding dimension obstruction. A possible way around it was to replace the site indicator at a single type by a bilinear product whose left and right site sets differ. On three sites the target coefficient is the identity matrix. A valid assignment of slot factors u,v carries a rank-one coefficient uvᵀ, or zero. The required condition is

    Σⱼ Uⱼ ⊗ (uⱼvⱼᵀ) = h ⊗ I₃.

With four independent residual coordinates every coefficient can be altered by a linear function of the corresponding four-bit position, since the four coordinate evaluation words are killed by U. Exploratory enumeration on six-variable alternating forms suggested an especially simple support. Its proof and regeneration need no orbit classification. Take the nine nonzero rank-one 2 × 2 matrices over the binary field and the identity 9, encoded row by row in four bits. Their increasing list is

    X = 1,2,3,4,5,8,9,10,12,15.

Give positions 3,5,9,10,12,15 distinct unit labels in that order. Give each other position, a unit word, the sum of the primary labels containing its bit. The full label list is 39,41,1,50,2,60,4,8,16,32. Hence for every a the word (a·x) over X is in C, and these words exhaust C by rank.

For the loop place the matrix x in the upper-left block of a 3 × 3 zero matrix. The resulting array has every coefficient in C and hence total label-weighted sum zero. Only the position x=9 fails rank one. Add I₃ at that position. Its new matrix has just the third diagonal bit and is rank one. The new sum is exactly 4 ⊗ I₃. This explains the choice of the exceptional target 4, shown to be outside the diagonal triple set in the audit. No product of earlier paid outputs is required in this step.

## 3. Finding the source coordinates and undoing the change

Generate all triple targets U(pq) on X from pairs of nonzero distinct linear functions. They number 35. Set F₀=4 and extend in increasing integer order by independent triple targets Fᵢ, checking each F₀+Fᵢ+Fⱼ against this same list. Stop at six independent columns. The first successful basis is

    F = 4,1,3,9,36,59.

The search makes seven recursive visits including its root. In original coordinates the loop is (1,0) and the edge 0i is (1,eᵢ). Send these to F₀ and Fᵢ respectively. Thus an edge ij with both ends nonzero maps to F₀+Fᵢ+Fⱼ. Invert this basis by free binary addition after obtaining the answers. This coordinate search leaves the source and the incidence dependencies unchanged.

All ordinary edges use the three disjoint masks from §1, selecting one of three sites at each used slot. Only the loop mixes sites within a type. When implementing one product per position across the types, subtract all cross-type terms by the already required pure tensors exactly as in [the earlier construction](../../price25/CODES.md). The two-site terms within the loop type must remain in each product until the weighted sum cancels them. They are never assumed free. To get a strictly diagonal comparison, append one position labeled 4. The loop then uses masks 64,147,1024 disjointly. Every ordinary edge retains its original masks. This achieves eleven.

## 4. Exact replay

Run from this directory with Python 3.12.

    python3 -IB audit.py | diff -u audit.log -

The program constructs the position set and its kernel, checks all possible diagonal triple targets for these labels, searches the embedding, verifies all 96 output-bit matrix identities and all 1,024 local evaluations on six free factor bits, then tests 10,240 evaluations after individual slot deletions. Every deletion on the loop alone changes 16 of its 64 rows. These are algebraic controls. The impossibility of a different ten-position diagonal labeling uses the universal argument in §1. The construction proves an upper bound for arbitrary sharing, without asserting a ten-position lower bound in that larger model.
