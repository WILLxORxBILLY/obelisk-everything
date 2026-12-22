# The Phase Separation Theorem

For n≥2 fix the disjoint-cell products described below. Write H(S) for the subgroup of phase solutions in (Z/4)ⁿ. Under arbitrary further compatible triples there are precisely three cases.

* If all solutions are even in every coordinate, every future has the maximum cost.
* If the maximum number of odd coordinates is one, keep just the position of that unique possible odd coordinate.
* If the maximum is at least two, keep the entire subgroup. Distinct such subgroups have distinguishable futures.

Any two inequivalent selections have a common separating continuation of at most **n−1 triples**, each involving at most four cells. [phases.py](phases.py) constructs it. The direct method below also handles n=2. For n=1 the universe is empty.

The underlying Four-Phase Theorem gives β=2^(2n−w), where w is the maximum number of odd coordinates of a feasible phase vector. Its earlier proof is reproduced below for context.
## What is assumed

There are n cells with m=4ⁿ labels in V=F₂^(2n). Write each label as n base-four digits from the least significant end. The three nonzero digits 1,2,3 are called X,Z,Y. They initially denote questions. The Pauli matrices will enter only in a construction. The native comparison B adds the binary cross products over cells. A triple is {a,b,c=a+b} of three distinct nonzero labels with B(a,b)=0. A selection of triples imposes consistent zero-offset products in addition to the fixed calibration for every offset.

Require the disjoint products, meaning that questions with disjoint cell supports must multiply to the question at their sum on the zero support. It suffices to include one particular set of m−1−3n triples. For each label supported on at least two cells, split off its lowest occupied cell and require that product. These include every pair of single-cell letters in different cells, so different cells commute. Induction factors each label into its single-cell letters. This proves all other disjoint products. The condition can also follow from other triples. The calculator checks this particular generating set unless the user explicitly includes it by convention.

## Reading an equation

Choose any order (a,b,c) of the triple. At each cell the three digits are either all zero, two equal nonzero digits and one zero, or a permutation of (1,2,3). Use a coefficient of zero for the first two cases. Use +1 for cyclic order (1,2,3), and −1 for reverse cyclic order. Require

    Σᵢ aᵢ tᵢ = 0   (mod 4)

where aᵢ here denotes the coefficient. A different ordering of the triple changes at most the overall sign. Compatibility makes the number of nonzero coefficients even. Every signed row of positive even support is realized by one compatible triple. At positive entries choose the first two digits as 1,2 and at negative entries as 2,1. Elsewhere put zeros and form the third label by XOR.

### Why four phases suffice

Use the [transfer argument](Contract.md) on the occupied zero-offset support. The observables are involutions, the chosen triples multiply to identity and all m labeled operators are linearly independent. Let X,Z,Y be the single-cell involutions at one cell. A cell is active if it occurs with nonzero coefficient in some equation. For an active cell its ordered local triple product in such an equation equals the inverse of a product of operators on other cells. It therefore commutes with every operator at that cell. It also commutes with all other cells because it is a product on this cell alone. Cyclically rotating a product conjugates it, and reversal inverts it. Thus T=XZY is central and each nonzero contribution is T or its inverse.

From T central and Y²=I we get T²=(XZ)². Conjugation by X inverts (XZ)² while fixing T², so T⁴=I. Also XZ=T²ZX. The [Lean check](Phase.lean) proves these three identities from associativity, the identity, the involutions and centrality. Joint eigenspaces of the active T's therefore have phase values i^t with t in Z/4. The equations hold on each such sector. On an even phase sector the cell letters commute, since X and Z commute and Y=ZX T. On an odd sector X and Z anticommute.

### Lower bound

Refine each phase sector by simultaneous eigenvalues of the letters on its even active cells. These letters commute with everything restricted to that sector. All labeled operators preserve the refinement. If a resulting block has dimension d, p odd active cells and u inactive cells, at most 4^(p+u) different matrices up to scalars occur there by the product factorization. Its matrix space also has dimension d². The inactive cells can all be assigned odd phases in the arithmetic system, so p+u≤w. The span on this block has dimension at most

    min(d², 4^(p+u)) ≤ d·2^(p+u) ≤ d·2^w.

Sum over the blocks and use the independence of m labels to get m≤D·2^w. This argument makes no assumption about matrix sizes or commutators inside an inactive cell.

### Attainment

