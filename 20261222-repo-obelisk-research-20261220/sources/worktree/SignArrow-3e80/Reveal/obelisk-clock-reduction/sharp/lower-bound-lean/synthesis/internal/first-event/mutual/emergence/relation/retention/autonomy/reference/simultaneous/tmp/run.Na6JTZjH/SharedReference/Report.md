# What two distinct systems can still know in common

**The Common Reference Theorem**  
18 December 2026 · [Lean source](SharedReference.lean#L8932) · [Axiom reports](SharedReference.log) · [Verification notes](Audit.md)

Two disjoint systems, one with six ports and the other with seven, each contain a fact that the other cannot read. There is no correspondence of individual ports between their input lists. In fact there are no lists. Each receives a set. **Each can reconstruct the same entire reference from its own set.** This is a counterexample to compulsory forgetting from distinctness alone.

With the very same local structures, allowing **one more relative placement** makes universal common access impossible. The loss can range from one bit to infinitely many possible frames. Both systems together still determine everything. The distinction is between what either can reconstruct on its own and what the pair can reconstruct together.

## 1. What the record forced

### The Common Reference Theorem

Let $P=\mathbb Q\cup\{\infty\}$ with the harmonic exchange $s_{ab}(x)$ below, and let $G$ be the group of all bijections preserving that exchange. Call $e\in G$ a frame. It tells us which actual port plays each role in a fixed template. Use function composition in the order $(eh)(x)=e(h(x))$.

Take two families of unlabelled port sets $A_i,B_j$ constructed below. The admissible worlds are

$$
w=(e,h,i,j)\in G\times T\times\{0,1\}^2,\qquad
L(w)=eA_i,\qquad R(w)=ehB_j.
$$

Here $T$ is any nonempty set of allowed relative placements. To require disjointness we use only $h$ with $A_i\cap hB_j=\varnothing$ for all $i,j$. The proof of the common record works even without that restriction. All choices of $e$ and the two private bits are allowed.

Write $D(r,F)$ when a deterministic decoder on attained readings of $r$ recovers $F$. Throughout the proof the operative equivalence is **Obelisk.recovery_iff_constant_on_fibres**,

$$
D(r,F)\quad\Longleftrightarrow\quad
\forall u,v,\quad r(u)=r(v)\Rightarrow F(u)=F(v).
$$

Connect left frames $e,f$ if some $h,k\in T$ satisfy $eh=fk$. Let $C_T(e)$ be the set reachable by a finite chain of such links, including $e$ itself. Then for every target $F$ with arbitrary value type,

$$
\boxed{ D(L,F)\ \wedge\ D(R,F)\quad\Longleftrightarrow\quad
D(w\mapsto C_T(e),F).}
$$

Moreover,

$$
\boxed{D((L,R),\mathrm{id})\quad\text{for every } T.}
\qquad
\boxed{D(C_T,\mathrm{id}_G)\quad\Longleftrightarrow\quad |T|=1.}
$$

The first box classifies **every** answer that both sides can obtain separately. The second gives full joint recovery. The third identifies exactly when the common record preserves the entire placement. A target can itself be the whole family of answers to future tests, including all finite exchange terms and all equalities between them. No distribution or decoder complexity bound enters these statements.

**Proof.** The construction proves that equality of left readings means equality of $(e,i)$, and equality of right readings means equality of $(eh,j)$. Hence a common target cannot depend on $i$, $j$, or the choice of $h$ at fixed $e$. If $eh=fk$, fix the same right bit and use equality of the right readings. The value at $e$ must equal the value at $f$. Equality propagates along every finite chain. Conversely, two equal left readings agree on $e$, and two equal right readings give precisely a link. Both determine the class. This proves the first equivalence by the fibre theorem. From the pair of readings, recover $e,eh,i,j$, then take $h=e^{-1}(eh)$. This proves joint recovery. A singleton $T$ makes every link trivial by cancellation. For distinct $h,k\in T$ the frames $1$ and $hk^{-1}$ share the right frame $h$ and differ. This is the exact collision. ∎

There are three equivalent descriptions of the information retained in common.

1. The connected component of a world under equality of either reading.
2. The class $C_T(e)$ of compatible left frames.
3. The coset $eK_T$ with $K_T=\langle hk^{-1}:h,k\in T\rangle$.

For the third description, a single link multiplies $e$ on the right by $hk^{-1}$. Its inverse is another allowed link. Finite chains give precisely the words in these generators. This last group notation is a written identification of the chain construction. The Lean proof uses the chain definition directly.

[Orbit.leftEq through Orbit.exactLoss](SharedReference.lean#L8932) · [Exact finite component replays](orbitrun/table.json)

### The Unlabelled Frame Theorem

For distinct finite anchors use

$$
s_{ab}(x)=\frac{(a+b)x-2ab}{2x-a-b},\qquad
s_{ab}(\infty)=\frac{a+b}{2},\qquad s_{\infty b}(x)=2b-x.
$$

A zero denominator gives $\infty$. The last map fixes $\infty$, the anchor order is immaterial, and $s_{aa}$ is the identity. The integrated proof verifies the full guarded port sentence on this carrier in RationalPorts.sentence. For distinct anchors the two anchors are fixed and the other ports are paired. This sentence includes much more structure than the existence of two isolated perfect matchings.

Take

$$
\begin{aligned}
A_i&=\{\infty,0,1,-1,3/2,12-i\},\\
B_j&=\{2,3,4,8/3,6,13,19-2j\},\quad i,j\in\{0,1\}.
\end{aligned}
$$

Find the ordered triple of distinct members $(a,b,c)$ of the received set $U$ satisfying

$$
s_{ab}(c)\in U,\qquad s_{ac}\big(s_{bc}(a)\big)\in U.
$$

Exactly one triple passes on each side. The proof checks uniqueness even in the two enlarged sets containing *both* private alternatives. It checks existence separately in each actual set, then transports the test through an arbitrary automorphism. This is finite enumeration by the kernel on exact rationals. Only exchange, equality and membership are used to select the triple. The displayed rational coordinates describe the examples.

In template coordinates the left finds $(\infty,0,1)$. The right finds $(2,3,4)$. The right converts its triple using just three exchange evaluations,

$$
p=s_{2,4}(3)=\infty,\qquad s_{p,2}(4)=0,\qquad s_{p,2}(3)=1.
$$

These recipes commute with a relabelling of all ports. Each side now has the images of $\infty,0,1$ in its own frame. Those images determine its entire frame by the next theorem. Applying the inverse frame to the set recovers the private alternative.

Take $T=\{1\}$. Changing $i$ leaves the right set unchanged and changes the left set. Changing $j$ does the converse. No bijection takes six members to seven. The two systems have unequal sizes, disjoint inputs, and genuinely private variation. Yet each has the full common frame. The minimum repair of either local set for the other is exactly one bit, attained by its missing private bit. The minimum for the whole frame is zero. These latter bit counts follow from the displayed fibres and are independently replayed on the finite slice.

[Unlabelled.first and second](SharedReference.lean#L8560) · [Raw.selectL, Raw.selectR, Raw.fullCommon, Raw.survives](SharedReference.lean#L8625) · [Rational tables](rawrun/table.json)

### The Three-Landmark Theorem

Every three distinct points of this model generate **all** ports by finite expressions in $s$. Normalize them to $\infty,0,1$ by the exchange-preserving coordinate change proved in the source. Negation is $s_{\infty,0}$, reciprocal on nonzero inputs is $s_{1,-1}$, and for $p\ne0$,

$$
s_{\infty,s_{0,p}(\infty)}(s_{\infty,0}(x))=x+p.
$$

Construct the positive denominator by repetitions of $+1$, invert it, then use signed repeated addition for the numerator. This produces each rational by a finite term. Pull the construction back through the normalization. Two automorphisms agreeing on the generators agree on every term. No bound uniform in the denominator is claimed.

A local point selector is covariant if relabelling the input relabels its output. On a fixed private variant its value at $e$ is necessarily $e(y)$, where $y$ is its value at the identity. Thus a right role $x$ is a guaranteed common landmark precisely when

$$
\exists y\in P\ \ \forall h\in T,\quad h(x)=y .
$$

Indeed the two selectors output $e(y)$ and $eh(x)$. Independent private choices cannot help because each bit can be varied with the other reading held fixed. Three distinct guaranteed $x$ force all $h$ to agree everywhere. Otherwise at most two points are available. Each of the following alternatives preserves disjointness for every private choice.

| Admitted relative placements | Guaranteed right roles |
|---|---|
| Identity only | Every point |
| Identity or $x\mapsto-x$ | $\infty,0$ |
| Identity or $x\mapsto x+20$ | $\infty$ |
| Identity or $x\mapsto-1/x$ | None |

The last map exchanges zero and infinity. A finite fixed point would satisfy $x^2=-1$ over the rationals. There is no such point. These counts hold on the full infinite carrier. The 53-point numerical grid is only a replay.

[Generators.rational and triple](SharedReference.lean#L7866) · [Synchrony.equalizer through full](SharedReference.lean#L8752) · [Spectrum.zero through valid](SharedReference.lean#L8873)

### The Independent Placement Theorem

In **any** guarded port model with an injection of the naturals, fix any two finite seed sets and admit every pair of separately moved disjoint placements. For arbitrary deterministic outputs $r(e)$ and $t(f)$, if they agree whenever those placements are disjoint, both outputs are constant. No covariant port selector can agree everywhere. In the nondegenerate regime the free progression supplies the injection.

Choose a pole $o$ outside the finite seed $A$. For each $x\in A$ the map $u\mapsto s_{ou}x$ on $u\ne o$ is injective by contact and involution. Avoiding any finite forbidden set therefore rules out only finitely many $u$. One choice moves the entire seed away from that set. Now take any two left placements and move the right seed off their union. Agreement with this one right reading forces their left answers to coincide. Interchange sides to finish. A constant port selector contradicts transitivity. ∎

[Worlds.move, bridge, agreement, noPoint](SharedReference.lean#L7951) · [Synchrony.noneShared](Synchrony.lean)

## 2. What it did NOT force

**The Collision Ledger**

| Proposed implication | Witness and missing premise |
|---|---|
| Different systems must lose their common frame | $A_i,B_j$ at all simultaneous placements, $T=\{1\}$. Each recovers $e$ and neither determines the other set. |
| A single shared port is necessary for common information | With $q(x)=-1/x$, $T=\{1,q\}$, both determine $\{e(0),e(\infty)\}$. No individual port is guaranteed. |
| Common loss means joint erasure | $(1,h,i,j)$ and $(hk^{-1},k,i,j)$ have equal right readings and different left frames when $h\ne k$. Retaining the left reading separates them. The pair always recovers the entire world. |
| Two named images suffice | The identity and $x\mapsto-x$ agree on $0,\infty$ and differ on $1$. Both are admissible with the six and seven sets. |
| Complete isolated scalar descriptions determine alignment | With the left frame fixed, the right frames $1,q$ are identical to every independently relabelling-invariant scalar sensor. The question $h(0)=0$ separates them. |
| Reversible activity forces a loss | Apply a common exchange $g$ to both readings. The frames become $ge,geh$ and $h$ is unchanged. Apply $g$ again to recover the original joint reading. |

The last row is a written consequence of transport and involution. In particular a nontrivial reversible continuation is available even if one refuses a stationary counterexample. Neither the physical execution of that continuation nor the destruction of a record follows from the port law.

The earlier one-root result assumed a single covariant assignment of regions to roots. Distinct regions in that model imply singleton regions. The present counterexample allows systems with several internally related ports. It leaves the one-root result intact. If “genuinely distinct” means unequal **generated universes** by definition, two universal generated universes are excluded immediately. That definition gives no earlier moment at which a common record existed and was destroyed.

The rational model, the sets, the range of possible relative placements, the interpretation of an attained reading, the target and the operations allowed on that reading are supplied. The selection of triples uses no distinguished input position. The aligned case uses a genuine correlation of the admissible worlds. It shows that correlation is consistent with the axiom. It does not derive synchronization from the axiom. A frame is a covariant assignment of roles to ports. An absolute scalar coordinate system has not been extracted from an unlabelled universe. The invariant of a pair of frames $e,f$ under simultaneous relabelling is their relative map $e^{-1}f$. Conversely equal relative maps imply simultaneous relabelling by a single automorphism.

[Gauge.intrinsic and complete](SharedReference.lean#L8012) · [Equal-size disjoint four-port configurations with inequivalent exchange incidence](SharedReference.lean#L8390)

## 3. Exact minimum repair

### The Reference Cost Theorem

Take the **largest record available separately to both** and ask for the original left frame. An additional unrestricted tag $\tau(e)$ works exactly when

$$
\forall a,b,\qquad b\in C_T(a)\ \land\ \tau(a)=\tau(b)\quad\Longrightarrow\quad a=b.
$$

This is Orbit.price, a direct specialization of Obelisk.recovery_iff_constant_on_fibres. Every class must have distinct tags internally. Conversely, return the unique member of the reported class carrying the tag. In the coset description all classes have size $|K_T|$. Choosing one representative $a_C$ per class, the tag $a_C^{-1}e$ belongs to $K_T$ and the decoder returns $a_C$ times the tag. Thus the minimum unrestricted alphabet is precisely $|K_T|$. The group expression and representative construction are written deductions. Lean verifies the full fibre criterion and the two sharp costs below.

**Zero shared points, exactly one bit.** For $q(x)=-1/x$, the class of $e$ is exactly $\{e,eq\}$ because $q^2=1$ and $q\ne1$. The unordered pair of ports above is unchanged. Choose one frame per class and record whether the actual frame was the chosen one. That bit attains the lower bound.

**One shared point, countably many symbols.** For $t(x)=x+20$ the same class contains $1,t,t^2,\ldots$. Their values at zero are $0,20,40,\ldots$. A finite tag collides. Three rational projective images determine a frame and admit a countable code, giving attainment. Each actual world still has only two choices of **relative** placement. One bit can name $h$. The infinite cost concerns recovering **which left frame** from common information alone.

The freedom to choose a representative matters. Any tag invariant under postcomposition by every automorphism is constant on frames. With that restriction, even an unbounded tag cannot repair a class containing two frames. Orbit.invariantTag proves this distinction. The cost of a tag here measures its alphabet, with no requirement that an isolated party can synthesize it without an additional reference.

[Orbit.price, exactLoss, invariantTag, double, keepsPair, lost, bit, infinite, countable](Orbit.lean) · [Native component checks](orbitrun/stdout.txt)

### The Reference Calibration Theorem

In the general guarded model, knowing all images of the named points in $S$ determines the automorphism exactly when the only automorphism fixing $S$ pointwise is the identity. Equal readings give an element of this stabilizer by taking one inverse. Any nonidentity member collides with the identity. Two names always fail under the room condition because $s_{ab}$ fixes their endpoints and moves other points.

The same criterion governs the earlier one-bit task. Independent parties receive disjoint pairs $(a,b)$ and $(c,d)$ and the receiver asks whether $s_{ab}(c)=d$. Give each party all predicates invariant under automorphisms fixing $S$ pointwise. These profiles suffice exactly when $S$ determines the full frame. Indeed the earlier Capacity.exact forces each message to distinguish its whole unordered input pair. A nonidentity stabilizer moves some unordered pair, which any such profile merges. A trivial stabilizer allows every equality test. This reasoning uses independent messages over **all** disjoint partner inputs. No efficiency assertion is made about the predicate profile.

[RefFrame.base and pairFails](SharedReference.lean#L7820) · [Gauge.criterion and equivalence](Gauge.lean)

### The Adaptive Probe Theorem

Now take the **relative alignment** as target through its complete profile of questions $h(x)=y$. Different alignments give different profiles. On the rational model, for any finite seed exclusions with an admissible placement, two image queries still admit infinitely many consistent alignments, even if the second point depends on the first returned image. Normalize the queried points to zero and infinity, vary the positive integral dilation and conjugate back. An unanchored input meets each forbidden output for at most one dilation. Discarding finitely many leaves infinitely many. A repeated point is covered by fixing a further distinct point. No finite tag after those responses can suffice. Three distinct images suffice by term generation.

For $N\ge1$ distinct possibilities agreeing on the same two distinct images, allow $k$ adaptive **yes/no equality** tests followed by an unrestricted tag of $m$ symbols. For $0\le k\le N$,

$$
\boxed{\text{recovery possible}\quad\Longleftrightarrow\quad m\ge1\ \land\ k+m\ge N.}
$$

A question at an anchor has a constant answer. At a third input, two different alignments cannot share an image. Hence every informative equality test singles out at most one candidate. Follow the common answer at each node. At least $N-k$ candidates have the same transcript, so the fibre theorem requires at least that many symbols. For attainment scan $k$ candidates at one fixed third point, and assign distinct tags to the untested remainder. A yes identifies its candidate. With all answers negative, read the tag. The minimum fixed-length cost is $\lceil\log_2\max(1,N-k)\rceil$ bits. Tests alone take $N-1$ questions. Reading the full image at a third point is a different operation.

The illustrated scan uses $h_i(x)=ix$, $i=1,\ldots,N$, with the disjoint four-port seed sets $\{\infty,0,1,-1\}$ and $\{2,3,4,5\}$. The Lean proof supplies arbitrarily large families also for the unlabelled six and seven sets using finite avoidance. It does not require that every integer dilation work for those larger sets.

[Alignment.abundant, adaptive, noFinite](SharedReference.lean#L8137) · [Binary.needle, residual, lower, resolves, exactPrice](SharedReference.lean#L8258) · [Synchrony.rawCost](Synchrony.lean)

## 4. Next foundational reduction

### The Joint Erasure Criterion

For any proposed subsequent record $J(w)$, the exact condition for genuine loss of the previous alignment is

$$
\exists u,v,\qquad J(u)=J(v)\quad\land\quad h(u)\ne h(v).
$$

This is the negative direction of the same fibre theorem for the old relative map, or equivalently its whole continuation profile. A claim of compulsory forgetting needs that collision **for every admissible subsequent record**. The joint reading $(L,R)$ is an explicit failure of that universal statement, even with relative placement uncertainty. A proposed boundary rule has to explain why the pair cannot be retained, or why every admissible update merges two old alignments. The port sentence alone admits the reversible update above.

Thus the exact obstruction already present here is the loss of *separate universal access* under more than one possible relative placement. An irreversible transition requires a further restriction on what can physically cross the boundary.
