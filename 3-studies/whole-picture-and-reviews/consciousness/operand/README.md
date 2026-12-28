# Must a comparison feed another comparison?

[Lean identities](Operand.lean) · [Enumeration](test.py) · [Checks](check.log) · [Obelisk trials](recovery.json)

**The full charge update can require nested comparisons even when its entire observable history admits parallel comparisons within each round.** This sharpens the [activation study](../activation/README.md). A lookup of one bit, the charge representing a disagreement profile, and the actual use of a result as an input are different claims.

## Representation and use

With the completed alternating binary pairing, B(x+y,r) = B(x,r) XOR B(y,r). Every disagreement profile therefore has a representative. Its answer at any probe can also be calculated by comparing the original inputs separately and adding the answers. More generally B(x+y,r+s) is the XOR of the four original cross-comparisons. Repeating this expansion removes arbitrary nesting of XOR combinations in comparison arguments. A system can keep comparing original charges, or store every answer without routing it back. Even unlimited duration alone gives no necessity of reuse.

## Exact criterion for the two-move model

Hold a reference r and take B(x,y)=1. Put z=x+y, a=B(x,r), b=B(y,r). A rule f on two bits sends (x,y,r) to (z,y+f(a,b)z,r). We ask for the full charge output on all live triples in a nondegenerate binary comparison space of dimension at least four. The operations are XOR and turns T_q(t)=t+B(t,q)q with no constants, free reuse of wires and no extra nonlinear logic. Depth counts layers of turns **within one update**. Across rounds both systems feed their outputs forward.

Write D(q,t)=T_q(t)+t. A layer is parallel if all its turn inputs are XORs of original charges. Then the full output is realizable in at most one layer exactly when

    f(00) XOR f(01) XOR f(10) XOR f(11) = 0.

Necessity follows because the pairing of any two fixed XORs of x,y,r is affine in a,b. Every output coefficient of a parallel network is therefore affine. The coefficients are unique for independent triples, and all four readings occur on such triples. Take r=d+bx+ay for any nonzero d perpendicular to the live plane and outside it. The coefficient of x in the right output is f. An affine function has even parity on the square.

Conversely even parity means f=c+ua+vb. Put t=ux+vy and k=u+v. The two parallel differences

    D(z+r,t) + D(r,t) + k r + (k+c) z = f(a,b) z

give the required increment. Indeed B(t,z)=k and B(t,r)=ua+vb. For odd parity, add the indicator of 01 to f to obtain an even rule. Compute that rule in parallel and add back the indicator times z via D(z,D(r,y)). Thus each of the eight odd rules requires and admits two layers. This is a written proof with Lean checks of the parity criterion and specific circuit identities. General Boolean logic could instead multiply raw answer bits downstream. No physical lower bound outside the circuit class is claimed.

## The hidden case

| Readings | Nested increment D(z,D(r,y)) | Parallel increment D(z+r,x) + D(r,x) + r |
|---|---|---|
| 00 | 0 | z |
| 01 | z | z |
| 10 | 0 | 0 |
| 11 | 0 | 0 |

The nested coefficient is b(a+b). The parallel coefficient is 1+a. The earlier delayed trajectory 11 → 01 → 10 → 10 visits only rows where the charges agree exactly. Even at 00 the resulting triples (z,y,r) and (z,x,r) are related by a common turn about z, which fixes z and r and swaps x and y. All three pairings remain unchanged. At 00 either move stays at 00. Consequently every later reading agrees, including adaptive tests of a single current triple by the [internal observer](../../charge-observer/README.md). This covers histories of those readings without stored old charge references or access to intermediate wires.

In fact **every two-bit rule has a parallel counterpart with identical reading histories**. If the parity is odd, change only its value at 00. Parity becomes even. Every rule updates the readings to (a+b,b+f(a,b)(a+b)), so the change at 00 is invisible forever. No other row can be changed without altering some next reading.

## How to make reuse testable

Prepare 00 and keep the original x independently. One comparison of x with the new right charge gives 1 for the nested circuit and 0 for the parallel circuit. This distinguishes the two implementations. Establishing the lower bound from experiments also requires the full update specification on the four independent inputs, or equivalent evidence and circuit restrictions. The witness alone does not certify arbitrary internals.

Run ./check.sh with the built v6 checkout as optional argument. The enumeration verifies all 16 constructions on 1,920 live four-bit triples each and the two activation circuits on 129,024 live six-bit triples. Obelisk checks six rounds on the smallest plane and the retained probe at 00. The unbounded history claim follows from the update identity above.
