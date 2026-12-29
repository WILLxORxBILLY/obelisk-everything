# Which crossings can detect a retained bit?

**Testing only crossings with four active steps leaves 25 independent bits in the table.** Fourteen can be changed by renaming the two readings at each profile. The remaining eleven can be measured on closed walks. Firing parity accounts for one dimension of these eleven. Even adding every adjacent-actor braid equation leaves the same 25 dimensions.

## The conditional test

Use the [six-site model](../six/Incidence.lean). The fifteen nonzero profiles are the unordered edges of $K_6$. The turn by $jk$ exchanges sites $j,k$. The active move $ij\to ik$ has spectator $i$. Suppose the target carries a bit, the update is reversible, and each turn is an involution on these records. A silent target is fixed including its bit. In an active move the bit must therefore be translated by a bit $f_i(jk)=f_i(kj)$. There are $6\binom52=60$ such bits.

The actor is an **unsigned** profile. The target carries the bit. In a [signed actor lift](../futures/Turns.lean), the reading of the actor can itself affect the result and be transformed when crossing. Those are different tests. The present assumptions describe a mathematical comparison, with no requirement to admit or execute a word.

Write words in execution order. Compare the [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) routes $a,b$ and $b,T_b a$ at $x$. The underlying profile endpoints agree. We first compare bit increments only if all four target steps are active. Since $B(T_a x,b)=B(x,b)+B(a,b)$, this requires $B(a,b)=0$. Equal actors give identities. Distinct actors are disjoint transpositions. With actor edges $jk,il$ and starting target $ij$, the equations are exactly

$$
f_i(jk)+f_l(jk)=f_j(il)+f_k(il).
$$

All bit sums are modulo two. If one also requires the actors themselves to be other, there are no four-active cases. The [First Mark study](../../../3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md#L11-L24) explicitly assumes full port equality. Its [Lean premise](../../../3-studies/exchange-and-witnesses/port-holonomy-3e80/Port.lean#L96-L110) compares both routes even when one step is silent. That is where its triangle equation comes from.

The adjacent-actor relation $aba=bab$ used in the [two-cell scan](../../../framework-20261223/checks/TwiceTurnScan.py#L25-L28) is automatic here. The two meeting transpositions act on three sites. A target containing just one of these sites follows that site. A target containing two follows the missing site. Either way the orbit is a path on three states, with silent loops at the ends. Starting from an end, both words traverse the path once. From the middle, each goes out and back. Targets outside the three sites stay fixed. This argument concerns the braid of the **actors as maps**. It does not assert the Yang–Baxter equation for a crossing of two records.

## Classification

The square equations hold exactly for

$$
f_i(jk)=u_{ij}+u_{ik}+h_{jk},\qquad
h_{jk}=h_{kj},\qquad u_{ij}+u_{ji}=\epsilon
$$

with one constant $\epsilon$. Equivalently, for symmetric $g_{ij}=u_{ij}+\epsilon[i<j]$,

$$
f_i(jk)=g_{ij}+g_{ik}+h_{jk}+\epsilon[\min(j,k)<i<\max(j,k)].
$$

The terms are the change of endpoint name, a bit for the firing actor, and the parity of exchanging the two occupied sites when tracked in increasing order. Changing that ordering changes the choice of names.

**Proof.** Substituting the first expression cancels the actor bits in each square, and the four changes of orientation contribute $4\epsilon=0$. For the converse use site 0 as a reference. On the other five sites let $q_{ij}=f_i(0j)$ and $e_{ij}=q_{ij}+q_{ji}$. The square involving $0i$ gives

$$
f_i(jk)= f_0(jk)+q_{ji}+q_{ki}.
$$

All remaining squares become $e_{ij}+e_{ik}=e_{lj}+e_{lk}$. Thus the sums on triangles of $e$ agree across a shared edge. Every triangle can be taken to any other by replacing one vertex at a time. Call the common sum $\epsilon$. Taking $v_1=0$ and $v_j=e_{1j}+\epsilon$ for $j\ne1$ gives $e_{ij}=v_i+v_j+\epsilon$. Choose

$$
u_{ij}=q_{ij}+v_i,\quad h_{ij}=f_0(ij)+v_i+v_j,
\qquad u_{i0}=v_i,\quad u_{0i}=v_i+\epsilon,\quad h_{0i}=h_{i0}=0.
$$

These formulas recover every entry, including the ones incident with zero.

There are ten free $f_0$ values, ten free $q_{ij}$ for $i<j$, four free $v$ values and one $\epsilon$. Every choice works. The displayed equations determine the reverse $q$ values and the remaining entries, and the data can be read back. This gives **dimension 25**.

## Eleven additional comparisons

For a triple $j,k,l$ there are two ways to make a triangle of targets.

* Hold one outside site $i$ fixed and traverse $ij,ik,il,ij$. The bit sum is $H(jkl)=h_{jk}+h_{jl}+h_{kl}$, independent of $i$.
* Traverse $jk,jl,kl,jk$ inside the triple. The sum is $H(jkl)+\epsilon$.

Both measure the difference between a two-step route and the direct step. For consecutive adjacent targets $x,y,z$ around such a triangle use $a=x+y$ and $b=y+z$ in the binary profile coordinates. In the crossed route $b$ is silent at $x$ and the second actor is $x+z$. Thus each triangle sum is an actual F19 discrepancy.

Read one outside triangle for each of the ten triples containing site 0 and one inside triangle on $012$. Their common value is $b$ exactly when $f_i(jk)=g_{ij}+g_{ik}+b$ for some symmetric $g$. Indeed the two readings for $012$ give $\epsilon=0$. All ten remaining equations give $h_{jk}=w_j+w_k+b$, taking $w_0=0$ and $w_j=h_{0j}+b$ elsewhere. Absorb the $w$ values into $g_{ij}=u_{ij}+w_i+w_j$. Conversely the endpoint terms cancel around every closed walk and a three-step loop leaves $b$.

In particular, setting all eleven answers to zero gives full F19. Endpoint changes suffice for every route with equal endpoints by telescoping. Their dimension is fourteen because the graph of fifteen targets is connected and only a common shift of all names acts trivially. The eleven tests are sharp among binary linear equations, since the dimension must fall from 25 to 14. Allowing a common unspecified bit leaves dimension fifteen. The number of firings is then counted modulo two.

Two witnesses show the extra freedom. Take $h_{12}=1$ with all other terms zero. The outside triangles on $123$ and $134$ with spectator 0 read one and zero, despite both having length three. Taking exchange parity alone gives zero on every outside triangle and one on every inside triangle. These are possible records under the stated test.

## Checks

* [Squares.lean](Squares.lean) proves the classification, both triangle formulas and the common-value criterion with Lean 4.36 and Std. Run `lean -j2 -DwarningAsError=true Squares.lean`. The proof starts from reversal and the displayed square equation. The translation of F19 into those equations, the Artin argument and the dimension count above are hand proofs.
* [squares.py](squares.py) independently constructs each equation by running the actor words on profiles with symbolic bit increments. It checks all 3,375 contexts, the 1,800 adjacent braids, the ranks by binary elimination, both witnesses and the eleven probes. Run `python3 -IB squares.py`. See the [replay log](logs/squares.txt).
