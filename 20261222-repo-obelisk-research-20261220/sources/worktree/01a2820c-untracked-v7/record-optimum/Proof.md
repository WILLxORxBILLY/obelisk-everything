# Three qubits on eight charges

This proves [the stated law](README.md) under exact private basis readback. All sums over adjacent pairs in quadratic forms count both orders. The binomial factor 28 counts available displacements, not oriented edges.

## 1. The finite extremal problem

Let N=128 and x range over even strings. For a visible branch f including the report g, let p(f|x) be its probability. Under exact readback the output supports for distinct x are orthogonal in each f. Indeed a correct-guess effect has eigenvalue one on its own support and zero on each other one. Thus at most eight x occur, even for many hidden Kraus operators.

Make a row v_f on errors by putting v_f(x⊕g)=√(p(f|x)/N) and zero elsewhere. Each row lives on one parity. The squared mass at layer j summed across rows is T_j by the public law. For the adjacency A of distance two, the pair score is at most Σ_f v_fᵀ A v_f. To see this, stack the Kraus images of x for the branch. A binary reader is a contraction on the output tensored with identity on the hidden index. The modulus of its pulled-back entry is bounded by the product of the two stacked lengths. Average over x and sum over displacements.

Conversely take any nonnegative rows of support size ≤8 on individual parities with the prescribed layer masses. Permute coordinates uniformly, retaining the permutation as part of the row label and dividing amplitudes by the square root of the number of copies. Total squared mass at each error y is then exactly ν(y)=t^|y|(1−t)^(8−|y|). For each row v and compatible g use one Kraus operator

    |x⟩ ↦ v(x⊕g) |index of x⊕g in the support⟩,

zero if absent. Summing over v gives the prescribed public probabilities and summing over g gives trace preservation. The columns within each branch are orthogonal. The private reader inverts the index. For every requested swap keep its complete pairs with the original phases and assign a fair sign to unmatched levels. Summing over g turns the aligned entry for shift s into Σ_v Σ_y v(y)v(y⊕s), independent of x. Permutation symmetry makes it independent of the pair. Thus the quadratic bound is attained, even for the worst entry. This argument uses unlimited classical side information.

## 2. A certificate for all supports

Write B=I+A. Look for positive z_j satisfying, on each allowed support,

    vᵀ B v ≤ Σ_y v(y)² / z_|y|.                              (1)

Summing and subtracting one gives the desired upper bound. Odd layers have z=1/8, so the complete graph and Cauchy–Schwarz suffice. Every nonzero equality row there uses eight equal entries forming a clique.

For even layers we need only the two line segments in reciprocal prices

    (9,9,9,9,9) → (44,4,12,4,44) → (72,0,12,4,44),

in units of 1/72 and layer order 0,2,4,6,8. The final point is only a limit. The first segment has b=s. The second has s=1/18 and 0<b≤s.

### Compression preserving the public histogram

For i<j, pair words that differ by swapping coordinates i and j. Sort the larger amplitude toward pattern 10. Each layer keeps its multiset of amplitudes. Fixed words have identical interactions with the two members of a pair. Within a pair the quadratic expression is invariant. Between two pairs, same-side distances are two smaller than opposite-side distances. For any kernel nonincreasing in even distance, sorting both pairs in the same direction cannot decrease the form. The gain when the orders disagree is the kernel difference times the product of the two absolute amplitude differences per orientation. See [sorting](Price.lean).

Repeat until stable. Each strict step decreases the amplitude-weighted sum of occupied coordinate indices, and only finitely many permutations occur. A stable support is closed under moving any one to an earlier empty position. A smaller such support can be extended to size eight by repeatedly adding a minimal missing word in a weight layer. Extra entries are zero. This uses no translations that change the public weight histogram.

### Finite arithmetic

[supports.py](supports.py) generates every layer ideal by adding a word only after all predecessors occur. Removing a maximal word proves completeness by induction. It combines layers to total size eight, giving 593 distinct even supports. For endpoints a,b from the integer list above and u≥0 let z=(a+u b)/(72(1+u)). On a support S, write Z=diag(z_|y|). Every leading principal determinant of

    72(1+u) I − diag(a_|y|+u b_|y|) B

is computed as a polynomial by signed expansion over column subsets. The sign for adding column j counts earlier chosen columns greater than j. These determinants have the signs of the corresponding leading minors of Z⁻¹−B by positive row scaling. The integer checks give nonnegative coefficients for all 9,488 polynomials across the two segments. The first seven leading minors are strictly positive for positive prices, including the endpoints used. Thus the first seven pivots are positive and the last Schur complement is nonnegative. The endpoint b is tested by leading coefficients, or by continuity. This proves (1) for real amplitudes on sorted supports and hence for every nonnegative physical row before sorting.

The script also checks exactly which full determinants vanish. On the open first segment only the four sorted cliques are singular, with weight counts 1+7, 3+5, 5+3, 7+1 on consecutive even layers. At the common endpoint one more support is singular, the weight-four words

    J = {15,23,27,29,30,39,71,135}

in integer mask notation. On the open second segment J remains and the 3+5 clique on weights 2,4 drops out. At uniform prices only cliques give equality. Each kernel is one-dimensional by the leading minors. Every tight clique has vector proportional to z on its vertices, since their z sum is one. On J two vertices are universal, with two disjoint triangles among the other six. Its B-eigenvector for eigenvalue 6 is (3,3,2,2,2,2,2,2). The squared norm is 42. This explains the price cap z₄≤1/6.

## 3. Matching the histogram

