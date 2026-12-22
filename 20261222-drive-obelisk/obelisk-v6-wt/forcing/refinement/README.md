# When can repeated copies be cancelled?

**The exchanges alone fail at a fixed label. There is an exact combinatorial repair.** Permit a proof after uniformly copying the contents of each bracket and the label. This identifies precisely the differences that vanish under some whole number of repetitions. It gives the least enlargement of the original equality in which common repetitions cancel.

The proof of this equivalence uses integer exchanges throughout. No real-valued detector, distance, ordering of the records or probability rule is required. The extension is a choice about when two presentations count as the same.

## The proposed bridge

> An equality proved after copying every record and the label over the same nonempty finite set holds before copying.

In the [signed record construction](../bridges/README.md), $H$ fills a whole slot both ways, or erases each filled slot in turn and reverses the sum. The existing move is

$$
[x+y]+[x-y]\ \longleftrightarrow\ [z+Hx]+[Hy].
$$

A word $D$ is a finite signed sum of brackets. Write $D\in R_z$ if it is an integer combination of the moves at label $z$, viewed as left side minus right side. This already permits adding and cancelling identical surroundings. It does not permit dividing by a repetition count.

There are two places to copy. For instance,

| Operation on $D=[a]-[b]$ | Result | Label |
|---|---|---|
| Repeat the comparison | $[a]+[a]-[b]-[b]$ | $z$ |
| Copy the records within it | $[a+a]-[b+b]$ | $z+z$ |

Call the second operation $L_n$ for a finite set with $n$ elements. The elements never have to be ordered. The integer is bookkeeping for their multiplicity. In general $L_n[v]=[nv]$.

**[Main theorem](Whole.lean).** For every label and every word,

$$
\boxed{\quad
\underbrace{\exists n>0,\ L_nD\in R_{nz}}_{\text{one finite refinement proves it}}
\quad\Longleftrightarrow\quad
\underbrace{\exists k>0,\ kD\in R_z}_{\text{some repetition vanishes}} .
\quad}
$$

Call this relation stable equality. It contains the original moves and is preserved and reflected by every positive uniform copying. If a repeated difference is stably zero, the difference is stably zero. Every extension of the moves allowing cancellation must contain stable equality. Every extension accepting the proposed bridge must also contain it. These two inclusion results specify exactly what the bridge costs. [Minimality for cancellation](Whole.lean) · [Minimality for copying](Passage.lean)

## How many copies are necessary?

Given that $kD\in R_z$, let $N(k)$ be the least positive number of internal copies guaranteed to work **simultaneously for every label and word**. [The sharp bound](Optimal.lean) is

$$
N(k)=
\begin{cases}
k & k\text{ odd or divisible by }8,\\
2k & \text{otherwise}.
\end{cases}
$$

A factor works uniformly exactly when it is divisible by $N(k)$. A particular comparison can be cheaper.

| Repetitions $k$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 12 | 16 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Least guaranteed internal copies | 1 | 4 | 3 | 8 | 5 | 12 | 7 | 8 | 24 | 16 |

**The first failure.** Take $z=2\,\mathrm{is}$ and $D=2([\mathrm{is}]-[0])$. Then $2D\in R_z$. Copy every record twice. At the new label $4\,\mathrm{is}$ the reading $(a-b)^2+2t^2$ modulo $16$ respects every exchange, using the four signed counts $(a,b,s,t)$ in name order. It gives the copied difference value $8$. Four internal copies work, and every successful factor must be divisible by four. [Counterexample](Factor.lean)

**Why no finite menu works.** At $z=k\,\mathrm{is}$ take

$$
D=2\big([\mathrm{is}+\mathrm{both}]-[\mathrm{both}]-[\mathrm{is}]+[0]\big).
$$

Its $k$ repetitions vanish. Its internal copies vanish exactly at multiples of $k$. Thus an allowed family of factors suffices for all comparisons precisely when every positive integer divides some member. Even unlimited compositions from a fixed finite menu fail. If their product is $B$, the witness with $k=B+1$ escapes every composition. A single growing family does work. Copy over all permutations of an arbitrary finite set, since every multiplicity divides some factorial. [Family criterion](Optimal.lean) · [Permutation sets and finite menus](Passage.lean)

## Why the equivalence holds

Let $F_z(v)$ stand for the class of $[v]-[0]$ under the original exchanges. The output group may still contain elements killed by repetition.

1. The exchange gives the parallelogram identity and $F_z(nv)=n^2F_z(v)$. For $B(x,y)=F_z(x+y)-F_z(x)-F_z(y)$, the same recurrence gives $B(nx,y)=nB(x,y)$. None of these steps divide an equality. [Recurrence](Inside.lean)
2. Every move at $nz$ already holds at $z$. If the copied word vanishes at $nz$, its bracket coefficients sum to zero. The baseline terms therefore disappear and $n^2D\in R_z$. [Descent](Whole.lean)
3. In the reverse direction, evaluate an original exchange at the new label $nz$. After multiplying by $n$, its entire error reduces to $-nF_{nz}(z)$, independently of the two inputs. Four copies kill this error. The signed number of moves in the proof and the position of $z$ relative to the image of $H$ determine when fewer suffice. [Error identity](Defect.lean) · [Congruence tests](Parity.lean) · [Upper bound](Upper.lean)
4. The mixed difference forces $k$ to divide any universal factor. The examples at $2\,\mathrm{is}$ force the additional factor of two when $k$ is even and indivisible by eight. [Lower bound](Optimal.lean)

## What survives

For a nonzero label, stable equality of two words is equivalent to equality of their signed bracket totals and their sums of the [canonical integer count](../reduction/Count.lean). For single brackets only the count remains. This classification uses the earlier rational-span theorem and clears its denominators. The cancellation proof above is independent of that classification. [Clearing](Clearing.lean) · [Classification](Stable.lean)

There are two further checks.

* **Across all levels**, common refinement classes of signed words add as $\mathbb Z\oplus\mathbb Q$. At level $n$ the coordinates are the signed bracket total and the count sum at $nz$ divided by $n^4$. The fourth power follows because both label and contents are copied. The proof shows equality exactly at a common refinement and constructs every integer–rational pair. Removing the baseline leaves a rational additive group. This describes formal differences and gives no physical calibration. [Classification across levels](Limit.lean)
* **Using the [port axiom](../axiom/README.md)**, fix a pole, an origin and a distinct reference. Consider every reading that preserves each exchange and combines words by the displacement derived from that same port operation. Two words agree in every such reading exactly when they are stably equal. The port axiom forces injectivity of repetition. Representing pooling by displacement is the additional bridge. [Port proof](PortProbe.lean) · [Local readings](Reading.lean) · [Equivalence](Passage.lean)

The earlier [conditional two-outcome Born formula](../reduction/Key.lean) uses this count. The result here explains which comparisons reach it. Deriving the signed record construction, the exchange, or the physical meaning of a measurement from bare otherness remains open.

## Verification

The [replay script](check.sh) starts from an empty temporary build directory against a built Obelisk v6 checkout. The [log](check.txt) records the revision, Lean version and reported axioms.

    bash forcing/refinement/check.sh /path/to/obelisk-v6
    (cd forcing/refinement && shasum -a 256 -c SHA256SUMS)
