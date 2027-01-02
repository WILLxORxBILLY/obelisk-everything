# Report 26 · Can seven shared products answer two fives?

[Report 25 at 340595953](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3405959537786e39bca0db024bb2e4d667b35519/new/fork-beal/after/price25) · [Full-bank atlas](atlas/index.html) · [Shift explorer](atlas/shifts.html) · [Replay ledger](README.md)

## 1. What is settled

The unrestricted price for two five-site classes remains **4,453 or 4,454**. We exhibit 4,454, prove an all-input identity for the actual program, and rule out new families of possible savings. The most useful negative result is that **joint distinguishability alone cannot prove that seven products are too few**. Even fourteen free linear readings suffice on the two axes. There is a layout where all fourteen are needed after linear recombination, yet seven products cannot possibly decode it.

| Statement | Status |
|---|---|
| Full bank with 4,454 products | [Attained on all $2^{40}$ inputs](native/README.md) |
| A specific substitution costing 4,453 | Passes every cross-site pair projection in the calibration. [Fails on exactly $2^{38}$ legal inputs](native/alias.log) |
| Seven residual products if either axis has projected paid rank five | [Impossible even with arbitrary dependencies](saturated/README.md) |
| Seven if six products have free operands | [Impossible by a four-indicator obstruction](corners/README.md) |
| Seven on the second fourteen-reading layout | [Impossible for every decoder using those linear readings](probes/README.md) |
| Any seven on any readings, or unrestricted improvement at any size | Open |

## 2. Source, admitted cases and price

Use the historical [December 21 governing test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md), sections 2.1–2.4 and 4.1. [Report 24's solver](../bank24/core/README.md) starts with 44 admitted histories. The empty record first collides at 0,3. Current sign agrees and a continuation separates. The unique smallest repair among the seven installed comparisons uses 1,3,5,6. The four resulting taps $a,b,c,d$ yield all sixteen cells $a+2b+4c+8d$. Current sign is $q=a+b+c+d+bc(a+d)$. The native force, derivation, reuse and compilation checks and the [Report 25 regression](previous.log) preserve the original four actors. The sixty pulled-back questions have differences spanning the thirteen local contrasts V including the taps.

[Two-call route](../bank24/FUTURES.md) and [calibration](native/five.py) give five copies of column 11 and five of 14 including the terminal. Each site varies independently. Require all squarefree products of the row answers on one common vector of local futures per request. Use one shared bank with affine output readout. Each binary `change` costs one. A paid output may be used anywhere later. Unit, bit XOR and fan-out are free. No comparison rule or gate has been added.

Each factor of the demand has a basis of unit, 65 contrasts and the XOR Q of five signs. [Common-future factorization](../bank24/FOUR.md) gives the tensor product. Its dimension 4,489 less the forty taps and unit gives $L=4,448$. The continuing record distinguishes $16^{10}$ states since each tap is obtainable from future differences. This fact alone prices no nonlinear formation.

The [native program](native/TwoFives.obl) pays 90 for local completion, 4,225 for cross-class contrasts, eight for the shared diagonals and 131 to finish. [Force evidence](native/certificate.json) distinguishes free, infeasible and forced cases and confirms the pair of class signs derives their joint product. [Symbolic replay](native/symbolic.log) checks all 4,488 nonconstant basis outputs and finds wire rank 4,495 including the unit. The six excess directions belong to this implementation.

## 3. What any saving would require

Restrict to the union of the two axes by holding the other class at zero. Give all local contrasts away. Only the two separate class sums remain in the projected demand modulo these free functions. An excess t above L can add at most t other independent directions. Chronologically removing dependent products therefore leaves at most $2+t$ products, with common masks on earlier products across axes. This is the [projection argument](../price25/PAIR.md). One may restrict further to cells 0,5,13,12,14,10. There the free local functions vanishing at zero are even masks, and the sign singles out 13. Report 25's [unrestricted lower bound](../price25/SLICE.md) needs at least seven residual products.

For 4,453 to work, after this compression the following conditions must hold together.

1. Exactly seven independent products survive. Both axis projections have rank **six** modulo local free readings. Saturation at five would make the opposite sign affine on an inhabited slice with at most four equations.
2. At least two products must take earlier paid values in their operands, even allowing triangular changes of representation. At least one must have **two independent** earlier masks. The [corner theorem](corners/README.md) uses disjointness and a signed identity. All sixty remaining candidate triples in the only nonempty first screen fail the fourth-indicator test.
3. In the free parts of the fourteen operands, neither attained axis image can contain a ten-dimensional linear flat or an eight-dimensional linear flat plus an independent six-label block. See the [support obstruction](zero/CAP.md).
4. Some nonzero output parity cancels the last product. This limits its free operand rank to twelve before final affine correction. The [shift theorem](probes/README.md) makes this a test on a proposed record. On the second fourteen-reading layout **all three** parities fail that requirement.

A further [tail obstruction](saturated/README.md#5-two-redundant-tail-positions-with-a-free-optimal-prefix) deals with selected optimal five-product sublists. These are necessary tests. An arbitrary seven-product axis solution would still need realization on the full joint bank at the original excess. The [exact unrestricted search](../price25/EXACT.md) is finite, with no practical runtime guarantee here.

## 4. The all-size results

For two classes of sizes $k\ge\ell$ the [diagonal construction](../price25/CODES.md) has price
$$L+k+\lceil\ell/2\rceil-2,\qquad L=(13k+2)(13\ell+2)-1-4(k+\ell).$$
Each of the following separately forces this bill as a lower bound on a competing program.

* The larger axis has projected paid rank k. The [proof](saturated/README.md) permits arbitrary numbers and placements of nonpivot products.
* Each compressed product has at least one free operand after normalization. The [three-mask proof](corners/README.md) permits arbitrary depth.
* The larger axis has an attained linear flat of dimension $2k$ in the free operand readings, or a flat of dimension $2k-2$ through zero plus an independent copy of the six labels. The [proof](zero/CAP.md) allows arbitrary decoding of the readings with free affine corrections.

Two ingredients are useful beyond these tests. On any inhabited slice cut out by d free readings, computing the h-site sign still needs at least $h-d$ products. [Lean](formal/README.md) and the [representative argument](saturated/README.md) also cover nonzero right sides. [Integer residues](zero/README.md) give an independent zero-slice proof and a [mixed determinant test](zero/MIXED.md).

In the other direction, on the union of axes with $5r$ sites per side the [fourteen-reading construction](probes/README.md) uses $14r$ probes. Thus demanding $15r$ from information alone fails by at least r. For those particular readings each nonzero output parity still requires all $14r$ after linear recombination. Cancelling the last shared product proves a lower bound of $7r+1$ on any decoder for them. For $r=1$ the eight-product obstruction is exact as a test against seven. We have no eight-product decoder for that layout. The full construction uses different readings.

## 5. Scope

The sharp remaining issue is how a choice of free parts and a triangular sequence of paid products can meet the necessary tests **simultaneously**. The proof eliminates a universal probe-count argument and several program classes. It establishes neither a cheaper unrestricted circuit nor general optimality. Integer weights are proof coefficients. The two-axis probes are mathematical restrictions on supplied legal records. None of these calculations retrieves a historical execution, issues a new physical comparison or gives a complexity-class separation.
