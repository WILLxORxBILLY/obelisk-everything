# Exactly two surplus directions

[Derivative criterion](../price25/derivative/PROBES.md) · [Optimal blocks](../price25/derivative/EQUALITY.md) · [One extra](../force29/DEFECT.md) · [Generator](forms.py)

## 1. Classification

For k independent sites use the actual six-label restriction. Free affine coordinates identify it with Γ = {0,1,2,4,8,15} in binary four-space V. The question is the sum of k odd signs up to a free affine correction. Let K be the kernel of the disclosed linear readings. Allow arbitrary decoding. **Every successful reading of rank 2k+2** has one of two forms up to changing the reading basis, reordering sites and local symplectic maps (with corresponding translations of Γ and affine correction of signs).

* A linear recombination already succeeds at rank 2k.
* The kernel splits as independent optimal blocks and **one** of the following five blocks. Here **no rank can be dropped**.

An optimal block is a nonsingular plane at one site or the graph of a symplectic isomorphism at two. Write D for the sum of the six distinct pair monomials on V, B for its nonsingular polar. In the table the variables given are independent unless linked. Specify an embedding at each site by its pulled-back B, writing ab for the alternating pairing of coordinates a and b. These are forms, with no claim about circuit charge.

| Block | Kernel projections | Pulled-back B | Attained words / possible |
|---|---|---|---|
| Trio | (x,y,tᵢ) with t₃=t₁+t₂ | xy | 154 / 256 |
| Tilt | same | xy+xtᵢ | 157 / 256 |
| Four | (x,y,z,tᵢ) with t₄=t₁+t₂+t₃ | xtᵢ+yz | 793 / 1024 |
| Link3 | two copies (x,y,u,v), then (x,y) | xu+yv, xu+yv+xy, 0 | 150 / 256 |
| Link4 | two copies (x,y,u,v), then two copies (x,y,r,s) | xu+yv, xu+yv+xy, xr+ys, xr+ys+xy | 750 / 1024 |

For five sites this leaves exactly eight exceptional layouts. Append two singles or one pair to any three-site row. Append one single to either four-site row. Counts here concern the exceptional part alone. Report 29 already exhibited Trio. The new assertion is exhaustiveness including arbitrary k.

## 2. The top two degrees force small groups

