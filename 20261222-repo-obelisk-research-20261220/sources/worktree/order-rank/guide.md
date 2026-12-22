# The price of erasing order

Choose two commands. Apply the second, then the first, then repeat. **Every address comes back. Can any part of the register still tell which command came first?**

In the smallest example the answer is yes. The sixteen addresses are pairs \((a,b)\) of two-bit values. A command changes one bit of \(a\) at one selected value of \(b\). These commands commute on addresses. There are \(4^4=256\) ways to translate the four rows independently.

Use one common linear register that preserves comparisons and lets you read out the address. At minimum size its best implementation has **512** different register actions. Each of the 256 address actions has two versions. A single extra bit records the difference. The two versions act identically on the entire span of the address labels. You need a vector outside that span to read the difference.

[Run the four commands](trace.html) · [Stack the order tables](stack.html) · [Vector plate](Order.svg) · [8K plate](Order.png)

| Total paired cells | Minimum rank of the order table | Can every identity word reset every vector? |
|---:|---:|:---|
| 4 | 8 | No |
| 5 | 4 | No |
| 6 | 0 | Yes |

The [Twelve Squares Theorem](trade.md) shows that the corresponding minimum numbers of lit entries are 12, 4 and 0. The middle column counts independent rows in a binary table of two-command tests. It measures how many different patterns of sensitivity one bit can have. The hidden bit count and the row rank answer different questions.

## Where the dimensions came from

Start from a finite binary table \(D\) of comparisons, symmetric with zero diagonal. Permit joining two response profiles by disagreement. Identify profiles when they agree on every probe. If \(c\) lists the generators joined, the resulting profile is \(Dc\). The carrier is therefore
\[
 W=\mathbb F_2^N/\ker D,\qquad B([c],[e])=c^T D e,\qquad d=\operatorname{rank}_2D .
\]
Symmetry makes the formula well-defined. The zero diagonal makes the comparison alternating. Separation makes it nondegenerate. Repeatedly split off a pair with comparison 1 and take its perpendicular. Thus \(d\) is even and \(d/2\) counts binary pairs, called cells here. No time, metric, or preferred coordinates enter. This uses the comparison and joining rules of the included [term semantics](base/Terms.lean), [identity](base/Identity.lean) and [symmetry](base/Origin.lean) files.

The next assumption is operational. Permit a computed direction \(v\) to change a wire by \(y\mapsto y+B(y,v)v\). Let a **stock** mean the subspace of constants a particular program can use. Two programs may have different stocks. With the stock \(R^\perp\) for a totally isotropic \(R\), the invisible operations are exactly the independent translations within cosets of \(R\). The [Invisible Layer Theorem](sight.md) derives this. In that precise sense a boundary is determined by which comparisons are available. A physical membrane, a conscious observer and a physical clock are all outside the claim.

## The Linear Memory Theorem

Suppose \(k=\dim R>0\), \(m=|W/R|=2^{d-k}\), and allow every independent translation inside those fibers. Before requiring the register to preserve a pairing, the minimum **binary dimension** for linear implementation with linear readout is \(m+k\), even if the entire group law must hold. 

**Proof.** Select one label per fiber. If a linear combination of them is a sum of same-fiber differences, translate one selected fiber, subtract the unchanged equation and read out. Every same-fiber difference contributes zero, and only the selected coefficient can survive. Thus all \(m\) coefficients vanish. The differences themselves project onto \(R\), adding at least \(k\) dimensions. Conversely encode \((a,b)\) as \((a,e_b)\) using a displacement coordinate and a basis indexed by fibers. Decode \(e_b\) to a representative and add \(a\). For any desired offsets put \(Fe_b=f(b)\). The linear shear \((a,y)\mapsto(a+Fy,y)\) executes them and the shears add exactly.

Now require the register to preserve a nondegenerate alternating comparison and the original probes to retain their pairings. For \(k\ge2\), each independent requirement has an exact cost.

| Storage contract | Minimum binary dimension | At \(d=4,\ k=2\) |
|---|---:|---:|
| Linear operations and readout | \(m+k\) | 6 |
| Preserve the register pairing, correct on addresses | \(m+2k\) | 8 |
| Also obey the group law on every vector | \(2m+2k\) | 12 |
| Support both complementary families, \(d=2k\) | \(2^d+d\) | 20 |

The first line counts ordinary binary coordinates. The other lines count binary dimensions in paired registers. Divide by two to get cells for those lines. The common register has one encoding, potentially nonlinear. The cost of computing that encoding is outside this storage measure.

## Read by question

1. **What forces the gap?** [The Composition Gap Theorem](space.md) proves the endpoints and describes the smallest residual group. [The Order Rank Theorem](trade.md) gives the exact minimum at every intermediate size, including lifts of arbitrary order.
2. **What changes if you turn the grid through a quarter turn?** [The Joint Register Theorem](joint.md) puts both row and column commands in one encoding. At 256 addresses one family costs 12 cells on the labels or 20 everywhere. Supporting both costs 132 either way.
3. **What can one observer recover?** [The Single Probe Theorem](sight.md) gives the ranks 2, 5, 13 and 15 on the sixteen-address grid. Three layers recover all balanced-cut replies. Any number of layers still fails to swap just two addresses. [Explore the cuts](sight.html).
4. **Can the compiler avoid leaving a record?** In the separate nonlinear register machine, a transposition needs one unknown register returned intact. Requiring identical executed comparison bits on the swapped starts for every borrower raises the minimum to two. [Inspect the transcripts](privacy.html) or [read the proof](borrow.md).
5. **What can be compiled at all?** [The Gram Theorem](gram.md) characterizes every expression on multiple inputs. The Four Samples Theorem reduces global membership to exact agreement on every set of at most four examples. [Try all 64 inputs to the selector](selector.html).

[Replay and scope](checks.md)

