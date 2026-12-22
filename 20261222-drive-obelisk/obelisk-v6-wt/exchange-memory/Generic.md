# The worst case within one bit

Fix the [decoder rules](README.md) and a positive round count $n$. The permitted initial slopes form a set $A$ of $N$ distinct rational points. Let $M_A(n,L)$ be the minimum number of fixed auxiliary bits, where a label may select an entire program of at most $L$ ternary exchanges. Set $W_N(n,L)=\max_{|A|=N} M_A(n,L)$.

**Theorem.** For $L\ge4$, define $B(N,c)=\min\{b\in\mathbb N:N\le 2^b c\}$. Then

$$
 B(N,2L-1)\ \le\ W_N(n,L)\ \le\ B(N,L).
$$

The two integers differ by at most one. The lower bound also holds for generic rational $N$-tuples at fixed $n,L$. Here generic means outside the zero set of a nonzero rational polynomial in the starting slopes. This definition excludes a proper algebraic set, with no prior distribution on inputs. A specific tuple needs a separate argument unless that polynomial has been tested. The upper bound holds on **every** tuple. The result concerns the full decoder, including arbitrary reuse of earlier wires.

**Exact values.** For $N=2^p$ and $L=2^q\ge4$, the answer in the worst case is $\max(0,p-q)$ bits for every $n\ge1$. When $p>q$, $2^{p-q-1}(2L-1)<N$ while $2^{p-q}L=N$. For fixed $p,n$, generic tuples attain this answer simultaneously for all these budgets. Only the budgets below $N$ require exclusions. One may also intersect any finite list of round counts. This argument makes no simultaneous genericity claim across infinitely many round counts.

The [interpolation construction](README.md#interpolation) proves the upper bound. The rest of this note proves the lower bound without assuming independent real numbers can be represented by rational ports.

## 1. A polynomial obstruction to fitting too many inputs

Fix a program layout with $c$ scalar parameters $p=(p_1,\ldots,p_c)$. Cover projective parameters by the finite choices of ordinary coordinate chart and the point at infinity. Work with finite starting slopes $x$. Assume that for every parameter choice and every successful $x$, some polynomial on a finite list $F(p,X)$ vanishes at $x$ and is **nonzero as a polynomial in $X$ at those parameters**.

Then for $r>c$, every $r$-tuple of starts jointly handled by that layout satisfies a fixed nonzero polynomial relation over the rationals. Here is an elementary elimination argument.

For each index $i=1,\dots,r$, choose a witnessing polynomial and its actual positive degree $d_i$ at $p$. Discard higher terms, whose coefficients vanish at that $p$. Denote the leading coefficient by $a_i(p)\ne0$. There are finitely many such choices. Let $H$ bound the total degree in the parameter variables of all coefficients for these choices.

For integers $0\le e_i\le m$, reduce the monomials $\prod x_i^{e_i}$ by the $r$ equations, each time solving for the highest power. Multiplying every monomial by the same factor $\prod a_i(p)^m$ clears all denominators. The resulting expressions are linear combinations over $\mathbb Q$ of

$$
 p^\alpha x_1^{j_1}\cdots x_r^{j_r},
 \qquad |\alpha|\le rmH,\quad 0\le j_i< d_i .
$$

Indeed along each reduction path the exponent of $x_i$ decreases at least once per substitution, consuming at most $m$ factors of degree at most $H$, including padding by unused leading coefficients. There are at most $(rmH+1)^c\prod d_i$ formal monomials on the reduced side. For sufficiently large $m$ this is strictly smaller than the $(m+1)^r$ original monomials. A nontrivial rational linear dependence among the reductions therefore gives a nonzero polynomial in the $x_i$ vanishing on every such tuple, since the common multiplier is nonzero.

Take the product over all finite choices of equations, degrees, charts and layouts. This product is still nonzero. For $N\ge r$ also multiply over every $r$-subset of coordinate positions. Multiply by the pair differences to exclude repeats. Some rational tuple avoids the product's zero set, since a nonzero polynomial over an infinite field cannot vanish everywhere. This last fact follows by induction in the number of variables using the finite root bound in one variable.

## 2. Why this elimination applies even at a skipped exchange

Use $z=(a+ib)/(a-ib)$ to express a projective port $[a:b]$. A starting slope $x$ is sent through the power $e=(-3)^n$ in this coordinate. All four returned wires are rational functions of $u=x^e$ in projective group notation. For each fixed assignment of constants, fix a path through all skip tests. On this path the operations are polynomial in homogeneous pairs. A skipped gate returns its target and a non-skipped one uses the trilinear expression in [Uniform.md](Uniform.md).

At every actual input following that path, the final unreduced homogeneous pair is nonzero. Its determinant against the desired $[1:x]$ is a polynomial in $x$ and the constants. It cannot be identically zero at those constants. Otherwise the nonzero pair would give a rational left inverse of the power map on the generic projective line. After changing coordinates over $\mathbb C$, any such expression depends only on $z^e$, which is invariant under multiplying $z$ by a nontrivial $3^n$th root of unity. The required answer changes under that operation. This argument applies even when the path is actually taken only at a single point, since only the polynomial identity is being ruled out. The finite list of paths therefore supplies the required witnesses, with no exclusion of exceptional starts.

## 3. Count the constants that can reach an answer

Take a single label and remove unreachable gates. Replace subexpressions built entirely from constants by literal ports. A constant answer succeeds at most once. If the answer is a projection, it has no parameters. Otherwise let $s\le L$ be the remaining gate count. Of the $3s$ operand slots at least $s-1$ point to earlier gates because each gate except the output must be used. At least one slot is a record wire. At most $2s$ slots can consequently be independent constants. Sharing a constant only reduces this number.

If at most $2L-1$ slots are constants, apply Sections 1 and 2 with $r=2L$. Outside a proper algebraic set, no such program can fit $2L$ starts.

The only other case uses $s=L$, exactly $s-1$ internal edges and just one record slot. After pruning, every gate is downstream of that one slot, since there are no constant-only subexpressions. Each internal result except the final one has exactly one use. The layout is therefore a single chain. The argument at the start of [Chain.md](Chain.md) shows a chain is constant or agrees with a fractional linear function except at at most $L$ inputs. That function has at most three scalar parameters after normalizing one nonzero matrix entry. Sections 1 and 2 applied just to the fractional linear function rule out **four ordinary successes** on a generic tuple. Each exception adds at most one success. Thus a generic tuple permits at most $L+3\le2L-1$ successes in this case as well.

Only finitely many wiring and chart choices occur at a fixed budget. We have proved that generically every label covers at most $2L-1$ starts. If $N<2L$ the stated lower bound is zero anyway. Counting labels proves the theorem.

## What the tradeoff says

On $2^{64}$ starts, budgets $4,8,16,32$ give exact worst-case costs $62,61,60,59$ bits. At ten exchanges the generic and worst-case costs both lie between 60 and 61. A universal choice of decoder for every input set was never required. Constants and program layouts can be chosen after the entire set is known. The proof bounds how many matches even such a tailored program can realize. It places no bound on computation performed before choosing the fixed program bank.

