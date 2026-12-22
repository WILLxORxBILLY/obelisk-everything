# Two simultaneous exchanges and an infinite loss of common access

**18 December 2026** · [Integrated Lean proof](Synchronization.lean#L9198) · [New results](Lockstep.lean) · [Axiom inspection](Synchronization.log) · [Verification](Audit.md)

Can two systems lose their shared reference when neither can move by itself? **Yes.** Two involutions, executed by one coupled operation, can destroy every finite shared landmark set. Can the port sentence itself require that operation or force irreversible erasure? **No.** The same algebra permits a nonstationary synchronized realization. The difference can be isolated in a single equality of permutations.

## 1. What the record forced

### The Simultaneous Exchange Theorem

Let $s_{ab}$ denote the exchange derived from the guarded Obelisk port sentence, with fixed anchors $a,b$ and a pairing on the remaining ports. A frame is a bijection preserving the exchange. Write $G$ for the frame group, with $(ef)(x)=e(f(x))$. Two frames $e,f$ have relative placement $h=e^{-1}f$.

Take a single coupled operation, acting on both frames at once,

$$
D(e,f)=(e\ell,fr).
$$

Here $\ell,r$ describe the local exchanges in the systems' own coordinates. No move of a single component is available. In current coordinates the two transformations are $L=e\ell e^{-1}$ and $R=frf^{-1}$. Cancellation gives

$$
\boxed{\operatorname{rel}(D(e,f))=\operatorname{rel}(e,f)
\quad\Longleftrightarrow\quad L=R.}
$$

For literal nondegenerate exchanges, equality of the permutations holds exactly when their unordered anchor pairs are the same. Each exchange fixes exactly its two anchors. Conversely, exchanging the order of the anchors leaves the map unchanged. This uses the usual room condition of three distinct ports.

**Consequently, if each system uses two of its own disjoint input ports, their relative placement must change.** One unmatched anchor suffices for the proof. The right exchange fixes it. The left exchange moves it by Obelisk.One.Axiom.fourth. Unchanged placement would make the two ambient actions identical, a contradiction. This part holds for every model under those hypotheses.

A synchronized family consisting of all $(e,e)$ is closed under $D$ iff $\ell=r$. For involutions the smallest family containing all synchronized placements and closed under $D$ is exactly

$$
\mathcal W=\{(e,e):e\in G\}\ \cup\ \{(e\ell,er):e\in G\}.
$$

Its possible relative placements are **derived** as $1$ and $p=\ell^{-1}r$. There is no input list of relative placements. The proof takes the image of the diagonal once, then uses $D^2=1$. If a fixed initial placement is studied, the same first-step change applies. The stronger impossibility for common records below uses all simultaneous relabellings and both branches without a supplied branch label.

[Formal proofs of stability, the unmatched anchor, least closure and both one-sided collisions](Synchronization.lean#L9198)

### The Two-Phase Theorem

The witness uses the guarded rational model $P=\mathbb Q\cup\{\infty\}$ from the earlier study. The integrated file includes the proof of [RationalPorts.sentence](Synchronization.lean#L6578). The unlabelled input sets are

$$
A_i=\{\infty,0,1,-1,3/2,12-i\},\qquad
B_j=\{2,3,4,8/3,6,13,19-2j\},
\qquad i,j\in\{0,1\}.
$$

They are disjoint and contain independent private choices. On either input set $U$, use the **same rule**. Select the unique ordered triple of distinct elements $(a,b,c)$ satisfying

$$
s_{ab}(c)\in U,\qquad s_{ac}(s_{bc}(a))\in U.
$$

Return the image of the entire set under $s_{ab}$. Uniqueness is inherited from the kernel-checked finite certificates and transport. The two readings pick $(\infty,0,1)$ and $(2,3,4)$ respectively in template coordinates. The local exchanges are thus

$$
\ell(x)=-x,\qquad r(x)=\frac{5x-12}{2x-5}.
$$

On the projective line a vanishing denominator represents infinity. In particular $r(\infty)=5/2$ and $r(5/2)=\infty$. The input sets remain disjoint in both phases for all private choices and all simultaneous relabellings.

A world is $(e,i,j,b)$. Its two current frames $(E,F)$ are $(e,e)$ for $b=0$ and $(e\ell,er)$ for $b=1$. Its physical readings are $A=EA_i$ and $B=FB_j$. Applying the stated set operation to both readings is exactly $b\mapsto1-b$. The operation needs no sensor for $b$. It does not read the other input or use a time stamp. The logical closure of the two cases is enough for the argument. Actual evolution through them is an additional interpretation.

This is a static formulation as well. On the set of all frames the maps $e\mapsto e\ell$ and $e\mapsto er$ are two perfect matchings. Involution gives reciprocity. Cancellation and the nonidentity of both maps give the absence of fixed points. The last assertion follows directly from their distinct fixed anchor pairs and the existence of other ports. These matchings are consequences of the chosen two local anchor pairs. The guarded axiom alone does not designate those pairs as physical operations.

[Pulse.leftRule and rightRule](Synchronization.lean#L9432) · [Witness.allStates and oneRule](Synchronization.lean#L9609) · [Exact rational witnesses](computation/table.json)

### The Infinite Ambiguity Theorem

Define $D(r,T)$ to mean that a deterministic decoder on attained values of the record $r$ recovers the target $T$. The only recovery principle used for the collisions and repair results is **Obelisk.recovery_iff_constant_on_fibres**,

$$
D(r,T)\quad\Longleftrightarrow\quad
\forall u,v,\quad r(u)=r(v)\Longrightarrow T(u)=T(v).
$$

The common record concerns answers that **each side can produce separately**. A joint receiver has different information. A target may itself be an entire response function.

For the coupled rule the nontrivial relative placement is

$$
p=\ell r,\qquad p(x)=\frac{5x-12}{5-2x}.
$$

Write the two types of possible worlds in terms of their current left frame $E$. The alternatives are $(E,E)$ and $(E,Ep)$. Thus, fixing private choices, the sequence

$$
(E,E)\;\sim_L\;(E,Ep)\;\sim_R\;(Ep,Ep)\;\sim_L\;
(Ep,Ep^2)\;\sim_R\;\cdots
$$

must have one common answer. Each link preserves the complete reading of the indicated side. These are alternative worlds. **No single physical trajectory traverses that sequence.** The physical operation returns to its input after two applications.

The exact theorem for every target $T$ is

$$
\boxed{
D(A,T)\land D(B,T)
\quad\Longleftrightarrow\quad
D\big(w\mapsto E\langle p\rangle,T\big).
}
$$

For necessity, varying each private bit separately removes it from any common answer. The equal-reading links force equality along every finite chain. For sufficiency, knowing the left frame determines its class directly. The right frame belongs to the same class in either phase. In Lean the class is defined by the reflexive, symmetric and transitive closure of these links. The coset notation is its equivalent written description, since the allowed links multiply on the right by $1,p,p^{-1}$.

To see why the class is infinite, start at zero. The rational recurrence gives

$$
0,\quad -\frac{12}{5},\quad -\frac{120}{49},\quad
-\frac{1188}{485},\quad\ldots
$$

The map takes the nonpositive rationals into themselves and is strictly increasing there. Indeed $p(y)-p(x)=(y-x)/((5-2x)(5-2y))$. Since $p(0)<0$, its orbit through zero is strictly decreasing. Consequently all its nonnegative powers are different. No finite tag attached to any separately common answer can recover the current left frame. A countable alphabet suffices by coding the images of three generating points.

[Escape.descent through precise](Synchronization.lean#L9484) · [EndToEnd.commonLaw, anyCommon, attainable](Synchronization.lean#L9816)

### The Finite Landmark Theorem

The ambiguity is stronger than loss of the whole frame. Let $S$ be **any nonempty finite subset** of the template, with the target the unlabelled set $E(S)$. For every separately common answer $C$ and any auxiliary tag $\tau$ with a finite alphabet,

$$
\boxed{\neg D\big((C,\tau),\, E(S)\big).}
$$

Even a tag chosen by someone with access to the entire world cannot suffice. A countable tag attains the bound. No assertion is made that an isolated system could generate that additional tag from the common record.

**Proof.** First, $p$ has no fixed rational point. A finite fixed point would satisfy $x^2=6$, impossible by reducing the numerator and denominator and checking divisibility by two. Infinity and the pole are checked separately. There is no two-cycle either. For finite $x,y$ with $p(x)=y$ and $p(y)=x$, subtraction of the two cross-multiplied equations forces $x=y$. The exceptional points are checked directly.

Thus $x,p(x),p^2(x)$ are distinct. If two different powers agree at $x$, they agree at those other two points as well because powers commute. Any three distinct ports generate the rational projective line by finite exchange expressions, as proved in [Generators.triple](Synchronization.lean#L7866). The powers would agree everywhere, contradicting the orbit at zero. Every point therefore has an infinite, repetition-free forward orbit.

Choose $x\in S$. Consider synchronized worlds with left frames $1,p,p^2,\ldots$. All have the same common answer. A finite tag would let the decoder return only finitely many finite sets there. Their union would contain every $p^n(x)$, a contradiction. The proof works even when the role of $x$ inside each returned set is completely anonymous. ∎

[Landmarks.free, noTag, noFiniteSet and countableRepair](Synchronization.lean#L9924)

## 2. What it did NOT force

### The Active Synchronization Counterexample

The same raw sets can generate a common pair of **derived** anchors. From the right-selected triple $(a,b,c)=(2,3,4)$ compute

$$
u=s_{ac}(b)=\infty,\qquad v=s_{ua}(c)=0.
$$

The left already selects $\infty,0$. If both use this common pair, then the action is $(e,e)\mapsto(e\ell,e\ell)$. Every frame changes, applying it twice restores the input, and the relative placement is identically one. The construction respects arbitrary simultaneous relabellings. A single rule can distinguish the two template types by their cardinalities and use the corresponding recipe.

More generally, any finite sequence of common ambient exchanges preserves $e^{-1}f$. Both sides can recover their shared frame while retaining their private variations. The previous counterexample therefore survives even an objection to stationarity.

| Assumption removed | What survives |
|---|---|
| Independent movement | A single coupled rule still forces two relative placements when it exchanges distinct raw anchor pairs. |
| Execution in physical time | Closure under the coupled rule suffices to generate the two alternatives statically. |
| Restriction to raw anchor pairs | Both sides can compute the same pair internally. Active synchronization survives. |
| Admission of both phases | For either fixed, known phase the right frame is a known transform of the left. Universal access returns. |
| Requirement that a record be unchanged by the simultaneous reversal | The pair of current raw readings recovers the whole world, before and after the update. |
| Requirement that all physical updates respect the chosen rule | The port sentence supplies no designated transition at all. |

A clock need not drive this calculation. However, lack of a clock does not imply that every record is invariant under the operation. Both current readings can change observably. Their comparison can identify the phase.

The stronger guarded port law, a nondegenerate witness, two templates, the admissible simultaneous relabellings and private variants, and the choice of allowed records are explicit. The operation on the unlabelled sets is definable from their exchange incidence. Definability does not require the domain of physically possible worlds to include the operation's image. The statement from the lone axiom is therefore refuted, with a precise conditional substitute.

[Pulse.active, synchronized, alternative](Pulse.lean) · [EndToEnd.counterexample and noErasure](EndToEnd.lean)

## 3. Exact minimum repair

### The One-Bit Reversal Theorem

Consider the strongest record unchanged when both systems undergo the coupled operation. The two local unordered packets, including their own private bits, are

$$
U_L=(\{E,E\ell\},i),\qquad U_R=(\{F,Fr\},j).
$$

At either phase they reduce to $\{e,e\ell\}$ and $\{e,er\}$. These two sets intersect in exactly $e$, since $\ell\ne r$. Their joint reading thus recovers the entire original frame and both private bits. Its fibres are exactly

$$
\{(e,i,j,0),\, (e,i,j,1)\}.
$$

By the fibre theorem, a target factors through the two packets exactly when it is unchanged by simultaneous reversal. This proves maximality even against arbitrary joint invariant readers. The two members of each fibre have different relative placements. Repeating the reversal forever leaves all invariant readouts identical at every depth. The history theorem covers the complete function of the number of repetitions.

**Exact repair.** A tag works iff it separates the two phases at each fixed seed. One symbol fails. One bit suffices, with no external clock. Compare the left-selected first port with the pole computed from the right-selected triple. In the aligned phase both give $e(\infty)$. In the exchanged phase the left gives $e(\infty)$ and the right gives $e(5/2)$. A single equality test separates the two worlds. The packets give $e,i,j$ and the test supplies $b$. This bit can be obtained from the live readings before quotienting, or sent separately. Once only the invariant packets remain, it cannot be computed from them.

For further local tags $u(E,i)$ and $v(F,j)$ accompanying the packets, the exact distributed criterion is

$$
\boxed{\forall e,i,j,\quad
u(e,i)\ne u(e\ell,i)\quad\lor\quad v(e,j)\ne v(er,j).}
$$

Necessity follows from the two-element fibres. For sufficiency retain the unique phase matching both tags. One complete current side already suffices with the opposite invariant packet, since its own packet can be computed locally. No information is destroyed by the unquotiented joint operation.

[Witness.fiber through joint](Synchronization.lean#L9700) · [EndToEnd.forgotten](Synchronization.lean#L9887)

### The two costs answer different questions

| Available record | Target | Sharp extra alphabet |
|---|---|---:|
| Any answer available separately to both, maximized over such answers | One prescribed nonempty finite set of current left roles | Countably infinite |
| Both unordered packets | Original frame and private bits | One symbol |
| Both unordered packets | Current relative placement or full world | Two symbols |
| Both current readings | Full world | One symbol |

One symbol means zero added bits. An attained separately common answer is weaker than having the two different packets jointly available. A one-bit phase repair of the packets does not repair the information missing from every common answer.

## 4. Next foundational reduction

### The Exact Boundary Criterion

Let $J$ be any proposed record of the coupled world. For the whole family of repeated coupled comparisons, indefinite erasure of the phase at a fixed seed $d=(e,i,j)$ occurs exactly when

$$
J(d,0)=J(d,1).
$$

Indeed the next operation only swaps the two arguments. Equality therefore persists at all depths. Inequality distinguishes them at depth zero. The uniform version for invariant records is kernel-checked in EndToEnd.forgotten. The pointwise converse is immediate by evaluating a history at zero.

Compulsory loss would require an independent reason that **every admissible retained record** identifies at least one such pair. The live pair and the cross-port equality witness rule out that universal claim under the given axiom. The fully resolved boundary is the difference between an involution on states and taking its unordered orbits as records. The former is reversible. The latter has an exactly one-bit loss in this construction.