Write Pᵢ for site projection, Uᵢ for its dual image in K*, r(I) for the dimension of the sum over I, δ(h) = [h≠0]+D(h). The derivative criterion is linearity of Σδ(Pᵢh) on K. Indeed δ is the difference of the indicator at zero on each attained pair, every difference occurs and all odd signs differ by free terms. Thus r(I) ≥ 2|I|−2 by the optimal bound on vectors vanishing on I. Equality detaches I. The complement at zero is optimal. A translate off a complementary single plane would force δ linear on a three-space. For an optimal graph a translate off it gives two different exceptional points, whose indicator has degree three in four variables. Neither can be cancelled by quadratics. Subtract those complementary blocks to split K, as in [Report 29 `1](../force29/DEFECT.md).

Degree four gives zero sum of the exterior volumes of the four-dimensional Uᵢ. This is the squarefree top coefficient of each nonzero indicator. Cancel identical pairs, which also cancel their indicators exactly. For every remaining i some nonempty J of other remaining terms has r({i}∪J) < 4+|J|. Otherwise choose independent representatives of the others modulo Uᵢ by the linear transversal criterion ([induction](../force29/DEFECT.md), the subspace version of Rado's theorem). Quotienting by their span kills all other volumes and leaves this one. Hence |J|≤3. One means equal spaces. Three gives a tight quartet of rank six, treated below. Two gives a triple of rank five.

In the absence of a tight quartet the surviving indices are therefore covered by these triples. Distinct triples sharing one or two indices are impossible by submodularity. Their unions would have rank at most six or five respectively, below the required eight or six. Two disjoint triples have tight union, so detach, with complementary five-spaces. Project to either one to see the three volumes there sum to zero. If there is just one triple its volumes already sum to zero. In a five-space these volumes identify with the three hyperplane normals, which therefore span a plane. The common core U has dimension three. In suitable coordinates the three projections read this core and respectively a, b, a+b. Their nonzero indicators sum to the single nonzero indicator on U. Its cubic cannot cancel. For any j≥1 other rank-three terms, the span with U has dimension at least 2(3+j)−2−2 ≥ 3+j by the group bound, so independent representatives again separate its volume. In the two-triple case there are no other terms on the detached pair of triples and their cores are independent. This excludes the triple alternative.

With every rank-four term paired, apply the same volume argument to the remaining rank-three terms after cancelling pairs. Here 2|J| < 3+|J| forces |J|≤2. Distinctness requires two, a tight triple of rank four.

## 3. The tight configurations

On the detached quartet K has dimension six. The four distinct kernels Nᵢ of Pᵢ in this block are planes. The sum of their indicators has weight at most twelve and degree at most two by the criterion. It must be zero. A nonzero polynomial of degree d has weight at least 2^(6−d), by fixing variables outside a top monomial. Each plane must meet every other in a distinct line to cover its three nonzero points. All lie in N=N₁+N₂ of dimension three since each of the other planes contains two such lines. Their four normals on N have no dependent triple and sum to zero. Use common coordinates x,y,z off N and these four normals tᵢ on N. Each projection reads (x,y,z,tᵢ). Its polar has form tᵢℓᵢ+pᵢ with ℓᵢ nonzero on the common coordinates and pᵢ alternating there. The total polar vanishes. Hence all ℓᵢ agree, say with x. Nonsingularity gives pᵢ=yz+xLᵢ with Lᵢ in the span of y,z. Their sum condition gives ΣLᵢ=0. Replace tᵢ by tᵢ+Lᵢ. This gives Four.

On the detached rank-three triple the same hyperplane argument gives common x,y and three tᵢ summing to zero. Their indicators sum to [ (x,y)≠0 ], polar xy. Each B restriction has rank two and form tᵢℓᵢ+pᵢxy. Thus ℓᵢ agree and Σpᵢ=1. If the common form vanishes then pᵢ=1 for all three. Otherwise use it as x and replace tᵢ by tᵢ+(1+pᵢ)y. This gives Trio and Tilt. All identifications preserve the pulled-back forms and extend symplectically by completing the radical to a paired basis.

## 4. Linked pairs exhaust the rest

Group equal high-rank spaces in pairs, leaving ranks at most two as singles. The corresponding direct product W of graphs and singles contains K with codimension c≤2. The criterion function on W is quadratic or lower. Its alternating polar is a direct sum, of rank at most 2c since K is isotropic. If zero, every block extends to an optimal one by [Report 29 `3](../force29/DEFECT.md) (a zero singleton can also be enlarged). Otherwise at least two summands are nonzero since K projects onto each block. Thus c=2, W has dimension 2k, and two summands have rank two each. K contains the whole radical by dimension. Modulo it K is the graph of an isomorphism between the two polar planes, since both projections are onto.

A nonzero singleton summand requires B zero on its plane. Two such singles link by an isomorphism which extends to a symplectic graph by completing Lagrangian bases, giving a coarsening. On a paired summand B and B′ are nonsingular with rank-two difference. Its radical is Lagrangian for B. Otherwise the orthogonal complement of that radical for B would be a plane where the difference cancels B and B′ becomes singular. Use common linked quotient coordinates x,y, and complete to a symplectic basis. This gives B=xu+yv and B′=B+xy. With one or two such pairs these are Link3 and Link4. All the unlinked blocks are already optimal.

## 5. Converse, costs and checks

The displayed forms give zero polar after cancellation of high degrees and hence a linear criterion function. Their site ranks and equality patterns of Uᵢ prevent any inclusion in an optimal kernel. A rank above two requires an equal partner. The linked equal partners have unequal pulled-back B. Appending independent optimal blocks cannot supply a missing equal partner. Report 29 implies that any drop by one would also permit a drop by two. Symplectic equivalence acts on Γ up to translation by [Report 25 `5](../price25/derivative/EQUALITY.md). The counts distinguish even the two triples with equal site ranks.

A uniform recognizer on the disclosed matrix uses elimination, equality of dual images and search over groups of at most four. One may verify the degree-four criterion by expanding in a kernel basis, then construct the bases above. A loose bound is O(k⁷) bit operations and O(k⁴) working bits including coefficient storage. This does not enumerate all layouts. [forms.py](forms.py) separately verifies the five bounded blocks by exhaustion, storing a representative and multiplicity per attained word and **two actual input pairs of opposite derivative** for each nonzero lost direction. Arbitrary k needs no growing enumeration for recognition. Nonlinear decoding cost, actual gate masks and the other axis remain additional obligations.
