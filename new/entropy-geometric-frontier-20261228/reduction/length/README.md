# Exactly how long must a reusable presentation be?

[Reduction](../README.md) · [Exact search](check.py) · [Output](check.log) · [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) · [F19](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md)

Fix a finite binary space $V$ with nondegenerate alternating comparison $B$, a $B$-isometry $G$ and **the required span $W$ of the actors**. Any nonzero vector of $W$ may be used, including repeats. Words are products of $T_a x=x+B(a,x)a$, rightmost turn first. The length counts all commanded positions. Preserving $W$ preserves the full firing record up to reversible recoding for a known word. It need not preserve the actual names, a restricted menu or a fixed position's answer.

Write $D=I+G$, $M=\operatorname{im}D$, $d=\dim M$. Necessarily $M\subseteq W$, since every displacement is a sum of actors. Assume that inclusion and put $h=\dim W-d$. The empty word is allowed.

**Length theorem.** The exact minimum is

$$
\ell(G,W)=d+2h+\epsilon,\qquad \epsilon\in\{0,1\}.
$$

There is a test for the extra position that needs **at most sixteen quadratic forms**, regardless of dimension. When the answer is zero one can choose a common charge for all actors. When the answer is one **no word of any length** with the requested action and span has a common charge. The unrestricted minimum then costs exactly one more turn. These are written proofs, derived below without a factorization theorem as an extra premise.

## The test

Use the bilinear form on the moved space usually called the Wall form, here in the convention

$$
\chi(u,Dx)=B(u,x), \qquad q(u)=\chi(u,u).
$$

Try quadratic forms $Q$ on $W$ with polar form $B|_W$ and $Q|_M=q$. A common charge means $Q(a)=1$ for every actor. Such quadratic extensions always exist before imposing actor values. Specify values on a supplementary basis and use polarization to determine every sum.

Call an extension good unless one of the following applies. Put $R=W\cap W^\perp$. In the last two cases $Q$ vanishes on $R$ and descends to $W/R$. A unit is a vector of value one.

1. $W\ne0$ and $Q=0$.
2. $W/R$ has dimension two and its quadratic form has only one unit.
3. $W/R$ has dimension four and its quadratic form has six units. Their positive comparison graph consists of two disjoint triangles, and the action of $G$ on the quotient interchanges them.

Then $\epsilon=0$ exactly when some extension is good. Every good extension is realized by a shortest word of its units. This also characterizes exactly when one **specified** extension permits a realization.

If $R$ is not contained in $M$, one can give a new radical basis vector value one. If $R\subseteq M$ and $q$ is nonzero there, every extension is good. Polar rank at least six is automatically good. In all remaining cases $h\le\dim W/R\le4$, so testing all $2^h$ extensions suffices. All tests use only binary linear algebra. The small count is for deciding the minimum. The proof below does not require a specified time bound for synthesizing a word.

## Why the comparison determines this charge

Since $M^\perp=\ker D$ by isometry, $\chi$ is well-defined and nonsingular. Direct expansion on $u=Dy,v=Dx$ gives

$$
\chi(u,v)+\chi(v,u)=B(u,v),\qquad
q(Dx)=B(x,Gx).
$$

In particular the polar form of $q$ is $B|_M$. Every extension $Q$ is preserved by $G$ on $W$, because $Gx=x+Dx$ and $Q(Dx)=B(x,Dx)$ there. More generally choose an arbitrary quadratic refinement $\widehat Q$ on $V$ extending $Q$ by assigning values on a supplementary basis. The same computation gives

$$
\widehat Q(Gx)+\widehat Q(x)=Q(Dx)+B(x,Dx)\qquad(x\in V).
$$

Consequently **any** quadratic form on $W$ with polar $B|_W$ giving all actors charge one must agree with $q$ on $M$. Indeed each charged turn preserves $\widehat Q$ by polarization. This proof needs the ambient inputs, since $W$ can be degenerate.

## Elementary facts about quadratic forms

The following details also explain why the two low ranks require care.

