# Clean signed recovery has a higher price

The [joint fault board](https://github.com/WILLxORxBILLY/obelisk-everything/blob/63d61ad024ff21806a6f0e07f2515deccda819a0/new/joint-acquisition-frontier/REFERENCE-FAULT-PRICE-20270101.md) obtains the net target sign with three children despite one other sign error. Its example leaves the third partner indistinguishable from its child. Here is the sharp price to repair everything.

**Theorem.** Use the installed E or U bank with its calibrated H volume. Permit $k$ actual positive binary product births, both parents retained. A parent may be an earlier child. Every added role persists unmodified until the terminal read. Distinct live births on the same parents are allowed. At the read, grades agree with the known roster. Relative to its initial values the target has arbitrary sign change and at most one other resident has changed sign, including any child. The entire promised residual set is possible. Observations are invariant current products. Corrections are addressed changes and discharge is by a genuine inverse with the same current parents, with a trusted suffix.

Then **seven children are necessary and sufficient**, including for adaptive closed tests. On either actual bank **five fixed binary product reads** attain the information lower bound. Two nontrivial local sign changes suffice in the worst case and are necessary if every resident must be correct before its release and a change affects one register only. This gives 16 usable roles and a separated structural bill of $22+14+0,1,\text{ or }2$, meaning 36, 37 or 38 actions, plus the refusal and five reads. This is a terminal residual model. A shared causal corruption of several children during their manufacture is a different error set.

## Lower bound including chained births

Take the old five-axis relation as row zero. For each birth append one row marking the two parents and that child. The rows are independent by the newest child coordinate and span the kernel of the grade matrix by dimension. This proof applies even when children become parents. The sign change seen by any closed product is a linear combination of these syndrome rows. All reordering constants are known. Write $c_i$ for the column of role $i$, $t=7$. The complete possible syndromes are
$$\theta c_t + c_j,\qquad \theta\in\{0,1\},\quad j\ne t\ \text{or empty},\quad c_{\rm empty}=0.$$
They must all be distinct. Otherwise two promised worlds differ by a grade character. The same continuation acts equivariantly in both, including future signed closes, and all invariant replies match. The eight original roots are a basis, so a nonzero character cannot fix their restored signed values. This also rules out bypassing diagnosis by selectively releasing apparent matches.

In particular every column is nonzero and columns are distinct. Count the $3k$ incidences in the birth rows alone.

1. At least four are spent on H. Otherwise at least two H roles have only the old relation, hence coincide.
2. There are $4+k$ non-H columns including the target. They have zero old row. At most $k$ have weight one since each unit vector can occur only once. They therefore consume at least $k+8$ incidences.
3. Thus $3k\ge k+12$. Equality at $k=6$ would use every unit column and all other non-H columns would have weight two. If the target has weight two it equals a sum of two non-target unit columns. If it is itself a unit, its birth row contains two further entries. Each weight-two non-H column containing it would give the same forbidden sum with another unit. If neither further entry is non-H, both are H with exactly this single birth incidence, since the four H incidences at equality are on four separate axes. Those two H columns coincide. All cases contradict injectivity.

Equivalently when all units occur and no excess over weight two occurs, either the target is a forbidden sum, a non-H column is the target plus another unit, or two H columns collide **at the equality budget**. The Lean arithmetic lemma `Clean.lower` uses the resulting exclusion of simultaneous saturation. In applying it if the H count is larger than four one can use the strict incidence inequality directly. No distance estimate assumes independent child errors in the triangular relation basis.

## Explicit construction

Birth rows in order 1 through 7 use these zero-based physical addresses. Child $i$ occupies slot $8+i$. The fourth and fifth E children at grade 136 are distinct occupations, each with the same ordered parents. An implementation that coalesces their storage violates the error model.

| Bank | Parent pairs | Four-bit weight of relation rows 0 through 7 | Fifth query |
|---|---|---|---|
| E | 02, 04, 35, 37, 37, 46, 78 | 1, 2, 4, 8, 7, 10, 15, 13 | row 4 |
| U | 03, 07, 12, 24, 27, 45, 67 | 1, 2, 4, 8, 7, 10, 12, 14 | row 2 |

All pairs hit. Assign each slot the XOR of its incident row weights. The labels in address order are

```text
E     6  1  3  5  11  9  14  0  12  2  4  8  7  10  15  13
U     6  9  5  3  11 13  15  0   1  2  4  8  7  10  12  14
```

Each is a permutation of 0 through 15. The target has label zero. For each of four positions take the single closed product of all slots whose label has that bit. The grade is zero because this support is a sum of relation rows. Multiply in increasing slot order and XOR out the faithful baseline. These four actual reads yield the locator label of the other changed role, zero for none. Read the fifth row's product, which includes the target. Subtract the known contribution of the located error, obtaining $\theta$. [repair.txt](repair.txt) gives the five ordered supports and raw baseline signs. They are fixed for all 256 original orientations by character covariance. These are four products of length eight and one of length three. A binary-fold evaluation without sharing uses 30 multiplications for the five reads, plus sign extraction and classical processing. It would be incorrect to count 35 factor accesses as five local pairwise contacts.

At $k=7$ there are 32 possible answers, which forces five binary queries even with adaptivity. Retain their five bits as a reversible diagnosis record, if needed. With fixed control and reversible cleanup to identical initial values from all these states, at least 32 exterior records are necessary unless other accessible side information distinguishes them. Reporting just $\theta$ and discarding the location loses that information. Correct the located non-target if present and the target iff $\theta=1$. Close all seven children in reverse order. Then undo installation, silent update and original birth. [repair.py](repair.py) checks all 16,384 signed cases and the reduction of every legal gate history under both net changes. [decoder.py](decoder.py) generates native five-query decoders on all 64 bank/diagnosis combinations. The decoder wiring depends only on the calibrated bank. The selected corrections use the measured bits.

## Why the cheaper panel cannot do this

Take the three children with partners 36,67 and N, where N is 8 or 11. The target row pattern has three ones so majority reads it with one corrupted answer. For a single residual flip of N versus a flip of its own child the entire invariant record agrees. The difference is a grade character restricting to just those two roles. Flip the child in both worlds and every witness will close. The original eight differ at E root 3 or U root 2. [repair.py](repair.py) checks all characters needed for this example and executes both returns. The native `alias` pair checks the corresponding identical product signs. This separates diagnosis of the sign, release of a junction, signed return of all roots, and actual issuer identity.
