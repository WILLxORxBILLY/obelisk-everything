# Two returns at one apex

[Offline interactive experiment](index.html) · [Precision plate](plates/precision.png) · [Junction plate](plates/junction.png) · [Pinned sources and replay](CHECKS.md)

**Verdict.** The finite-order implication is correct. Its premise is not a consequence of the Obelisk operations examined here. Even a polynomial update on two positive coordinates can generate separation smaller than every power of geometric depth. The exact obstruction to preserving the star/triangle distinction is a mismatch of the two endpoint matchings around the cycle. It can be tested without a clock. A prescription for passing through the singular point is additional data.

The earlier smooth passage shows what the field equations allow as sections. The parameter-advance rule in the earlier Markov example was a supplied evolution. It is not an instruction of the native language. Here no through-apex transition is silently installed.

## 1. Which questions have instances?

Work on the real projective line. Take three distinct unordered pairs of different directions. Every two pairs share precisely one direction. They are exterior cells in the locked chart, at positive depth $d=1-h$, with $d<r\le1$. A junction matches the common direction and matches the remaining directions to each other. The result of going around the cycle is either identity ($b=0$, star) or interchange ($b=1$, triangle). A purely discrete proof follows. If the third pair contains the first two's common direction, that direction is fixed all the way around. Otherwise it must contain both remaining directions, and following either answer takes it to the other one. Nothing here names a global first answer.

There are three distinct quantifiers.

| Domain | What is forced |
|---|---|
| An actual cell at $d=r=0$ with a surviving one-port contact | Infeasible. Neither field admits that site. A zero commutator has no unique kernel direction. |
| Two admissible branches ending at the same collapsed geometric record | Both equal and different exchange types occur. The record alone does not force the continuation. |
| A particular enacted transition with an admitted operation menu | Test its actual equalities, refusals and available inputs. A constant output and a faithful release have different minimal states. |

A limit of a derived operation, a value of an operation at zero, and an input to a subsequent operation can differ. Conflating these three things would supply the desired conclusion for free.

### Actual algebra and dynamics

* The locked `contract c` multiplies depth and radius by $c$ and keeps the meridian. The cell theorem assumes $0<c\le1$. On an existing configuration a positive common contraction preserves both endpoints of every cell. A finite product of such contractions cannot reach zero. At zero the formula on **points** still makes sense, but the cell theorem stops. Further contractions fix the apex.
* An invertible common projective change of coordinates preserves incidence. A bracket-preserving link is invertible. The conic flow $pI+qA$ with $p^2-s(A)q^2=1$ is also invertible. These facts prohibit erasing a distinction by those maps on their complete inputs. They give no map from the vertex to a new live triple. A single fixed ray of the common contraction has $P$ of order six in depth.
* F18 has involutive turns. F19 preserves the ordered composite under the stated rewrite. F20 specifies traces of enacted events, leaving execution and selection to the formulation. F21–22 give the residual update **if** called. Linear invertibility of a chosen turn does not make every read, `produce`, or projection invertible. A finite fixed alphabet has no infinite sequence of distinct states tending to a new zero state without a further geometric reading.
* The sealed-apex mode is a model with a supplied field law. It places no regularity condition on these three endpoint pairs. The selection reading used below is a discrete map. We state exactly how we wire it. A universal law requiring that particular wiring, or requiring a passage, was not found in these definitions.

Consequently a literal cell-to-cell path **at** zero is unavailable in the cited typed operations. There is no valid native instruction “make a line with two coincident ends and continue.” We give a minimal countermodel for the implication from legal punctured configurations to a forced matching, and a separate executable countermodel for information lost at an allowed cut. Neither pretends to be an execution of that invalid instruction.

## 2. An independent sign proof and the weakest matching condition

For a traceless matrix $G$, set $s(G)=-\det G$. Write