* On a nondegenerate binary plane the form has either one unit (a hyperbolic plane) or three (an anisotropic plane). Split the polar space into orthogonal planes. The sum of $(-1)^Q$ over a plane is $2$ or $-2$ and these sums multiply on orthogonal sums. Thus in nondegenerate dimension $2s$ the number of units is $2^{2s-1}\pm2^{s-1}$.
* Two anisotropic planes can be changed to two hyperbolic ones. In active bases $e_i,f_i$, $e_1+e_2,f_1+e_2$ are a singular active pair, and the sign sum forces the complementary plane hyperbolic. This also proves the reverse change by isometry. Hence in dimension four with six units one can use two anisotropic planes. The units are exactly the three nonzero members of either plane, so the two triangles are intrinsic.
* If $Q$ vanishes on the radical, it descends to the nondegenerate quotient. Otherwise translation by a radical unit pairs all values. With polar rank $2s$ and a radical of dimension $t$, its sign sum is either zero or $\pm2^{s+t}$.
* The units span the space except in cases 1 and 2. Indeed if all lie in a hyperplane, $Q$ vanishes on an affine coset of that hyperplane. Taking mixed second differences makes its direction totally isotropic, forcing polar rank at most two. In rank two that direction contains the radical, where $Q$ must therefore vanish. The quotient plane now gives exactly case 2. In rank zero a nonzero linear functional has a spanning affine set of ones. The zero space needs no units.
* In case 3, each turn by a unit preserves both triangles separately. Thus the specified interchange is impossible for a word of such turns. Together with the span test this proves necessity of goodness at **every** length.

## Removing or adjoining a position

For $H=T_aG$ let $D'=I+H$, $M'=\operatorname{im}D'$, $\chi'$ its moved-space form. For $a\in M$,

$$
D'x=Dx+a\chi(Dx,a).
$$

Indeed $B(a,Gx)=B(a,x)+B(a,Dx)=\chi(Dx,a)$. There are three different moves.

**Drop.** If $a\in M$ is a unit, $M'=\{y\in M:\chi(y,a)=0\}$ and $\chi'$ is the restriction of $\chi$ there. For $y\in M'$ a preimage $x$ under $D$ is still a preimage under $D'$. The dimension drops by one.

**Hold.** If $a\in M$ is nonzero with $q(a)=0$, the modification on $M$ is an involution. Then $M'=M$ and

$$
\chi'(u,v)=\chi(u,v)+\chi(u,a)\chi(v,a),\qquad q'=q+\chi(-,a).
$$

**Grow.** If $a\notin M$, choose $x\in\ker D=M^\perp$ with $B(a,x)=1$. Then $D'x=a$, so $M'=M+\langle a\rangle$. The new charge extends $q$ and gives $a$ value one. To see the extension, for each $v\in M$ adjust a $D$-preimage by $x$ if necessary so that its $D'$-image remains $v$. Evaluation on $M$ is unchanged. This also shows $\chi'(u,a)=0$ for $u\in M$.

In particular, for a word of length $d$ giving $G$, every removal from the left must drop. The first actor has charge one and all later charges are restrictions. Since the actors span $M$, the test with $W=M$ is necessary for length $d$.

## When rank alone suffices

We prove by induction on $d$ that if $q$ on $M$ is good then $G$ can be written with $d$ actors in $M$. There is nothing to do at zero. At dimension one, a good form has a unit and dropping it leaves zero. At each larger dimension it suffices to find a unit $a$ whose drop leaves a good restriction for $H$. Throughout this induction let $R=M\cap M^\perp$.

### A charged radical

Assume $q|_R\ne0$. If $\dim R\ge2$, some unit $a$ satisfies $\chi(-,a)|_R\ne q|_R$. Otherwise all these restrictions would be identical and their span would have dimension at most one, whereas units span $M$ and $\chi$ is nonsingular. The kernel on $R$ then contains a unit, which remains radical after the drop. This preserves goodness.

If $\dim R=1$, write $R=\langle r\rangle$, $q(r)=1$. The polar rank outside $R$ is positive since $d>1$. The hyperplane $\chi(r,-)=0$ is a complement to $R$ and has nondegenerate polar form, hence contains some unit $a$. Dropping it keeps $r$.

### A silent radical

