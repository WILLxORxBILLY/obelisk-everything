# When one expression changes

**Review Codex Sessions · 2 January 2027 · continuing 3421ea64**

## 1. A peer can remain exactly as it was

On a finite binary grade bank $V$ with separated alternating comparison $B$, write $+$ for F7 otherness, $T_u(v)=v+B(u,v)u$ for F18 and $P(u,v)=T_u(v)+v$. The input is an expression. It can itself be understood as the query $B(x,-)$. We require no distribution or independent variation.

Take $B(a,b)=1$ and $h=a+b$. Use the same input twice.

$$y(x)=P(a,x)=B(a,x)a,\qquad x'=T_{y(x)}(x).$$

This update is $T_a$ on the entire plane, including where the coefficient is zero. It is reversible. The peer is computed from $x$. On nonzero inputs the allowed pairs are exactly $(a,0),(b,a),(h,a)$, a strict subset of the product of their projections. Knowing $y=0$ identifies $x=a$.

Start with $x=b$. The actual endpoint changes are

$$
\begin{array}{c|ccccc}
 & x& y(x)& B(x,y(x)) & x+y(x)& B(b,x)\\ \hline
\text{first}&b&a&1&h&0\\
\text{second}&h&a&1&b&1
\end{array}
$$

The peer stays fixed even when recomputed. Its positive comparison stays positive. Their fusion changes. The final column uses a retained copy of the old grade $b$ as an extra probe. The bare pair provides no such fixed argument.

### Minimality and scope

A nonzero alternating comparison requires at least two independent grades, generating at least four values. This attains both bounds. The orbit $b,h$ is a two-state realization. It needs no clock or random source. It is a countermodel to compulsory change of every peer, even for a peer that depends on the input elsewhere. The retained probe in the test harness does not enter the update.

\newpage

# 2. What is unavoidable?

## A constraint for every peer

Consider any admitted pair of configurations on the same named inputs. Primes denote the second evaluation. Write $d=x+x'\ne0$ and $e=y+y'$. F7 and F8 give

