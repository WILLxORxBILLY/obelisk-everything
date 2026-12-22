# The Last Exchange Theorem

**A closed encounter can use all its controlling relationships and finish with none of the old controls recoverable.** In the square below, the complete starting state remains recoverable at every incomplete stage. The loss first becomes possible when the last exchange releases its inputs.

This answers a question about logical necessity under the [guarded port axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L243). The equation determines an answer. It leaves open which arguments are also forwarded. Both a reversible in-place implementation and the following simultaneous substitution obey that equation. An implementation that retains the old ports, the mechanism, or a scratch record has a different outgoing state. No law of physical destruction or unique execution order follows here.

## The square

Write $S_{a,b}x$ for the exchange at $a,b$ applied to $x$. Work in any model with at least three distinct ports. The axiom implies involution, symmetry in the two anchors, covariance under exchanges, and [reciprocity for distinct inputs](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L275). Coincident anchors act by the identity under the guarded definition.

Supply a four-cycle. At every position apply the exchange defined by the two neighboring **input** values to that position's own input. Take the four answers as the outgoing state.

$$
R(x,y,z,w)=(S_{y,w}x,\ S_{x,z}y,\ S_{y,w}z,\ S_{x,z}w).
$$

There is one equation per position. All four use the same rule. The equations contain no named port, comparison, selector, direction, clock or additional reference. The square wiring, use of common input values and the output convention are supplied. Site letters let us ask about the operation actually used at a given place.

### What remains during evaluation

Consider **any subset** of completed equations. Record each finished answer and the arguments still needed by each unfinished equation. Using the same argument more than once requires no extra information in this record. This is an analysis of dependencies. No schedule is imposed.

If A is unfinished, its arguments are $x,y,w$. They include exactly the two anchors used opposite it at C. If C is unfinished, its arguments provide $z$. If C is finished, its answer $c$ gives $z=S_{y,w}c$ by involution. This constructs all four inputs. The same proof works at any unfinished position. It works even with repeated values.

For every $p\ne q$, let the admissible worlds be **all** inputs with $R=(p,p,q,q)$. Let $F=S_{y,w}$ be the actual earlier exchange at A. In this family the following is exact.

$$
\boxed{F\text{ recoverable from the dependency record}
\quad\Longleftrightarrow\quad
\text{at least one equation is unfinished}.}
$$

