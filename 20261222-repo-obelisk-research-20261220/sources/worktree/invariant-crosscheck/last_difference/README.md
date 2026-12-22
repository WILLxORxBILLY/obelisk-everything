# The Last Difference Theorem

**A finite network of mutually dependent exchanges can forget which differences it had. It cannot forget that there was a difference.** This holds for simultaneous replacement, including any finite number of rounds with fresh, state-dependent wiring.

For arbitrary size the exact obstruction is a component extending infinitely in both directions. Even there, erasure to one answer is highly constrained. On each changing component the old values form a single nonrepeating progression. Every oriented edge independently determines the same translation on the entire port space. The translation itself can be lost.

[Lean report](kernel.log) · [Audit](audit.log) · [Native receipts](native.log) · [Two independent components](component.log)

## Model and quantifiers

Use any model of the [guarded port axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L243) with at least three distinct ports. Write $S_{a,b}x$ for the exchange defined by $a,b$ acting on $x$. The guarded definition makes coincident anchors act by the identity. The axiom gives involution, covariance, fixed points and [reciprocity](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L275). The nonrepetition proof also needs the [free progression theorem](../../../obelisk-v7/ObeliskV6/Analysis/Port/Derive.lean), a stronger consequence of the guarded axiom.

Let $I$ be the sites, $x:I\to P$ the old values, and $L,R:I\to I$ the two inputs used as anchors at each site. A round sends

$$
y_i=S_{x_{L(i)},x_{R(i)}}x_i .
$$

These are simultaneous equations in the old values. The outgoing record is exactly the answers indexed by site. The protocol supplies the sites, wiring and this choice of what to forward. A site can occur twice or use itself. No distinctness of inputs, update order, connectedness, metric or recovery demand is imposed.

**Mutuality of wiring** means that whenever $i$ uses $j$ as an anchor, $j$ also uses $i$ as an anchor. This is a separate hypothesis from the algebraic reciprocity of an individual exchange. There is no ordering of the two anchor roles. The rational result below removes mutuality altogether.

Define $D(x)$ by the existence of two unequal site values. For finite $I$ and mutual wiring,

$$
\boxed{D(y)\iff D(x)}\qquad
\boxed{(\forall i,\ y_i=p)\iff(\forall i,\ x_i=p)}.
$$