$$
P=s(A)s(B)s(C),\quad T=\operatorname{tr}(AB)\operatorname{tr}(BC)\operatorname{tr}(CA),\quad
Q=\operatorname{tr}(C[A,B])^2/64 .
$$

**Independent proof using the shared eigendirection.** On a shared line, let the eigenvalues of $A,B$ be $\lambda_A,\lambda_B$. In a basis beginning on that line both are triangular with the opposite eigenvalue on their other diagonal entry. Thus $\operatorname{tr}(AB)=2\lambda_A\lambda_B$. In the cyclic product each question contributes its two incident eigenvalues. Their product is $+s$ for the same contact, $-s$ for different contacts. On the star all three are the same within each question. On the triangle all three are different. Therefore

$$
T=8P(-1)^b,\qquad P>0 .
$$

This proof does not use a signed lift or the old derivative argument. For the separate witness calculation, move all finitely many directions into a finite chart and use the traceless representative $E(v,w)=\left(\begin{smallmatrix}v+w&-2\\2vw&-v-w\end{smallmatrix}\right)$ for finite slopes. Expanding with $A=E(p,q),B=E(q,r)$ and $C=E(q,z)$ or $E(p,r)$ gives $Q=0$ or $Q=(p-q)^2(q-r)^2(p-r)^2=P$. Independent rescalings multiply $T,P,Q$ by the same positive factor. [Symbolic check](algebra.py).

**Exact criterion.** Give each of the three two-element answer sets an arbitrary local numbering, independently on each side. An edge transport is addition of a bit $e_{ij}$. The XOR of the three bits is $b$. Ask for local bijections intertwining the three transports before and after collapse, without requiring that any numbering survive. Such bijections exist exactly when

$$
e^+_{ij}\oplus e^-_{ij}=x_i\oplus x_j
\quad\text{for all three edges, for some }x_A,x_B,x_C .
$$

Necessity follows by commuting each transport square. For sufficiency choose $x_A$ arbitrarily, solve along two edges, and the last edge agrees iff the XOR of all differences vanishes. There are two solutions whenever one exists. This proves exactness, including the freedom to flip every numbering. It is the triviality of a relative binary cycle class. [Lean proof](Seam.lean).

Equivalently the normalized sign $T/(8P)$ has a single extension on the specified pair of incident branches. On each connected punctured branch the sign is already constant. In the ring of functions near this passage, identifying functions that agree on a sufficiently small neighborhood, $Q(P-Q)=0$. **The weakest algebraic test is that this particular product has a vanishing factor as a germ.** If $Q$ vanishes there, both sides are stars. If $P-Q$ vanishes there, both sides are triangles. If neither vanishes, each is supported on a different side. A domain of germs suffices. Requiring a domain for every pair of functions would be stronger. Equivalently the germ of the specified passage lies in a single incidence component. Mere connectedness after adjoining the vertex is insufficient.

These are necessary and sufficient structural tests, not a claim that the visibility of one branch generates the other. For many possible passages in a law, apply the test to **every permitted pair**. An invertible common relabeling, or preservation of coincidence versus distinctness of the incoming and outgoing contacts at just one question of this triple, suffices. With more general networks test every independent cycle and specify the graph identification. No absolute direction has to agree across the cut.

## 3. Attack on finite order

### A smallest geometric pair, even with the angle retained

Let $0<d,u\le1/4$, $a=2u/(1-u^2)$, $c=2u^2/(1-u^4)$. Take the four slopes $p=-a,q=c,r=a,s=-c$. In this section $r$ as a port name is distinguished from the radius $r_G$. Set

$$
G(v,w)=\frac{d}{1+vw}
\begin{pmatrix}v+w&-2\\2vw&-v-w\end{pmatrix},\qquad
(A,B,C_0,C_1)=(G(p,q),G(q,r),G(q,s),G(p,r)).
$$

