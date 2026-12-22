# Three rows and any number of columns

This extends the nine-comparison problem to arbitrary width. Give each endpoint of \(K_{3,n}\) any one of \(q\) labels, with repeats allowed. The entry \(x_{ij}\) is 1 when its endpoints differ. A record lists every row parity and every column parity. Its fiber consists of the **distinct tables** giving those answers. Rows and columns have fixed positions.

## Largest fiber and every maximizing record

For \(n\ge 1\) and **every \(q\ge 3\)** the largest fiber has size

\[
M_q(3,n)=\max\left\{
3\cdot 2^{n-1}-2,\quad
1+\frac{3^n+3(-1)^n}{4}
\right\}.
\]

The table gives all maximizers in the original **difference** convention. A consistent record has the same total parity on the two margins. Write \(0^n\) and \(1^n\) for constant column records.

| Width \(n\) | Column parities | Row parities | Maximizing records | Size |
| --- | --- | --- | ---: | ---: |
| 1 | Either | Any consistent triple | 8 | 1 |
| 2 | Any pair | Each row bit equals the XOR of the two column bits | 4 | 4 |
| 3 | \(1^3\) | \(111\) | 1 | 10 |
| 4 | \(1^4\) or \(0^4\) | \(000\) | 2 | 22 |
| Odd \(n\ge 5\) | \(0^n\) | \(000,011,101,110\) | 4 | \((3^n+1)/4\) |
| Even \(n\ge 6\) | \(0^n\) | \(000\) | 1 | \((3^n+7)/4\) |

At width three, one pair of rows can share an even set of matching columns. At width five and above the larger family comes from columns that each match a single row, with three independent choices per column before the row parities are fixed. Width four is the tie.

## Count each record

Encode column \(j\) by its **match set** \(S_j=\{i:x_{ij}=0\}\). Any two nonempty match sets are equal or disjoint. Indeed, they are blocks of the partition of the rows by label. Conversely, any sequence with this property is realizable with at most four labels. Give each distinct nonempty block its own label, give all uncovered rows one further label if needed, and reserve a label absent from the rows if there is an empty column. The row labels use at most three names.

Use equality parities during the proof. Let \(t\) be the number of columns with odd match count, \(d=n-t\), and \(b=t\bmod 2\). The positions of those \(t\) columns are fixed by the record. They are the columns of **even** difference parity. The row match parity vector \(a\) is the XOR of the indicator vectors of the \(S_j\). Convert back to difference row parity by XOR with \((n\bmod 2)\,111\).

There are four consistent \(a\)'s, the triples with total parity \(b\). Call \(b\,111\) the central triple. The other three triples have equal counts by row permutation. The counts below are **per record**, with no factor for selecting column positions or permuting the row triple.

### No odd match columns, \(t=0\)

Every column is empty or a pair. Two distinct pairs intersect, so at most one pair occurs. The central triple \(000\) allows the all-empty table, or a choice of one of three pairs appearing on an even, nonempty set of columns. A noncentral triple specifies its pair and requires odd multiplicity. The two sizes are

\[
L_n=1+3(2^{n-1}-1)=3\cdot 2^{n-1}-2,\qquad 2^{n-1}.
\]

Three labels suffice even when both an unmatched row and empty columns occur.

### All odd match columns, \(t=n\)

Every column is a singleton or the full triple. If a full triple occurs then all columns are full, giving one central table. Otherwise any word of singleton choices works with three labels.

For a word of \(t\) singletons let \(C_t\) count words giving the central triple and \(P_t\) words giving a particular other consistent triple. The empty word gives \((C_0,P_0)=(1,0)\). Appending a singleton toggles one bit. Each new central triple has three noncentral predecessors, and each new noncentral triple has one central and two noncentral predecessors. Thus \(C_{t+1}=3P_t\) and \(P_{t+1}=C_t+2P_t\). The total \(C_t+3P_t=3^t\) and difference \(C_t-P_t=(-1)^t\) give

\[
C_t=\frac{3^t+3(-1)^t}{4},\qquad
P_t=\frac{3^t-(-1)^t}{4}.
\]

The two fiber sizes are \(R_n=1+C_n\) and \(P_n\). They tie for odd \(n\). For even \(n\) the central triple leads by two.

### Mixed columns, \(0<t<n\)

There are exactly three disjoint possibilities.