Use the z in [the formula](README.md). D is strictly increasing in s, being the derivative of

    (T₀+T₈)/(1−7s) + (T₂+T₆)/s + 5T₄/(1−3s).

At s=1/8 the derivative is 448(1−t)^8(1−r²)^4. To see where the cap becomes active, put X=r²+r⁻². After dividing by (1−t)^8 r⁴, D(1/18) is

    7(X²−2)/(1−7/18)² − 28X/(1/18)² + 1050/(1−3/18)².

This upward quadratic is negative at X=2 and has exactly one root above two. As t increases from zero, X decreases to two. The unique switch is just above t=1/23. The exact brackets are in [law.py](law.py).

Write s₀=2r/(1+14r). For r≤1/22, s₀≤1/18 and the chosen s is 1/18. For larger r, s≤s₀. Indeed if s₀≥1/8 there is nothing to check. Otherwise at s₀ the terms 7T₀/(1−7s₀)² and T₂/s₀² cancel. There T₆/s₀² divided by T₄/((1−3s₀)/5)² is (1+8r)²/250≤1/10 for r≤1/2. Hence D(s₀)>0. This proves the two segments cover the stated z.

Let p_j=T_j/z_j². A star here means the eight one-bit neighbors of a center of weight j. These neighbors form a clique in the distance-two graph. Give the row entries √m_j z on the respective layers, where m_j is a scale, not a probability. It contributes j m_j to p_{j−1} and (8−j)m_j to p_{j+1}. The odd error layers are filled by even centers. Set m₈=0 and solve

    m₆=p₇/2,  m₄=(p₅−6m₆)/4,  m₂=(p₃−4m₄)/6,  m₀=(p₁−2m₂)/8.

Nonnegativity follows by factoring out 64(1−t)^8. The remaining values for m₆,m₄,m₂,m₀ are respectively

    4r⁷, 14r⁵−6r⁷, (56r³−56r⁵+24r⁷)/6,
    r(1−r²)(1−4r²/3+r⁴).

For the even layers use

    m₁=p₀,  m₇=p₈,  m₃=(p₂−7p₀)/3,  m₅=(p₆−7p₈)/3.

Here m₃≥0 since b≤s₀, and m₃=0 when b<s. Also m₅≥0 since s≤1/8 and T₆≥28T₈. The unfilled squared mass at weight four is

    M = T₄ − 5 z₄² (m₃+m₅).

When b=s this is (5/3) z₄² D(s). It vanishes at every interior stationary choice. When b<s, m₃=0 and p₆/p₄=(2/5)r²(z₄/s)²=(18/5)r²<3/5, so M>0. Thus M is positive precisely for 0<t below the switch. Whenever positive it can be filled by √(M/42) times the J eigenvector because z₄=1/6. Every row used is tight in (1). Permutation averaging and the construction in section 1 prove attainment. The rational [encoder replay](encoder.py) rounds s from above and uses J for any tiny remainder, checking every error probability and shift directly against the independently bracketed upper bound.

## 4. What equality forces in the physical instrument

All inequalities from the actual pair entries to (1) must saturate in every nonzero branch of any optimizer. Sort that branch. The resulting vector lies on the kernel list above, so all eight levels are occupied. Sorting keeps the multiset within each layer. If the sorted result is a clique, the original support was also a clique, since a missing edge between strictly positive entries would give a strict loss relative to the complete form. Any eight-clique consists of all neighbors of a single word. To see this, translate one vertex to zero. The remaining seven pairs intersect pairwise. Without a common position three such pairs form a triangle and a fourth is impossible.

If the sorted result is J, the original support consists of eight weight-four entries in ratio 3,3,2,2,2,2,2,2. Its adjacency eigenvalue is 5 on this vector. Indeed the row inequality at z₄=1/6 holds for all positive perturbations on this support, so differentiating at equality gives the eigenvector equation. Each 3 must see total neighbor weight 15, the sum of all other entries, so both are universal. The graph is connected and every nonadjacent pair is at distance four by the two-step path through a universal vertex.

In either case each input support in the eight-dimensional register is one-dimensional by orthogonality. In a Stinespring description each nonzero branch vector thus has form

    √p(f|x) |level_x⟩ |environment_x⟩.

Every adjacent pair must attain the modulus bound for its reader. Consequently the two unit environment states have inner product of modulus one. Connectivity forces a common environment ray throughout the branch. Absorb individual phases into the levels. This proves that conditional on the visible flag the branch is a single coherent filter up to an output isometry. This conclusion uses arbitrary hidden Kraus operators at the outset.

Define the available contrast on a specified pair by the trace distance, i.e. ½‖Λ(ρ₊)−Λ(ρ₋)‖₁ for the opposite relative signs. The best sign decoder attains this bias. Under the equality conditions the branch contribution is exactly √(p(f|x)p(f|y)). For a fixed shift one decoder can attain all those entries by disjoint swaps. In a clique there is no contribution beyond distance two. In a J row the ordered nonadjacent quadratic form divided by its mass is

    18²/42 − 1 − 5 = 12/7.

The total mass of J rows is forced to be M, because every other tight row contributes the same layer ratios used in section 3, and the four even clique coefficients are determined by layers 0,2,6,8. Thus **every optimal encoder** has mean available weight-four contrast (12/7) M / 70, and zero at weights six and eight. Symmetrization attains the mean simultaneously as a common weight-four visibility. Individual unsymmetrized encoders need not distribute it equally.

Above the switch the branch supports alone imply Λ(|x⟩⟨y|)=0 for every distance greater than two. The conclusion is about the entire stored output, including classical flags. No later quantum operation on it can undo that equality of states.