Use $C_0$ for the star and $C_1$ for the triangle. Direct multiplication gives the two directions, depth $d$, discriminant $d^2(v-w)^2/(1+vw)^2$ and radius $d\sqrt{(1+v^2)(1+w^2)}/(1+vw)$. The largest angle difference is $4\arctan u$, so $r_G\le d\sec(4\arctan u)\le289/644<1$. Rational inputs give rational radii. The first two cells are identical across the cases. Both last cells have meridian $(x/r_G,z/r_G)=(0,-1)$ in the chart $x=-G_{11},z=(G_{21}+G_{12})/2$. The **only** differing cylindrical coordinate is the radius of C. The three meridians agree even if carried as tags. Contracting the two point triples by zero produces identical tagged points.

There cannot be a smaller example for this question. A single meeting does not define a nontrivial closed return, and traversing one matching and its inverse is identity. With three different pairs on only three labels a triangle is mandatory. A genuine star needs four distinct labels. This construction uses three questions, four labels in the union, two cases, one varying scalar and one collapsed observation. Those minima concern the stated incidence model.

### Two different meanings of “flat”

Use $d$ as a one-sided geometric coordinate. Put $\rho=\max_i r_{G_i}$. In this family $d\le\rho\le(289/161)d$, so a lower bound by a power of either one is equivalent up to constants. In the full cone one must specify a size function. We use $\rho$ for the general intrinsic test $P\ge C\rho^m$ near zero. It is invariant under changing the speed of traversal. A derivative at a specified time is not.

Expansion, or the exact substitutions in `algebra.py`, gives

$$
P_0\sim256d^6u^8,\qquad P_1\sim256d^6u^6.
$$

1. **Regular graph.** Let $u=d$. Orders are 14 and 12 in depth. One can pair the star arm with the triangle arm at the same vertex. Both one-sided graphs are rational and have finite order. They have no common smooth continuation of the relevant finite jets. Even a semialgebraic union of arms is insufficient.
2. **Mandatory negative control.** On either fixed graph take $d=t^2/4$. Replace $t$ by $\psi(t)=2\,\operatorname{sgn}(t)\,2^{-1/t^2}$, setting $\psi(0)=0$. This is smooth, increasing near zero, and flat there. It maps $[-1,1]$ onto itself. Now $d=2^{-2/t^2}$, still $u=d$. Every derivative of $P$ at the parameter origin vanishes. The geometric image, the power law in depth and the cost at each fixed depth are unchanged. This is a singular reparametrization with nonsmooth inverse. A regular diffeomorphism with nonzero derivative would preserve finite order.
3. **Intrinsically flat graph.** Instead let $u=2^{-1/(2d)}$. Now $P_i=o(\rho^m)$ for *every* $m$. Even using depth itself cannot restore finite order. This is a regular one-sided geometric graph because its depth coordinate has derivative one with respect to $d$. Its length from the vertex is comparable to $d$, by the bounded derivative and the depth projection. Its two choices have identical Taylor data in $d$ for all three raw forms, radii and meridians. The common raw leading term in each matrix is $d\left(\begin{smallmatrix}0&-2\\0&0\end{smallmatrix}\right)$. Every correction is flat. Derivatives of $2^{-1/(2d)}$ are that exponential times polynomials in $1/d$. Pair either incoming arm with either outgoing arm. For a smooth display parameter use $d=t^2/4$ on both sides. All four passages are smooth at zero with identical jets. A clock plays no role in the construction.

### Why finite algebra does not rescue a uniform lower bound

There is an exact clockless iteration. On the family use the rule

$$
(d,u)\mapsto(d/2,u^2).
$$

Depth is already present. Recover $u$ from the negative slope $-a$ of A by $u=a/(1+\sqrt{1+a^2})$. Equivalently use the rational half-angle chart with known sign on each nonzero endpoint. Send each half-angle magnitude $v$ to $v^2$, retaining its sign separately as the sign **of that same nonzero coordinate**. This sends the four magnitudes $u,u^2$ to $u^2,u^4$ and preserves actual endpoint equalities. Apply the same depth change to all three cells and rebuild each from its own two transformed endpoints. No bit naming the shape is supplied.