Suppose $q|_R=0$ and $R\ne0$. Choose a unit $a$ with $\chi(-,a)|_R\ne0$, again by spanning. The new moved hyperplane $M'$ projects onto $M/R$, with kernel $R'=R\cap M'$, precisely its radical. The quotient quadratic space has not changed. On it the induced map is now the old one multiplied on the left by the turn of the projected unit. In the two-triangle case this cannot change whether the triangles are swapped. Goodness is therefore inherited.

### Nondegenerate moved space

Here $G$ has no nonzero fixed vector in $M$, and $D$ is invertible on $M$. For any unit $a$, write $z=D^{-1}a$ in $M$. The dropped space is $z^\perp$ inside $M$ with radical $\langle z\rangle$. Thus finding a unit $z$ with $q(Dz)=1$ suffices. At dimension two every unit drop leaves a nonsingular one-dimensional bilinear form, necessarily of charge one.

In dimension four with ten units, the two sets of units of $q$ and $q\circ D$ intersect by size. With six units, goodness means $G$ preserves the triangles separately. Every unit $z$ is moved to a different unit in its own triangle, giving $q(Dz)=B(z,Gz)=1$.

In even dimension $2s\ge6$, the unit sets must again intersect. If disjoint, $q+q\circ D$ would have at least $2^{2s}-2^s$ ones. But any binary quadratic form vanishing at the origin on this space has at most $3\cdot2^{2s-2}$ ones, by the sign sums above, including the polar rank zero case. The proposed lower bound is larger. This finishes the induction, including arbitrary radical dimensions.

## The price of each obstruction

For each bad form on $M$ a single hold makes it good. The new transformation therefore has a length-$d$ presentation, and undoing the hold gives length $d+1$.

* In case 1 every nonzero $a$ works, since the new charge is a nonzero linear functional.
* In cases 2 and 3 with $R\ne0$, the vectors of charge zero span $M$. In the quotient use the singular active bases of the hyperbolic planes and include the radical. Pick $a$ of charge zero with $\chi(-,a)|_R\ne0$. The new charge sees the radical.
* Case 2 with $R=0$ is impossible for a nonsingular $\chi$. In a singular active basis both diagonal entries vanish, and its two off-diagonal entries differ, so the determinant vanishes.
* In case 3 with $R=0$ take a unit $z$ and $a=Dz$. Then $a\ne0$ and $q(a)=B(z,Gz)=0$, since the triangles are swapped. The new form $q+B(-,z)=q(-+z)+1$ has ten units.

This proves the result when $W=M$. In particular, checking only whether the bilinear form is alternating would miss both the rank-two and rank-four obstructions.

## Prescribing the entire actor span

Take any word of length $n$ for $(G,W)$. Select $h$ of its positions whose actors project to a basis of $W/M$. Bring this subsequence to the left unchanged in its original order. Each move of a selected actor $b$ past an unselected $a$ uses $T_aT_b=T_bT_{T_ba}$. This identity preserves both action and span and requires no extra command of the final device.

Remove these $h$ positions from the left. Each removal grows the moved space by one, by independence modulo $M$. The remaining word has moved space $W$ and hence length at least $\dim W$. This gives $n\ge d+2h$. If equality holds, every remaining turn is a drop. Its charge on $W$ is the extension formed during growth, assigning one to all selected actors. It is good for the remaining action by the ordinary result. Since the removed actors are also units, restoring their turns preserves the verdict on the two triangles. Thus this extension is good for $G$.

Conversely, for any good extension $Q$, units span $W$. Choose $h$ such units projecting to a basis of $W/M$. Apply their turns on the left successively to grow the moved space to $W$. Its charge is precisely $Q$ by the growth formula. The triangle verdict is unchanged. By the ordinary theorem, $\dim W$ more actors of charge one realize the resulting action. Undo the $h$ turns in reverse order. This gives a word of length $d+2h$ for $G$, using only $Q$-units and spanning $W$.

If no good extension exists then $q$ itself is bad on $M$, since otherwise a length-$d$ realization could simply be padded by $h$ doublets to attain the lower bound. A length-$(d+1)$ realization on $M$ always exists in this bad case. Pad by one doublet per supplementary basis element. This proves the exact formula.

This proof only uses algebraic replacements of potential presentations. The attainable minimum for a smaller fixed list of commands can be larger or a realization may be impossible.

