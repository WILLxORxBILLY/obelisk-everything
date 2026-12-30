# Exactly where parity stops seeing a hidden word

Consider two questions. Does an answer occur on this record? Does it occur an **odd** number of times? They agree if we keep one representative per answer. A product shared by many computations can change multiplicities. Nothing in the original problem chooses representatives.

Here is a way to keep the distinction exact. It yields a sharp obstruction to extending the December 21 degree argument, even for two fixed target bits. It is a theorem about finite tables and their polynomial representations. There is no efficient access assumption on the tables.

## Start from G00551

Fix a finite raw experiment $X$, the attained record $r$ of a panel $Q$, and $k$ target bits $f$. Let $g=[Q=r]$, including the admissibility indicator if there is a promise. An inadmissible point gets weight zero. Work over the two-element field. Write $f_S=\prod_{i\in S}f_i$, including $f_\varnothing=1$.

$$
m(S)=\bigoplus_x g(x) f_S(x).
$$

If $m(S)=1$ and every proper subset has zero moment, **every prescription on $S$ has odd multiplicity on that record**. Replace $f_i$ by $1+f_i$ at each prescribed zero and expand. The only contributing term is the full one. Thus each prescription occurs. Inclusion minimality suffices here. In particular the minimum-cardinality choice reported on screen works. [Passage.wordCube](Cube.lean) and `recordCube` reconstruct the parity and existence conclusions independently of the missing original proof.

There is a converse for the full set. All words have odd multiplicity exactly when the full moment is one and all proper moments vanish. Sum over words that are one on a specified subset to obtain the reverse direction. More generally **all** unweighted joint moments vanish exactly when **every** word occurs evenly, possibly zero times. The same expansion proves this for each projection. This is why adding still more products of the *same targets* can fail completely.

## Which low and high orders survive?

Let $u(y)$ be the parity of the number of raw inputs giving $r,y$. The algebraic normal form (ANF) is the unique squarefree binary polynomial on a Boolean cube. In variables $z_i=1+y_i$ one has the exact expansion

$$
u(1+z)=\bigoplus_{S\subseteq[k]} m(S)\ z_{[k]\setminus S}.
$$

To see it, sum the point indicators $\prod_i(z_i+f_i(x))$ with weights $g(x)$. In particular if $u\ne0$ then the first surviving order is $k-\deg u$. All orders below $a$ vanish iff $\deg u\le k-a$ with the zero polynomial assigned degree $-\infty$. All orders above $b$ vanish iff the expansion about the all-ones word has no terms of degree below $k-b$. These are separate conditions. Knowing only the highest degree cannot specify the lowest terms. [Cube.lean](Cube.lean) checks the expansion by finite distributivity, including `recordExpansion` for the record variables themselves.

## Recovering the distinction after saturation

Now take $X$ to be the full $n$-bit cube, with any domain restriction included in $g$. Set $k\ge1$. For analysis, allow a Boolean weight $p(x)$ of degree at most $d$ in the raw coordinates. This is a diagnostic for the proof. The observer receives no new wire, and no cost is attributed to producing $p$.

Ask whether **one and the same** $p$ makes every answer word odd, simultaneously. Equivalently its weighted full moment is one and every weighted proper moment is zero. Let $d_*$ be the least such degree or infinity if impossible.

**Exact threshold.** For any $d\in[0,n]$ such a weight exists iff

$$
\deg\big(g(x)h(f(x))\big)\ \ge\ n-d
\quad\text{for every Boolean }h\text{ of odd weight on the answer cube}.
$$

Consequently with all words attainable,

$$
d_*= n-\min_{h:\,\bigoplus_y h(y)=1}\deg(g\,h(f)).
$$

A missing word has an odd singleton test with zero pullback, so no $d$ works. Conversely full support always gives $d_*\le n-1$. Every odd test on the nontrivial cube takes both values and both occur on this record, so its pullback multiplied by $g$ is nonconstant. [Degree.lean](Degree.lean) proves `cutoff` and `full_iff`, including the universal last layer. The [sharp example](SHARP.md) needs that last layer.

### Proof by the original collision and repair test

Let $A$ range over raw coordinate sets of size at least $n-d$. Put $p_A(x)=[\operatorname{supp}(x)\subseteq A]$, the product of the complemented bits outside $A$. These masks span exactly the polynomials of degree at most $d$, by the change of coordinates $x\mapsto 1+x$. Make a row with entry at word $y$ equal to the parity of inputs selected by $p_A g$ at $y$.

Can their span produce the all-ones vector? Failure is equivalent to a linear functional killing every row and taking one on the desired vector. In coordinates this functional is some odd-weight test $h$. Its value on row $A$ is

$$
\bigoplus_{x:\,\operatorname{supp}(x)\subseteq A} g(x)h(f(x))
= [x_A](g\,h(f)).
$$

Indeed summing on this face cancels every monomial other than exactly $x_A$. This proves the threshold. [Dual.lean](Dual.lean) checks the alternative using separation by a linear functional on the quotient. [Degree.lean](Degree.lean) uses the subset-sum definition of ANF coefficients and checks the face formula. It proves that vanishing of all nonconstant coefficients forces constancy, without assuming positive multiplicities. The identification of the complemented monomial basis is by hand.

### Direct test in the original joint parities

Form one column $C_S$ for each target subset. Its entries are the coefficients $[x_A](g f_S)$ in the retained layers. Then

$$
d_*\le d\quad\Longleftrightarrow\quad
C_{[k]}\notin\operatorname{span}\{C_S:S\subsetneq[k]\}.
$$

An odd test on the answer cube has ANF top coefficient one, with arbitrary lower coefficients. Thus **all possible lower-order cancellations** of the highest joint product must be considered. This also describes any prescribed projection by using just its target indices. At $d=0$ each column is a scalar and the condition recovers the exact unweighted test. The test continues to make sense when ordinary degree has already reached $n$.

For an arbitrary finite family of raw probes, `oppositeTests` proves the same alternative with their span in place of a degree allowance. In the Obelisk algorithm the retained data are the listed probe sums. A collision with zero witnessed by an odd test prevents repair. A separating linear combination is precisely the repair. This is mathematical access to the stated table only. Neither full-extension rank nor a paid program is supplied merely by writing down a linear functional.

[Source record](PROVENANCE.md) · [Proof index](INDEX.md)
