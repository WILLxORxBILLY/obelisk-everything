# One bit can require both complete pairs

**A result on reachability, exclusion and the loss of a shared reference**  
18 December 2026 · [Standalone Lean proof](BoundaryLaw.lean) · [Kernel log](BoundaryLaw.log) · [Audit](Audit.md)

Two systems each know two distinct ports. The four ports are different. A receiver asks whether the exchange defined by the first pair interchanges the two members of the second. The answer is one bit. If the systems must each send a message before seeing the other input, **each message must determine its entire unordered pair**. This holds in every nondegenerate model of the port sentence. One can forbid any finite list of ports when choosing the partner that exposes a loss.

The consequence for forgetting runs both ways. Separate, reference-free descriptions can be complete in isolation and still lose arbitrarily much of the relationship. A record that retains the two pairs in a common port space preserves the relationship exactly. The axiom permits both. It cannot require a transition from one to the other.

## 1. What the record forced

### The Root Dichotomy Theorem

Use the guarded port sentence $h:\mathrm{Obelisk.One.Axiom}\ H$. Write $s_{ab}x$ for its exchange with coincident anchors acting as the identity. In the main results take three distinct ports, so the guarded room condition holds. The sentence is stronger than the assertion that two particular operations are perfect matchings. In this regime $s_{ab}$ fixes precisely $a,b$ for distinct anchors. It exchanges the remaining ports in pairs.

Suppose the system rooted at $x$ retains $D_x\subseteq P$. We test a **single rule** containing its root and satisfying

$$
y\in D_x\quad\Longleftrightarrow\quad s_{uv}y\in D_{s_{uv}x}
\qquad\text{for all }u,v,x,y.
$$

This is necessary for any parameter-free definition from one root in the exchange language. Each exchange is an automorphism by the transport law. Covariance is stated explicitly so the argument covers any such rule, even one given without a formula.

For $y,z\ne x$, the center construction gives an exchange fixing $x$ and carrying $y$ to $z$. Thus a region containing one other point contains every other point. Exchanges also act transitively on roots. Consequently there are exactly two possibilities on a nondegenerate carrier.

| Region rule | Reach from the root | Exclusion for different roots |
|---|---|---|
| $D_x=\{x\}$ everywhere | Zero steps | Yes |
| $D_x=P$ everywhere | At most one exchange using anchors in the region | No |

In particular, **if any two regions differ as sets**, all distinct roots have disjoint regions. No connectedness or exclusion axiom is needed for that implication. Different root *labels* alone do not ensure different regions. The one-step statement concerns the full family of exchanges with available anchors. It does not turn an arbitrary port into something generated from the root.