1. All odd columns are full and all even columns empty. This adds one central table.
2. All odd columns equal the same singleton \(\{i\}\). Even columns may be empty or the complementary pair. All choices use at most three labels. If the number of pairs has parity \(b\), the result is central. The opposite parity gives the noncentral triple with bit \(b\) at \(i\) and the other two bits reversed. For each \(i\) exactly \(2^{d-1}\) choices give each parity.
3. At least two distinct singletons occur. No pair can be disjoint from both, so all even columns are empty. Two distinct singleton blocks already force three different row labels, since the third row can agree with neither. An empty column then requires a fourth label. For \(q\ge4\) these are precisely the nonconstant singleton words. Of the three constant words counted by the recurrence, all three are central for even \(t\), while one gives each noncentral triple for odd \(t\).

Writing \(H=2^{d-1}\), we obtain

| Labels | Central | Each other consistent triple |
| --- | ---: | ---: |
| \(q=3\) | \(1+3H\) | \(H\) |
| \(q\ge4\) | \(1+3H+C_t-3(1-b)\) | \(H+P_t-b\) |

Every consistent record occurs. Summing over the four triples and the \(\binom nt\) column choices gives \(2^{n+2}\) records and the following total numbers of distinct tables.

\[
N_3=4\cdot3^n+2^n-6,\qquad
N_{q\ge4}=4^n+3\cdot3^n-2\cdot2^n-1.
\]

For example, fixing the odd columns gives respectively \(3\cdot2^n-2\) tables at \(t=0\), \(3^n+1\) at \(t=n\), and \(1+3\cdot2^d\) at mixed \(t\) for three labels. A fourth label adds \(3^t-3\) tables for each mixed choice.

## Why no mixed record wins for \(n\ge3\)

In the mixed case the central count exceeds each other count by \(1+2^d\) for three labels. With four or more labels the gap is \(2^d-1\) for even \(t\) and \(2^d+1\) for odd \(t\). The four-label central count bounds all mixed counts from above. It equals

\[
G(t)=\frac{3^t}{4}+3\cdot2^{n-t-1}+\frac14
\]

for odd \(t\) and \(G(t)-3/2\) for even \(t\). The function \(G\) is convex on \([1,n-1]\), so its maximum is at an endpoint. For \(n\ge3\) we have

\[
L_n-G(1)=3(2^{n-2}-1)>0,\qquad
R_n-G(n-1)=\frac{3^{n-1}}2+\frac{3(-1)^n-9}{4}>0.
\]

Thus every mixed record falls strictly below \(\max(L_n,R_n)\). The first term wins at \(n=3\) and they tie at \(n=4\). For \(n\ge5\), \(3^n>6\cdot2^n\) gives \(R_n>L_n\). For \(n=2\), all three values of \(t\) have central count four and smaller noncentral counts. For \(n=1\), the three row answers specify the entire table. Converting the triples back to difference parity proves the classification.

## Direct finite check

For \(q=3,4\) and \(1\le n\le8\), forming every table from the available column masks for each row labeling, deduplicating and grouping by parity gives the counts below. Every individual record agrees with the formulas, including inconsistent records of size zero.

| \(n\) | Tables at \(q=3\) | Tables at \(q=4\) | Largest at either \(q\) | Number attaining it |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 8 | 8 | 1 | 8 |
| 2 | 34 | 34 | 4 | 4 |
| 3 | 110 | 128 | 10 | 1 |
| 4 | 334 | 466 | 22 | 2 |
| 5 | 998 | 1688 | 61 | 4 |
| 6 | 2974 | 6154 | 184 | 1 |
| 7 | 8870 | 22688 | 547 | 4 |
| 8 | 26494 | 84706 | 1642 | 1 |

The following Python function reproduces the independent enumeration in equality coordinates. Its keys encode the row triple as a three-bit mask and the column parities as a tuple.

~~~python
from collections import Counter
from functools import reduce
from itertools import product
from operator import xor

def census(n, q):
    tables = set()
    for rows in product(range(q), repeat=3):
        masks = {sum((x == y) << i for i, x in enumerate(rows))
                 for y in range(q)}
        tables.update(product(masks, repeat=n))
    return Counter((reduce(xor, w), tuple(bin(s).count("1") % 2 for s in w))
                   for w in tables)
~~~
