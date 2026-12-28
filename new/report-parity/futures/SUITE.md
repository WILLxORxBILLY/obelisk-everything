# Fifty comparisons at one sign sensor

[Download the test list](suite.tsv) · [Lean theorem](Suite.lean) · [native sensor routes](native/SENSOR.md)

In the minimum order-separating family, **50 yes/no crossing comparisons decide interchangeability**. The same 50 work with only one sign-sensitive gap. Fewer cannot suffice, even with adaptive choice based on earlier yes/no results. This statement prices a particular comparison, defined below. No procedure for selecting a physical history is assumed.

## How to read the list

Read the two digits of each gap as site names, including leading zeros. Use the [same right turns](README.md) throughout. The first three columns give $x,y,a$. Pick either sign for each input and use the same signed inputs on both sides. The checked instance uses zero names. Form

$$L=R_a(R_y x),\qquad U=R_{R_a y}(R_a x).$$

The fourth column is their common unsigned output. Choose one of the two suffix protocols, identical on both sides. Compare the two final observations for equality. This single bit is the answer for that row.

| Output | Rows | Fixed trajectory, stop after the indicated prefix | Shortest direct route |
|---|---:|---|---|
| 01 | 22 | Empty | Empty |
| 12 | 16 | 02 | 02 |
| 13 | 8 | 02, 03 | 03 |
| 14 | 4 | 02, 03, 04 | 04 |

All routes arrive over 01. Take a view that distinguishes its two readings. The view elsewhere is arbitrary. Each turn carries opposite readings to opposite readings, so the resulting bit detects exactly whether the original two signed endpoints agreed. The [sensor experiment](native/SENSOR.md) illustrates why individual signs may vary while comparisons stay correct.

A single unequal pair proves failure of full transport. In the present family this also rules out product symmetry transitive on gaps, by the [earlier symmetry classification](../makers/SYMMETRY.md). If all 50 pairs agree, [Suite.fifty](Suite.lean) proves full transport. [Threshold.transitive](Threshold.lean) then gives genuine symmetries between any two gaps. The sign naming can be changed without affecting the test. A sensor on any other gap works after relabelling the six sites.

## Why these 50 suffice

[SuiteData](SuiteData.lean) is the list in four-bit gap coordinates. [Mask.represents](Mask.lean) constructs an XOR-linear evaluator on row masks for every allowed table. Applying it to the row mask returns the actual error bit. [Eliminate.certificate](Eliminate.lean) checks that every nonzero crossing form reduces to zero using the 50 listed forms. The other lemmas there prove reduction preserves the evaluator whenever it vanishes on the list. [Suite.complete](Suite.lean) combines both implications. This proof checks the chosen rows directly and needs no trust in the search algorithm.

## Lower bounds and scope

Order separation leaves 60 independent bits. The reference table and independent changes of sign names on the 15 edges give exactly $2^{10}$ tables with full transport. Indeed the change on a triangle is the sum of its three edge changes. The kernel consists of the $2^5$ assignments of the form $w_{ij}=u_i+u_j$ with $u_0=0$, by looking at triangles through 0. [Normalization](Normalize.lean) proves there are no other tables passing every crossing.

One test compares the two signed endpoints after any fixed common suffix under the given view. Its unsigned output is known in advance. It is either uninformative or tests the vanishing of **one** linear form in the 60 correction bits. Along the all-agree branch of any exact adaptive comparison procedure, $k$ queries leave at least $2^{60-k}$ assignments. All $2^{10}$ symmetric assignments are among them. Thus $k\ge50$ is necessary. In particular the bound does not price a query that returns both raw readings, a combined verdict on many triples, or access to the table entries themselves.

**Turn counts.** Suppose the sensor sees a sign only at 01. Count extra suffix turns per side of the comparisons, summed over separate preparations. At most 22 independent equations are directly visible at one gap. Therefore at least 28 extra turns are needed. The direct column attains 28.

For prefixes of one fixed actor sequence, pulling 01 back through successive prefixes gives successive equal or incident gaps. Indeed a single turn pulls it back to itself or an incident gap, and the preceding unsigned permutation preserves incidence. Thus the first one, two and three prefix outputs, starting with the empty prefix, give connected sets with ranks at most 22, 38 and 46. The [rank check](logs/suite.txt) covers all such sets. To collect 50 independent tests one must spend at least

$$ (50-22)+(50-38)+(50-46)=44 $$

extra turns per side, counting how many tests must cost at least one, two and three turns. The fixed column attains 44. Its earlier silent actors could be skipped if allowed to vary the trajectory, as the direct column does. The lower bounds do not include state preparation or execution of the two original crossing histories. They do not assert the experiments are available in a single evolving run.

The two turn lower bounds use independent finite rank computations. The comparison lower bound is the dimension argument above. Lean proves the sufficiency of the actual list for both routes and checks their costs. The native program checks the four suffixes on the reference example.
