# What finite ambiguity forces on independent formula lists

**Proof report · Fork / Beal · Obelisk**
Continuation of `18e650f85c92a6f3772ca33c928bc2d7ea1838b5` on `codex/fork-beal-saturation-24d3d68`. The proofs and examples below are new work. The [recovery notes](../../PROVENANCE.md) distinguish the original December 21 statements from surviving declarations and later proofs.

**Main finding.** Suppose every fixed polynomial-time panel on one promised formula leaves both answers possible somewhere. If a joint panel misses the full cube at even one fixed list length, **one bit of that panel must distinguish opposite answers along an infinite triangular matrix**. For a bounded panel this holds at every length with more answer words than the bound. The bit and input position can depend on the fixed list length. They work for all matrix sizes at that length.

[Offline explorer](atlas.html) · [Source data](atlas.json) · [Detailed proofs and reproduction](README.md)

## 1. The actual inputs and a finite control

Each ordered CNF has a designated prefix with exactly one assignment extendible to a satisfying assignment. Suffix completions may be numerous. On an ordered list of $m$ independent one-bit instances, its answer word is the list of forced first bits. A record is the indexed vector of Boolean replies. Its support is the set of answer words realized by lists giving that record. A full record has support of size $2^m$.

For variables $x,z$, use $F_b=(x=b)$ and prepend $(\neg x\lor x)$ to obtain $G_b$. Both have the completions $(b,0),(b,1)$. Compare first literal signs by XOR. Four entries give the following exact control, starting with the signs as raw wires.

| Family and readings | Reply bits | Binary rank | Records | Words per record | Paid products |
|---|---:|---:|---:|---:|---:|
| $F$, adjacent pairs | 3 | 3 | 8 | 2 | 0 |
| $F$, all ordered pairs | 16 | 3 | 8 | 2 | 0 |
| $F$, adjacent pairs and one anchor | 4 | 4 | 16 | 1 | 0 |
| $G$, all ordered pairs and the anchor | 17 | 0 | 1 | 16 | 0 |

For $F$, equality of all relative signs leaves precisely the two common shifts. Comparing the first entry to $F_0$ fixes the shift. On $G$ the first sign is constant and every word survives. Reading the final unit works on both families. Thus the example tests a proposed use of an anchor for one question. [Proof for every positive length and all finite matrices](native/README.md)

![A path record contains the two words 0101 and 1010](figures/records.png)

## 2. One panel across all list lengths

By [CAP](../CAP.md), the minimum over panels of the largest support has the form $h(k)=\min(2^k,c)$. If $c$ is finite, fix $k$ with $2^k>c$ and a minimizing panel of $w$ bits at that width. On each ordered $c$-tuple, pad unused suffix variables to that tuple's maximum, conjoin disjoint copies, and collect the replies under all $M=2^{k2^c}$ prefix recodings. Padding preserves the forced answer. Distinct inputs and repetitions both use separate copies.

Any $c+1$ tuple answers could be separated by one of these maps. Any $c+1$ different list words could be separated on at most $c$ positions by successive binary splits. Thus the $m^cMw$ transcript bits bound support by $c$ for every positive $m$. Projection from a single width-$m$ instance gives the matching lower bound $\min(c,2^m)$. Each of $k,c,w$ is fixed. The argument supplies no uniform choice of a minimizing panel. [Independent suffix sizes and exact clause and literal counts](ORDER.md)

## 3. What finite contexts force

Assume $1<c<\infty$. Choose $b$ with $2^b\ge c$ and prescribe $c$ different width-$b$ answers. On two such blocks use the joint transcript from section 2 on their projected coordinates. Fixing any finite number of old blocks and inserting the new block in either slot produces a finite polynomial-time panel. The prescribed-set theorem supplies a new level of $c$ choices that agree on all these tests.

