# A single comparison for the intrinsic bit on five roles

Take five reached expressions in any connected start with the extra dimension. Promise that they are connected to each other by positive paths within the five, and their combined row against the **whole** start is zero. Give them positions 0 through 4 in any order. Keep the original values for use as actors. Start a moving value at position 0.

Apply these twenty actors in time order.

```text
1 0 2 3 2 4 3 2 4 2 0 1 2 3 2 4 3 2 4 2
```

Compare with the original position 0. **That reply is the intrinsic bit**, including with repeated entries. If the five internal rows are distinct, fifteen turns suffice.

```text
1 0 2 3 4 1 4 3 2 0 1 0 2 3 4
```

For example in the complete five-name start, the list A, B, C, D, E has total ABCDE and gives one. The list A, AB, BC, CD, D has total zero and gives zero. Each position in the latter meets its two neighbours on the cycle. The word is the same on both lists. Original positions need to remain available. No intermediate answer, new actor or test of the ambient table appears in either expression.

## Verification

Global silence implies every internal row has even weight. On five positions, the six comparisons among the first four determine the remaining four by parity. In the resulting graph every non-isolated component has at least three vertices. Hence absence of isolated positions is equivalent to connectivity. [FiveTables.lean](../FiveTables.lean) checks the resulting 38 tables, including 28 with distinct rows. It computes in row masks, using $v\gets v+v_i M_i$ at position $i$. Both words give length plus edge count modulo two in their stated domains, with 16 positive tables. The [general argument](../COMPILE.md#consequence-for-the-extra-bit) explains why this is the intrinsic answer for length five. The tests do not establish the global silence promise from internal data.

[Five.obl](Five.obl) uses original dictionary turns on the complete five-name start. [five.py](five.py) enumerates every ordered list of five distinct reached profiles with silent total there. All 20,160 lists reduce to the 28 internal tables. Each has a representative with A first. The program spells out the fifteen-turn computation once per table. The bridge [FiveRows.lean](FiveRows.lean) checks the uniform word, the comparison against position zero, the silent mask totals and the result against their common coefficient. This native example covers the shorter word. The twenty-turn check uses Lean on row masks. Both witnesses were found by searching role words. No minimality claim.

[2 judgments, 2 reversals, 17 dependency reports](five.log) · [fresh replay](../logs/native.txt) · [export caveat](../INDEX.md#native-replay). Run `python3 -IB five.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u five.log -` with Lean 4.36.0 on PATH.
