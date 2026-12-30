# Two-site arithmetic regression

[Two.obl](Two.obl) checks the twelve draws in
[`connected_four_cells`](../../blueprint-width/tests/two_site/mod.rs). Start with
both sites clear. At draw i, lengths 0, 1 and 2 flip the first 0, 1 and 2
sites and carry weights 1, i and 1. Each ordered history contributes one
to the count and the product of its weights to the mass.

The 48 cases run from `t1c0` to `t12c3`, with four destination cells per
draw. The cell number is the bit at site 0 plus twice the bit at site 1.
The native outputs are `count0` through `count19` and `mass0` through
`mass35`, low bit first. The last four rows give

| Row (zero-based) | Cell | Count | Mass |
|---:|---:|---:|---:|
| 44 | 0 | 132861 | 11136787200 |
| 45 | 1 | 132860 | 10897286400 |
| 46 | 2 | 132860 | 10897286400 |
| 47 | 3 | 132860 | 10657785600 |

## What runs where

[two.py](two.py) enumerates the ordered lengths separately for every draw
number. The parity of the number of nonzero lengths gives site 0, and the
parity of the number of twos gives site 1. The initial cell 0 has count
and mass one. The generator supplies each case with the draw number, the
previous totals at cells x, x XOR 1 and x XOR 3, and the expected next
totals at x. Each case gets its own inputs. The cases do not pass state
between rows.

The evaluator computes the two sums using the
[existing circuit emitter](../../blueprint-width/native/population.py)
for XOR (`other`), AND (`change`) and ripple carries.

    count = countFrom0 + countFrom1 + countFrom3
    mass  = massFrom0  + i × massFrom1 + massFrom3

The four bits of i enable shifted copies of `massFrom1`. The total
count is at most 3¹² = 531441 and the total mass is at most
3 × 4 × … × 14 = 43589145600. Each enabled contribution and partial
sum is nonnegative and bounded by the corresponding total, so the
20-bit and 36-bit additions are exact here.

Two Force judgments compare the computed words to the enumerated
answers on all rows. Two more require the fixed count and mass at row
44. As a negative control, flipping only the low input bit
`massFrom0B0` at row 44 failed both mass judgments while both count
judgments still passed. The judgments check the supplied finite cases.
Their scope excludes the generator and the implementation in Rust.

## Replay

From `new/blueprint-probes`, with the sibling `blueprint-width` tree and
the [December 21 evaluator](../../blueprint-dec21/README.md) available,
run

```sh
binary=/tmp/dec21-native/target/debug/obelisk-lang
python3 -B native/two.py --check "$binary"
```

This checks the source bytes, all four judgments and all 48 output
pairs against enumeration. Running `python3 -B native/two.py` without
arguments writes the generated source to standard output.

## Continuous native execution

[Chain.obl](Chain.obl) takes the four possible initial words as four cases.
It computes the entire twelve-step history of the four cells, wiring
each step directly to the next. Only the initial one-hot state, the
fixed multipliers, and the two final assertion constants enter this
circuit. No intermediate total is supplied. For each track each cell sums
the old cells at x, x XOR 1 and x XOR 3, with the middle term scaled by i
only on the mass track. The four cases allow an additional translation
test. Changing the initial word by a mask shifts the final and all
intermediate output indices by the same mask.

Run `python3 -B native/chain.py "$binary"` to compare the generated source
and all 192 intermediate and terminal pairs with the enumeration oracle.
The two native judgments concern the final 00 cell from seed 00. Python
checks the other outputs separately. [Native log](../evidence/chain-native.txt)