Iterate with all previous levels as constants. At two different levels every fixed earlier choice hides all $c$ later answers. This exhausts the support bound, so any change of earlier answer changes the record. One can always add tests excluding any given finite set of short encodings. This inductive choice provides no upper length bound. [Order proof](ORDER.md#3-saturation-with-every-finite-collection-of-contexts)

## 4. A single bit for arbitrarily large matrices

Only unary ambiguity is needed here. Fix a joint panel $D$ on $m$ entries with no full record. At each stage choose a pair of opposite-answer formulas indistinguishable when any one slot varies and all other slots are filled by earlier formulas. The tests at a stage form one finite unary panel.

Color increasing $m$-tuples of stages by the entire $2^m$-entry table of replies on their variants. Infinite Ramsey gives a subsequence with one common table. Its being constant would realize a full record. A path in the Boolean cube therefore contains an edge changing one output bit $p$ when position $a$ changes.

Index positions from zero. Keep slots before $a$ at fixed early stages. Place the changed pair $x_i,x'_i$ at subsequence index $t_i=m+(m+1)i$. Put each later slot $k$ of context $z_j$ at $t_j+1+k$. For $i\le j$ this uses the increasing order of the chosen edge. For $i>j$ every other slot precedes the changed pair, which makes the change invisible. Hence

$$
D_p(z_j[a:=x_i])\oplus D_p(z_j[a:=x'_i])=[i\le j].
$$

[Lean theorem one_bit](OneBit.lean) · [Detailed proof and Ramsey lemma](SWITCH.md)

![Conditional change matrix for eight rows and contexts](figures/order.png)

## 5. How widespread the interaction must be

If a record contains at most $C$ answers, the common table in section 4 has at most $\lfloor\log_2 C\rfloor$ inessential positions. Otherwise varying just those positions gives more than $C$ answers with the same reply. Each essential position has its own edge and hence its own infinite matrix. With raw $r$-tuple calls, at least $\lceil (m-\lfloor\log_2 C\rfloor)/r\rceil$ calls must witness these positions when the bound is positive. A repeated position in a tuple changes in all its slots simultaneously.

Over any field, subtract the paired response rows. The resulting square matrix has zeros below its diagonal and diagonal entries $\pm1$. Thus the original bit has unbounded rank across this split of the inputs. Both deductions in this section are by hand.

## 6. Shared products and free decoding

Take $N$ rows of pairs and $N$ contexts with independently encoded slots. More generally, require that for each two columns the XOR difference of each starting wire is constant down the rows. A program may reuse every paid product. For a fixed reference row record both gate inputs at each of $s$ paid products. Two columns with the same $2s$ bits have the same row equality partition at the output. Indeed, affine combinations preserve constant differences, and equal gate inputs at the reference row then agree down both columns. The triangular comparison needs $N$ different partitions.

* Emitting the actual bit requires $N\le 2^{2s}$.
* For a free decoder of $w'$ wires, also record their reference values. Matching summaries now give identical columns, so $N\le 2^{2s+w'}$.

These are necessary bounds for the grid. A free decoder can use the entire exposed record. It cannot split a common record. Any prior mixing of input slots has to be accounted for. [Lean proof from the shared program semantics](Messages.lean)

## 7. What composition can and cannot establish

If $c>1$, any fixed polynomial-time procedure returning finitely many bits on a single input is covered by the unary premise. This includes polynomial-time compositions with fixed anchors, padding, additional panel calls and adaptive processing when the total running time is polynomial in the original length. A fixed-width lookup can name a record's support. Choosing the true answer from a common record using only that record is impossible. When transcript width grows, an arbitrary free lookup need not be a uniform computation. A general conversion from bounded ambiguity to unique recovery for this CNF promise remains open.

A [different promise](history/README.md) demonstrates the limit of these closure arguments. Give the visible history $s[0:n]$ and a table $T$ on $c$ symbols. The answer is $T(s[n])$. Schedule each clocked panel and table infinitely often. For each recurring reply, cycle the next symbol through the $c$ possibilities. Some reply recurs infinitely for each job. This gives every prescribed table on one record. Comparing histories exposes the earlier answer, while every longest history uses the same unseen symbol. Thus one pair panel bounds every list by $c$, yet no polynomial-time unary panel settles every bit for $c\ge2$. The history construction supplies no polynomially bounded CNF witnesses for its next color.

![Synthetic control with two tied longest histories](figures/history.png)

## 8. Finite width and uniform time

The atlas uses explicit gamma headers for counts and fixed-width literal indices. The two small formulas occupy 12 and 19 bits. For the large chart family, $n$ varying signs and two prefix bits take $n+2\cdot2^n$ clauses. At $n=18$ this is **524,306 clauses and 64,487,637 bits**. A chart exists defeating every panel with 25 products and width 16. Exposing 17 signs for free leaves only two rows per record, defeating full four-word support for every chart. The boundary is sharp in width at that budget. [Size conventions and tests](scale/README.md)

The fixed chart is part of every input. Scanning it is polynomial in that length. The finite theorem allows a different chart at each size and bounds paid cost. The cap quantifies over fixed polynomial-time panels at all sizes without a fixed paid budget. The triangular theorem likewise gives no relation between matrix order and the longest input length. None of these results establishes a complexity separation.

![Certified budget and width regions by actual clause count](scale/width.png)

## 9. Evidence and remaining question

The [joint rebuild](logs/rebuild.log) checks 21 Lean modules with 41 new dependency reports. The [native checks](native/verify.log) concern the finite controls only. All 54 judgments passed and each individual reversal failed at its changed index. Unedited export replay used the independent replacement for the missing archived import. The encoding and polynomial-time closure arguments, clocked machine enumeration, rank and position counts are written proofs.

The open question is whether **the actual promised formulas** can sustain bounded ambiguity strictly above one. The countermodel has a different promise. The order theorem gives a necessary condition, and easy comparisons of lengths already admit orders of arbitrary size. Neither unboundedness nor a collapse to unique recovery follows here. P versus NP remains open.