The forward implication uses the collision below. The reverse implication has a decoder for the whole input. [Last.lean](Last.lean#L37) proves both using [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). “Unfinished” here explicitly means its argument tuple is available. A device that has already compressed an argument tuple internally requires its own analysis.

## The Square Collision Theorem

Fix any distinct $p,q$ and choose any $x$ outside this pair. Set

$$
y=S_{p,q}x,\qquad z=S_{p,y}x,\qquad w=S_{x,p}y.
$$

These formulas construct witnesses for the proof. The network receives only $(x,y,z,w)$. It has no access to $p,q$ in advance.

All four inputs differ. Reciprocity gives $S_{y,w}x=p$ and $S_{x,z}y=p$. Applying covariance to the expressions for $z,w$ gives

$$
S_{y,w}z=S_{x,y}p=q,\qquad S_{x,z}w=S_{x,y}p=q.
$$

Each site acts on three distinct inputs. Neither reply value is among the four inputs. Reapplying the same rule to $(p,p,q,q)$ leaves it unchanged. Every finite exchange expression starting from the answers alone evaluates to $p$ or $q$, by induction on the expression. Even unlimited further finite use cannot reconstruct any old input. Two distinct values do remain.

**The classification is exhaustive.** If the inputs are all distinct and the first two answers agree at $p$, reciprocity forces the expressions for $z,w$ above and the other two answers both equal $S_{x,y}p$. Allowing repeated inputs adds exactly one more predecessor of $(p,p,q,q)$, the fixed configuration itself. [Construction and converse](Encounter.lean#L73) · [Full classification](Boundary.lean#L25) · [Closure of the surviving pair](Residual.lean#L41)

## The Reflection Theorem

Use the surviving exchange $J=S_{p,q}$. It fixes each answer at its own position. On every predecessor it acts as

$$
(Jx,Jy,Jz,Jw)=(y,x,w,z).
$$

To see why, covariance gives a predecessor with the same answers. Swapping the two positions within each equal-answer pair does too. The first value of both is $y$, which determines the rest by the classification.

Here is a concrete pair in the rational model. The two rows even have the **same unordered collection of four starting values**.

| Input in cycle order | All answers | Earlier exchange $F$ at A | $F(1)$ |
|---|---|---|---|
| $(\infty,-1,0,3)$ | $(1,1,-3,-3)$ | $S_{-1,3}$ | $\infty$ |
| $(-1,\infty,3,0)$ | $(1,1,-3,-3)$ | $S_{\infty,0}$ | $-1$ |

The last column uses the actual answer already returned by A. It distinguishes the two old operations mathematically. It is never measured or supplied to the four equations. The operational target is the actual old map on this carrier. The two arrangements can be equivalent up to relabeling.

Even an arbitrarily rich record invariant under $J$ cannot identify which old map acted. Furthermore, choosing **any** compatible active map while respecting this symmetry is impossible. A chosen $F$ would commute with $J$ since the output is fixed. Then $J(F(p))=F(p)$ forces $F(p)\in\{p,q\}$. Every active predecessor instead has $F(p)=x\notin\{p,q\}$. [Symmetry proofs](Symmetry.lean#L48)

## The Lost Exchange Theorem

On the entire set of inputs with these fixed answers, each of the following determines the other two.

- The exact previous operation $F$ at A.
- The old value at any one specified site.
- The full previous input.

Indeed $F(p)=x$ by involution. If $x=p$ the predecessor is fixed. Otherwise the three construction formulas recover it. Reflections and a half turn give the decoder at every site. More generally, for arbitrary square answers $(a,b,c,d)$, retaining $F$ recovers $x=F(a)$ and $z=F(c)$, then $y=S_{x,z}b$ and $w=S_{x,z}d$.

For a fixed pair of answers the [Obelisk recovery criterion](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) gives the exact minimum. A supplementary record suffices for $F$ **if and only if** it distinguishes every predecessor. There are infinitely many such predecessors, using the [earlier infinitude proof](../port_pairs/Unbounded.lean). Removing the sole fixed predecessor leaves infinitely many active ones. Thus no fixed finite alphabet suffices. One arbitrary port value from a known site suffices. If the only target is whether all four inputs differed, a single bit reporting $x=y$ is necessary and sufficient.

[Recovery and explicit inverse](Boundary.lean#L85) · [Any site and activity bit](Residual.lean#L19) · [Infinite family and concrete model](Probe.lean#L16)

## The Triangle Theorem

Three sites with the same rule give $T(a,b,c)=(S_{b,c}a,S_{a,c}b,S_{a,b}c)$. Always $T^2=\mathrm{id}$. For distinct inputs write the outputs as $(g,e,d)$. Then $S_{a,g}$ swaps $b,c$ and fixes $a$. Covariance takes $d$ to $e$, so reciprocity makes $S_{d,e}$ swap $a,g$. Cycling gives the other two coordinates. Coincidences follow from the anchor rules. With fewer than three positions a site cannot have two distinct neighboring positions other than itself.

Thus **four is the first possible loss in this ring experiment**. The bound concerns this particular wiring rule, one reply per site, and each site's own payload. [Triangle proof](Encounter.lean#L24)

## Where the earlier invariant applies

The [Generated Set Theorem](../implementation/Residue.lean#L89) holds for every finite sequence of in-place exchanges. Each step retains the anchors to undo its write. No such sequence on the full contents can implement this square collapse, because the pair of remaining values generates only itself. Updating one site at a time using the latest neighbors changes the equations. Computing the four answers into scratch space while preserving the old values changes the final record.

The [BACKREACTION self-check](../../exchange-visibility/self-check/Results.md) feeds an answer through the actual device again. Its [control criterion](../../exchange-visibility/verdict/Feedback.lean#L20) requires a controller with limited inputs to distinguish different corrective maps when correction is demanded. Here $F(p)=x$ exhibits exactly what that second use would reveal. Our encounter has no correction demand. The first use alone fails to supply the second use. [Chronological turn index](work/turns.tsv)

## Verification

Run from this directory with the existing read-only Lean caches. The last command audits the saved logs and receipts. The scripts need the sibling studies and pinned binaries in this workspace. See the [audit summary](audit.log).

```sh
./check.sh Encounter Boundary Residual Symmetry Probe Last
python3 -B force.py
python3 -B cuts.py
node view-check.cjs
python3 -B audit.py
```

- [Kernel log](kernel.log) and [last-exchange log](last.log) cover 33 new theorems under Lean 4.36.0, single-threaded with warnings as errors. The axiom reports use only propext, Classical.choice and Quot.sound. No Lake build is used.
- [Native results](native.log) and [dependency records](cuts.log) use the pinned 549248-byte core. Each request is rerun with its expected digest. Exact rational arithmetic checks each projective result. The local compiler and decoder independently check the finite repairs. The finite solver receives equality classes. All 15 incomplete subsets induce the same discrete partition on these 64 rows, so the finite requests for them have identical digests. The completed case induces a single class. The proof that $F(p)$ determines $F$ on the fibre justifies this finite target encoding.
- The sample has 32 original squares and 32 reflected squares, all with the same answers and 64 distinct values of $F(p)$. On these rows each of the four old site probes alone is optimal. For the 32 originals, an externally enumerated five-bit rank also works. The old rank is an optional supplied code. The proof for unrestricted models is independent of both the sample and this encoding.
- Ten triangles returned after two evaluations. Three symbols separated a complete conflict graph of size three and failed at four. The [view test](view.log) checked the displayed values and node separation at 12 widths for both versions of every sample and all 16 delivery patterns, for 12,288 checks.
- [Prior replay](refreshed.log) checks 130 saved native requests from the four related studies listed in the log. [Earlier in-place calculation](work/prior-implementation.log) · [Earlier extinction calculation](work/prior-extinction.log). Original inputs are read-only.
