# The shortest hidden minus

## The contract and exact maximum

Let $V$ be a nondegenerate alternating binary space of dimension $d=2n>0$. Work in the [signed charge presentation](../13/Sign.md), with independent homogeneous lines, multiplication adding grades, and commutator $(-1)^{B(x,y)}$. Allow the algebraic coefficients $i,\sqrt2$. No state space, norm, law of sampling or clock enters the theorem.

An elementary letter has two fixed homogeneous involutions $P,Q$ with positive comparison, and literal lift $U=(P+Q)/\sqrt2$. Then $U^2=1$. Arbitrary positive pairs, repeats, signs, linear dependencies and noncommuting grade actions are allowed. All words are tested. Call a word **negative** here if it uses each named letter an even number of times and its literal product is $-1$. Let $L$ be the shortest such length, infinity if none. These are the invisible scalar relations of [Checkpoint 13](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2897ceb24b1e52a15bebc1cf2aa8135db8b0d153/new/paper-frontier/13/Sign.md#L54-L68) with parity retained. Two equal-action words of equal parity give such a relation when their ratio is $-1$. Splitting a shortest relation in half and reversing the second half gives the sharp equal-parity alternative depth $L/2$. Equal counts impose an additional constraint.

**Theorem.** Over all finite installations with finite $L$, the largest $L$ is
$$
 M(d)=\begin{cases}
 8 & d=2,\\
 12 & d=4,\\
 \max\{20,8\lfloor(d+2)/4\rfloor\}& d\ge6 .
 \end{cases}
$$
In particular $M(6)=M(8)=20$, $M(10)=M(12)=24$. An exact existence test takes a cubic number of bounded local checks followed by binary elimination. The proof gives witnesses within the bound. It does not assert that finding a *shortest* witness for an individual network is polynomial.

This is an elementary-letter theorem. Multiplying five letters and granting only that whole role changes the legal word set. A [separate bound](Roles.md) treats that distinction. The [hit theorem](Hits.md) instead concerns actual successive single-target multiplications with live comparison guards.

## The small reduction

Make a graph on the two parent positions of each letter. Join positions for positive comparison, including each internal link. Identical grades can occur at distinct positions. Call a block regular if it is a complete bipartite or complete tripartite graph. Within a part all positions are mutually silent, and across parts all hit.

**Local lemma.** Either every connected component is regular or some subset of two or three letters already has a negative word of length at most 20. In dimension four replace 20 by 12. In dimension two all components are regular.

Here is the computer-assisted part in full. On $m=2,3$ letters form all $16^{\binom m2}$ choices of the cross tables. Use **formal independent** involutions $e_j$ indexed by positions with only the given sign swaps and squares. On the basis of ordered products $e_S$, right multiplication by $e_j$ toggles bit $j$ with sign
$$
 (-1)^{\sum_{h>j} S_h B_{hj}} .
$$
So multiplication by the unnormalized letter adds two signed permutations of the integer coefficient vector. This associative algebra is given directly by a bilinear twist. Any actual assignment satisfies its identities by substitution, even if grades collapse. In particular the polynomial equality to $-2^{|w|/2}$ survives.

[Search](triangle.py) reduces by permutations of letters and exchanges of ends. From the empty word it explores the vector and parity, dividing out common factors of two while retaining the overall sign. This reduction preserves all continuations. A negative scalar ray is exactly $-1$ after normalization, since the reverse product is the adjoint inverse and a real scalar has square one. The formal group is finite here. For example embed the independent position space in a nondegenerate double, where conjugation permutes finitely many signed basis words. Its scalar kernel on real ordered coefficients is contained in $\{1,-1\}$.

## Witness audit and passage to any size

The table gives counts **before** symmetry reduction. Each row groups the exact formal searches by comparison rank. The last column lists the largest finite length, with a dash if absent.

| Letters | Rank | Regular | Irregular | Largest |
|---|---:|---:|---:|---:|
| 2 | 2 | 6 | 0 | – |
| 2 | 4 | 1 | 9 | 12 |
| 3 | 2 | 36 | 0 | – |
| 3 | 4 | 18 | 2,030 | 12 |
| 3 | 6 | 1 | 2,011 | 20 |

[Certificates](triangle.json) give the comparison rows, orbit sizes and words in all 150 orbits. [Lean](Local.lean) evaluates every one of the 141 nonempty certificates without cancelling any factor. It checks valid indices, parity, length and the entire integer coefficient expansion. Orbit coverage, ranks, regularity and shortest distances are executable Python results. Only the upper witnesses and coverage are needed here. Rank cannot exceed the dimension of the actual installation.

To pass from triples to arbitrary size, connect two letters when there is any cross hit. In a regular connected triple every pair of letters has a cross hit since each letter uses two different parts. Thus letter adjacency with equality is transitive. Inside each resulting clique, silence with equality on parent positions is transitive by the triple tests. This gives the parts of a complete multipartite graph. If there were four parts, take a letter, then at most two further letters meeting two additional parts. This violates the local test. The passage includes one-letter components.

For $d=2$ all nonzero grades lie in the three nonzero classes of the binary plane and different grades always hit. This also explains why a large number of positions alone cannot avoid the reduction.

## The remaining binary test

Let there be $h$ regular components. Each contributes rank two, even for three parts. Let $S$ be the parent span, with radical $R=S\cap S^\perp$ of dimension $r$. By pairing a basis of $R$ with independent duals,
$$
 h+r\le n.
$$
In each color class choose a representative involution $A$. Every occurrence is $A$ times a commuting involution with grade in $R$, since same-color positions have identical comparison rows. Choose commuting involutory representatives $Z_j$ of a basis of $R$. They generate a multiplicative section $Z(v)$. All ratios above are $\pm Z(v)$ by squaring. On the parent algebra these factors are central. Each joint choice of their signs exists as a nonzero component of the ambient algebra, by expanding the product of $(1\pm Z_j)/2$ and using independence of the distinct grades.

Draw one edge $i$ per letter between its colors $A,B$. Up to a central involution multiplying the whole letter, write
$$
 U_i=(A-(-1)^{b_i} Z(v_i)B)/\sqrt2 .
$$
Whole-letter factors cancel in even words. Solve over the binary field, with one variable per color and a common linear functional $\lambda$ on $R$,
$$
 x_A+x_B+\lambda(v_i)=b_i .
$$
If solvable, evaluate the tags at that character and flip representatives according to $x$. All edges become normalized differences up to signs. On three colors let $u=(A-B)/\sqrt2$, $v=(B-C)/\sqrt2$. The relations $uv+vu=-1$, $(uv)^3=1$ and $uvu=-(A-C)/\sqrt2$ reduce each word, up to whole-edge signs, to the six elements of the ordinary two-reflection group. None is $-1$. Indeed the two rotations have order three and each reflection permutes two distinct color lines by conjugation. On two colors there is only one reflection up to sign. Components commute. A scalar product across components would have to fix each component's colors, forcing the identity in each. This excludes a negative even word.

## Turning an inconsistency into a word

If the system is inconsistent, choose an inclusion-minimal subset of rows summing to zero on the left and to one on the right. Its support is a binary circuit, since any smaller zero sum would either violate or could be removed. Let $m$ be its size. Every color has even degree and the sum of the $v_i$ vanishes. In a three-color block all three edge multiplicities have the same parity. Pair equal edge types, leaving one triangle in each of $z$ blocks.

For parallel letters $i,j$, the word $(U_iU_j)^2$ equals the product of the two signed tags $(-1)^{b_i+b_j}Z(v_i+v_j)$. Evaluate on each central character. The reflections are parallel or perpendicular, giving $+1$ or $-1$. For three edges $u,v,w$ in cyclic order, $(uvuw)^2$ gives the product of their three signed tags by the same test after conjugation by $u$. Flipping colors can set the first two tags positive in each sector. Then $uvu$ is parallel to the last reflection precisely for positive tag product. The sectors sum to the identity, so both formulas hold algebraically. Concatenating these words gives $-1$ with even counts and length $2m+2z$.

Let $b$ count the occupied components in which the selected edges meet three colors and $c$ those meeting just two. A three-color path using only two edge types contributes two to incidence rank and at least four to size, as both types must be paired. A triangle contributes two to incidence rank and at least three to size. A circuit has size one more than its rank, so
$$
 m\le r+2b+c+1,\quad 3b+2c\le m,\quad b+c+r\le n,\quad z\le b.
$$
So $2b\le n+1$, $m\le n+b+1$. Since $m+z$ is even, the length is at most $8\lfloor(n+1)/2\rfloor$. [Lean checks this arithmetic](Law.lean). Together with the local lemma this proves the upper bound.

## Matching constructions

For $d=4$ use two independent pairs with just one cross hit. In row masks the form is $(6,1,9,4)$. For $d=6$ use three pairs with comparison rows
$$
 (62,21,11,5,35,17).
$$
Both forms are nonsingular. The first witnesses are $(01)^6$ and $(01012)^4$, respectively, by the complete breadth-first search (masks 1 and 119). The independent ordered monomials have distinct grades, so shorter words cannot collapse in the actual algebra. Pad by an unused plane for $d=8$.

For every $t\ge1$ use $t$ orthogonal binary planes with three anticommuting involutions $A_j,B_j,C_j$ of grades $a_j,b_j,a_j+b_j$. For example take $C_j=iA_jB_j$. Add $t-1$ auxiliary planes, taking one independent silent involution from each. These are $T_1,\ldots,T_{t-1}$. Put $T_t=-\prod_{j<t}T_j$. Use three normalized differences in each block on the pairs
$$
 (A_j,B_j),\ (B_j,C_j),\ (C_j,T_j A_j).
$$
Moving the tag to the other end of an edge changes only the central whole-letter factor. The triangle words give $-1$ together at cost $8t$ in dimension $4t-2$.

Here is the lower bound. Each sector evaluates the tags to signs with product negative, every such choice occurring. At the all-positive local setting the differences are balanced. At either local setting an even word of length below eight cannot have scalar values at both settings with opposite signs. [Exact eight-term algebra check](sharp.py) enumerates lengths $0,2,4,6,8$ and finds respectively $0,0,0,0,12$ such words. This test using three independent anticommuting letters remains faithful on the **even** subalgebra since the four even basis grades in the plane are distinct.

## Why all blocks must participate

When $t\ge2$, both local settings occur at every block. For a global scalar each local word must be scalar in each setting, since conjugation on that block is unchanged by the others and its plane center is scalar. Even parity forces its value to be $+1$ at the balanced setting. At the other setting any scalar in the real even algebra is $\pm1$. Evaluate at the sector with just this one negative tag. Hence its local value must be $-1$. Each block therefore needs eight letters. For $t=1$ the balanced setting is a counterfactual comparison on the same three-letter word, always giving identity if the permutation is trivial. To see triviality, the permutation of color lines is independent of signs, and the unbalanced word is scalar. The same lower test applies.

Taking $t=\lfloor(d+2)/4\rfloor$ and padding proves sharpness. These extremizers are genuinely noncommuting. Within a triangle the projected turns permute the three nonzero plane grades and adjacent transpositions do not commute. The $d=6$ exceptional example has full rank, so it has no silent central directions in its parent span.

**Sensitivity to the contract.** Allowing odd multiplicities can make orientation choices matter even for a pair of opposite copies. For the triangle construction splitting the concatenation into two halves need not balance exact counts. For this maximum the stronger requirement of equal counts also works. In the local census every nonempty witness admits a cyclic rotation splitting it into equal counts, checked by [triangle.py](triangle.py). Rotating a scalar product preserves its value by conjugation. In the regular construction split each parallel or triangle word into two equal-count alternatives. Concatenate first lists and second lists in the same block order. Each local ratio is central in the parent algebra, so their product is the total ratio even when the lists in different pairs do not commute. In each block take the two length-four lists $uvuw$ and $wuvu$ and concatenate across commuting blocks. Their ratio is precisely the product of triangle words. For the exceptional length 20 split $(01012)^4$ after two periods and reverse the second half. This gives the sharp worst-case depth also for equal-count alternatives.