[Lean, lines 6620–6750](BoundaryLaw.lean#L6620) · Native.diagonal, Native.dichotomy, Native.reachable, Native.separate.

### The Generated Pair Theorem

There is a stronger meaning of “internal.” Allow exactly the terms obtained recursively from supplied generators using $s$, with no free extra ports. The hull of $x$ is $\{x\}$. The hull of two different ports $a,b$ is exactly $\{a,b\}$. Every exchange using only that hull fixes both members in the nondegenerate case. Even a single port chosen covariantly from the pair must belong to it, because $s_{ab}$ fixes both inputs and hence fixes the output.

On the four-distinct-port family below the two generated hulls are therefore disjoint. Each element comes with a finite term. This conclusion uses the given distinct inputs and the meaning of generated hull. An arbitrary invariant region may contain points that cannot be individually generated. In particular, term generation supplies no internal jump from one endpoint of a pair to its other endpoint.

[Lean, lines 7111–7156](BoundaryLaw.lean#L7111) · Anchors.singleton, Anchors.hull, Anchors.still, Anchors.separation, Names.pinned. The proof uses Seed.closed and Seed.onlyPair.

### The Fresh Partner Theorem

Let $p=\{a,b\}$ and $q=\{c,d\}$ be different pairs. They may overlap. For **every finite** $F\subseteq P$, there is a pair $r=\{x,y\}$ outside $F\cup p\cup q$ such that

$$
 s_p x=y,\qquad s_q x\ne y .
$$

Here is the key rigidity argument. A structure-preserving injection $g$ which fixes every point outside a finite set $E$ must be the identity. Fix any $y$. Pick $o\notin E\cup\{y\}$. Pick $x\ne o$ avoiding $E$ and $s_{oy}^{-1}E$. These choices exist because the free progression supplies infinitely many ports and each exchange is bijective. Then $o,x,s_{oy}x$ are fixed. Transport gives

$$
s_{o,g(y)}x=g(s_{oy}x)=s_{oy}x .
$$

Apply $s_{o,g(y)}$. The contact law and $x\ne o$ imply $g(y)=y$. This proves the assertion for arbitrary $y$.

Now set $E=F\cup p\cup q$. If no partner distinguished $p,q$, then for every $x$ outside $E\cup s_p^{-1}E$, the fresh pair $\{x,s_p x\}$ would satisfy $s_qx=s_px$. The automorphism $s_qs_p$ would have finite support. Hence it would be the identity. Equal exchanges have equal fixed sets, contradicting $p\ne q$.

This works after excluding the endpoints of all previous witnesses. In particular no finite list of exceptional ports can protect a collision.

[Lean, lines 7554–7662](BoundaryLaw.lean#L7554) · Capacity.smallSupport, Capacity.faithful, Capacity.witness.

### The One-Bit Rigidity Theorem

Take all ordered presentations of two disjoint pairs. Let $r(p),t(q)$ be arbitrary independent deterministic messages into arbitrary sets. Write $E(p)$ for the unordered endpoint set and $B(p,q)$ for the truth of $s_p(c)=d$ when $q=(c,d)$. Involution and symmetry remove endpoint order. The guarded reciprocal law gives $B(p,q)=B(q,p)$.

Write $R\Rightarrow T$ for recovery on attained records, exactly as in Obelisk.recovery_iff_constant_on_fibres. Then

$$
\boxed{\quad (r(p),t(q))\Rightarrow B(p,q)
\quad\Longleftrightarrow\quad
(r\Rightarrow E)\ \land\ (t\Rightarrow E).\quad}
$$

If $r(p)=r(p')$ for different endpoint sets, take a single fresh distinguishing $q$. Both inputs are admissible. The two messages coincide and the answers differ. Reciprocity proves the other direction of necessity for the second sender. Conversely decode the endpoint sets and perform the test. This proves the least sufficient record on each side, including against encoders that use arbitrary names and unlimited computation.

The primitive, unencoded question is intrinsic. Requiring a receiver to answer it for every disjoint partner and requiring independent encoders are operational choices. The theorem concerns exact deterministic records. No entangled or noisy encoder theorem is asserted.

[Lean, lines 7663–7698](BoundaryLaw.lean#L7663) · Capacity.exact, Capacity.attain, Capacity.least.

### The Four-Port Obstruction Theorem

Three distinct ports $a,b,c$ determine a word $T$ and a sequence of fresh fourth ports.

$$
T(x)=s_{a,s_{bc}a}(s_{ab}x),\qquad d_n=T^{n+2}(b),\qquad n\ge0 .
$$

The guarded free progression, transported to any choice of pole $a$, makes every $d_n$ different from $a,b,c$ and from every other $d_m$. This enumeration counts compositions. No clock or physical motion is assumed.

Give each pair $(a,b)$ and $(c,d_n)$ its complete profile of **all** truth-valued predicates invariant under simultaneous exchanges on that pair. Double transitivity makes the combined profile the same for every $n$. The finite joint test $T^{k+2}(b)=d_n$ is itself invariant under simultaneous exchanges of all four ports. Its answer is yes exactly when $k=n$. The complete joint response therefore varies over infinitely many possibilities. Further messages computed only from the separated profiles cannot help.

Even when the two pairs and their endpoints are unordered, pool the yes-indices over all eight orderings. Every spectrum contains $n$ and has at most eight members. Thus an equal spectrum can occur at most eight times on this family. No finite tag works in any nondegenerate model. On $N$ trials this argument gives a lower bound $\lceil N/8\rceil$ for the pooled target. A sharper equality follows in the concrete model below.

[Lean, lines 6770–7110](BoundaryLaw.lean#L6770) · Coordinates.infinite, Correlation.genuine, Correlation.spike, Correlation.noMessage, OrbitLoss.unsigned, OrbitLoss.lower, OrbitLoss.noFinite.

### The Four Faces Theorem

A concrete inhabitant of the full sentence is the rational projective line $P=\mathbb Q\cup\{\infty\}$. Coordinates are used to exhibit a model. They are unnecessary for the preceding universal proofs. With $[x,y]$ the determinant of representatives $(x,1),(y,1)$ and $(1,0)$ for infinity, distinct anchors satisfy

$$
s_{ab}x=y\quad\Longleftrightarrow\quad
[a,x][b,y]+[a,y][b,x]=0 .
$$

The Lean proof normalizes anchors by translation and inversion, proves the entire sample condition in the guarded sentence and transports back. Dilation then normalizes any distinct ordered triple to $(\infty,0,1)$ by an automorphism. Hence every invariant predicate of a triple has the same value on every distinct triple. For this statement invariance is under **all structure automorphisms**. No three-transitivity claim for the subgroup generated by exchanges is needed.

Use $(\infty,0,1,n+2)$. All four separately normalized triple profiles agree across the family, even when each profile contains every invariant predicate. The operation word is $T(x)=x+1$. A successful joint test $k$ entails

$$
[a,c][b,d]=(k+2)[a,d][b,c].
$$

Across the eight orderings the ratio is either $n+2$ or its reciprocal. Since $k+2\ge2$, only $k=n$ can pass. The original ordering attains it. This is an exact example where the full distinction is absent from every proper subset taken in its own reference frame. Shared transition maps between the local frames would be additional data.

[Model proof](Model.lean) · [Triple argument](Triple.lean) · [Unordered proof](Sharp.lean) · RationalPorts.sentence, TripleLoss.obstruction, FourPorts.spike8.

## 2. What it did NOT force

### The Interleaving Uniqueness Theorem

There are two different questions about symmetry here. The old rival names **two** perfect matchings $A,B$. On sites $(i,b)\in\mathbb Z\times\{0,1\}$, $B$ pairs the two members of each cell and $A$ pairs $(i,0)$ with $(i-1,1)$. The right chart reflects a cell index by $i\mapsto -1-2z-i$ and flips the bit. The two roots have local address $(0,0)$.

Take fixed rooted whole-cell sets $P,Q$ and require a disjoint, exhaustive partition for **every** integer $z$. This is equivalent to

$$
P(i)\quad\Longleftrightarrow\quad \neg Q(-1-2z-i).
$$

Setting one index to zero excludes every odd index on the other side. Exhaustion then includes every even index. The unique answer is the interleaving of even local cells. It is preserved under every map commuting with both named matchings. It is disconnected in the cell path and retains $z$ exactly. The $A$ edge leaving the left root hits the right cell of local index $-2z$.

This rival even occurs inside the full rational model. The embedding $(i,0)\mapsto4i+1$, $(i,1)\mapsto3-4i$ identifies $A(x)=8-x$, $B(x)=4-x$ on the odd integers with restrictions of exchanges anchored at $(\infty,4)$ and $(\infty,2)$. Both are fixed-point-free there. The two named anchors and the odd orbit are supplied.

If the region is selected by a one-root rule covariant under **all** ambient exchanges *before* choosing this frame, the parity rule cannot be its restriction. It retains a second site and omits another, violating the Root Dichotomy. This defeats interleaving in that language. In the marked language it remains a valid, and sometimes necessary, solution.

[Lean, lines 7159–7230](BoundaryLaw.lean#L7159) · FrameTest.unique, FrameTest.intrinsic, Interleave.rival, Concrete.action, Concrete.forbidden.

### The Whole-Orbit Counterexample

In the same inhabited model take $D_x=P$ everywhere. It respects every relabelling. The regions overlap and the joint incidence record recovers $z$ for every placement. For instance the right root coincides with the left-chart site of index $-1-2z$ and bit one. The identity memory also preserves every individual exchange. Even two ports already allow the universal overlapping region under the guarded sentence. The rational example avoids any reliance on that degenerate case.

Now take $D_x=\{x\}$ instead. Keep exactly every equality, $A$ and $B$ incidence among the retained sites in the two local charts. In that record $z=1,2$ coincide. Translating by $-1$ would produce $0,1$, which differ by contact. That shift therefore has no exact update on the quotient. Every positive $z$ has the same record. The guarded recovery test yields the precise boundary in this model.

$$
\boxed{\quad\text{Joint incidence recovers the placement}
\ \Longleftrightarrow\ \forall x,\ D_x=P.\quad}
$$

This is a statement about the specified incidence record, which contains no ambient port coordinates. A fixed extra word, a longer interaction history, or a shared reference changes the question. In particular the proof does not establish a compulsory physical erasure, a first observation or an irreversible flow of time. Both assignments live over the same exchange table. No choice between them follows from that table.

[Lean, lines 7330–7438](BoundaryLaw.lean#L7330) · Concrete.inhabited, Concrete.forced, Concrete.full, Concrete.exactLaw, Native.fullMemory, Native.minimalPort.

## 3. Exact minimum repair

For each row the lower bound compares inputs in one fibre of the retained record. The attaining decoder is given explicitly or by the guarded equivalence on attained records. A tag allowed to depend on the joint input is different from independently computed messages.

| Record and required target | Minimum repair | Attainment |
|---|---|---|
| Distinct intrinsic regions, placement among $1,\dots,N$ | $N$ symbols | Send the rank of $z$ |
| Same region rule, all integer placements | Countably many symbols | Send $z$ itself |
| Two isolated pair profiles, ordered progression on $N$ indices | $N$ symbols | Send the index and test equality |
| All separately normalized triples, unordered rational family on $N$ indices | $N$ symbols | Read the unique successful index, or transmit its rank |
| All disjoint partners, one-bit incidence | Each local record must determine the unordered endpoint set | Send the unordered set itself |
| Ports as carriers with invariant scalar side information | Two port slots per side for ordered inputs | Keep both endpoints |
| One joint encoder, incidence with both outcomes attainable | Two symbols | Send the truth value |

**The Two-Name Theorem.** One equivariantly selected port is one of the two inputs. An exchange fixing it can move the other to a fresh port. No invariant scalar, even an infinite profile, notices. The one-bit theorem exposes the collision using a common partner, even if the opposite party sends everything. Two ordered port slots suffice. This cost measures equivariant port slots. An arbitrary abstract encoding of a pair into one symbol of a sufficiently large alphabet is a different resource.

**The Equality Rectangle Theorem.** Put $L_i=(\infty,2i)$ and $R_j=(-1,4j+1)$ for natural indices. Every left pair is disjoint from every right pair by parity. The first exchange sends $-1$ to $4i+1$. Thus the question is exactly $i=j$. On $N$ choices per side the matrix is the identity. If two rows get the same code, one diagonal column distinguishes them. The column argument is identical. The sharp independent fixed-length price is $\lceil\log_2 N\rceil$ bits on **each** side for $N\ge1$. A joint encoder needs one bit for $N\ge2$. The bit limit on the display uses the low bits of the index as a concrete example. The proof excludes every insufficient deterministic encoder.

[Equality proof](Equality.lean) · [Equivariant port proof](Names.lean) · [16-row receipt](bitrun/native/left16.checked.out) · [16-index triple repair](computation/native/deck16local.out) · [Placement collision](computation/native/backlocal.out).

### Evidence and scope

The [standalone source](BoundaryLaw.lean) was checked with Lean 4.36.0, one file at a time, with warnings treated as errors. Its 727 declarations proved by theorem or lemma comprise 603 inherited and 124 added here. The 733 printed axiom reports include six dependency checks. The separate [guard probe](Probe.lean) uses the irredundant continuation result with its hypothesis intact. Only the three permitted standard axioms occur. The proof uses no build commands. [Replay record](replay-complete.log) · [Input hashes](upstream.sha256).

The native replays cover the two rational families and the interleaving controls. They include 34 new checked receipts with matching local recovery minima. Equal normalized jobs can share a digest. See [finite runs](computation/stdout.txt), [one-bit runs](bitrun/stdout.txt) and the [audit](Audit.md). Run `sh Recheck.sh` from the extracted package on the configured host. The combined proof is the entry point. Individual fragments are assembly inputs.

## 4. Next foundational reduction

The first failed implication is precise. A rooted covariance rule does not imply that two different roots have different retained sets. The universal assignment refutes it. With a named pair of matchings, the rule need not even respect every other exchange. This is why a rejection of interleaving cannot by itself force erasure.

There is a sharper remaining choice. **Does the receiver retain a common reference before the two local descriptions are formed?** If it retains one, preserving both unordered pairs suffices for every symmetric comparison of those pairs. If the two inputs are each reduced to their separately invariant descriptions, no decoder can restore even the incidence bit in general. How an actual physical dynamics would impose that reduction is additional structure. The exchange law alone leaves the joint carrier admissible.