## Diagnostic examples

**Same action, different span, only one more turn for a new bit.** Take independent silent $e,f$ and $G=T_eT_fT_{e+f}$. Its displacement on a target with comparisons $s=B(e,x),t=B(f,x)$ is $te+sf$. Thus $M=\langle e,f\rangle$ and $q=0$. The minimum is three. Add an independent $g$ silent to both. On $W=\langle e,f,g\rangle$ the linear extension $Q(e)=Q(f)=0,\ Q(g)=1$ is good. The four actors $g,e+g,f+g,e+f+g$ realize the original action because each coordinate appears an even number of times across the seven nonzero silent vectors and each coordinate pair appears twice. The extra hidden bit costs one position here because the obstruction disappears. If $g$ instead pairs positively with $e$ and silently with $f$, the radical is $\langle f\rangle$ and the quotient is forced split by $Q(e)=0$. This time the minimum is five. Both choices have $d=2,h=1$.

**A nonalternating obstruction even with spanning units.** Let $V$ be the orthogonal sum of two anisotropic binary planes in identical coordinates. Choose a cycle $C$ of order three of one plane's nonzero vectors. Put $G(x,y)=(y,Cx)$. It has no nonzero fixed vector and swaps the two unit triangles. Its Wall charge is the sum of the two anisotropic charges, since this form is preserved and $D$ is onto. It needs five turns although $d=4$ and the units span.

**Larger ranks.** Once the restricted polar rank reaches six, every extra hidden bit costs exactly two positions for fixed $G$ and prescribed span, when comparing two such spans both of polar rank at least six. No frequency law is involved.

## Independent finite check

Run **python3 -I check.py** in this directory with assertions enabled. The [recorded log](check.log) is from Python 3.12.14. For each actor ambient dimension zero through four and every possible alternating rank, breadth-first search appends an arbitrary nonzero turn on the left. Search states retain the displacement, actual actor span and length parity. The first visit for each parity is optimal. The search does not use the length formula to prune.

A displacement from actors in $W_0$ depends only on the covector of comparisons against $W_0$. Every such covector occurs by nondegeneracy of $V$. The computation stores displacements on a dual basis as the columns of $A$. For this representation preservation of the ambient pairing is exactly $A+A^\top=A^\top B_{W_0} A$, by expansion. The checker independently enumerates every array of columns and compares this equation with full-span reachability. It computes the predicted length by enumerating all quadratic extensions, testing unit span and the triangle obstruction. All 6,099 action and span pairs agreed, including subspaces. The search also checks the minimum of the other parity or its impossibility in every case, with the twelve exceptional skips below in ambient dimension four and polar rank two. These checks are finite controls on the all-size written theorem, with no claim of a universal scheduling policy.

## Stronger corollary, all attainable lengths

The minimum also determines almost the entire length spectrum. Write $m=\dim W$, $r=\operatorname{rank}(B|_W)$ and $l=m-r/2$. This last number is the largest dimension of a totally silent subspace, by splitting off the radical and taking one vector from each symplectic pair. Write $b=\ell(G,W)$. The following classification uses the same unrestricted nonzero actor menu.

* For $W=0$, only zero occurs. Otherwise $b+2j$ always occurs for $j\ge0$, by inserting doublets.
* If $l<3$, no other length occurs.
* If $l\ge3$, **every** integer at least $b$ occurs, with one exceptional type. For that type only $b+1$ is missing among integers at least $b$.
* The exceptional type has $M=W$, $m=4$, $r=2$, $q$ descending to an anisotropic quotient plane and $\chi|_{R\times R}=0$ for the two-dimensional radical $R$.

For a specified good charge, only $b+2j$ occurs when $W\ne0$. Indeed every charged word for $G$ has length congruent to $d$ modulo two. Remove actors from the left. Each remaining suffix preserves the chosen ambient refinement. When the removed actor is in the current moved space its value for the current moved form is therefore one and the dimension drops. Otherwise it grows. No hold is possible. The minimum for a good charge is $d+2h$, and charged doublets give every larger length of that parity.

### Why short silent spaces enforce parity

