# I · When do three marked intervals come from a fusion category?

The input is narrower than [Xu, Appendix B.1, pp. 64–66](https://arxiv.org/pdf/2612.35998v1#page=64) in its labels, and weaker in one important respect. We drop the simultaneous tensor presentation promise. Our recognition test applies to the regular multiplicity-one pointed case. It allows a faulty or inconsistent local phase law.

## Measurable data and checks

Let G be a finite group, written multiplicatively with identity 1. Supply ordered slots, a marked vacancy, translations, adjoints, exact complex matrix-unit comparisons and the following *tested* block pattern through length three. There is one one-site projection per letter. At length n the word projections are minimal and the matrix units between two words exist precisely for equal total product, with one-dimensional corners. Thus
$$I_n=\bigoplus_{p\in G}\operatorname{End}(\mathbb C\{w\in G^n:\prod w=p\}).$$
Check the matrix-unit laws, adjoints and sums, and that the embeddings respect the word projections, juxtaposition and spectators. The multiplication table can itself be read off the two-site blocks using the word $(p,1)$ to label block p. Test the group axioms, chosen isomorphism and length-three block products. These tests require access to the algebras. Bare dimensions do not suffice.

Fix two-site units. Choose three-site bases so the left pair embeds with no phases. This is possible independently on each last-letter and total-product fibre by using one reference word and the images of matrix units from it. The right pair on each first-letter and total fibre has unit-modulus coefficients with multiplicative ratios by the matrix-unit relations. Hence it is conjugated by a diagonal phase $f(a,b,c)$. Our convention is coefficient at target divided by coefficient at source. Reversing the convention inverts the overlap everywhere. Demand normalized data, $f=1$ when any entry is 1. This normalization can be tested. With fixed pair units one may multiply f by any function of $(a,bc)$, and rephase the left-adapted basis by any function of $(ab,c)$. Solve for these factors on the vacancy triples, propagating ratios around a bipartite graph and checking every cycle. In the regular case at fixed total p the two vertex sets are a and ab. Vacancy triples include the first row and last column, a connected spanning tree. The constraint at $b=1$ checks the remaining diagonal. A solution determines the normalized f uniquely in those pair units. Allowing the two-site units to vary adds one phase per pair and the same finite monomial equations, solvable by integer Smith reduction. In normalized gauges the remaining change is the ordinary coboundary of a normalized pair cochain. Indeed a rephasing $u(a,b)$ contributes the ratio of $u(b,c)$ and $u(a,b)$, then the row and column normalizers supply $u(a,bc)/u(ab,c)$ for normalized u. For general u the diagonal $b=1$ additionally forces $u(1,p)/u(p,1)$ to be a character (see below). Use marked unit identifications as in Xu's normalized splittings when comparing different gauges.

The character qualification follows directly. The raw factor $u(b,c)/u(a,b)$ is multiplied at fixed p by the inverse first row and inverse last column, restoring their intersection once. The first row at ab is $u(ab,c)/u(1,ab)$, the last column at a is $u(bc,1)/u(a,bc)$ and the intersection is $u(p,1)/u(1,p)$. Thus the total factor is the usual coboundary $\delta u$ times
$$\frac{u(1,ab)u(p,1)}{u(bc,1)u(1,p)}.$$
Putting $b=1$ gives $v(a)v(c)/v(ac)$ for $v(g)=u(1,g)/u(g,1)$. When v is a character replace u by $u'(a,b)=u(a,b)u(1,1)/(u(a,1)u(1,b))$ which is normalized. Direct substitution gives the corrected ratio $\delta u'$.

## Theorem I · the fourth slot criterion

For such a normalized table, the following are equivalent.

1. There exists a fourth algebra of the same word-block type with consistent translated triple inclusions, equal middle-pair action and commuting disjoint pair actions.
2. For every quadruple,
$$f(b,c,d) f(a,bc,d) f(a,b,c)= f(ab,c,d) f(a,b,cd).$$
3. The marked input is the tower through length three of a unitary pointed fusion category with all longer intervals available.

**Necessity.** Use coordinates in length four adapted to the first triple, so it acts ordinarily. In the last triple action the diagonal conjugator D exists by the same matrix-unit argument, at fixed first letter and total. Equality on the middle pair gives
$$D(a,b,c,d)=f(a,b,c)F(a,bc,d).$$
Indeed the right side divided by f must be constant under every resplitting of bc. The last pair is then conjugated by $D f(b,c,d)$. Commutation with the first pair says that every last-pair ratio is unchanged by any resplitting of ab. All rectangles at fixed ab and cd have trivial cross ratio. Factoring with one base row and column gives
$$f(a,b,c) F(a,bc,d) f(b,c,d)=H(a,b,cd)K(ab,c,d). \tag{1}$$
Set b, a and d in turn to the identity. This gives
$$F(a,u,d)=H(a,1,ud)K(a,u,d),$$
$$K(p,c,d)=F(1,pc,d)f(p,c,d)/H(1,p,cd),$$
$$H(a,b,v)=f(a,b,v)F(a,bv,1)/K(ab,v,1).$$
Substitute into (1). The factors $F(1,abc,d)$ cancel. The five-term pentagon ratio is now a function of a,b,cd alone. Taking $c=1$ leaves that function unchanged and forces it to be one. This proves necessity without assuming a tensor category.

**Construction.** Conversely set $F(a,u,d)=f(a,u,d)$, $H(a,b,v)=f(a,b,v)$ and $K(p,c,d)=f(p,c,d)$. Equation (1) is exactly the pentagon. The resulting D gives the two required embeddings. More generally take G-graded finite Hilbert spaces with convolution tensor product and the associator f or its inverse according to left/right coordinates. The unit is strict. Inverse grades are dual, with the evaluation or coevaluation corrected by the scalar at $(g,g^{-1},g)$. The two snake corrections agree since the pentagon gives $f(g,g^{-1},g) f(g^{-1},g,g^{-1})=1$. Thus this is a unitary fusion category. Rebracketing the direct sum of all grades gives the stated embeddings at length three and coherent embeddings at all lengths. Conversely a tower supplies length four.

**Minimal failure.** On the cone group put a single negative entry at $(i,i,j)$, all others positive. Both triple inclusions remain faithful unital star maps. Even the vacancy constraints pass. The pentagon at $(i,i,j,j)$ fails. There is no compatible fourth slot. This does not contradict Xu, who assumes simultaneous tensor presentations. Without projective phase information every normalized sign table also has the same absolute matrix-unit coefficients.

[Exact checks](check.py) construct the embeddings as sparse actions on words and test phase ratios. [II](Lift.md) determines when a coherent answer actually has a pointed higher lift.
