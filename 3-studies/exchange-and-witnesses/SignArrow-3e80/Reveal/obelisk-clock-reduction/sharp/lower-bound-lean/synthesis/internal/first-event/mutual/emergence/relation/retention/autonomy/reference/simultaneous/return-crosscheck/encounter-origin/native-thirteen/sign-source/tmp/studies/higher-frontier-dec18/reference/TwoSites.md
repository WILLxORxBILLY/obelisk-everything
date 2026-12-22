# A comparison made by the two sites themselves

[Study](README.md) · [Lean proof](Seam.lean) · [Axioms](Seam.log) · [Entry calculation](seam.py) · [Unmarked test](unmarked.py)

The question here is whether the fixed boundary has the zero or C76 twist. This is a different target from the central sign of a braid. I use the same two-site module equations as the [closed boundary calculation](../../c76-fusion-2cat/obelisk-gauging-reduction/closed-boundary/README.md). The measured data are the module composition phases themselves. No exchange line, selected character, free object, sum over lines, prepared vector or projector enters the formula.

## An intrinsic test

Let $K$ act transitively on two sites $p,q$. Write $B_p(g,h)$ for the nonzero scalar comparing action first by $h$, then $g$, with action by $gh$, at starting site $p$. Use multiplicative phases. Put $R_p(g,h)=B_q(g,h)/B_p(g,h)$. In the quaternion graph model take **any** element $a$ of order four fixing the sites and **any** $b$ exchanging them. Then $aba=b$. The observable is
$$
C_p=R_p(b,a)\,R_p(a,ba)
    =R_p(ab,a)\,R_p(a,b)=(-1)^t .
$$
Here $t=0,1$ denotes zero and C76. All eligible pairs, starting sites, graph embeddings, and cyclic axes give the same answer in the indicated odd sector. Thus an intrinsic definition is the common value over the eligible set. No privileged generator or direction is needed. The two sites are each other's reference.

**Why it is closed.** Under rephasing of the action arrows by $u_p(g)$ and the common product comparisons by $\lambda(g,h)$, a module entry acquires the factor
$$
\lambda(g,h)\,u_{h p}(g)u_p(h)/u_p(gh).
$$
The common product phase drops out of $R$. Put $v_p(g)=u_q(g)/u_p(g)$, so $v_q=v_p^{-1}$. The two ratios in the first expression then acquire factors
$$
v_p(b)v_p(a)/v_p(ba),\quad v_q(a)v_p(ba)/v_p(b).
$$
They cancel. Both sites have the same associator in the module equation at $(a,b,a)$. Dividing those equations proves the second cut gives the first, since $a$ fixes both sites. Swapping the sites inverts the value, which does nothing to a sign. Relabelling the arrows carries the eligible pairs with it.

**Why the answer is the twist.** In the rotated graph chart, $R_p(g,h)=(-1)^{t x(g)x(h)}$ where $x$ is the parity along the order-four axis. Here $x(a)=1$ and $x(ba)=x(b)+1$ over $\mathbb F_2$. Exactly one minus survives for $t=1$. The guarded [CosetTransport](../../../obelisk-v7/core/ObeliskV6/Bridges/CosetTransport.lean) calculation supplies the chart and the splitting of a closed difference of decorations. [Direct.exactSign](Seam.lean) uses `change_bulk` and `splitting` to prove the quarter-turn result $2t$ modulo four directly for every rational decoration satisfying the equation, any matching bulk, central odd representative, graph and axis. `Direct.twoCuts` proves the equality independently from the module equation. `Direct.distinct` excludes confusion of 0 and 2. The complex rephasing argument above applies to arbitrary basis phases. The larger central-sector calculation below is finite, outside that Lean theorem.

**Connection to the old experiment.** If an exchange line with coefficients $f_p$ is available, its equation gives $R_p(g,h)=f_{hp}(g)f_p(h)/f_p(gh)$. Substitution gives $C_p=f_q(a)f_p(a)$. The former projector read $(1+C_p)/2$ in this block. The four-entry formula has eliminated the $f$ variables. This does not build access to the individual module comparisons from an arbitrary simple input.

## A precise cost model

One binary outcome is optimal on the two twists given the responsive block. If charged by individual scalar entries, four suffice and are necessary under **independent normalized arrow rephasings and an arbitrary common normalized product rephasing**. This cost assumes exact raw entry queries and normalized unit entries. In a fixed bulk gauge with fewer rephasings the following lower bound need not apply.

With at most three entries, at most one ordered pair $(g,h)$ can have been read at both sites. A singleton is freely masked by its common $\lambda$. On a double read the relative factor has integer weight
$$
(-1)^{y(h)}e_g+e_h-e_{gh}
$$
in the free group of phase exponents, where $y$ is the site permutation and $e_1=0$. For nonunit $g,h$ it cannot vanish. With $g\ne h$ the product cannot equal either factor. With $g=h$ swapping, $g^2\ne1$ here. With $g=h$ fixing, the weight contains $2e_g$. Every nonzero integer weight maps independent circle phases onto the whole circle. Therefore the double read can be matched as well, and $\lambda$ fixes its common scale. Even an adaptive algorithm can be led through an all-unit transcript realized in both models. Four entries attain the bound. This is a written argument about a specified oracle.

## Removing the crossing tag

For each quaternion graph and each of its eight boundary coordinates, retain the six two-site objects across the two sectors. Each of the three cyclic stabilizers occurs twice. The neutral side is blind. The other side reads $(-1)^t$. The [enumeration](unmarked.log) checks this for all 64 graph, coordinate and twist triples.

* When the sector is identified, any one responsive object suffices.
* When the sector is hidden and the stabilizer grouping survives, reading both members of any one pair suffices. A single member can be neutral. **Two** is sharp.
* If the six are distinct handles with arbitrary unknown permutation and only one sign per handle is exposed, the alternatives are six pluses or three negatives and three pluses. **Four** distinct handles are necessary and sufficient. An adversary can answer plus three times. These bounds hold adaptively. The [checked Obelisk receipt](unmarked-checked.result) counts three optimal paired panels and fifteen fully anonymous panels.
* If even distinct access disappears, a supplier may return only the same neutral object. The sign then cannot be guaranteed.

The latter costs count object-level sign readings. We have assumed a known family of admissible objects and the availability of those handles. Arbitrarily multiplying the different minima would require a new joint cost proof.

## What is still supplied

The [unlabelled free-object study](../../c76-fusion-2cat/obelisk-gauging-reduction/unlabelled/README.md) found a 6 versus 2 equal-action rank. Its [duality follow-up](../../c76-fusion-2cat/obelisk-gauging-reduction/duality/README.md) proves a collision for its wire-only language and obtains a distinction when vacuum-space splitting is allowed. Those controls were [replayed](adjacent.log). The present test changes the regime to access to the module action and its composition cells on the two sites, with inverses or conjugates for phases. Ordinary wire duality cannot silently be promoted to this operation. In a device exposing only a sealed wire or anonymous powers, this comparison remains unavailable.

The [finite check](entries.log) uses the original Fiber construction at 4096th roots. It evaluates both cuts for 3,072 eligible choices across 192 gauged cases plus 1,536 across 24 central cases, before and after a deterministic rephasing. It does not choose or iterate any simple lines. The common phase is allowed to move the representative of the associator. The representative, site gauges, and chart labels are all absent from the observed answer.
