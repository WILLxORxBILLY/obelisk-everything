# Odd parity forced by a second use

[Lean](Odd.lean) · [Checks](check.log) · [Enumeration](test.py) · [All move pairs](pairs.json)

The [one-round result](../operand/README.md) classified the cost of realizing a specified rule. Here the rule is left arbitrary and used twice. Odd parity refers to the XOR over four possible initial readings. A history does not visit all four.

## One fixed comparison works for every rule in the original model

Let B(x,y)=1, z=x+y and p=(B(x,r),B(y,r)) for a fixed reference r. On each round the same Boolean f of the current readings selects L for 0 and F for 1. L sends (x,y) to (z,y) and F sends it to (z,x). We require no forecast, reward, activation sequence or prescribed truth table. This menu, its order, the reference and the use of the updated state are assumptions.

After two rounds compare the original left x with the final right. The resulting bit H is zero just when the moves were F then L. Indeed LL finishes on the right at y, LF at z, FL at x and FF at z. Only x pairs to zero with x among the three. This uses x as a mathematical test. Reading it physically requires retaining x or equivalent information.

The F update of the readings is C(a,b)=(a+b,a). It fixes 00 and cycles 01 → 10 → 11 → 01. Hence

    H(p) = 0  iff  f(p)=1 and f(Cp)=0.

The fixed point supplies no such transition. Every nonconstant two-coloring of a triangle has exactly one directed transition from 1 to 0. This proves that H has three ones precisely when f varies on the three nonzero readings. Otherwise H has four. Lean checks the charge identity and triangle argument. The same test after just one round is 1+f. All six nonconstant even rules therefore change from even to odd on the second use. The other six rules varying on the triangle were odd already. The four remaining rules are constant there.

The second-round decision itself need not be odd. For f(a,b)=a it equals a+b. H is odd because the two decisions act on the same evolving pair. The first-round f imposed no preferred response beyond being sensitive to some difference between nonzero readings.

## Why this forces depth in the earlier circuit class

If the final right charge were a single parallel layer of turns on XOR inputs followed by XOR, its coefficients on x,y,r would be affine in a,b. Pairing with x can itself introduce a product through r. This loophole matters. However the actual final right is always in the span of x and y. Test independent triples for all four readings, available in nondegenerate dimension at least four by taking r=d+bx+ay for a nonzero d perpendicular to the live plane. The r coefficient must vanish on every row. Thus H equals the affine y coefficient, impossible with odd parity. For the six nonconstant even rules two layers suffice by composing the earlier parallel constructions. This is a written depth argument for the full charge map. It neither certifies an internal observer nor requires a device to read H.

## Limits and wider check

Bare composition admits an even law forever. Repeated L preserves the right charge. A sensitive counterexample with another menu uses identity and L, choosing between them by the right reading b. Both moves preserve b, so the same decision repeats and two rounds restore the entire starting pair. The first rule here uses the observable b, which vanishes on a nonzero reading fixed by both moves.

The finite checker also covers all six invertible linear changes of two binary slots. Each permutes the three nonzero reading vectors. For every ordered pair A,B of distinct changes and every rule varying on the triangle, it computes the matrix for the two rounds separately at each initial p. Specifically take M=A or B according to f(p), then N according to f(Mp), and keep NM. XOR the four matrices. A nonzero entry is an odd output coefficient, accessible by pairing the corresponding final slot with the opposite original slot.

| Move pairs | Ordered pairs | Rules missed among 12 | Missed among six even rules |
|---|---:|---:|---:|
| Noncommuting | 18 | 0 | 0 |
| Identity and a three-cycle | 4 | 0 | 0 |
| Identity and a transposition | 6 | 4 | 2 |
| Opposite three-cycles | 2 | 6 | 0 |

Thus every nonconstant even rule produces some odd coefficient exactly for move pairs with no common fixed nonzero reading. This finite classification is exhaustively checked in Python. The single fixed witness theorem in Lean concerns only L,F.

Run ./check.sh with an optional built v6 checkout path. Obelisk recovery checks whether the four-entry witness identifies variation on the nonzero triangle. The enumeration uses all 16 rules and independently tests the 30 ordered move pairs against the 12 varying rules.
