# Which quarter turn is shared?

[Exact checks](stock.py) · [Data](data.json) · [E](RailE.obl) · [U](RailU.obl) · [Native replay](native.py)

Take the actual cube comparison $B$ and the all-residents-odd quadratic refinement $q$ from [Claude K3–K8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/joint-closure/LEDGER.md). This choice of $q$ remains conditional. In a real sign algebra a homogeneous word $g_x$ has square $(-1)^{q(x)}$, exchange sign $(-1)^{B(x,y)}$ and multiplication grade $x+y$. The grades constitute a basis. Rational arithmetic with an algebraic square root of two suffices for the expressions below. We use no metric, probability or primitive imaginary scalar.

Let $R=(3,35)$, $V=(3,35,7,39,71,103)$, $W=\langle V\rangle$, $L=W+\langle16,128\rangle$. This includes the 164 witness and five actors $H=(36,96,67,99,100)$ of [Blueprint 23](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8683c63e0ae265443306abbe5ea9a2784b8cd677/new/blueprint-eight/REPORT-23.md) and [Origin 73](https://github.com/WILLxORxBILLY/obelisk-everything/blob/903b2aaf61d9b33f5c8a7ea1db4a243c593c6c6c/new/relational-origin/REPORT-73.md). Our price concerns generating words from the **original** eight before any destructive updates. Availability across installation and rollback is an additional requirement.

## An internal three-way ambiguity

**Theorem.** Suppose two independent signed positive contacts with parents in $L$ have normalized sums $U,V_1$ of square $-1$. Demand real involutions realizing their complete signed conjugations on $L$. Each possible implementing word in the full algebra has the form $JU$ or $KV_1$, respectively, where $J,K$ belong to the commutant of $L$ and square to $-1$. This commutant is an internal quaternion algebra. The two mixed matrices remain nonscalar for every such choice. For the all-one control, the **same** two signed conjugations admit *both* scalar order signs. Holding each contact's implementation fixed across visits is insufficient.

**Proof.** The ratio of two implementations of the same conjugation commutes with the acted-on algebra. Conjugating its basis expansion by $g_t$ multiplies the coefficient at $x$ by $(-1)^{B(t,x)}$. Thus the entire commutant has basis indexed by $L^\perp$. Direct binary elimination gives

$$
\dim W=4,\quad\dim L=6,\quad L^\perp=\{0,63,134,185\},\quad L\cap L^\perp=0 .
$$

The three nonzero masks are the same three shift choices obtained by Blueprint's orthogonality requirement. All three square to $-1$ and anticommute in pairs. Write $I=g_{63}$, $J_0=g_{134}$. Then $I J_0$ is a signed version of $g_{185}$. This gives the multiplication table intrinsically. A general commutant element of square $-1$ has zero scalar part and coefficients on $I,J_0,IJ_0$ whose squares sum to one, by direct multiplication. This polynomial relation follows from the sign algebra. It is not an assumed geometry. As these factors commute with the parent sums, multiplying by one is necessary and sufficient to correct the square.

Now $(JU)(KV_1)=JK\,UV_1$, whereas $(KV_1)(JU)=KJ\,V_1U$. A product of elements supported in $L$ and $L^\perp$ is uniquely separated up to a scalar for nonzero factors. Indeed the coefficients in the basis $g_sg_t$ for $s\in L,t\in L^\perp$ are an outer product. Consequently the corrected orders are proportional iff **both** order comparisons are proportional. The ratios multiply. For independent parents the four distinct term ratios inside $L$ rule out mixed 0101 and 1010. In the all-one case the inner ratio is $-1$. Choosing $J=K=I$ preserves it, while $J=I,K=J_0$ reverses it. Both repaired maps square to identity and return by the same inverse. For general corrections, $JK=KJ$ iff their axes are proportional, and $JK=-KJ$ iff the sum of their componentwise products vanishes, directly by the multiplication table. Otherwise even this scalar comparison fails. This proves the assertion.

This distinction requires a legitimate comparison of the literal orders. Pulses, calibration and a common reference are not issued by the table. Inside a fixed pair of implementations, a shared correction axis up to sign is exactly the condition for preserving the original all-one ratio. Across visits a further unknown negation of a lift still changes a branch sign. A fixed axis without its actual relation across visits cannot resolve that fault.

**Why locality matters.** Requiring the same signed action on the entire installation makes the commutant scalar by nondegeneracy. No real scalar repairs the odd square. With a monomial correction $g_z$, the altered signed response is precisely the factor $(-1)^{B(z,x)}$ on every input grade $x$. Table entries record affected original resident values.

| $z$ | E | U |
|---:|---|---|
| 63 | 1, 2 | 14, 13 |
| 134 | 8 | 14, 13, 11 |
| 185 | 1, 2, 8 | 11 |

The least **external** grade extension supporting a full-installation commuting phase word, if the old grades and their signs remain fixed, has one new independent direction $z$ with $B(z,-)=0$ on the original stock and $q(z)=1$. The new comparison is then degenerate. If nondegeneracy is required, an additional dual direction is necessary by alternating rank parity and sufficient by adjoining a hyperbolic plane with the stated square on $z$. These are algebraic prices. Neither extension authenticates a physical axis. For the monomial choices internal to $L^\perp$, two independent original outsider sign comparisons are necessary and sufficient to identify an unknown choice among three given known baseline responses, by nondegeneracy and a binary lower bound. For example E can use 1 and 8, U can use 14 and 11. The tariff assumes the actual signed reads.

## Per-contact repair versus a single parent law

The correction above preserves the signed action on $L$ of each original **contact**. A stronger claim would reassign every **parent and product** in $L$ at once, with the same projection to its grade. For a monomial correction along a shared $z\in L^\perp\setminus\{0\}$ this means representing $x$ by a signed $g_xg_z^{\lambda(x)}$. Closure up to central sign is equivalent to linearity of $\lambda$. Indeed the surviving exponent modulo two after multiplication must add. Conversely a linear choice yields the original pairing and changes the square refinement to $q+\lambda$. Even unrestricted real refinements with the same polar form differ by a linear functional.

* Making all six retained versions square to $+1$ forces $\lambda=B(32,-)$ on $W$, by evaluation on their span. For $G=(3,35,4,68)$ the all-one chart would instead require $B(96,-)$ on $W$. Already $3+7=4$ and $B(3,7)=1$ forbid all three as involutions in one calibration.
* For the actual six, this toggles precisely the squares at 67 and 99 among the five gate actors. Already $3=96+99$ with $B(96,99)=1$ rules out preserving every actor's square together with an involutive 3. A gate that uses its old order-four versus order-two rules must account for this.
* There **is** a different independent all-one control compatible with the two mixed charts under one changed refinement. Use $(3,35,19,83)$. From the held 3 and original 16 and 64 obtain $19=3+16$ and $83=19+64$ by two positive fusions. Neither output is in the supplied pool of the six versions plus either starting bank, so two are necessary for these two values. Use $\lambda=B(144,-)$ on $L$. It vanishes on 16, 128, 164 and takes value one on all eight demanded parents. The labels $22,41,144,175$ of this functional in the ambient space differ exactly by $L^\perp$. For each of the three axes, $x\mapsto x+\lambda(x)z$ realizes the corresponding signed basis by an injective grade embedding with unchanged pairing. This repairs the parent algebra on the stated subspace, still changing the two gate squares. No gate equivalence is inferred.

## Exact formation prices

One unit is a positive binary fusion preserving its inputs. There is space to retain its output and reuse it. The exposed bank is the original ordered E or U. No extra argument or silent sum is provided. A signed product of the same operands may be evaluated separately by a supplied ordered word convention. A central sign change of the resulting axis does not alter the commutation test.

| Axis requested | E fusions | U fusions |
|---|---:|---:|
| 63 | 5 | 5 |
| 134 | 4 | 2 |
| 185 | 4 | 6 |
| Any two distinct axes | 7 | 7 |

For a **single straight-line slot program** valid on both banks the minimum is four for one axis and eight for two. These count forward formations. Occupying an actor, routing a visit and releasing the saved inputs are separate operations.

**Single lower bound.** Basis support of size $w$ needs at least $w-1$ gates by connectedness. If the positive closure of those inputs excludes the desired value, at least one more input is necessary. With only $w$ gates and $w+1$ distinct inputs the undirected computation graph is a tree, so the extra input cannot cancel. The bound becomes $w+1$. The closure test includes connected supports that fail too, notably 185 on U. [The enumeration](data.json) supplies a hitting path attaining each bound. The E bound for one common axis is met with four gates in E coordinates, using pairs $(2,8),(4,8),(128,10),(12,138)$. U interprets every label $x$ by $x+15\,\mathrm{parity}(x\mathbin{\&}15)$.

**Two-axis lower bound.** Each pair of requested masks has overlapping supports whose union is all seven inputs except 64. The useful computation is connected. Six gates would be an undirected tree. In such a tree the leaves common to the two outputs feed a single last common node. Otherwise there would be two undirected paths between the outputs. For pairs containing 63 the XOR of the common leaves has charge zero, impossible for such a node. For the other pair either 134 on E or 185 on U requires an extra input outside its own support, impossible in a tree. Seven suffice by the schedules in the data.

For a common program of at most seven gates, input 64 cannot help. Using it would again require a tree with an extraneous leaf. Dualizing the low four slots fixes each requested output, so test both hit conditions at each step. [The recurrence](stock.py) starts at the other seven inputs. For a held set, try every new sum whose operands hit in both banks. Stop on two attained goals or when fewer steps than missing goals remain. Repeated grades cannot help because inputs are retained. Memoization explores 3,521 sets with no success. The two native programs give the common eight-gate construction.

**Anonymity.** On each unordered original bank all label permutations preserving the Gram table form a group of order 48 or 128 respectively. No charge-one grade is fixed by the full group. Even choosing a single monomial axis equivariantly from that table alone fails. Adding the actual subspace $W$ as a distinguished *set* reduces the stabilizer to identity in either bank. Direct enumeration tries every permutation, extends it linearly on the basis and filters for $W$ preservation. This removes the symmetry obstruction to a table-level choice under that extra relational input. It does not ensure acquisition of $W$, ordering of actual positions or availability of a selected act. In particular the common program above is slot-indexed.

## Replay

Run `B=/path/to/obelisk-lang bash verify.sh`. [stock.py](stock.py) checks all 256 grades under the signed multiplication with an ordered triangular cocycle, compares both orders and inverses, tests the three axes and the bounds, and emits the archived JSON. [native.py](native.py) regenerates [RailE](RailE.obl) and [RailU](RailU.obl). Each supplies eight literal basis words and a Gram table on eight ordered slots. Following the declarations the bodies are identical. Eight explicit hit readings, eight positive productions, eight signed multiplications and six further word operations plus three sign extractions test both squares and the anticommuting pair. Two eight-bit terminal panels identify the produced grades relative to the supplied frame. Both judgments are separately reversed in each file. No physical superposition or act is inferred.
