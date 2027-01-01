# Three-stream contact certificate

Run `python3 -B check.py` with Lean 4.36.0 on PATH or set LEAN to the absolute path of the executable. [The script](check.py) is adapted from Blueprint 28. It builds [Contrast.lean](Contrast.lean) in a fresh directory, checks all 35 theorem dependencies and compares the source digest and kernel output to [receipts.log](receipts.log). No Mathlib is needed. Use `--record` only to intentionally refresh the receipt.

The variables $a,b,c$ are the odd lengths of three positive streams, each greater than one. Their sum is $p+2$. In a connected placement with two shared slots, fix B as the centre, with the AB contact before BC. Suppress the two leaf occurrences at the contacts and mark the corresponding B tokens. This leaves $a-1,b,c-1$ letters. Each ordering with those marks recovers exactly one placement at full degree if the two parity tests pass. Marking one B instead represents the single three-way contact.

* `tree_character` and `joint_character` prove the four-term sign expansion of these parity tests. For two marked Bs the double contrast has a minus sign from the B token at the first mark. Before, between and after the marks, the three linear forms are $x=-A+B-C$, $y=A-B-C$, $z=A+B+C$.
* `Polynomial.three_tel` proves the telescoping identity for the complete homogeneous sum on a commutative ring. `Polynomial.frob_three` proves its reduction to $h_{p-2}(x-z,y-z)$ given the Frobenius difference law and cancellation by the three differences. The formal statement assumes those ring properties explicitly. For the paper argument they hold in the polynomial ring over the prime field because the three differences are nonzero polynomials. The cancellation does not require testing scalars at field points. `Polynomial.scale` and `Polynomial.stretch_difference` extract $(-2)^{p-2}$.
* `vandermonde` proves the entire diagonal sum $\sum_{j=0}^n {j \choose s}{n-j\choose t}={n+1\choose s+t+1}$. Here $n=p-2$, $s=a-1$, $t=b-2$. The binomials are defined by Pascal recursion. `residue` proves that twice the scaled diagonal is $-1$ modulo $p$ for every eligible prime triple. This includes proofs of divisibility of the interior Pascal coefficients, the even-entry congruence in row $p-1$ and the base-two Fermat congruence. The prime hypothesis is Euclid's criterion for divisibility of products.
* `tree_residue` and `six_orders` combine the congruences, taking the term identities and individual vanishings as premises. To see the unused-leaf vanishing in the written argument, the single AB comparison ignores C. Interleaving its $c-1$ tokens produces the common factor $\binom{p}{c-1}$. The single BC comparison ignores A. For one three-way contact the double contrast ignores the unmarked Bs, giving factor $\binom{p}{b-1}$.

The proof of the global reduction, formal polynomial coefficient semantics and the bijections between marked words and placements are outside this Lean component. The executable `walk` checks the contact counts directly by branching over the next token and its permitted marks. It uses the parity of the **remaining** unmarked leaf multiplicities, which start even, and the opposite parity of the remaining centre multiplicity, which starts odd. All rows below reduce by kernel computation. There is no numerical input from an external oracle.

| $a,b,c$ | $p$ | Single three-way contact | AB before BC, then reversed | Centre A, both orders | Centre C, both orders | Congruence test |
|---|---:|---:|---:|---:|---:|---|
| 3,3,3 | 7 | 252 | 218, 218 | 218, 218 | 218, 218 | passes |
| 3,5,5 | 11 | 12,100 | 21,556, 21,556 | 11,106, 11,106 | 21,556, 21,556 | passes |
| 3,5,7 | 13 | 60,580 | 110,596, 110,596 | 56,386, 56,386 | 161,166, 161,166 | passes |
| 3,3,5 | 9 | 1,404 | 1,262, 1,262 | 1,262, 1,262 | 2,396, 2,396 | fails |

The test checks that the first count vanishes modulo $p$ and eight times each ordered count is one modulo $p$. The last row shows why oddness alone cannot replace primality in this local lemma.