The magnitude rule is exactly `selF(1,0,0,1,1,v)=(1,v²)` from the selection reading. Both fitnesses are positive at every positive interior mix used. The scale rule is the locked positive contraction on depth. The half-angle chart, the sign convention, the parallel application and the re-embedding are an explicit **chosen wiring** of these operations. It is neither pure radial contraction nor a claimed single native opcode. The map on the two positive parameters is polynomial and the forward graph through $(1/4,1/4)$ obeys $u=2^{-1/(2d)}$ by substitution. The discrete orbit alone refutes any uniform power lower bound in this formulation. No limit point is treated as a finite iterate. Reversing this iteration or continuing through zero is not assumed.

If one restricts the menu to common contractions alone, the finite-order radial result holds, and the same absence of a through-zero instruction remains. The negative result for the underlying geometry needs no assumption that the illustrated update fires.

### What remains true of the old theorem

If $Q,P$ have a common $C^m$ parameter across the two sides and $P^{(m)}(0)\ne0$, differentiation gives $Q^{(m)}(0)=b_-P^{(m)}(0)=b_+P^{(m)}(0)$. This proof is valid. Its two extra inputs are the common differentiable structure across the cut and a nonzero derivative. A useful clockless sufficient condition is matching leading coefficients of the **pair** $(P,Q)$ up to a common positive factor in the two depth charts. Neither equal orders nor a power bound on each side supplies that identification. On the flat graphs preserving the incidence type is possible with no leading derivative at all.

**A sufficient test on measured raw geometry, without knowing the answer first.** Match the two branches at equal size $\rho$ in any fixed well-conditioned chart, with the three questions identified. One may first choose a common change of frame on each triple independently. Let $M$ bound the incoming entries, $\eta$ bound every entry change, and $g$ be the smallest incoming absolute pair trace. If $4\eta(2M+\eta)<g$ along a sequence tending to the apex, all three pair-trace signs agree eventually on that sequence. This follows by expanding the four products in each trace. The exchange types on the connected arms must then agree. This certificate uses the calibrated chart only to prove the frame-independent conclusion.

In particular if $P_-\ge c_0\rho^m$ on one arm with $c_0>0$, then $g\ge 2\sqrt{c_0}\rho^{m/2-1}$ since each $s_i\le\rho^2$ and $|\operatorname{tr}(A_i A_j)|=2\sqrt{s_i s_j}$. The raw chart has $M\le2\rho$. Thus $\eta=o(\rho^{m/2-2})$ suffices ($m\ge6$). Agreement to every order in geometric size plus one power bound is enough. The matched flat example shows exactly why agreement to every order *alone* fails. The three-edge intertwining test remains exact even when no such metric estimate is available.

For bracket-preserving return $H$, a swap has matrix $(0,-1/k;k,0)$ in an adapted basis, hence $H^2=-I$. A fixed pair gives diagonal $(k,k^{-1})$ and $\operatorname{tr}H^2\ge2$. Continuity of a single finite doubled trace across the cut would suffice. The earlier fermionic square therefore survives on an odd punctured arm. It does not install a signed measurement at zero. Scalar signs are invisible in a purely projective reading.

![Precision comparison](plates/precision.png)


## 4. What a subsequent response actually requires

### Two separate minimal countermodels

**Geometry.** At $u=1/4$ take integer ports $p=(15,-8),q=(255,32),r=(15,8),s=(255,-32)$. In [Geometry](native/Geometry.obl), `witness` proves the star and refutes the triangle. The order-independent result agrees in all three rotations. Both can expose the same composition $E_{pq}E_{qr}=E_{pr}$ if C is unavailable. Conversely the endpoint test `compare(p,C)` distinguishes them. A declared right command $E_{rq}$ on C distinguishes by permission alone. A single-end line is rejected by [Zero](native/Zero.obl.reject). None of these instructions receives a zero geometric form as a line.