The second statement identifies the value as well. The first holds along every finite history, even if different states choose different mutual wiring on every round. The [square collision](../encounter/README.md) reduces four distinct values to two, so preserving two distinct values in a nonconstant network is sharp as a universal bound. It preserves no particular pair by this argument. [One round](Network.lean#L80) · [Arbitrary finite histories](Persistence.lean#L42)

## The Infinite Chain Theorem

Fix any $p$ and any mutual wiring, finite or infinite. The following are equivalent.

1. Some nonconstant input returns $p$ at every site.
2. The mere existence of an old difference cannot be recovered from all outgoing answers over unrestricted inputs.
3. There is an injection $e:\mathbb Z\to I$ such that the anchors at $e(i)$ are exactly $e(i-1),e(i+1)$ in either order.

Condition 3 describes an entire component. Both anchor slots there are occupied. Mutuality rules out incoming dependencies from outside. An infinite union of finite cycles is an example where the network is infinite yet no such erasure can occur.

**Necessity.** Suppose the answer everywhere is $p$ and one old value $b$ differs from $p$. With neighboring values $a,c$, the [local step](Rays.lean#L13) gives

$$
a,b,c\text{ pairwise distinct},\quad a,c\ne p,\quad c=S_{p,b}a.
$$

The two neighbors also changed. Following either neighbor, its two anchors must include the site we came from. The other one continues the path. This constructs a walk in both directions, with no assumption that it avoids revisiting a site.

The resulting values satisfy $x_{i+1}=S_{p,x_i}x_{i-1}$. For the proof only, name $p$ as the excluded port and choose $x_0$ as origin. [Rays.lean](Rays.lean#L32) identifies the positive sequence with successive powers of the exchange-derived displacement. Freeness forbids repetition. Starting from any index proves injectivity on the whole chain. Repeated sites would repeat values, so the walk itself is injective. Even on an infinite network, a state with only finitely many distinct values cannot undergo total erasure.

**Sufficiency.** For any three distinct ports $p,a,b$, start with $a,b$ on neighboring sites and continue by that recurrence in both directions. Reciprocity gives answer $p$ everywhere. Make all other components constantly $p$. This is a collision with the already constant state. The answers are identical for every subsequent exchange that uses only the remaining values.

The [network equivalence](Network.lean#L72) and [Obelisk decoder equivalence](Persistence.lean#L51) are independent of rational coordinates. [Probe.lean](Probe.lean#L22) instantiates a genuine nonconstant collapse in the rational model. The use of integer indices describes a path derived from dependencies. It supplies no physical clock.

## The Common Shift Theorem

For an oriented edge with old values $a,b$ and candidate answer $p$, form only exchange expressions

$$
m=S_{a,b}p,\qquad T_p(a,b)=S_{p,m}\circ S_{p,a}.
$$

Assume $a,b,c$ are all different from $p$ with $a\ne b$ and $b\ne c$. The endpoints $a,c$ need not be distinct. The exact local equivalence is

$$
\boxed{S_{a,c}b=p\quad\Longleftrightarrow\quad T_p(a,b)=T_p(b,c)} .
$$

This is equality as functions **on every port**. The forward direction only needs $b\ne p$ and the actual answer. The answer forces the other guards. Here is the calculation.

- Reciprocity makes $S_{p,m}$ exchange $a$ and $b$. Thus $T_p(a,b)a=b$. By covariance $T_p(a,b)=S_{p,b}S_{p,m}$ and $T_p(a,b)b=S_{p,b}a$.
- If $S_{a,c}b=p$, then $S_{p,b}$ takes $a$ to $c$ and fixes $p,b$. Consequently it takes $m$ to $S_{b,c}p$. Moving it through $S_{p,m}$ by covariance gives exactly $T_p(b,c)$.
- Conversely apply equal maps to $b$. This gives $S_{p,b}a=c$, and reciprocity recovers the answer.

Therefore every oriented edge of a changing component with a uniform answer gives **the same** $T$. It preserves the exchange operation, sends $x_i$ to $x_{i+1}$, fixes precisely $p$, and no positive power is the identity. Reversing the indexing gives $T^{-1}$. There is no preferred orientation or common translation between disconnected components. Two nonidentical translations can leave the same answers.

[Local identity](Motion.lean#L45) · [Reversal](Motion.lean#L38) · [Unique fixed port and infinite order](Shared.lean#L9) · [Full equivalence](Shared.lean#L62)

## The Two Exceptions Theorem

If a ring of $N\ge3$ sites undergoes any change, for **each** proposed common answer $p$ the number of sites returning $p$ is at most $N-2$. The condition that some site changes matters. An already stationary ring can have one exceptional site.

Cut at a proposed sole exception and count the starting site again at the end. Any changing interior site forces the progression back to the first interior site and then all the way around. The initial value would repeat. Hence all interior sites were already $p$. The exceptional site has equal anchors and remains unchanged too. [Upper bound](Seam.lean#L9)

The bound is attained in every model. Close any $N$ consecutive values of a changing infinite chain. The $N-2$ interior sites return $p$. Returning $p$ at either end would force its missing next neighbor to equal a value already used. [Construction for every size](Seam.lean#L48)

On the rational line take $x_i=i$ and $p=\infty$. On the two-sided chain, $S_{i-1,i+1}i=\infty$ and all edge shifts are $t\mapsto t+1$ on finite ports. Close the segment from $0$ to $N-1$. The shift across the closing edge is now $t\mapsto t-(N-1)$. The actual answers at sites $0,N-1$ are

$$
\frac{2(N-1)}{N},\qquad\frac{(N-1)(N-2)}{N}.
$$

The two exceptions may agree with each other. At $N=4$ they both equal $3/2$. The defect fraction $2/N$ can approach zero while exact erasure remains impossible at every finite size. These are exact rational calculations. The drawing uses depth to separate sites, with no metric in the proof.

## The Two Samples Theorem

Fix the wiring, the common answer $p$, and which old sites may be read. The record consists of all replies and the old values at these known sites. Costs count site reads, with no externally encoded history or free side information. Each of the following statements uses [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7).

| Target on the uniform-output fibre | Necessary and sufficient selection |
|---|---|
| Whether any two old values differed | At least one site in each two-sided infinite chain |
| Entire old state | At least two distinct sites in each such chain |
| The common oriented shift of one chain | Any two distinct sites on that chain |

All other components are forced constant. On a given chain a single reading differs from $p$ exactly when the chain changed. If an entire chain goes unobserved, an active chain can replace a constant one without changing the record.

For the stronger lower bound, keep the old value $a$ at the one known location. Take next values $b$ and $S_{p,a}b$, with $p,a,b$ distinct. These produce two active chains with identical readings. Their translations already disagree on $a$. This ambiguity is present even if one knows the chain changed.

**Decoder.** Suppose the two samples are $a,t$ at separation $n>0$. Define $u_0=a$, $u_1=t$ and $u_{k+2}=S_{p,u_{k+1}}u_k$. The actual next neighbor of $a$ is

$$
b=S_{t,S_{p,a}t}u_n.
$$

This exchange-only expression uses the known number of edges. Continue from $a,b$ in both directions. The constant case returns $p$ throughout. The proof uses the earlier relative-scale calculation of unique division by a positive integer. This reconstructs each requested site in finitely many operations. A mathematical decoder for an infinite state does not write infinitely many registers in finite time.

[Stride decoder](Rays.lean#L79) · [Exact site costs](Samples.lean#L99) · [All components](Coverage.lean#L68) · [Existence of a difference](Detector.lean#L13)

## The Directed Network Criterion

For completely arbitrary finite directed wiring, some nonconstant network can collapse to $p$ exactly when there exists a finite nonempty set $A$ of ports excluding $p$ such that

$$
\forall b\in A\quad \exists a,c\in A,\qquad S_{a,c}b=p.
$$

Take the old values unequal to $p$ for the forward direction. For the reverse, use one site per member of $A$ and the witnessing anchors. Equivalently every member must be a midpoint of two different members relative to $p$. [Reduction](Directed.lean#L15)

In the **rational model** this is impossible. Send $p$ to infinity in the proof and take a largest remaining rational value. It cannot be the midpoint of two distinct values at most that large. Hence every finite directed network in this model preserves the existence of difference. [Proof](Directed.lean#L35)

For arbitrary guarded models I have not proved that all such finite sets are impossible. The order argument is specific to the rational proof. On infinite directed networks mutuality really matters to the graph characterization. Take sites $(n,i)$ with anchors $(n+1,i-1),(n+1,i+1)$ and use any changing uniform chain at every level. There is no mutual edge, and every answer is still $p$. [Counterexample](Probe.lean#L46)

## Connection to BACKREACTION

The [overlap study](../../exchange-visibility/coherence/Results.md) asks whether a family of corrections can agree on every overlap. In that question the allowed corrections and transports are supplied, and pairwise feasibility can fail to give simultaneous compatibility. Here a local answer literally equates two particular maps constructed on the neighboring edges. Equality propagates through a component. A finite return is then impossible on a changed orbit. These statements have different quantifiers and fit together. The proof gives a compatibility equation without requiring repair, an observer, a preferred reference, curvature or an additional measurement.

The [earlier in-place result](../implementation/Residue.lean#L89) keeps the generated set fixed. The [simultaneous square](../encounter/README.md) loses that set. The present invariant is weaker and survives both finite mechanisms. Neither the underlying wiring nor a physical command to apply the derived translation follows from the port axiom. [Chronological index of both sessions](work/turns.tsv)

## Reproduction

All paths are relative to this study directory. The side studies and the pinned native packages are read-only. The Lean scripts use the existing Lean 4.36.0 cache with one job, warnings as errors, and zero Lake builds.

```sh
python3 -B audit.py
shasum -a 256 -c SHA256SUMS
./verify.sh
```

[Kernel report](kernel.log) covers 53 new theorems in 12 Lean files. The optional [prior replay](replay.py) checked 180 saved native packets, including the square and the newest overlap study. [Native tests](native_run.py) used exact rationals for 30 finite rings and bounded windows of nine lines in three charts. The infinite conclusions are Lean proofs. For the site repair tests the two native implementations agreed on the minimum and decoded every row.

- On 36 sampled progressions, all 21 choices of two out of seven sites recover the old state and the step. Supplying the step still leaves the initial value undetermined. [Receipts](native.log)
- On two independent chains, the 25-row test includes the stationary possibility on each chain. The site minima were two for detection and four for full reconstruction, with nine optimal selections each. [Receipts](component.log)
- Across the new experiments the core ran 2,025 projective steps plus five compilation and five decoding steps. Each request was replayed with its expected digest. [Summary](audit.log)
