# Same cost, same nonlinear coefficients, same size at every record

**New finite promise counterexample.** Even all three data together can coexist with exact prefix recovery in one panel and an entire hidden prefix cube in another. The proof uses the [shared products with one factor omitted](../README.md).

Fix $k\ge2$ and $n=3k$. Use $n$ unit clauses in fixed order with signs $x=(a,b,c)$, three consecutive $k$-bit words. Add one tautology on a fresh variable. There are $2^n$ distinct formulas. The unique extendible prefix is $a$, with two completions. These are the actual sign bits of the formula encoding. Let $Y_i$ be the conjunction of all signs except the $i$-th. Expose $n$ bits via either panel

$$
P=Y+(b,c,b+c),\qquad Q=Y+(c,a,a+c).
$$

Both cost exactly $2n-3$ changes because the modifications are free and invertible given the original inputs. The two lists of output polynomials agree coefficient by coefficient at every degree at least two. In particular the top probe matrix is the same identity.

## Exactly equal sizes, including the record labels

Write $A,B$ for the respective linear parts. Each has as image the words with even parity in every triple of corresponding coordinates, and is exactly $2^k$ to one there. Now $Y=0$ except at the all-ones input and its $n$ single flips. At the all-ones input both linear values are the same, and both are modified by the same all-ones vector.

Consider the three flips in any one triple. Relative to the common linear value at all ones, the three linear changes in that triple are

| Panel | Flip a | Flip b | Flip c |
|---|---|---|---|
| $A$ | 000 | 101 | 011 |
| $B$ | 011 | 000 | 101 |
| $P$ | 100 | 111 | 010 |
| $Q$ | 111 | 010 | 100 |

The last two rows add the unit vector at the flipped position. The multiset of removed labels agrees, and so does the multiset of inserted labels. Other triples are unchanged. This proves exact equality of integer counts at each label.

## Opposite prefix behavior

At $P=0$ the cases with $b=c=0$ exhibit every $a$. In $Q$ the ordinary records have even parity in each triple and their middle block is $a$. The single-flip records have one odd triple identifying the affected triple. The three values in its table are distinct, so the flip is identified. The all-ones record input gives odd parity in every triple, distinct since $k\ge2$. Thus every attained $Q$ record determines $a$. At the same label zero the two prefix supports have sizes $2^k$ and one.

This example compares the high coefficients of the individual panel readings. Products of panel readings and the masked target moments can distinguish these panels. The restricted formula family explicitly displays the prefix. The construction does not address all promised encodings or establish a complexity separation.

## Finite checks

[EqualMass.obl](EqualMass.obl) uses the full 64-case sign cube for $k=2$. Nine paid steps construct the common bank. The two final XOR changes of coordinates cost zero. Four coverage judgments confirm that each of the two prefix coordinates is recovered by $Q$ and each fails recovery by $P$. [shift.py](shift.py) checks all native columns against the formulas, all labelled sizes, the high coefficients by subset inversion and the prefix supports for $k=2,3,4,5$. [Receipts](verify.log) include 13 individual reversal controls. [Raw export](exports.log) passed with the [independent dependency](../../../standard/README.md#unedited-native-certificates). As in [the neighboring replay](../README.md#reproduction-and-scope), the tracked Lean export omits the single unused import to allow separate checking without that module. To reproduce with the same dictionary objects and the separate rebuilt dependency on `LEAN_PATH`, use

```sh
set -eo pipefail
python3 -IB shift.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
/path/to/obelisk-lang certify EqualMass.obl /tmp/EqualMass.lean
sha256sum /tmp/EqualMass.lean
```