**A genuine native loss.** In [OriginCut](native/OriginCut.obl), start with either $(pq,qr,qs)$ or $(ps,sr,pr)$. The two actual first joins use different middle nodes. Both succeed and leave $pr$. The third question certifies star versus triangle in the full input. The declared projection exposes only the composed value. It excludes the old operands, third question and receipts. Every deterministic continuation from that same value and fixed constants agrees by induction, including refusal. The map is a legitimate join followed by an explicit observation choice. Keeping C would defeat this example. In [Act](native/Act.obl) the **same** two alternative actors $q,p$ that can answer a probe can instead be sent by one fixed `produce(p,actor)` to the very same zero profile. This is the native algebra $B(p,x)(p+x)$ with both comparisons zero. All four output comparisons coincide. A zero profile is not a one-ended line. An irreversible output erases the difference on this exposed channel only. If the previous actor, incidence, archive or transcript is available, include it in the record.

**A total Markov reading if a release is explicitly admitted.** Use the three distinguishable readings S, T and O for a star, a triangle and no active port. The single deterministic table sends S and T to O, and O to S. Its columns are unit masses at O, O and S. It composes as a stochastic table of the V6 agent reading, has no step counter, and maps both inputs to exactly the same state before a fixed release. Three is minimal if all three present readings must differ. The output S is one fixed preparation in the rule. It is an extra allowed command, not a generative consequence of zero. With only profile updates having a zero target, both `turn` and `produce` leave zero fixed. A literal new line still requires two different ends. Without a release, the one-state post-cut quotient already suffices.

The sharp size for a forced-loss collision is two distinct input cases and one exposed output. An unconditional transfer to a hidden memory would require an injectivity or future-response premise. Neither counterexample asserts that the physical substrate deletes every copy.

### Origin 24–26 applied to the surviving inputs

* **24, public head.** Grant a surviving slot $E_{jv}$ with public $v$, initial $v=t$, possible tails $J$, permanent probes and individually issuable right lines. A walk must avoid the true tail. At a fixed head two different unprobed candidates are separated exactly if one is reachable. For persistence, in each reachable sink strongly connected component $S$ at most one unprobed candidate may lie outside $S$ and admit a path from $t$ into $S$ avoiding itself. Necessity follows by taking both tails to a common head in the sink. Conversely, from any indistinguishable cut neither candidate is reachable. Continue to a sink without meeting either. This witnesses a violation. This is the all-cuts test, stronger than an available read at the first cut. In [Bypass](native/Bypass.obl) tails $a,b$ start at $t$. Using only $t\to a\to x$ reveals the distinction on the first attempted step, and only $b$ can reach $x$. Adding $t\to x$ as one command admits both at $x$ with no further separation. Adding $x\to a$ restores a distinguishing attempt. This explains why reasoning about reachable points without the issuable menu can fail.
* **25, equal blocks.** A forward-congruent record of repeated calls that preserves a $q$-phase must, for a terminal $k$-split, have $q\mid g/\gcd(g,k)$ for each positive collision gap $g$. Advance a collision to a multiple of $k$ and repeat the gap $k/\gcd(g,k)$ times. Conversely a collision already on two multiples gives the required test. Reusable splitting makes the reduced gap a collision itself. When $q,k$ share a divisor, infinite descent excludes positive gaps. For $q=2$ an odd triple split is compatible with two states, whereas six requires four for one terminal split and distinct counts under unbounded reusable splitting. The exponent six of the scale polynomial is **not six enacted blocks**. No subdivision promise follows from a shrinking drawing or a changed parameter.
* **26, unmarked arms.** With all unordered membership reads and individual right commands, distinct hidden junctions $a,b$ can remain tied only if every arm is reversed $ab$ versus $ba$, and all departures from either endpoint on each arm end at its opposite. Membership forces the reversals, an outlet to a third port separates in one attempt, and with no such outlet every command refuses on both. [OriginCut](native/OriginCut.obl) checks the reversal and outlet. The two distinct-tip arms below show how the actual intersection supplies a product read. If all arms vanish, neither this result nor the public-head theorem supplies an arm.