$$\Delta(x+y)=d+e,\qquad
\Delta B(x,y)=B(d,y)+B(x',e).$$

Thus for **each** $y$, at least one of $y$ and $x+y$ must change. If both $y$ and $x+y$ change, the two displacements of $x,y$ are different. Cancellation alone proves the first assertion. No coupling law is required. When $y$ stays fixed, the fusion moves by precisely $d$ and its comparison with $x$ flips precisely when $B(d,y)=1$.

Every nonzero $d$ reverses half of the complete bank's answers against fixed probes, by translation by any positive partner of $d$. This is a statement about possible tests. A supplied list of actual observers can see none of them.

## Simultaneous motion with arbitrary dependencies

Let $E$ be the binary space of masks on $n$ available expressions. A mask means their indicated sum, including zero for the empty sum. The two evaluations are linear maps $X,Y:E\to V$. They need not be injective or independently prepared. Define

$$D=X+Y,\qquad C(u,v)=B(Xu,Xv)+B(Yu,Yv).$$

Write $k=\mathrm{rank}\,D$, $s=\mathrm{rank}\,C$, and $j$ for the rank of $u\mapsto(Du,C(u,-))$. Among $N=2^n$ masks the counts are exact.

* $N(1-2^{-k})$ change grade.
* $N(1-2^{-s})$ change at least one comparison with the other moving labels.
* $N2^{-j}$ keep both grade and complete comparison profile.

These are the three kernel counts. $C$ is alternating, so a single changed comparison forces $s\ge2$. Each affected row has $N/2$ flipped entries. Divide by two for unordered pairs. Counts refer to specified formulas, which can coincide as values.

\newpage

# 3. The single-input case

Suppose only port $i$ moves, by $d\ne0$. This is a conditional case, not a premise about all changes. Write $\lambda(u)=u_i$ and $w(u)=B(d,Xu)$. Then

$$D u=\lambda(u)d,\qquad
C(u,v)=\lambda(u)w(v)+w(u)\lambda(v).$$

Exactly half of the fusion masks move. Either $d$ is silent to all the other ports and no comparison changes, or $\lambda,w$ are independent. Then $C$ has rank two and $j=2$. Exactly **three quarters** of all fusion masks change comparison profile and exactly **one quarter** retain both value and profile. The second case already occurs on adding one fixed copy of $b$ in section 1.

Suppose instead the old inputs span the separated bank and the first case holds. Let $W$ be the span of the other inputs. Silence implies $d\in W^\perp$. Since the old inputs span and $d$ is nonzero, $W$ has codimension one. The changing input must pair positively with $d$. The update agrees with the single global turn $T_d$ on all masks. Every stationary grade is silent to $d$. A fixed copy of the moving grade would break that symmetry.

## What if the symbols do not come with identities?

The formulas refer to a named comparison between evaluations. They use the same grade bank when subtracting values. With no agreed identification of grade origins across evaluations, only relations within each evaluation are directly comparable. Removing even the correspondence of input positions requires specifying an allowed matching or quotient. For example, taking $b$ to $h$ by turning everything by $a$ is a change in a fixed bank. It is invisible up to common renaming by that turn.

For an incomplete population, the half and three-quarter claims concern its **generated masks**. They give no lower bound of that size on the supplied list or on the number of memory locations written. Section 7 gives a separate bound when every old grade really is represented once.

\newpage

# 4. What a program can distinguish

Use finite grade terms in F7 and F18 on the named list, with sharing and no additional constants. Include any genuinely available fixed grades in that list. Scalar outputs compare computed grades and may compose the resulting bits. Raw coordinate access, equality oracles for grades and external records are different interfaces.

## The two-evaluation theorem

If $C=0$, all these scalar programs agree. The complete set of possible output pairs of a common grade term is

$$S=\{(Xu,Yu):u\in E\}.$$

Indeed, the input pairs generate $S$ by fusion. When comparing two members of $S$ gives the same bit at both evaluations, a turn adds the same formal multiple of the actor to its target in both. Thus $S$ is closed. Induction proves the assertion even with arbitrary finite reuse.

If $C\ne0$, the set of possible output pairs becomes the **entire product**

$$\operatorname{im} X\times\operatorname{im} Y.$$

This conclusion about what one term can express on two specified cases assumes no independence of the cases. It follows by construction.

Choose $a,b\in E$ with $C(a,b)=1$. Given $u$ with $C(u,b)=1$, use $P(u,b)$ on the indicated sums. If the first comparison is one, add $u$ to the result. The resulting pair is $(0,Yu)$ with one turn. If $C(u,b)=0$, apply that construction to $a$ and $a+u$ with the same $b$ and add the two results. Again the pair is $(0,Yu)$.

To get $(Xp,Yq)$, add $p$ to this selector for $u=p+q$. At most two turns suffice. No output can escape the respective input spans. The orientation and masks are compiled from the two cases. The running circuit has no external choice bit.

In particular every old output has some definition that becomes zero, and some definition attaining each other available result. This is a statement of possibility. A specific previously installed definition still has its own determinate result.

\newpage

# 5. When do equal values stay equal?

## Remove any presumption of a unique continuation

Hold the two evaluations fixed. Ask whether **every two grade terms equal at the first evaluation must remain equal at the second**. This is a precise form of having a well-defined update on the old values, independent of which expression denoted each value. Section 4 shows that the exact criterion is

$$Y=0\quad\text{or}\quad
(C=0\ \text{and}\ \ker X\subseteq\ker Y).$$

If the comparisons differ and $Y\ne0$, even old zero has all new outcomes available, contradicting uniqueness. For equal tables the relation is $S$, which is single-valued exactly under the kernel inclusion. For example the silent triples $(a,c,a+c)$ and $(a,c,c)$ with $a,c$ independent and silent have identical comparison tables. Their three-input sum vanishes only in the first. A grade equality test would add information.

### Rigidity on a complete bank

When the old inputs span $V$, the kernel condition under $C=0$ follows without any extra postulate. Indeed the radical of the common table is exactly $\ker X$ by separation. Its rank is $\dim V$, so $Y$ spans too and $\ker Y$ is the same radical. The induced map $Xu\mapsto Yu$ is the unique linear isometry carrying the list across. Consequently if equality of all old grade programs must survive, the only possibilities on a complete bank are a common comparison symmetry and total erasure. The criterion concerns grade equality. Requiring preservation of the old scalar answers as well excludes erasure at positive rank.

A nonidentity isometry fixes a proper subspace, so it moves at least half the grades. Equality forces rank one for its difference from the identity. Write this difference as $v\mapsto l(v)d$. Isometry implies $l(x)B(d,y)=l(y)B(d,x)$. Choose $y$ with $B(d,y)=1$. Nontriviality forces $l(y)=1$, so the symmetry is exactly $T_d$. Every nonzero turn attains the bound.

\newpage

# 6. Exact shared turn cost

Price only F18 calls in a shared circuit, with XOR and retained wires free. Take targets $(Xp_i,Yq_i)$. Put

$$K=\ker X+\ker Y,\quad Q=E/K,\quad
L=\langle[p_i+q_i]\rangle\le Q,\quad t=\dim L.$$

The map $(Xp,Yq)\mapsto[p+q]$ is well defined and onto, with kernel $S$. Indeed a decomposition of $p+q$ into elements of the two kernels lets us correct both masks to one common mask. Each objective is thus priced modulo all free pairs.

Call a class available in one turn if it has a representative $u$ with $C(u,-)\ne0$. For $C\ne0$ these classes are either all of $Q$ when $K$ escapes the radical, or the complement of $\operatorname{rad} C/K$ otherwise. In the latter case the zero class is already free.

* If $t=0$, no turn is needed. If $t>0$ and $C=0$, the demand is impossible.
* Otherwise the minimum is $t$ if $L$ contains a class with such a representative, and $t+1$ if it contains none.

**Lower bound.** Each turn adds at most one vector modulo $S$. The first turn escaping $S$ has operands in $S$. Its two comparison bits must differ, giving a class of precisely the stated kind from the actor. If $L$ contains none, that first independent vector lies outside $L$.

**Attainment.** A class with the required representative costs one turn by section 4, choosing a witness separately for it. If $L$ contains such a vector, extend it to a basis of $L$ and add it to any basis vector inside the excluded subspace. The new basis costs $t$ turns. Otherwise pick one such vector outside $L$ and use it and its translates by a basis of $L$. Add back the common vector by XOR. Correct each output by a free pair in $S$.

The construction requires only binary elimination on supplied data. It bounds neither discovery of an unknown change nor physical enactment.

\newpage

# 7. How many comparisons must change?

Here each of the $N=2^r$ old grades has its own label. Allow **any** assignment $F$ to those labels, with no assumption that it respects fusion, preserves old identities or factors into independent changes. Let $M$ be the moved labels, $m=|M|$, $d_i=i+F(i)$, and $U$ the span of all $d_i$. A label keeps both its value and its complete comparison row precisely when it belongs to

$$(V\setminus M)\cap U^\perp.$$

This follows by testing stationary labels against each moved one. At most $N/2^{\dim U}$ labels keep both.

## A sharp tradeoff through half the bank

For $m\le N/2$ the minimum number of flipped unordered comparisons is

$$m(N/2-m).$$

Each $i\in M$ sees exactly $N/2$ old grades positive to $d_i$. At most $m$ of them move. The remaining stationary witnesses yield distinct changed edges across the cut. For equality every moved label must be positive to every displacement and there can be no changed internal edge. Under the first condition the change within $M$ reduces to $B(d_i,d_j)$, so the second condition is exactly isotropy of $U$.

Fix $d\ne0$ and select any $m$ labels positive to $d$. Apply $T_d$ to just those slots. This meets the bound with one turn per selected slot. It is reversible as a tuple operation with fixed slot selection. If distinct final values are required, take complete pairs $\{i,i+d\}$, attaining the bound at every even budget. Odd budgets here permit collisions. No odd permutation optimum is asserted.

At $m=N/2$ zero flipped edges force a common isometry by section 5, hence a single global turn. With $m=1$, at least $N/2-1$ edges must change. At rank two this leaves the one stationary positive peer in section 1 unaffected and flips the edge to the remaining nonzero label if that label is held fixed.

\newpage

# 8. What another expression can know

## Different accessible questions give different answers

For a local list, apply section 4 to exactly that list. Equal local tables imply equal scalar answers under every common continuation of grade programs on the list, including adaptive choices based on earlier scalar answers. This follows by induction along the common answer history. A changed table entry supplies a one-comparison test when its location is known. A new probe, external record or independently varying control changes the list. F20–F22 require the specified continuation and view before declaring states mechanically equal.

If a moving grade can be compared against fixed prepared probes $R$, the whole observed change is $d\mapsto (B(d,z))_{z\in R}$. Its kernel is $\langle R\rangle^\perp$. For displacements ranging over a known subspace $H$, guaranteed detection of every nonzero displacement is equivalent to injectivity on $H$. Exactly $\dim H$ fixed-probe bits suffice with unrestricted preparation, by extending dual coordinates. Fewer cannot work, even adaptively, since the all-zero path would leave a nonzero candidate. This prices change bits with a known baseline and raw pair comparisons only. Without a baseline, obtaining both readings separately requires two captures per probe in the direct implementation.

## Reproducible boundary cases

On the rank-four bank with positive basis pairs $(1,2),(4,8)$, apply $T_9$ to the first input of $(2,1,4)$ to obtain $(11,1,4)$. The second mask direction is in the radical of the table difference. Producing $(0,1)$ costs two turns. Across the 64 possible output pairs, eight are free, 48 cost one and eight cost two.

On the historical rank-eight bank change the first input of $(1,129,4,9,16,33,64)$ to $3$ via $T_2$. The five trailing directions are independent and silent to the table difference. Switching all five from zero to their respective grades costs exactly six turns with sharing. Both examples price response **after** the stated setup.

None of these conclusions identifies a physical substrate or assumes that an available probe is used. An available distinction, an actual reading and an update of someone else's state are separate claims.

\newpage

# 9. How much must a peer remember?

Consider any finite set $\Omega$ of actual joint possibilities. Take a source expression $x$ and a peer record $R$ on it. They can be arbitrarily constrained or computed from the same input. If **all pairs** are compared, the demand that $R$ must change whenever $x$ changes is exactly

$$R(s)=R(t)\ \Longrightarrow\ x(s)=x(t).$$

This is F15 by contraposition. The value of $x$ is a well-defined function on the attained records. Thus every such peer individually contains enough information to recover $x$ in principle. It needs at least $|\operatorname{im}x|$ distinguishable values, attained by copying $x$ if copies are allowed. Requiring this in both directions gives identical partitions of joint possibilities. A peer computed from $x$ alone satisfies the demand precisely when that computation is injective on the attained inputs. Section 1 exhibits a dependent, noninjective peer.

## Restricted dynamics

For a supplied transition relation, draw an undirected edge between the endpoints of each allowed transition changing $x$. A specified record must change on those transitions exactly when it properly colors this graph. The minimum unconstrained alphabet is therefore its chromatic number. If a deterministic update of the record from the record and action alone is also required, use the fewest classes of a proper coloring stable under each common action. For total actions this is necessary and sufficient by defining the next class from any representative. For partial actions observable refusal must also agree inside a class.

The nonzero plane with the update of section 1 has a fixed point $a$ and a swap $b,h$. The one-bit reading $B(b,x)$ changes on the swap but identifies $a$ with $h$. It cannot update autonomously, since their successors give different readings. No two-class deterministic record separates the swap. The fixed point would have to share one of two classes that exchange. Three classes suffice. Thus even the price of changing on every allowed step differs from the price of sustaining the change by a local Markov law.