When $l<3$ one may embed $W$ isometrically into a nondegenerate binary four-space, keeping both the form and all linear dependencies. Adjoin duals of a radical basis and then orthogonal pairs as needed. Two words agreeing on $V$ still agree there. Indeed their displacements depend only on the initial covector $B(-,x)|_W$, and every such covector is attained in either ambient space.

There are six refinements of the four-space with ten units. To count them, use two orthogonal planes and choose the anisotropic refinement on one and any of the three hyperbolic refinements on the other. For any nonzero $a$, take the first plane to contain it. Exactly two of the six refinements give $a$ value zero, both from a hyperbolic first plane. The other four are fixed by $T_a$, while those two move because adding $B(-,a)$ changes them. Thus every turn acts as a single transposition. The permutation sign fixes length parity.

### How to change parity with a larger silent space

Assume $l\ge3$. Use the $h$ growth turns in the proof of the minimum, growing to an action $H$ on moved space $W$. We need only give its remaining word lengths. First suppose its moved form is good. If a hold leaves it good, the remaining cost can be either $m$ or $m+1$.

1. When the charge is nonzero on $R$, choose a nonzero vector $a$ of charge zero with $\chi_H(-,a)|_R$ different from the current charge on $R$. If $\dim R\ge2$, at most $2^{m-2}$ choices have the forbidden restriction, while $2^{m-1}-1$ nonzero singular vectors are available. If $R$ has dimension one, its generator $u$ has charge one and $\ker\chi_H(u,-)$ has nondegenerate polar rank $m-1\ge4$, so it contains a nonzero singular vector. In both cases the new charge remains nonzero on $R$.
2. At polar rank at least six every nonzero singular vector works, and such vectors exist by the sign count. At rank four with charge zero on $R$, the radical is nontrivial since $l\ge3$. Singular vectors span, since a complementary affine hyperplane of units would have totally silent direction by second differences. Choose a singular vector whose hold gives a nonzero radical charge.
3. This leaves polar rank two with anisotropic quotient. Singular vectors are exactly $R$. If $\chi_H|_{R\times R}$ is nonzero, take a radical vector whose hold gives a nonzero radical charge. Otherwise nonsingularity forces $\dim R\le m/2$, hence $m=4$. If $h>0$, $R$ cannot lie in $M$ since $\chi_H$ restricts to the nonsingular $\chi$ on $M$ of dimension at most three. Restart instead with a good extension nonzero on $R$, reducing to item 1.

If $\epsilon=1$, any growth sequence gives a bad moved form on $W$. The one-hold repair proved above always yields a nonzero radical charge here, since in each bad case $l\ge3$ implies the radical is nontrivial. Item 1 then allows a second hold. The two remaining costs are $m+1,m+2$ as required.

Finally consider the exceptional type with $h=0$. A length-$m+1$ word cannot have all actors charged, by charged parity. Gather a nonzero singular actor to the front unchanged. It lies in $R$, so its hold adds a nonzero linear function on the quotient plane, changing the three-unit form to a one-unit form. This cannot be realized in the remaining $m$ positions. But among the four independent actors of a shortest word two project to the same one of the three unit classes. Gather this silent pair at the front and extend them to a silent independent triple by adjoining a radical vector outside their span. The product of the seven nonzero silent turns on their three-space is the identity, by counting each coordinate and pair modulo two. Replace the two positions by the complementary five. Thus $b+3$ occurs and the spectrum follows.

**An explicit skip.** Let $W$ have independent basis $a,p,b,s$ with only $B(a,b)=B(b,a)=1$ among its basis comparisons. Use the four actors $a,a+p,b,b+s$ in that order. The four firing bits attain every pattern, since the initial comparisons with a basis vary freely and suffix corrections are triangular. Hence $M=W$. On the four actors the Wall matrix is upper triangular with diagonal one and the upper-right two-by-two block all ones. Indeed for displacement equal to one basis actor only its own slot fires, so later slots are silent and its own pairing is one. The upper entries follow by polarization. Adding adjacent rows and columns within each pair shows that the restriction to $R=\langle p,s\rangle$ vanishes. The quotient has the three units represented by $a,b,a+b$. The attainable lengths are therefore four and every integer from six onward.
