# Which valuations are forced?

[Lean](Value.lean) · [Axioms](Value.log) · [Native probe](values/Price.obl) · [Controller price table](values/value.json) · [Reproducer](value.py)

## A price order requiring no exchange rates

On a common case set write R ≥ S if R preserves S in [D4][d4]. Consider any future question t and any possible supplementary alphabet M. A repair is a label u into M such that (R,u) preserves t.

**R ≥ S iff every repair alphabet sufficient from S is also sufficient from R for all demands.** The forward implication uses exactly the same labels. For the reverse ask for S itself with a singleton alphabet. Even Boolean tests alone suffice. If R merges x,y separated by S, the predicate “S equals S(x)” is free from S and requires at least one bit from R. The Lean statements dominance and binary_values give these characterizations. The first only needs the target type of S. No implementation costs are assumed. Here “free” means without supplementary labels, not without a decoding circuit.

Consequently every refinement-monotone valuation ranks comparable records in the same weak order. Conversely the monotone binary valuations “does the record cover t?” already witness every failure of that order. Thus no further ranking survives **all** such valuations. Monotonicity is an explicit rationality condition. The semantic preorder itself needs only preservation. With no demanded outcome or positive resource prices there is no unconditional requirement to buy any particular record.

## The exact conditional price and its limit

For finite nonempty cases K(R,T) is the largest number of distinct T values in one R fibre. The [original repair alphabet theorem][repair] proves necessity and sufficiency by local injections. This theorem has a separate proof even though the register's F24 proposal was rolled back. With arbitrary labels and free decoding the minimum fixed width is ceil(log₂ K). No distribution is needed. The [Lean composition lemma](Value.lean) pairs two repairs, so K(R,T) ≤ K(R,S) K(S,T).

There is **no scalar state value whose differences equal all exact binary repair charges**, even on nested refinements. On the four F5 bit patterns (x,y) consider x, then (x,xy), then (x,y). Each strict step needs one bit, and the direct step also needs one bit. An additive potential would give 1+1=1. The Lean proof rules out natural-number unit potentials. The same arithmetic rules out any real-valued potential assigning the same positive charge to each of these steps. This leaves path-dependent costs, inequalities, and scalar models with extra conventions intact.

## The controller itself reverses the preference

Use the [legal-action contract](LEGAL.md). P is depth parity. S identifies only the root with ABCDE and leaves the other states distinct. It is stable because their allowed next letters are disjoint. Both records are nonconstant and reusable. Compare two Boolean demands, depth parity and membership in that merged pair. Both are finite columns of the given distinguishable histories.

| Record | Bits needed for parity | Bits needed for pair membership |
|---|---:|---:|
| P, 2 classes | 0 | 1 |
| S, 230 classes | 1 | 0 |

The second column is a supplementary price under the same cost law as the first. Only the demand changes. Native force returns ambiguity on a fixed record while the requested demand varies. Covers and derive recover the charge from both identifiers. Swift minimum repair requires one extra bit for that two-demand selection problem. No positive preference for either demand follows.

Even two strictly refinement-increasing valuations can reverse this ranking. Give one unit per distinguished unordered pair and an extra 26,566 units for covering one chosen test above. Any strict refinement adds at least one separated pair and cannot lose the bonus. The bonus exceeds the total possible pair count. Swapping the test reverses the ranking. Those valuations witness nonuniqueness, not proposed physical costs.

## A measurable cost of committing to stages

For the nested reusable records constant, parity, depth and identity on the 231 prefixes, the successive alphabet sizes are 2, 5 and 44. Allocating each stage its own minimum fixed width costs 1+3+6 = **10 bits**. Direct identity costs **8 bits**. Starting from parity the direct supplementary alphabet is 124, or 7 bits. These are worst-case fresh labels available from the underlying case. They do not imply that an erased history can be reconstructed later. Nor do they require holding separate stage labels if a code can be replaced.

The script computes the 25 ordered comparisons of five stable records. Swift receives local binary codes meeting the alphabet bound and verifies every minimum within the supplied code bits. The unrestricted lower bound is mathematical. See [raw data](values/value.json).

## If scalar units are added

For cardinality alone, suppose a scalar c(n) is nondecreasing in the number of labels, adds on independent Cartesian products and satisfies c(2)=1. Then it must equal log₂ n. Indeed with j=floor(k log₂ n), the bounds 2^j ≤ n^k < 2^(j+1) give j ≤ k c(n) ≤ j+1. Divide by k and let k grow. These premises fix an ideal capacity price, not a price difference for arbitrary nested records. Integer bits require ceilings. F9's shared change count is a separate stipulation about evaluating expressions. Neither determines the cost of discovery or a conversion to time.

## Replay

From this directory use the [same exports and pinned tools](CONTROLLER.md#replay).

```bash
LEAN_PATH="$build" lean Value.lean | diff -u Value.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B value.py
diff -r values "$tmp"
```

Exit 0. Lean 4.15.0, no sorry. See [printed axioms](Value.log). CPython 3.12.14, about 40 ms inside the process for the price table and native checks.

[d4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md
[repair]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L1734-L1753
