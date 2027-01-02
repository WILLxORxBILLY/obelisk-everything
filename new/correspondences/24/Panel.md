# Exact comparison budget for the shared 15-command panel

## 1. What is forced

[Core XX and XXI](Sources.md) express a paired grade by $(a,b)$ on three cells, physically $(a,a\oplus b,b)$, with root $(6,0)$. A commanded grade is allowed when $B_g(a,b)=B_g(6,b)=1$ for g in E,U and $\eta_E(a,b)=\eta_U(a,b)$. The 16-bit vectors of the fifteen commands and the root must be independent. Indeed the actual continuation is root plus command by F18. Adding the root back to each row is an invertible row operation. Pairing with the unknown through the nonsingular crossed form $B_g(a,b')+B_g(b,a')$ preserves rank. A missing independent direction gives a same-read twin.

Charge the calls of [Cost](Cost.md) to implement the tensor product of the fifteen quarter turns on independent inputs. Leave endpoint 9 untouched in each cell. The menu is identical across charts, but evaluation and physical wiring may be separately prepared once the chart is specified. This is the same hypothesis under which Core XXI prices separate chart factories. We also price the case of independently adversarial chart choice per row.

The raw 9,216 candidates and their rank thresholds reproduce Core XXI, with nullity k now replaced by **actual comparison count** $c=k/2-1$. The three-cell k is the sum of the three endpoint weights. With one chart fixed for all commands, the exact minimum worst-chart full budget is **38 comparisons**, versus 40 for the previous explicit panel. For an independent chart per row the minimum sum of row maxima is **40**. The first panel below attains both. The second attains a stronger all-budget guarantee when the chart is fixed.

| panel | E | U | sum of maxima | maximum row | changed placements | signed library pulse upper bound |
|---|---:|---:|---:|---:|---:|---:|
| Core XXI |40|36|40|4|4|363|
| balanced |38|38|40|4|4|281|
| uniform |38|38|44|6|4|277|

The last column prices a **different** implementation, conjugating a seed from the original seventeen supplied signed rotation types. The direct factory may instead build each joint turn through the comparison rule without using that library. No pulse optimality is asserted.

## 2. What is supplied

The three cells, dictionary of reachable physical ports, phase frames, disjoint uses, coherent orientation and chart-specific routing are hypotheses. No superposition of charts is free. A single unknown input interrogated fifteen times, arbitrary promotion of a chart bit into a coherent physical switch, or pricing one long product on the same data would be different questions. An element of a logical operator algebra is not itself a pulse.

## 3. Minimum repair and the whole budget curve

Both new panels use the first thirteen rows in [sign.txt](sign.txt). Complete balanced with rows 16,17 and uniform with 14,15. Each line lists a, b, seed, then the chronological common conjugations. The first ten costs are (2,2). The next three are (2,4),(4,2),(4,4). Balanced adds two (4,4) rows. Uniform adds (2,6),(6,2).

The following thresholds include the compulsory root. [panel.py](panel.py) enumerates the exact menu directly from the original B, eta and endpoint tables, without a rank oracle.

| threshold | eligible | rank |
|---|---:|---:|
| max ≤2 |64|11|
| max ≤4 |1,264|16|
| sum ≤4 |64|11|
| sum ≤6 |92|13|
| sum ≤8 |1,560|16|
| identical endpoint supports |1,024|12|

Thus at most ten independent added rows have cost two in both charts, at most twelve have total cost at most six. Full joint cost sum is at least $10·4+2·6+3·8=76$ and the maximum is at least 38. Independent row pricing requires $10·2+5·4=40$. The identical-placement bound requires four changes.

**Exact strong converse across chart choices.** Given budget m in each chart, let q be the largest integer from 0 to 15 such that $m\ge b(q)$, where
$$
b(q)=2\left\lceil\frac{2q+(2q-25)_++(2q-27)_+}{2}\right\rceil.
$$
Then the best worst-chart squared Choi fidelity, optimized over all admissible panels and allowed factories without catalysts, is $2^{q-15}$. The uniform panel achieves this simultaneously for all m.

Proof. To afford q cheapest rows on each side, the two sets overlap in at least $l=(2q-15)_+$ indices. Every row costs at least two per appearance. Above this $4q$ baseline the common rows cost at least $2(l-10)_++2(l-12)_+$ more by the rank bounds. Divide by two and round up to even since all costs here are even. This proves the bound on b. The sorted cumulative prices of uniform in **each** chart are
~~~text
q       0  1  2  3  4   5   6   7   8   9  10  11  12  13  14  15
b(q)    0  2  4  6  8  10  12  14  16  18  20  22  24  28  32  38
~~~
These attain every bound. Apply the tensor-product fidelity theorem. The cheapest subsets may differ across E and U. Dropping a turn means using identity in that factor of the approximation. A partial fidelity does not certify exact acquisition of the 16-bit label.

[sign.py](sign.py) checks all seed paths forward and back with the Core XX crossed cocycle, using double turns to correct literal signs. [panel.txt](panel.txt) includes the explicit twins upon each deletion and the 65,536-vector enumerations. [Native](E.obl) [fixtures](U.obl) provide direct F18 checks on root, seed and turn calculations.

## 4. Next irreducible reduction

A common word need not imply common contact wiring. Balanced achieves both exact prices with four chart-dependent placements. Implementing these placements coherently under an unknown chart while keeping the reference phase and all private records under control remains a separate physical requirement.
