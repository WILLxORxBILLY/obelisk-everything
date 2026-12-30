# Native checkpoint control

[Memory.obl](Memory.obl) executes the constrained receiver on 72 rows.
The [Rust emitter](../examples/native.rs) compares the new checkpoint
with the old receiver before writing any [row](../evidence/rows.json).
The [generator](memory.py) builds the arithmetic using the existing
[Boolean emitter](../../blueprint-width/native/population.py). The old
results feed only equality judgments. No native expression takes a
preselected history.

Use a 13-site register. Read site 6 and draw a length j from 0 through 7.
At that site the contributions for origins 5, 3 and 1 are respectively
[j ≥ 2], [j ≥ 4] and [j ≥ 6]. A uses 1 and 5. B uses 3. Reuse at all
three origins reads A XOR B. Repeat to restore the word.

| Lengths | A | B | Earlier XOR |
|---|---:|---:|---:|
| 0,1 | 0 | 0 | 0 |
| 2,3 | 1 | 0 | 1 |
| 4,5 | 1 | 1 | 0 |
| 6,7 | 0 | 1 | 1 |

The four possible prior filters are none, XOR=0, XOR=1 and both
contradictory values. After restore, either omit a further filter or
require A=0 or A=1. Undo A before a final probe of A or B. Cross these
24 schedules with all-one, all-zero and mixed weights. Each input row
lists weights, prior filter index, further filter index, query index,
number of occupied bins and the two reference pairs in yes/no order.

The program specializes the table above at generation time. It sums both
weights in each class and retains two witnesses per admitted class.
All weights together sum to at most eight, so four wires suffice for
either coefficient. The prior filter gates the class totals. The later
filter and final probe partition them. The least count bit gives parity,
and a nonzero count gives support. The four verdicts use both supports.
Twelve native judgments check the four exact columns, variation of the
four verdict flags, two failed determinations and mutual determination of
the verdict and support pair. Python additionally recomputes the actual
site contributions by iterating individual lengths and compares every
class and both answers. The compacted eight-length experiment and the
four-length interactive witness have different multiplicities.

Run `python3 -B native/memory.py /path/to/obelisk-lang` in the study
directory. Without the path it prints the generated source. The
[raw and checked receipts](../evidence/cert/) document the pinned
compiler's unavailable unused import.
