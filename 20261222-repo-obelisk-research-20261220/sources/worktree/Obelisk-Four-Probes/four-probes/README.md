# The Identical Distinction Theorem

**A distinction can stay exactly the same while its shortest signed description goes from one row to four.** The two complete rows defining it can also stay exactly the same. Even the presence of a silent row and exact pair balance permit both outcomes.

[Signed readings in 8K](split-8k.png) · [Vector figure](split.svg) · [The two general families](Families.md) · [Lean replay](check.log) · [Finite audit](verify.log)

Write $D_i(t)=D(i,t)$ for an answer. We use the repository's binary comparison of two answers on the same probe,

$$F(t)=D_4(t)\oplus D_{39}(t).$$

One **witness** in the sense of the preceding Obelisk definition is any $t$ with $F(t)=1$. A **representative** is a single original row equal to $F$ at every probe. These quantifiers do different jobs. If $D(a,b)=1$ and $D(b,b)=0$, the probe $b$ already witnesses the distinction. In a triangle with ordinary inequality the remaining vertex also represents the entire disagreement profile. No fourth object is necessary. [Lean](Four.lean)

## The Sixteen Shared Rows Theorem

Take the [twisted example](../balance/audit.py) with decimal labels $i=8u+v$, where $u,v$ are three-bit words. Let $\pi$ cycle $1,2,3$ in that order and fix the other five words. Using binary dot product, set

$$g(8u+v)=u\cdot\pi(v),\qquad D(i,t)=g(i)\oplus g(t)\oplus g(i\oplus t).$$

For the control let $U$ be the same formula with the identity permutation. Define $p(t)$ by its six bits in order from least to most significant. Each entry below is a reading at $t$.

$$p=(D_8,\ D_{16},\ D_{32},\ D_4\oplus D_5,\ D_{39}\oplus D_5\oplus D_{32},\ D_4).$$

This is a permutation, as checked on all 64 indices. Set $C(i,t)=U(p(i),p(t))$. The construction chooses coordinates for the control so that the selected questions have the same meanings. Both tables are symmetric with zero diagonal and a silent row at 0. Every two different rows disagree on 32 probes in each table. For $U$ this follows because the difference is a nonzero binary linear form. A permutation of labels preserves these counts. For $D$ the [kernel calculation](Instance.lean) verifies all inner products.

Exactly these sixteen complete rows coincide in $C$ and $D$.

$$0,\ 4,\ 5,\ 6,\ 7,\ 8,\ 16,\ 24,\ 32,\ 36,\ 37,\ 38,\ 39,\ 40,\ 48,\ 56.$$

Hence both endpoint readings agree on every probe, including all the ones below. In $C$, $p(4)=4$, $p(39)=39$ and $p(34)=35=4\oplus39$. Bilinearity gives $C_{34}=F$. In $D$ no original row realizes $F$. Only the comparisons outside the shared rows and columns can differ. [Lean](Control.lean)

The same contrast works without choosing the control by hand. In *any* silent, symmetric, pair-balanced table the two endpoint bits of a positive pair occur in four equally large classes. This follows by comparing each row with silence and with its partner. A bijection between like classes in two such tables of equal size can fix the endpoints and silence, since those three names already occupy the same classes. The explicit control above preserves more than those two rows.

## The Four-Probe Theorem

In the twisted table the following four probes are external to the pair. Each witnesses its distinction.

| Reading | 5 | 8 | 16 | 21 |
|---|---:|---:|---:|---:|
| Row 4 | 0 | 0 | 0 | 1 |
| Row 39 | 1 | 1 | 1 | 0 |
| Required $F$ | 1 | 1 | 1 | 1 |
| Row 2 | 0 | 1 | 1 | 1 |
| Row 14 | 1 | 0 | 1 | 1 |
| Row 13 | 1 | 1 | 0 | 1 |
| Row 34 | 1 | 1 | 1 | 0 |

Exactly eight candidate rows pass probes 5, 8 and 16. They are 34, 39, 42, 47, 50, 55, 58 and 63. All eight answer zero on 21. The control has the **same** eight candidates after the first three tests. Rows 34, 42, 50 and 58 survive the fourth there, and only 34 survives all 64. The matching patterns for these four probes alone do not establish a global representative.