### One common population for all four results

Here $u,v$ denote binary answers in a new experiment. Read whether $q$ belongs to the west and east arms. Each case consists of simultaneous, genuinely incident lines. The other endpoints of the two arms differ. Therefore $j=[\text{shared end}=q]=uv$. The third line is specified in the table. Direct transport gives $b=1-j$. The [native control](native/Arms.obl) verifies these four witnesses and the product. Relating this product to exchange depends on this population. It is not a universal identity for arbitrary third lines.

| West | East | C | $uv$ as a pair | $D=u\oplus v$ | $j$ | $b$ |
|---|---|---|---|---:|---:|---:|
| ps | sr | pr | 00 | 0 | 0 | 1 |
| ps | sq | pq | 01 | 1 | 0 | 1 |
| qs | sr | qr | 10 | 1 | 0 | 1 |
| pq | qr | qs | 11 | 0 | 1 | 0 |

**Observer, actual joint closure.** For the task requiring both disagreement and exchange, the coarsest answer partition is $\{00\},\{01,10\},\{11\}$. The report's forward equality propagation ties the targets of identical accessible key and joint input tuples. Include every demanded inverse, shared pin and reachable continuation. With only $D$ loaded, the equal inputs 00 and 11 force equal output on a common fixed probe, contradicting their opposite required answers. No amount of blank output memory fixes this. With both inputs the products above realize the partition for free tables, and native `change` computes $j$. Distinct labels for the three cells give two ordinary address bits. Requiring only $b$ reduces the minimum to two cells. Additional undo, physical encoder or exposure obligations change the test.

In Observer's notation the compulsory closure $C_0$ must avoid forbidden identifications. Identifying an additional pair $p$ is feasible exactly when its saturation $C_p$ stays allowed, for unrestricted tables. Taking their union need not give a congruence for a general diagram. Here the three-cell kernel respecting both demanded outputs is itself closed under repeated nondestructive probes, and no coarser kernel respects these outputs. For this claim the probe does not update the stored record. A different menu requires recomputation. New deterministic hardware still has to implement the codes and actions.

**Dec 21 defect.** For a finite cut $R$ and positive weights, let $\Pi$ project onto functions of that record, $T$ multiply by $(-1)^b$ and $m=E[(-1)^b\mid R]$. Then
$$
\Pi-(\Pi T\Pi)^2=L^*L,\qquad L=(I-\Pi)T\Pi .
$$
Expand using $T^*=T,\ T^2=I$. In the orthonormal basis of normalized cell indicators this defect is diagonal with entries $1-m_i^2$. Every mixed cell contributes rank one, regardless of its mass. Splitting by the answer adds precisely one occupied cell for each mixed cell. The missing direction is the within-cell signed contrast. This is a subspace needed for exact linear reuse, not a location in physical space.

