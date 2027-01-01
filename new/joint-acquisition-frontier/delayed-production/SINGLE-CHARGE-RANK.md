# Sharp minimal charge-sector rank for a single relational Toffoli
2027-01-01 UTC. Follow-up to [one-turn distributed gate](ONE-TURN-DISTRIBUTED.md). Written all-size proof and independent enumeration of finite historical forms. No new physical or native-interpreter claim.

## Theorem
Let V be a nondegenerate binary alternating space of dimension D=2m, q a quadratic refinement of its form B. Require the two actor code grades s,d and four target grades x00,x01,x10,x11 all to be pairwise distinct and satisfy q=1. Require that the one issued total F18 turn T_a(x)=x+B(a,x)a, with a=s or d, preserve the actor and act on the two target bits as Toffoli. Then:
- Minimum dimension is exactly **six**, for either type of quadratic refinement.
- For D>=4 let Q=|q^{-1}(1)|, K=2^(D-3). The exact number of ordered labelled six-profile codes is
```
Q (2^(D-2)-1) (K-2)(K-3) K .
```
The rank-two case permits no such code.

### Necessity and sufficiency
The false control s must commute with every target: since s is nonzero its positive turn is not stationary. The active control d must commute with x00 and x01, hit x10 and x11, with x11=x10+d. Since s commutes with both x10 and x11, B(s,d)=0. Both actor grades have q=1 and are distinct, hence linearly independent. Conversely precisely these relations suffice. Charge of x11 is q(x10)+q(d)+B(x10,d)=1+1+1=1.

For fixed s with q(s)=1, s-perp contains 2^(D-1) grades; translation by s flips q within this hyperplane, since B(s,x)=0. There are 2^(D-2) q=1 grades there, one of them s. Thus there are 2^(D-2)-1 choices of d. In D=2 this number is zero.

The two independent constraints B(s,x)=B(d,x)=0 give a linear space of dimension D-2. Translation by s again flips q there. Exactly K grades have q=1; of these, s and d are disallowed as target labels. Ordered distinct x00,x01 have (K-2)(K-3) choices. For D=4, K=2, no silent target is available. For D>=6 this count is positive. The true-control hit set is the affine coset B(s,x)=0, B(d,x)=1. It has dimension D-2 and is also paired by translation by s, so exactly K choices of x10 have q=1. Each x10+d is distinct from x10, remains in this same coset and has q=1; all four operands are distinct from the silent grades and both actors. Multiplying gives the formula. The argument works for either quadratic type; no assumption on its Arf sign enters except Q. One turn is optimal; zero does nothing.

## Historical exact checks
| Form | q=1 grades | Ordered actor pairs | Ordered six-profile codes |
|---|---:|---:|---:|
| rank four, canonical q(e_i)=1 |6|18|0|
| actual rank six, rows 36,20,11,4,2,1 |36|540|129600|
| actual rank eight, rows 22,41,73,134,97,146,148,104 |120|7560|210470400|
| canonical rank six q(e_i)=1 |36|540|129600|

Rank-six witness s=1,d=2; target (8,11,16,18). Rank-eight alternate witness s=1,d=7; target (8,14,32,39). Every entry q=1. All ordered actor pairs checked by explicit enumeration (8,658 across four rows), with exact counts of the silent and hit sets for every pair. Actual bank availability and physical write permissions are not established merely by the vector chart.

## Why this changes the synthesis
A classical three-bit nonlinear reversible gate already exists in rank six without leaving a single charge sector, with exactly one relational update and no external Boolean product. It is unavailable at rank four under the same distinct-label contract. The proof uses only binary otherness/charge/combinatorics, plus the supplied nondegenerate form and total F18 law. This is a finite local resource theorem, not a claim that an arbitrary quantum program is one contact, nor a physical realization. Distinct actual sources, coherent preparation and routing, control over amplitudes, and the ability to issue the contact remain independent.

The 34-turn 261-bit machine in [Correspondences 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md) supplies a reusable routing baseline. The immediate target is to compose this exact local code into that architecture without paying the saved calls in preparation or moving the entire data register, and to explicitly test the scale/coherence and continuity constraints in the [cross-platform synthesis](../FEEDBACK-SUBSTRATE-SYNTHESIS-20270101.md).
