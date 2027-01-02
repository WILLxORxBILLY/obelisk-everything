# From an order-blind charge to the entire ordered product

## 1. What is forced

Use the [historical charge bank](../selection/CHARGE.md). Write $V=\mathbb F_2^n$ in the mutually positive frame, even $n\ge4$. The letters $i$ have grades $e_i$. For a word $w$ write $x(w)$ for the XOR of its letters, allowing repeats. Use the actual quadratic square bit
$$
 q(x)=\sum_i x_i+\sum_{i<j}x_ix_j,\qquad
 B(x,y)=q(x+y)+q(x)+q(y).
$$
Thus a mask of weight $k$ has charge one just for $k=1,2\bmod4$. $B$ is nonsingular. The odd squares are a historical convention over and above the polar comparison.

A finite deterministic recorder starts blank. It reads **only right appends**, using any fixed transition per letter. No extra clock, reset, length, midway boundary, external grade register, phase, or hidden history. End-of-input reads one bit from its current state. For the main test the only promises are

| Input condition | Answer |
|---|---|
| $x(w)\ne0$ | $q(x(w))$ |
| $w=uu$ including empty | $q(x(u))$ |

The cases are disjoint. A zero-total nonsquare has no specified answer. Even the second answer is invariant under permuting the letters of the half, as long as the same permutation is used in both copies. The task asks for no comparison between two orders. The two rows can use the **same** output map, with no indication of which promise applies.

**Theorem.** The minimum is $2^{n+1}$ states. Every optimum, up to a relabeling of the states, is the regular action of the group
$$
 (x,p)(y,r)=(x+y,p+r+C(x,y)),\qquad
 C(x,y)=\sum_{i\ge j}x_i y_j .
$$
The output at grade zero is the stored bit in this convention. At nonzero grade it is the ordinary charge. Right multiplication and **left multiplication** by each letter are well-defined on the record with zero paid Boolean products in these coordinates. Every exchange of distinct adjacent factors changes the bit. All statements about operations on records are mathematical constructions. Permission to enact the additional commands is a separate question.

### Construction and lower bound

Bilinearity gives associativity, identity $(0,0)$ and inverse $(x,p+q(x))$. The letters are $(e_i,0)$. The square is $(0,q(x))$ because $C(x,x)=q(x)$. This suffices for both promises.

Two distinct totals $x,y$ can be separated by some right suffix of grade $a$. The difference $q(x+a)+q(y+a)$ is nonconstant affine in $a$ by nondegeneracy. At least one of the $2^{n-1}$ distinguishing values avoids $x,y$, so both answers are owed by the first row. Thus the current grade is a function of the state, without requiring it as a wire.

Every grade has at least two possible states. Fix a suffix word $s$ with grade $x$. Consider $(ps)(ps)$ just before its final $s$. The current grade is always $x$ and the final charge $q(x(p)+x)$ takes both values as the prefix $p$ varies. A single state there is impossible. This proves the bound, including at zero.

### A stronger classification than a count

At the minimum, name the two states at each grade by a bit, independently at each grade. For any $x,i$ choose $s$ of grade $x+e_i$ and vary $p$ in $(pis)(pis)$. Just before the **second** displayed $i$ the grade is $x$. The same suffix $is$ must give two answers. Thus the transition at $x$ on $i$ is a bijection between the two-element fibres. There is no initial assumption of inverse updates, linearity or a central sign. Put the blank at $(0,0)$ and name the two states at zero by their answer. Each word $w$ adds its grade $a$ and a bit $f_w(x)$ depending only on the starting grade. The echo promise is
$$
 f_w(0)+f_w(a)=q(a).
$$

For any word $L$ of grade zero, apply this equation to $Lw$ and subtract the equation for $w$. Then $f_L(0)=f_L(a)$ for **every** $a$. All grade-zero words therefore act either identically or by a common bit flip $z$. The latter occurs since $q(e_i)=1$. Every such flip commutes with all transitions.

In particular $w^2$ acts by $z^{q(a)}$ on the entire machine. For words $u,v$ of grades $a,b$ this gives
$$
 uv=vu\,z^{q(a+b)+q(a)+q(b)}=vu\,z^{B(a,b)}
$$
as actions, using the squares of $u,v,uv$. Sorting a word and removing equal pairs now gives one increasing word per grade and one bit. The crossings in multiplying two such words and the diagonal cancellations contribute exactly $C$. This proves the classification and shows why all possible gauges represent the same machine. It also shows the stronger **concatenation** conclusion. A summary of either block can be substituted wherever that block occurs.

For right append at $j$ toggle by $\sum_{i\ge j} x_i$. For a computed prepend at $j$ toggle by $\sum_{i\le j} x_i$. Both also toggle $x_j$. These formulas include removal by a second positive letter, which differs from the inverse by the square bit. On fresh insertions only the strict inequalities matter. The bit of a distinct list is inversion parity. The differences of opposite labels give the [integral fermionic representation](../selection/CHARGE.md). Taking unsigned totals loses precisely this action on differences. The terminal charge itself has a quadratic readout. Zero products for the addressed updates is not a price claim about that readout.

## 2. What is supplied

The input is an unrestricted word over the frame, rather than a batch of distinct letters only. It is processed by the same finite record throughout. We supply the charge measurement on a repeated input with no boundary indication and the choice to minimize distinguishable states. This is an F12 task expressed in mathematics. The actual `word`, `enact` and `compare` supply realizations and checks, without adding a new instruction. The result forces a representable left action. F18 factor motion, a hit-only clock, physical reversal and charge instrumentation remain independent choices.

## 3. Minimum repairs and failure models

* With only ordinary charge, $2^n$ states suffice and are necessary by suffix separation. They forget every exchange. A global XOR endpoint is also a valid F12 service if the doubled row is never requested.
* If the halfway boundary is marked, the machine can accumulate XOR up to the boundary, compute its charge and freeze. Two additional absorbing states suffice even with ordinary nonzero words left unmarked. The record on the first half is entirely insensitive to order. The boundary is a real information resource.
* If the device can use a larger record, it can keep the solution and also store the last symbol, destroying invertibility of the whole transition. The minimum statement matters.
* A linear replacement $q(x)=\ell(x)$ admits the abelian law with $C(x,y)=\sum_i \ell(e_i)x_i y_i$. There is no crossing sign. The polar part is what forces the exchanges.
* Requiring that an echo be observed only in a separate signed calculator leaves an independent unsigned recorder entirely possible. The question must be served by the recorder being minimized.

The regular controller does have a known-letter inverse. Histories differing by an even permutation of distinct letters coalesce. Thus this result alone cannot force the cost of recovering every earlier command. [History](HISTORY.md) gives an exact criterion for that stronger claim.

## 4. Next irreducible reduction

[Compression](COMPRESSION.md) removes the ordinary row completely, calculates the price of partial observations and identifies exactly when left multiplication descends. [Depth](DEPTH.md) replaces the unlimited echo test by a sharp finite test on a grade-plus-bit candidate. The new physical premise is whether a carrier actually receives this repetition service without a hidden marker or independent tape.