**Entropy 26.** Put equal weight on the four rows for this calculation only. For a test $f$, define the incremental area divided by $\pi$ as $\Delta_f=\|E(f\mid R')\|^2-\|E(f\mid R)\|^2$, where $R'=R\vee b$. The three nonconstant Walsh signs $(-1)^u,(-1)^v,(-1)^{u+v}$ together with the constant form an orthonormal basis. Summing their changes in squared projection length gives the trace of $\Pi_{R'}-\Pi_R$. The constant contributes zero. Hence the single binary repair satisfies

$$
\boxed{\sum_{f\ne1}\Delta_f=|R'|-|R|=\operatorname{rank}L^*L.}
$$

Here $|R|$ means the number of attained cells. At $R=D$ the changes are $(1/2,1/2,0)$, so the total swept area is $\pi$, adding exactly one cell. The signed defect has diagonal entries $1,0$ and unresolved mass-weighted variance $1/2$. The two-cell record has become a three-cell record. These are different quantities. On the counted 512-phase experiment the same trace argument uses all 511 nonconstant characters. With unequal positive weights use a weighted orthonormal basis, or the covariance inverse on its range when the tests span it. The unweighted character sum need not hold.

This identity prices one binary refinement. For a larger menu refine to the actual future quotient first. Observer's *forward* joint defect groups rows by accessible joint inputs and merges compulsory equal targets. The *backward* answer defect identifies missing distinctions. On our tied 00/11 trial pair the forward merge would destroy a demanded output and the backward repair would split the input. These operations have opposite purposes. They are not interchangeable copies of one matrix.

![Joint record and area](plates/junction.png)

## 5. Physical access under a specified contract

**Controlled bit.** Demand $x\mapsto x\oplus b$ for a fresh local probe chosen after the cut. Either fixed input separates the two histories. A deterministic direct response therefore needs two distinguishable joint inputs at the cut, or one extra binary distinction if geometry is constant and there is no other correlated side input. It need not be a local bit. A pair $(m,m\oplus b)$ works while both marginals can be completely uninformative. If current probe and coefficient must both be stored, the four pairs are distinct by observing now and after one use. A reversible process that must recover all past source states can cost much more.

[Act](native/Act.obl) supplies an explicit physical **interface model**. Grant the actual first endpoint of $C$ as a live F18 actor, $q$ on the star and $p$ on the triangle. A supplied comparison pairs $p,r$ and $q,s$. Use target words $r,p+r$ for the probe values. One turn by $q$ fixes both, one by $p$ exchanges them. Reading against $r$ gives $x\oplus b$. One turn is sufficient and zero turns cannot change a target read that sees only the fresh probe. Reversing the endpoint convention breaks the claimed read, as checked natively. This orientation is an extra access condition. The program enumerates actual endpoint inputs. It does not derive a wire from the geometric vertex. A membership detector or a refusal channel is a different interface.

**One calibrated real sensor.** Grant the two candidates at known $d,u$ from section 3. Their full matrix triples are separated in maximum entry norm by exactly the same gap as the radius of C,

$$
\Delta=d\left(\frac{1+a^2}{1-a^2}-\frac{1+c^2}{1-c^2}\right)
=\frac{2d(a^2-c^2)}{(1-a^2)(1-c^2)}\sim8du^2.
$$

With worst-case additive error of magnitude at most $\epsilon$ on the radius, perfect discrimination is possible iff $2\epsilon<\Delta$. Below the threshold use the midpoint. At equality or above, the midpoint is an admissible common observation. The same proof holds for independent bounded errors in all matrix entries. Given the inclusive error promise $\epsilon=2^{-p-1}$, the least nonnegative number of fractional bits is

$$
p_{\min}=\max(0,1+\lfloor\log_2(1/\Delta)\rfloor).
$$

This is an exact bound for the stated error balls, not a universal encoding cost, an assumption of a known quantizer grid, or a price for getting a calibration. At $d=1/512$ it gives 24 bits for the regular graph and 518 bits for the flat graph. On the latter, $p_{\min}=1/d+\log_2(1/d)+O(1)$. No uniform absolute precision suffices on either family. At the vertex the two calibrated candidate values agree, so even an exact geometric read cannot decide. A binary test made while the junction is accessible is a different resource. Without a prescribed separation, detector, channel and actuator there is no unconditional physical bit budget.

## 6. Scope of the result

The geometric sign is locally constant wherever its three comparisons are defined and nondegenerate. A single incidence component across a specified passage is exactly what preserves it. The operation menu determines whether a surviving difference can be used. The number and precision of necessary inputs belong to the chosen experiment. No clock, earlier event, common private frame, apex carrier or physical branch-selection law has been derived.

See [verification and source ledger](CHECKS.md) for commands, trusted dependencies, versions and limits.
