# 04 · Reducing the physical checks and reproducing the breakpoints

## Theorem 4 · A small certificate in terms of the saving alone

In a connected component saving $s\ge1$, the contraction test of Chapter 01 can be made on a matrix with at most $3s-2$ rows **plus** columns, regardless of the number of cases on the branches. The removed dimensions are still paid in full.

For a hub $v$ of degree $d$, let $a$ be the number of attached leaves, $l=d-a$ the number of other hubs next to it, $u$ its saving, and $h=d-u$ its multiplicity. The $a$ leaves are mutually perpendicular coordinates. Their edge tests can be replaced by the single condition that the block between this bank and $v$ has squared Hilbert–Schmidt norm at least $ap$. Necessity follows by summing. For sufficiency use the singular basis on the bank side followed by a Fourier basis. All resulting squared edge norms then equal their previous average. Different banks can rotate independently since each has just one required neighbor.

Put $b=\max(0,a-u)=\max(0,h-l)$. Keep $h-b$ dimensions at the hub and $a-b$ at its bank, asking now for total squared norm at least $ap-b$. If that is nonpositive one can omit the bank test and restore blank coordinates later. To see necessity, compress each hub to a space of dimension $h-b$ containing the singular witnesses for its $l$ internal links. The removed directions cost at most $b$ in squared Hilbert–Schmidt norm against the bank by contractivity. **There is a second rank issue**. After this compression there is no automatic reason the remaining bank block has rank at most $a-b$. We address it below.
Indeed if $\lambda_i$ are the old squared singular values, padded to $a$ in decreasing order, the new ones satisfy $\mu_i\ge\lambda_{i+b}$ for $1\le i\le a-b$ by the min-max principle applied to removing a positive operator of rank at most $b$ from the bank Gram. The top $a-b$ therefore sum to at least the old total minus $b$, since every $\lambda_i\le1$. Compress the bank to exactly those directions. This pays the loss just once. Conversely restore $b$ matched perfect directions in a direct sum between this hub and its bank and equalize the bank as above. The internal links still work. This proves equivalence. For $m$ hubs their compressed sizes sum to at most $2(m-1)$, their banks to at most $s$, and $m\le s$.

The reduced equations can also be used in the root prescription. Replace each bank condition by the sum of squared block entries equaling $at^2-b+u_{\rm slack}^2$, keeping the equation even for an empty block. Scalar slacks can now exceed one but are bounded on the zero set and along the perturbation argument. Only the contraction entries are gridded. To avoid a zero-sized norm in Chapter 02 one can always use the full prescription instead. With the reduced grid use bank score $\sqrt{(b+\|Y_{\rm bank}\|_{\rm HS}^2)/a}$ for $a>0$, capped at one. It too is 1-Lipschitz in operator norm by the Euclidean triangle inequality and the rank bound $a$. A single hub needs only its degree bound.

## Witness at the first joint breakpoint

Use seven edges in this order. The center is $H$, the left and right hubs are $L,R$. The five leaves have one dimension each. The row order is $H$ (two coordinates), then the two left leaves and the two right leaves. The column order is $L,R$ (two each) and the private middle leaf.
$$
 HL,\ HR,\ H0,\ L1,\ L2,\ R3,\ R4 .
$$
At $p=9/14$ put
$$
 Y=\frac1{\sqrt{28}}\begin{pmatrix}\sqrt{13}&0&\sqrt{13}&0\\
 \sqrt5&0&-\sqrt5&0\end{pmatrix},\qquad
 V=(0,1)^t,\qquad
 W=\frac1{\sqrt2}\operatorname{diag}\left(
 \begin{pmatrix}1&1\\1&-1\end{pmatrix},
 \begin{pmatrix}1&1\\1&-1\end{pmatrix}\right).
$$
The rectangular readout is
$$
 K=\begin{pmatrix}
 Y&\sqrt{9/14}\,V\\
 W\sqrt{I-Y^*Y}&-WY^*V
 \end{pmatrix}.
$$
Here the square root on coordinates 1 and 3 has diagonal $2/\sqrt{14}$ and off-diagonal $-1/\sqrt{14}$. It is the identity on coordinates 2 and 4. This is an isometry on five input coordinates. The common Hermitian readout on eleven coordinates has spectrum $+1$ five times, $-1$ five times and one zero. Replacing its rectangular lower right corner by zero breaks contractivity. Retaining only the seven edge blocks also breaks contractivity. These are entries of the chosen observable, never a hidden register.

Loading and every sign operation are specified by the endpoint rule in Chapter 01. [The replay](checks.py) constructs the whole exact matrix and the edge encoders. It checks both initial bits for every attained parity vector. The word induction then covers arbitrary lengths. The native controls ask only for the Boolean action and its reversals. The Hilbert-space calculation is separate.

## Audit of the decision procedure

* The shortcut for a saving of $k\ge3$ on exactly $(r-1)k+1$ edges below $5/(5r-1)$ uses the same obstruction as Chapter 03. Every internal vertex must be a degree-$r$ single saver, and the only component would have to contain three consecutive hubs. Compress any remaining branches on the incident edges of this triple to their witnessing lines. This would realize the forbidden triple with its full set of private leaves.
* In [price.py](price.py) the exact real equations use the compression above. A triangular norm slack follows from a QR factorization. A complex witness vector can have first coordinate real nonnegative by phase choice. Rank-one blocks use their squared Hilbert–Schmidt norm. Nonedge entries remain variables. An unknown solver answer is never treated as infeasibility. The formal recurrence and determinant rule are independent of solver performance.
* The full-word condition is tested in its own setting. No unauthorized inverse, spelling query, historical receipt or free choice of encoder was inserted. The graph records the assigned **coherences** of the readout, not the graph of legal control words. The latter permits every toggle in every state. Costs for fresh external histories remain as in [Report 09](../report-09/README.md).
