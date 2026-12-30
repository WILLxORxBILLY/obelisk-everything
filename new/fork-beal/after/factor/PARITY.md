# 3 · Even many adaptive XOR readings can leave every split blocked

[Base construction](SWITCH.md) · [Compilation criterion](COMPILE.md) · [Finite pivot and weight tests](parity.py)

**Theorem 5.** There is a uniform disclosed family of exact density one half with the following property. Allow a controller to read any adaptive sequence of affine bits of the original seed. On **any consistent transcript** of rank at most $t=H^{1-o(1)}$ as specified below, it may solve for **any** pivot positions by Gaussian elimination. Even with the transcript and complete source in hand, every raw split on the remaining free positions fails Theorem 3's margin or its raw gatewise rank requirement, for the exact substituted enable function. This includes constant-degree tests with polynomial norm and inverse-polynomial mean and arbitrary polynomial cut-rank budgets. Orders and binary trees can vary with the tested values. The polynomial guarded algorithm of §2.4 still works on the original source.

The statement is about representing the **remaining relation** in these coordinates. A decoder constructing different seeds, an arbitrary invertible change of the free basis, nonlinear tests before splitting, and reading a payload directly are outside the negative conclusion. The theorem does not supply an efficient algorithm for finding a witness in every affine restriction.

## 3.1 Parameters

Take $n=2^l$, now with $r$ the largest power of two at most $\log_2 l$. Use §2's shift generator, repeating **each entry twice consecutively**. Put $q=2L_0^2$ and
$$
 t=\left\lfloor\frac{n}{64r(q^2+4^r)}\right\rfloor .
$$
Then $q=O(l^2(\log l)^4)$, $4^r\le l^2$ and $H=O(nql)$. In particular $t=\Omega(H/((\log H)^7(\log\log H)^{13}))$ for large $n$. The duplicate entries ensure that either weight parity can select any list entry. They do not change small bias. The bound $q2^{2r}$ remains polynomial. The same literal circuit and length formulas apply. All estimates below are for sufficiently large $l$.

Fix a consistent transcript. Even with adaptivity this is an affine cell, since the chosen next functional is fixed on that path. Solve for at most $t$ pivot bits as affine functions of the free raw bits, including $z$ in this accounting. Fix any tested/compiled split $Y,Z$ of the free positions.

## 3.2 Few compiled data positions

If fewer than $n/(2r)$ data positions are in $Z$, then for each fixed $Z$ there are at least $n/(2r)-t\ge n/(3r)$ intact free blocks on the test side. Expand the enabled sign as a sum over assignments to the pivots of the sign with those values frozen, times the indicator that the affine pivot equations give those values. Each indicator has parity coefficient norm at most one. Multiplying by a parity preserves the degree bound for $D\ge1$. Thus §2.2 gives for each degree-$D$ sign a correlation at most
$$
 2^t 3q^2 \exp(-2n/(3r4^r)).
$$
This is smaller than every inverse polynomial. The same minorant contradiction applies for each fixed $Z$. This reasoning counts actual pivot rank and permits inconsistent guessed pivot assignments to have zero weight.

## 3.3 How to set the selector without changing a reading

**Weight lemma.** On $f$ freely varied positions let $K$ be the kernel of at most $t$ binary linear equations. For even $q\ge4$ every even weight residue occurs in $K$ provided
$$
 (q-2)2^t\cos(\pi/q)^f<1 .
$$
Indeed use the cyclic Fourier formula for the indicator of weight $a\bmod q$ under uniform measure on $K$. Frequency zero contributes one before division by $q$. For even $a$, frequency $q/2$ contributes either zero or one by parity averaging. At any other frequency $j$ expand the density ratio of $K$ to the cube as a sum of at most $2^t$ parities in the row space. Each bit contributes a factor of magnitude $|\cos(\pi j/q)|$ or $|\sin(\pi j/q)|$, both at most $\cos(\pi/q)$. The displayed strict inequality proves positive mass. For $f\ge n/(3r)$ it holds by $\cos x\le e^{-x^2/2}$ on this interval and the definition of $t$.

## 3.4 Many compiled data positions

Now fix any tested word. In the order or tree of compiled positions take the balanced cut of §2.3. Obtain a shift with at least $n/(40r^2)$ crossing pairs of **free compiled data**. Use
$$
 K_0=\lfloor n/(1024r^2)\rfloor
$$
candidate pairs. Give each endpoint a private complementary copy on the same side, from its own separate crossing pair whose opposite endpoint is held at zero. In total this consumes $3K_0$ crossing pairs. Each variable and its copy have weight one. None touches a pivot or a tested bit. No copy contributes to the matching count.

For each candidate row variable its flip together with its copy has a syndrome, the vector of changes induced in the pivot values. Reserve a basis of these row syndromes, using at most $t$ pairs. From the remaining pairs reserve a basis of the column syndromes, using at most $t$ more. On a reserved pair the opposite variable stays zero. On each side set the reserved variables to linear functions of the remaining variables canceling their total syndrome. Such functions exist since the first basis spans all remaining row syndromes and the second spans all remaining column syndromes. This makes **every** assignment to the other pairs possible, with fixed readings and fixed pivot values. Rows depend only on row choices, columns only on column choices. Reserved pair contributions are zero. At least $K_0-2t$ independent pairs remain, which is $\Omega(n/r^2)$.

Initially set all other free data to zero and freeze a free $z$ if present. Compute the resulting pivot values. The remaining $f\ge n/(2r)-6K_0\ge n/(3r)$ filler data bits may vary in the kernel of their pivot map. Both copies of the chosen shift are available at consecutive residues. The required change from the baseline weight is even for one of them. The weight lemma gives a fixed setting of the filler positions. Thus the chosen shift works throughout the subgrid. The only nonconstant contributions to its count are exactly the products of the remaining pairs. Reserve two of these pairs for the three residue tests.

All substitutions within this grid are affine functions of its row and column variables, even the syndrome corrections. Consequently $G+z$ still has degree at most $r$. With $k\ge K_0-2t-2$ free pairs the same extension-field argument gives rank at least $2^k/3-\sum_{i\le r}\binom ki$. All restrictions are independent row and column selections from the actual cut matrix, so this lower bound applies on the specified transcript. This closes the second case.

**Consequence.** This eliminates a natural extension of the failed single split, including first reading logarithmically many arbitrary free XORs and trying all answers. It allows even many more equations to be given for free and proves failure separately on each possible branch. It does not price a general loader, bound a free nonlinear decoder or exclude a small list of guards computed by other means. A different kind of test, the modular weight guard already visible in the syntax, solves the original family.
