# The anchor that cannot name a side

**Causal Boundary Rigidity • A finite construction and an infinite obstruction**

[Integrated proof](AnchorUse.lean#L10046) · [New proofs](Anchor.lean) · [Axiom inspection](AnchorUse.log) · [Audit](Audit.md)

Two systems can be forced to agree on precisely one finite, nonempty set of reference ports. Each can build that set from its own two unordered pairs. They can use it as an exchange. Neither can name which of the two ports comes first. Pooling the records resolves that order and still leaves an independent twofold ambiguity.

The decisive question is what survives the cut. **Even the totality of independently common answers, supplemented by the ordered anchors, loses infinitely many joint distinctions. One more unordered pair restores all of them.** This is an obstruction to a particular architecture. The underlying exchange remains reversible.

## 1. What the record forced

### The Two-Pair Theorem

Use the guarded port sentence $ \mathrm{Obelisk.One.Axiom} $ and the model verified in [RationalPorts.sentence](AnchorUse.lean#L6578). The model has ports $P=\mathbb Q\cup\{\infty\}$. For distinct finite anchors,

$$
s_{a,b}(x)=\frac{(a+b)x-2ab}{2x-a-b},\qquad s_{\infty,b}(x)=2b-x.
$$

The conventions are projective. A pole maps to infinity, infinity maps to the midpoint in the first formula, and coincident anchors act by identity. The formulas specify a countermodel to a universal claim. The axiom does not select the rationals. A frame $e$ is any bijection preserving the ternary operation. Products act from right to left. Sets of pairs in this study are unordered at both levels. The two systems have distinct roles.

Suppose the unknown exchange with anchors $a,b$ swaps each of two distinct off-anchor pairs $X,Y$. Write $s_X$ for the exchange anchored at the endpoints of $X$. Then in this model

$$
\{z:s_X(z)=s_Y(z)\}=\{a,b\}.
$$

Reciprocity makes both companions send $a$ to $b$ and $b$ to $a$. A third agreement forces equality on all ports by generation from three distinct ports. Equality of nondegenerate exchanges forces equality of their fixed pairs, contradicting $X\ne Y$. One observed pair need not suffice. The observation $\{-1,1\}$ is consistent with every anchor pair $\{n+2,1/(n+2)\}$ for $n\in\mathbb N$. These give distinct exchanges. The unrestricted repair alphabet for that one-pair problem is exactly countably infinite. [Equalizer.exactTwo, solved, noFinite and countable](Equalizer.lean)

Here is a finite implementation for two disjoint inputs. Use the symbols $D_t$ for the two-pair record of one system and $R$ for the pooled record.

$$
D_t(e)=\big\{\{e(t),e(-t)\},\{e(3t),e(-3t)\}\big\},
\qquad R(e)=(D_1(e),D_2(e)).
$$

Neither input contains either anchor. Each side generates candidates by applying $s$ to all $4^3$ triples in its own support and then retains those where its two companion exchanges agree. The identities

$$
s_{-t,3t}(t)=\infty,\qquad s_{-3t,t}(3t)=0
$$

put both answers among the candidates. The theorem excludes all others. For arbitrary $e$, preservation of the exchange transports the calculation. Thus both sides obtain

$$
P(e)=\{e(\infty),e(0)\}.
$$

Using both orders of these two distinct ports on any input $x$ gives the singleton answer $\{e\ell e^{-1}(x)\}$, where $\ell(x)=-x$. No choice of a positive member of a pair occurs in the rule. These are finite set operations, with no assertion about reversible circuit synthesis. [Build.construct, common and useGate](Build.lean)

### The Unique Common Anchor Theorem

Call $C$ common when each side can compute exactly the same $C(e)$ from its own input alone, for every frame. The two decoders may differ. A port set $S$ respects relabelling when $S(he)=hS(e)$. **Every common, relabelling-respecting, finite nonempty port set equals $P$.** Existence and uniqueness both hold.

To see why, the involution $j_t(x)=3t^2/x$ permutes the two pairs inside $D_t$ while swapping the anchors. Consequently

$$
C(e)=C(ej_2)=C(ej_2j_1)=C(e\sigma),\qquad \sigma(x)=4x.
$$

For the identity frame the actual chain begins as follows. Each entry lists the two positive magnitudes, with both signs present in the corresponding pairs.

| Frame | Left | Right | Ordered anchors |
|---|---|---|---|
| $x$ | $1,3$ | $2,6$ | $\infty,0$ |
| $12/x$ | $4,12$ | $2,6$ | $0,\infty$ |
| $4x$ | $4,12$ | $8,24$ | $\infty,0$ |
| $48/x$ | $16,48$ | $8,24$ | $0,\infty$ |
| $16x$ | $16,48$ | $32,96$ | $\infty,0$ |

The first two rows have equal right readings. The second and third have equal left readings. Repeat. This is a chain of possible inputs connected by equal readings. **No independent movement, physical transition, clock or schedule was used.**

If $S$ contains a nonzero finite $x$ at the identity, it contains $4^n x$ for every $n$. Finiteness rules this out. The local symmetry $j_1$ swaps the two remaining candidates. Nonemptiness forces both. Covariance transports this equality to every frame. The common-answer condition alone yields the scaling collision, even for outputs with no covariance. Finiteness and covariance enter the uniqueness assertion. [Shared.invisible and scale](Shared.lean) · [Unique.possible, escape and force](Unique.lean)

### The Two-Call Theorem

What if the input sockets of the physical gate are ordered? Suppose a local controller returns a nonempty set of valid orders of the two derived anchors, depending only on its own two pairs, and respects every port relabelling. Its output must consist of **both** orders. The symmetry $j_t$ fixes the local data and interchanges the two calls. A nonempty invariant subset of that two-element set is the whole set. Both orders are attainable and give the same exchange.

This is an exact bound on distinct ordered requests in a symmetric batch. An unordered primitive can instead take $P(e)$ directly. A device required to issue exactly one ordered request needs extra structure or pooled data. The obstruction alone cannot make a deterministic choice happen. [Calls.mandatory, attainable and pooled](Calls.lean)

### The Joint Compass Theorem

Define $K(e)=(e(\infty),e(0))$. With both inputs, test each candidate order $(a,b)$ by the relation

$$
\exists x\in\mathrm{supp}(D_1)\quad s_{a,x}(b)\in\mathrm{supp}(D_2).
$$

At the identity, infinity first sends the candidate $x$ to $2x$. Zero first gives $x/2$. The former succeeds and the latter always fails. Thus **pooling the two inputs orders the roots without a pre-existing mark on either root**. Distinguishing the two systems' roles is part of this test. No single side can do it, by $j_t$. [Compass.alone, jointKey and ordered](Compass.lean)

The entire joint ambiguity is

$$
R(f)=R(e)\quad\Longleftrightarrow\quad f=e\ \text{or}\ f=e\ell .
$$

Indeed the ordered roots agree. In $e$ coordinates the image of $1$ under $f$ can only be $\pm1,\pm3$. Its negative partner is fixed by the derived gate. The identity $s_{\infty,1}(-1)=3$ rules out $\pm3$, which would send $3$ to $\pm9$ outside the first support. Three points determine the frame. Both surviving possibilities give exactly the same inputs. [Resolution.classify](Resolution.lean)

The ambiguity of $e$ versus $e\ell$ is a **common carrier phase**. The relative placement of two synchronized copies stays the identity in both cases. The earlier mismatched-device phase has a different meaning and is treated below.

## 2. What it did NOT force

### The Active Synchronization Theorem

The earlier six-port and seven-port systems also survive the stronger challenge. At the identity their two templates are

$$
A_i=\{\infty,0,1,-1,3/2,12-i\}, \qquad
B_j=\{2,3,4,8/3,6,13,19-2j\}, \quad i,j\in\{0,1\}.
$$

In each set the earlier selector finds the unique distinct triple $a,b,c$ in the set for which $s_{a,b}(c)$ and $s_{a,c}(s_{b,c}(a))$ also belong. At identity these are $(\infty,0,1)$ and $(2,3,4)$. On the right put $u=s_{a,c}(b)$ and take $(u,s_{u,a}(c))$. The result on both sides is the same ordered pair after transport by $e$.

Now give each side an unordered packet consisting of its template in the two frames $e$ and $e\ell$, without indicating which member is current. Applying the selector to every member still gives a singleton ordered anchor pair on each side. The recovered gate actually interchanges the two distinct live sets on each side. Both packets, both ordered anchor answers and the entire gate as a function of a probe agree between the two phases. The live states return after two uses. Keeping the two live readings retains the phase and is allowed. [Shadow.reconstructA, reconstructB, applied, activeBoth, unchanged and noOrientation](Shadow.lean)

### The Moving Record Theorem

Even requiring a change of the visible record fails to force a mark. In the two-pair construction take

$$
g=s_{1,-1}, \qquad g(x)=1/x.
$$

There is a finite pooled way to obtain its transported anchors. From $K=(a,b)$ retain the members $x$ of the first support for which $s_{a,x}(s_{a,b}(x))$ still belongs to that support. At identity this tests whether $3x$ lies in $\{\pm1,\pm3\}$. The answer is the unordered pair $\{-1,1\}$. It defines the gate without choosing a sign. The induced action on records is

$$
R(e)\longmapsto R(eg)\ne R(e),\qquad R(eg^2)=R(e).
$$

The ordered anchors exchange places. Both input sets change, as is also seen by taking reciprocals of their magnitudes. Since $g\ell=\ell g$, the two compatible frames give identical next records. The four frames $1,\ell,g,\ell g$ form a square with two visible records. The upper layer in the illustration shows the image of the port $1$ as a diagnostic of the underlying frame. A viewer of the pairs alone has no such diagnostic. [MotionTest.select, moves and active](MotionTest.lean)

### The Commutation Theorem

For any involution $\ell$ of the frame group define $Q(e)=\{e,e\ell\}$. For an arbitrary template operation $g$ define its complete transported action $G_g(e)=ege^{-1}$. A target is recoverable if it is a function of the available record on its attained values. Throughout this report the Lean equivalence is **Obelisk.recovery_iff_constant_on_fibres**.

$$
\boxed{\quad
Q\text{ recovers }G_g
\ \Longleftrightarrow\ g\ell=\ell g\
\Longleftrightarrow\ Q\text{ recovers }[e\mapsto Q(eg)] .
\quad}
$$

For the gate compare $ege^{-1}$ with $e\ell g\ell e^{-1}$. For the successor compare $\{eg,eg\ell\}$ with $\{e\ell g,e\ell g\ell\}$. Either equality is equivalent to commutation. If commutation fails then the old record plus either full gate or successor determines the entire frame. If $g=s_{a,b}$, the guarded fixed-port law with three distinct ports makes commutation equivalent to $\ell$ preserving the unordered pair $\{a,b\}$, possibly exchanging its members.

Commuting operations can be composed for every finite word. The record trace remains a function of the initial record. Applying the one-step criterion inductively gives the same conclusion for deterministic choices made from the visible trace. The word version is checked in Lean. The adaptive extension is this direct induction. An arbitrary single probe of two unequal gates need not separate them. [Axis.criterion, exposure, anchors and allWords](Axis.lean) · [Resolution.law and ifBroken](Resolution.lean)

### The Reversible Record Theorem

This conclusion covers **every deterministic, relabelling-respecting self-map of the attained two-pair records**. For any such map $F$, its output at the identity must be some $R(g)$. Relabelling by $e$ now gives $F(R(e))=R(eg)$. The commutation theorem forces $g\ell=\ell g$. Thus $g^{-1}$ defines its inverse. Equivalently, the possible updates are the right actions of the centralizer of $\ell$ modulo $\{1,\ell\}$. [OrbitLaw.classification, reverse and noLoss](OrbitLaw.lean)

This statement concerns a fixed transitive family of records. A different output type, an extra register, stochastic updates or a restricted set of frames change its hypotheses. Even without a quotient one may let both physical frames move together and retain the full frame, or retain the complete current readings. Nothing about the port sentence forbids these implementations.

## 3. Exact minimum repair

### The Infinite Common Loss Theorem

For **any** common answer $C$, including an arbitrary bundle of such answers, consider the very generous boundary $(C(e),K(e))$. For each starting frame all inputs $e\sigma^n$ yield exactly that same record. Yet their pooled records are pairwise different. Otherwise the classification of $R$ would give $4^n=\pm4^m$ by evaluating on $1$, forcing $n=m$.

By **Obelisk.recovery_iff_constant_on_fibres**, any repair for $R$ on this boundary must assign a different code to every member of that infinite sequence. No finite alphabet suffices. An exact repair uses

$$
E(e)=\{e(1),e(-1)\}.
$$

The pair $(K,E)$ and $R$ recover each other. Three ports determine a frame, and allowing either member of $E$ in third position gives exactly the two frames already identified by $R$. The finite test in MotionTest.select extracts $E$ from $R$. An unordered pair of rational ports has a countable coding, so the optimal unrestricted auxiliary alphabet has cardinality $\aleph_0$. This code can itself be computed from $R$. A single relational object can carry unbounded classical information. [Shared.different, retained, lower, enough and upper](Shared.lean)

### The Point Selection Theorem

Allow any fixed index set of individually named outputs, even infinitely many. If every output is a port that depends only on $R$ and respects all relabellings, then the entire output factors through $K$. Indeed for an individual output $p$, covariance gives $p(e)=e(p(1_G))$. Invariance under $\ell$ at identity forces $p(1_G)$ to be $\infty$ or $0$. Apply this argument at each index. Any further outputs of this form remain subject to the same restriction.

Consequently, even adding all such individually named outputs to an arbitrary common answer still leaves the infinite collision. One unordered pair **together with the two ordered anchors** suffices. This proves a sharp arity distinction in that output model. Index sets which transform under relabelling can themselves encode relationships and fall outside the point-selection result. [OrbitLaw.point](OrbitLaw.lean) · [Shared.pointCollapse](Shared.lean)

### The Universal Probe Theorem

Return to the earlier mismatched realization. Its worlds at a fixed seed $(e,i,j)$ have current frame pairs $(e,e)$ or $(e\ell,er)$, with $r=s_{2,3}$. The retained packets identify the seed and merge the two phases. Their relative placements are now $1_G$ and $\ell r$.

Ask each **current** frame to implement the same local template $\ell$ on a common rational port $x$. The left response is unchanged. The two possible right responses are

$$
e\ell e^{-1}(x)\quad\text{and}\quad er\ell r e^{-1}(x).
$$

Equality would fix $e^{-1}(x)$ under $(\ell r)^2$. At finite $y$ this reduces to $y^2=6$, impossible over the rationals. Infinity is also moved. Explicitly at identity the functions are $-x$ and $(49x-120)/(20x-49)$. At $x=0$ the second is $120/49$. The result is field-sensitive. Over the reals the two exceptional probes $\pm\sqrt6$ would agree.

**Every common rational probe detects the relative phase**, even when the probe is chosen from the seed. Equality of the two replies is the complement of the phase bit. With the packets available this comparison recovers the entire world. An auxiliary tag enables the right live response if and only if it separates the two phases at every seed. This is the exact one-bit lower and upper bound.

There is also a local correction problem. The same right live input arises from the aligned seed $e$ and the reversed seed $er$ with the opposite phase. The two desired original responses differ on every rational probe. One bit suffices to correct. The original joint packets already determine the seed, so a central device merely implementing the original gate has no such problem. [PulseBit.clash, moving, cost, response, localCollision and corrected](PulseBit.lean)

| Retained information | Target | Sharp extra alphabet |
|---|---|---|
| One observed pair $\{-1,1\}$ with unknown exchange | Whole exchange | Countably infinite |
| Either two-pair input | Common unordered anchors and gate | One symbol |
| Best independently common reference | Ordered anchors | Two symbols |
| Any common answer plus ordered anchors | Pooled two-pair record | Countably infinite |
| Ordered anchors and $E$ | Pooled two-pair record | One symbol |
| Pooled two-pair record | Full frame | Two symbols |
| Mismatched packets | Right live response on one shared rational probe | Two symbols |
| Mismatched packets and reply comparison | Full world | One symbol |

One symbol means zero added bits. For full frame recovery from $R$, a tag works exactly if $t(e)\ne t(e\ell)$ for every $e$. A Boolean tag exists by choosing a representative of each two-element fibre. No scalar label invariant under all ambient relabellings can do this. An encoding existence proof does not generate that mark internally. [Resolution.exactPrice, oneBit and invariantImpossible](Resolution.lean) · [Unique.orderPrice](Unique.lean)

## 4. Next foundational reduction

### The Exact Alphabet Theorem

This law applies to any frame group in the proof. Allow arbitrary output types for a record $A$ and a target $T$. Assume equality of each reading survives common left relabelling. Write

$$
H_A=\{h:A(h)=A(1_G)\},\qquad V_{A,T}=\{T(h):h\in H_A\}.
$$

Then

$$
A\text{ recovers }T\ \Longleftrightarrow\ H_A\subseteq H_T,
$$

$$
\exists\,t:G\to Y\ \text{with }(A,t)\text{ recovering }T
\quad\Longleftrightarrow\quad V_{A,T}\hookrightarrow Y .
$$

The first assertion follows by translating each pair of frames to the identity. For necessity in the second, pick one frame for each distinct target in the identity fibre. Their tags must be distinct. For sufficiency choose one frame $u$ for each attained $A$ value, and encode $T(u^{-1}e)$ in $Y$. Within one fibre the same $u$ is used. Equality of encoded values implies equality of targets after relabelling by $u$. The proof allows infinite alphabets. It is a statement about unrestricted exact classical tags. [Alphabet.kernel, order and price](Alphabet.lean)

The reduction distinguishes three possible physical requirements. Keeping the same two-pair record type under a deterministic natural update forces reversibility. Retaining only a common answer forces collisions even after ordering the roots. Requiring a mismatched live response forces a separating bit to survive. All three follow from explicit operations and equality of records. The lone sentence never requires private or joint information to be discarded. **The first compulsory loss here occurs precisely at a restriction of access. It cannot be promoted to a universal irreversible event.**