At an odd phase use one qubit with X and Z the standard Pauli matrices and Y chosen so XZY=i^t I. With the usual Pauli convention choose −Y for t=1 and +Y for t=3. At an even phase use two qubits with X and Z realized by independent commuting Pauli X operators on distinct qubits. Use their product for Y when t=0 and its negative when t=2. Every requested triple multiplies to identity by the equation and hence has commuting factors. This uses w+2(n−w) qubits.

The underlying Pauli coordinates form an injective linear map of the label space. Every required offset character therefore extends to a linear functional on the ambient symplectic space and is implemented by a Pauli shift. Use the maximally entangled state, transposed detectors on the second station and that shift on the first station. Normalized trace orthogonality verifies every moment as in [Contract.md](Contract.md). This attains the lower bound.


## Proof of future separation

Write wt(t) for the number of odd entries. Call a phase vector visible here if

* wt is positive and is different from n−1, and
* when wt is one, all even entries are equal.

Visibility is a property of a phase vector before any equations are imposed. The highest weight over any solution subgroup equals the highest visible weight it contains, taking the empty maximum to be zero. A solution with one even entry leaves that coordinate absent from every row by parity, so it can be changed to odd. If the maximum is one, its odd coordinate is likewise absent from every row and all other entries can be set to zero. This case cannot occur for n=2.

Every visible vector t can be tested individually up to the symmetries t↦−t and t↦t+2·1. Both symmetries preserve the allowed equations. Build the following common probe.

1. Tie the odd coordinates to the first odd one by sums or differences according to their signs in t.
2. Divide the even positions into the zeros and twos of t. In each nonempty group tie each other coordinate to its first by a sum. If a group contains at least two positions, choose a largest one and add a difference between its first two. This forces that group even.
3. If both groups are present there are at least two odd positions. Choose two of them and sign their terms so their target sum is 2 modulo four. Add both group representatives with positive coefficients to this row. When one group is already forced even, this equation forces the other even too. If both are singletons, add a second copy of the equation reversing just one of the two even-position coefficients. Subtraction forces that position even, then the first equation forces the other even.

The ties leave the odd-position group either entirely odd with the prescribed relative signs or entirely even. In the latter case its two chosen terms sum to zero, so all remaining positions are still even. In the former, any two even groups must take opposite even values. Thus every positive-weight survivor is t up to the two symmetries. There are wt(t)−1 ties in step 1, and exactly n−wt(t) other rows. Empty groups require no equations. The all-odd case uses step 1 alone.

If t belongs to just one input subgroup, applying this probe yields weight wt(t) there and zero on the other side. Conversely equal visible parts remain equal under intersection with any further equations and give the same maximum. This proves the test.

To recover the three cases, a subgroup of maximum weight one cannot have two distinct odd positions across solutions, because summing them would give two odd positions. Its visible part depends only on the unique position. For maximum at least two, the visible vectors generate the subgroup. For n=2 the only nonterminal possibility contains an all-odd vector. For n≥3 a vector of weight n−1 can be turned into an all-odd vector by changing the unused even position, then recovered using the visible unit vector there. Thus in all cases with maximum at least two take a visible solution u of weight at least two. Every even vector e in the subgroup is the difference of u+e and u, both visible. A weight-one solution is an even vector plus a visible unit vector at its unused position. This supplies all remaining vectors.

## Computation

For an n-cell row list, `separate(n,S,T)` expects signed rows as input and returns a common list of actual label triples with the two resulting dimensions, or None. The [counts](phases.json) were checked independently by iterating partitions beginning with the current costs and refining by every single-equation successor until stable. The first refinement distinguishing two states measures the shortest continuation length. Counting keeps one representative of each pair t,t+2·1, since all permitted rows have even support. A solution subgroup always contains the all-zero and all-two vectors.

| Cells | Reachable phase spaces | All even | Maximum one | Minimal records | Worst shortest probe |
|---|---:|---:|---:|---:|---:|
| 2 | 4 | 1 | 0 | 4 | 1 |
| 3 | 15 | 1 | 3 | 15 | 1 |
| 4 | 174 | 5 | 4 | 170 | 3 |
| 5 | 3,713 | 21 | 25 | 3,673 | 2 |
| 6 | 150,592 | 137 | 126 | 150,336 | 3 |

The [size bound](Size.md#the-half-square-theorem) shows why the number of records cannot in general be made small just by keeping current cost or parity rank.
