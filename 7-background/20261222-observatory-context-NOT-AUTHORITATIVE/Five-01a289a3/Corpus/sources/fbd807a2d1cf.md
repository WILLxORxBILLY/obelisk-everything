# The missing comparison between exchanges

[Interactive vector model](chains.html) · [Lean source](Intermediate.lean) · [Full replay](all.log) · [Enumeration](chains.py) · [Counts](chains.log) · [Previous experiment](README.md)

**Whether a single exchange moves its input is intrinsic. How that move relates to a previous move can be invisible inside every individual exchange.** Keeping all named ports in one diagram is a stronger observation rule than recording each gate separately.

## The Activation Theorem

Write $R_b=S_{u,b}$, including $S_{u,u}=I$. In a model of the [axiom](../forcing/axiom/Axiom.lean) with at least three available carrier values,

$$R_b x\ne x\ \Longleftrightarrow\ u,b,x\text{ are pairwise distinct}.$$

This follows from the fixed-point law and the diagonal convention. Thus activation is readable from the equality pattern of the input triple. A nontrivial exchange, its inverse and its output can all be described without numbers. Detecting the event externally is a separate operation.

For precision, the **local record** of a gate is the truth value of every equality between finite exchange words on its ordered tuple $(u,b,x,R_b x)$. The definition includes all intermediate terms constructible within the tuple. It includes no constants or comparisons to ports carried by another gate, except values explicitly present. A common exchange of the entire tuple preserves every answer by transport through each word and involutivity. Lean proves this for unbounded word depth. Changing the relative placement of gates need not preserve a joint diagram.

## The Hidden Return Theorem

Choose distinct $u,b,x$. Set $y=R_b x$, and compare two settings of a second control register,

$$c_0=b,\qquad c_1=R_y b,\qquad z_i=R_{c_i}y.$$

The first gate is the same. The reflection $R_y$ fixes $u,y$, takes $b$ to $c_1$, and carries the first setting of the second gate to the other setting, output included. Thus **both local records agree in full**. Both gates move the probe since $y$ lies outside $u,b$, and $R_y$ preserves distinctness. But $c_1\ne b$ and $c_1\ne u$, so the existing contact law gives

$$z_i=x\quad\Longleftrightarrow\quad c_i=b\quad\Longleftrightarrow\quad i=0.$$

No ordered field, norm or preferred direction enters this proof. The two controls occupy separate slots even when equal. The equation defining $c_1$ specifies an alternative initial state. Computing that state on an exposed initialization wire could add observations.

In the real harmonic chart with $u=\infty$, $R_b x=2b-x$,

| Setting | First gate, input → control → output | Second gate, input → control → output | After reversing both gates |
|---|---|---|---|
| Return | 0 → 1 → 2 | 2 → 1 → 0 | 0 |
| Continue | 0 → 1 → 2 | 2 → 3 → 4 | 0 |

Each finite triple has distances $1,1,2$. Even that extra information fails. These are reversible controlled updates with static controls. A closed four-phase schedule $b,c,c,b$ restores the entire probe and control record, with phase modulo four if desired. The reverse gates preserve the same separate diagrams by reversing the input and output roles. The question concerns the return after two gates. Closure of the complete cycle does not resolve it.

**Operational consequence.** An additional gate $S_{u,x}$ acting on $z_i$ is inactive exactly on return, since $z_i\ne u$. This requires retaining the start in a separate slot. Repeating that gate restores $z_i$, allowing the original reversal. The first two gates alone cannot predict this activation from their separate records. Once the extra gate acts, its own input geometry exposes it. There is no claim that the two histories remain indistinguishable to the entire augmented network.

**Collision and minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** The product of the two local records is constant on the two settings while the return proposition differs. No decoder exists. For any repair $r$, recovery holds iff $r(0)\ne r(1)$, so two values are necessary and sufficient. The single cross-gate comparison $b=c$ attains the bound. [Lean](Intermediate.lean) proves the collision, iff and bridge sufficiency under the stated nonpole conditions. This measures the size of an additional record. It charges no price for implementing the comparison. With a joint diagram the comparison is already included.

## The Endpoint Theorem

In the real chart fix $x_0=0$, first sign $s_1=+1$, and allow $n$ further signs independently. Preset a separate control for each gate by $b_i=x_{i-1}+s_i$. Then $x_i=2b_i-x_{i-1}=x_{i-1}+2s_i$. Each finite gate triple is a translated or reflected copy of $(0,1,2)$ with the pole fixed. The coordinate map $v\mapsto s_i(v-x_{i-1})$ preserves harmonic exchange, as follows by substitution in the harmonic formula. Thus the complete sequence of individual diagrams is constant even though trajectories differ. Reversing the control sequence always closes the route.

If $k$ of the $n$ free signs are positive, the endpoint in the frame of the first step is

$$x_{n+1}=2(1+2k-n).$$

**Collision and minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** The target is the calibrated endpoint, equivalently $k$. For $n\ge1$ distinct counts collide in the constant local record. Any successful repair must separate representatives with $k$ positive signs followed by $n-k$ negative signs for every $0\le k\le n$. Conversely a count with $n+1$ values suffices. Lean proves the universal counting bounds against that theorem for a constant read. The harmonic realization and endpoint formula are written derivations. [Exact enumeration](chains.log) checks every sign list through $n=14$ with columns for free steps, histories, distinct endpoints, minimum endpoint and maximum endpoint.

The count can be obtained using comparisons across neighboring gates. Since $b_{i+1}-b_i=s_i+s_{i+1}$, the sign reverses exactly when adjacent controls coincide. Starting with the fixed positive sign, follow these reversals and count positives. This is an algorithm given access to the comparisons. The bound concerns final record size, not the number of queries or workspace.

## The Constant Curvature Counterexample

Even if we supply the missing comparison, it does not force gravitational backreaction. Translate the two-step construction over all midpoint parameters. With first control $b=t$, the second control is $c=t$ or $t+2$. The pair $(b,c)$ has midpoint $m=t$ or $t+1$ respectively and squared half-separation 0 or 1. Both midpoint ranges cover the whole line. Comparing at common $m$ gives profiles 0 and 1. This extension to a smooth family and the metric choice below are explicit extra structure. The calibrated metric permits coincident branches.

For the [earlier family](README.md) on smooth sections,

$$g_A=4[(m^2+A d^2)du^2-du\,dm],\qquad K_A=1+\tfrac{A}{2}\partial_m^2d^2.$$

Thus the two sections give the same $K=1$ even for trace weight $A=1$. This compares scalar curvature in two dimensions. It does not establish equality of every possible relational observable. Nonzero curvature **change** requires a non-affine squared-separation change and nonzero weight in this model. A localized nonzero change with two zeros suffices. The exchange axiom supplies no specified smooth section, spatial support rule, choice of metric weight or law coupling stress to curvature.

For a replay from this folder run `bash replay.sh` and `python3 chains.py | diff -u chains.log -`. All Lean jobs use 4.36.0, one job and warnings as errors. The v7 dependency is read from its existing build. The diagram comparison, activation, two-setting obstruction and repair, and abstract path bounds are formalized. The viewer uses an illustrative depth axis to separate histories.