**Why every choice of three tests fails to refute a single row.** Pick three different nonsilent probes $x,y,z$. Count the rows giving each of the eight answer patterns. Pair balance, symmetry and silence imply every two-coordinate pattern occurs $n/4$ times. Consequently, flipping one bit replaces a cell count $r$ with $n/4-r$. Flipping two bits restores $r$. All patterns of the same parity therefore have the same count.

The silent row supplies even parity. If the target triple is odd, one of the two endpoint triples must be odd. Either way some row has the required parity, so **the precise target pattern occurs**. A silent probe imposes no constraint. A smaller test can be padded to three active probes here. This proof uses no representation size, no coefficient bound and no majority premise. [General Lean proof](Three.lean) · [Concrete theorem](Instance.lean)

In the actual 64-row table even the least successful triple leaves four candidates. The [independent enumeration](verify.log) covers all 41,664 triples. For this pair it finds 224 distinct refutations consisting of four external probes that all read one on the target. Across all 2,016 original pairs, 1,440 have no representative. Each such failure has an external four-probe refutation. That last upper bound is specific to this table.

For a general bare comparison the two-point edge already permits refutation by two probes. Adding pair balance and silence gives the lower bound above. Even those additions give **no uniform upper bound**, as the [unbounded family](Families.md) proves.

## The Split Reading Theorem

The earlier four-term result concerned a different operation. One bit of the original table tells us how to compute it directly. Write $p=D_{32}(t)$, $q$ for bit 0 of $u$ and $r$ for bit 1 of $u$ in the probe $t=8u+v$. Expanding $g$ gives

$$
\begin{array}{c|ccc}
p & D_1 & D_2 & F\\\hline
0 & r & q\oplus r & q\oplus r\\
1 & q & r & 1\oplus q
\end{array}
$$

Indeed $\pi$ is linear on the bottom two bits separately on each half of $v$. On the lower half it sends the two basis words $1,2$ to $2,3$. On the upper half it fixes them relative to 4. For $F$ the two terms involving $g(t)$ cancel, leaving $1\oplus g(t\oplus4)\oplus g(t\oplus39)$. Thus the lower half uses row 2 and the upper half uses the complement of row 1. [Checked identities](Four.lean)

Write $h_i=(-1)^{D_i}$ and $f=(-1)^F$. The table gives $h_{33}=h_1h_{32}$ and $h_{34}=h_2h_{32}$. To retain a row on one half and erase it on the other, add or subtract its partner. This derives

$$
f=\frac{1+h_{32}}{2}h_2-\frac{1-h_{32}}{2}h_1
=\frac{h_2+h_{34}-h_1+h_{33}}{2}.
$$

The rows are orthogonal, so taking inner products fixes every coefficient. All four displayed terms are compulsory in a real linear sum of original sign rows. Their number was never an input. [Lean existence and uniqueness over the reals](Linear.lean)

**None of 1, 2, 33, 34 witnesses this distinction** in the original sense. Both endpoints give identical answers against each of those four probes.

![How the two pairs of sign rows cancel on complementary halves](split.svg)

## The Two-Row Recovery Theorem

For every $i$ we have $D_{i\oplus32}=D_i\oplus D_{32}$, since $\pi$ preserves the high bit. Flipping both endpoint indices by 32 cancels the common change. Thus

$$F=D_4\oplus D_{39}=D_{36}\oplus D_7.$$

Both 7 and 36 are themselves external witnesses. If the only input is a row's single answer at an unknown common probe, any unary Boolean rule is constant, identity or negation. The target assumes both bits. The silent probe excludes negation, and the four tests exclude identity. Two row answers are therefore necessary and sufficient even with arbitrary Boolean decoding. There are 15 alternative pairs besides the endpoints. [Lean](Four.lean) · [Enumeration](verify.py)

If the completed algebra is allowed as a source of questions, $4+39$ names the desired profile directly. That step enlarges the available vocabulary. A name for the result need not have appeared among the original rows.

## Verification

Run **bash check.sh /path/to/obelisk-v6** from this directory. The script uses Lean 4.36.0, a project with built Mathlib (tested at fc4f59e577feb1a4956671bc04ac18aaaf8cd842) and Python 3.9 or later. It compiles six modules and the four preceding dependencies, treats warnings as errors, and compares both finite audits with their saved logs. [Widths](widths.log) · [General inequality](Width.lean)

The two parameterized constructions in [Families](Families.md) have written proofs and finite checks. The universal signed inequality and the concrete minimum in the 64-row example have Lean proofs. The theorem names here are project labels.
