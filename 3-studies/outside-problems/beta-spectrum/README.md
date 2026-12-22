# The Four-Phase Theorem

Obelisk · 16 December 2026 · [Interactive 3D experiment](index.html) · [Experiment and transfer proof](Contract.md) · [Checked results](replay.log)

**When products across disjoint cells are fixed, the full memory cost is a binary code calculation.** Choose one phase tᵢ in {0,1,2,3} per cell. Each triple gives a signed equation modulo four. Find a solution with the largest possible number w of odd phases. Then the exact dimension per station is

    β = 2^(2n − w).

The proof permits arbitrary devices under the [existing experiment](Contract.md), including mixed states and different supports at different offsets. The register in the upper bound is one explicit optimal realization.

For the earlier 57- and 247-triple examples, a separate argument settles *every* continuation after removing any one triple. There the cost jumps straight from minimum to maximum. [See the proof and counts](Continuations.md).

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

## The Parity Code Theorem

Let A be the integer coefficient matrix and write t=p+2s for two binary vectors. A parity pattern p is possible exactly when

1. A p vanishes modulo two.
2. For every vector λ in a binary basis of the left kernel of A modulo two, the row (λᵀA)/2 has zero dot product with p modulo two. Compute the numerator over the integers using 0,1 representatives of λ.

Indeed after the first condition, A s = −(A p)/2 modulo two. The second condition is precisely consistency. Thus attainable patterns form a binary linear code C. Maximize Hamming weight over C, then solve once for s. The [calculator](spectrum.py) enumerates at most 2ⁿ=√m codewords after elimination, polynomial in the size of the explicit label universe. The exponentially shorter input consisting of n and extra equations alone has a different complexity.

This also connects the answer to the first boundary. Let E be the space of native alternating forms from [Contract.md](Contract.md), including singular forms. The disjoint pair constraints force all off-cell blocks to zero. Within a cell an alternating block is determined by one bit. Every parity solution gives precisely such a form by the construction. Conversely a form in E has a signed Pauli realization of its product constraints even if singular. Put the odd blocks on Pauli pairs and embed the remaining commuting directions as independent X operators. The dependency equations guarantee consistent label signs by the same sorting argument as in the Native Rank proof. Factoring across disjoint cells now gives the phase equations and recovers the specified bits. Thus

    log₂ β = 2n − ½ max{rank K : K in E}.

The hypotheses matter. [Two examples with identical E and different costs](Continuations.md#the-zero-form-collision-theorem) rule out this last formula for general selections.

## The Missing Qubit Theorem

For n≥2 the attainable qubit costs in this family are **n and every integer from n+2 through 2n**. An attainable pattern with just one even coordinate cannot involve that coordinate in any nonzero row. Otherwise that equation has an odd sum modulo two. The free coordinate can be turned odd, restoring the minimum. For n=1 only the minimum occurs.

Start with the disjoint products. Add t₁−t₂=0, which leaves all cells capable of being odd. Then add t₁+t₂=0. Together they force the first two cells even. Each further equation t₁+tⱼ=0 for j from 3 through n forces one more even cell, leaving the rest free. This realizes the entire list. The [six-cell chain](chain.json) has costs 6, 6, 8, 9, 10, 11, 12 including its starting point. [Before](plates/six.svg) · [After the first jump](plates/eight.svg)

A jump of any size k from 2 through n can also be forced with one final triple. First tie k phases equal using differences, then impose the sum on the first two.

## The Binary Code Realization Theorem

Any homogeneous binary parity checks on h cells can be realized exactly as the possible parity patterns on those cells, with auxiliary cells always even. For each nonempty check allocate a private pair of phases a,b. Require a+b=a−b=0 modulo four. Both phases are equal and either 0 or 2. Use a as a slack variable in the sum of that check. If the original check has even weight add one more slack from a shared pinned pair, making the full row even. Necessity follows by reduction modulo two. For sufficiency set the shared pair to zero, lift the original bits to 0 and 1, and use each private pair to cancel its check's even residual. [Implementation](spectrum.py) · [800 verification cases](verify.py)

Consequently the threshold question for **succinct input with the disjoint products implicit** is NP-complete. Membership follows by giving t. For hardness, use one bit per vertex of a simple graph and h+1 copies per edge of the XOR of the two endpoint bits, where h is the number of vertices. Each copy requires one three-bit parity check. The maximum codeword weight divided by h+1 and rounded down is exactly the maximum cut size. Vertex bits contribute at most h, and pinned bits contribute zero. Thus a cut of size at least k exists iff the dimension is at most 2^(2n−(h+1)k) for the constructed instance. Simple Max Cut hardness is from [Garey, Johnson and Stockmeyer, 1976](https://doi.org/10.1016/0304-3975(76)90059-1). The reduction uses polynomially many cells and extra triples. Materializing every disjoint product would change the input size.

## The Five-Cell Census Theorem

Count distinct raw selections containing the fixed generating triples. Optional triples that repeat an equation still count separately.

| Cells | Fixed triples | Optional triples | Nonzero equation types | Distinct phase solution sets | Qubit costs |
|---|---:|---:|---:|---:|---|
| 2 | 9 | 6 | 2 | 4 | 2, 4 |
| 3 | 54 | 261 | 6 | 15 | 3, 5, 6 |
| 4 | 243 | 5,112 | 20 | 174 | 4, 6, 7, 8 |
| 5 | 1,008 | 85,947 | 60 | 3,713 | 5, 7, 8, 9, 10 |

[Exact integer counts by dimension](census.json) · [Counting code](census.py). Group equal equations up to reversal. An inert triple doubles every count. For each nonzero type of multiplicity g, leave the current solution set unchanged with weight 1 and intersect it with that equation's kernel with weight 2^g−1. Merge identical sets by adding weights. Adding 2 to every phase preserves all equations and parities, so one representative per such pair suffices. Each histogram sums to 2 raised to the number of optional triples. This counts the indicated family, which is a subset of all possible selections.

## Replay and use

Run in this directory with Python 3.9+ and a C++17 compiler. The full check adds Lean 4.36.0 for the local algebra.

    ./check.sh
    ./check.sh --full
    python3 spectrum.py 6 chain.json --include-base
    python3 cost.py 3 2 pair.json
    python3 central.py 3 central16.json

The first calculator uses a JSON list of integer triples. By default it verifies the canonical disjoint products are present. The flag adds them implicitly and thereby specifies the family being studied. The second calculator starts with the stated sharp example minus one triple by one-based index and adds the entire JSON list. It verifies sign consistency against the four representatives using the precomputed certificates. The [third calculator](Continuations.md#calculator-for-other-selections) tries a general central commutator proof from the supplied triples and returns an unresolved status when its checks are insufficient.

Open [index.html](index.html) offline. The six-cell lattice axes encode pairs of parity bits. Color counts odd phases. In the other two views the three coordinates are sorted label addresses, with no physical metric assumed. The controls combine two individually affordable probes. The [plates](plates/) are SVG and 8,200 × 5,860 PNG. Optional browser replay uses Node and Playwright via `node test.cjs`. Set EXPORT=1 for the plates. PW_PATH and CHROMIUM can point at custom installations. [Browser log](browser.log) · [Checksums](SHA256SUMS)

The local algebra is formalized. The dimension argument and representation theory are written proofs. Finite group bounds and censuses use exact executable checks. No universal efficient algorithm for arbitrary triples or publication priority is claimed.
