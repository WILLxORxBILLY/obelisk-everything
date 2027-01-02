# One ordinary comparison after eight original turns

There is a direct route to the response that does not need the reciprocal table optimization. It uses only one copy of the original bank, the F18 turns and comparison on the **two grades before and after a whole sweep**. Neither a reading inside a gate nor an observation after any individual turn is necessary.

## What is special about the original ordering

Take the original J8 row masks $(22,41,73,134,97,146,148,104)$, in **port coordinates**, and turn successively by the eight individual ports $1,2,4,8,16,32,64,128$. Write $T$ for their combined action. Its columns in the same coordinates are

$$23,\quad61,\quad91,\quad238,\quad103,\quad250,\quad252,\quad104.$$

The [native sweep](data/Sweep.obl) checks all 256 inputs. The columns give $T^2+T+I=0$. Consequently

$$B(x,Tx)=Q(x),\qquad D_T(x,h)=B(Tx,h),$$
$$D_T(x,h)+D_T(h,x)=B(x,h),\qquad D_T(x,x)=Q(x).$$

Here $Q$ is membership in the 120 produced grades. Thus a **final ordinary comparison** computes the square. Comparison of the swept prefix grade with the next displacement gives a directed bit. Summing this over updates by F7 yields the signed word quotient. This is an alternative realization of the law in VIII. Individual directed bits need not coincide with those of its four-product split.

**Proof.** Each turn by a charged actor preserves $Q$, since $Q(x+a)=Q(x)+Q(a)+B(x,a)$ and the addition occurs only when $B(x,a)=1$. For every $Q$-isometry,

$$B(x,Tx)=Q(x+Tx).$$

Here $x+Tx=T^2x$, proving the charge identity. Polarize to obtain the exchange identity. Conversely if $B(x,Tx)=Q(x)$ everywhere for a $Q$-isometry, polarization gives $T+T^{-1}=I$ by nondegeneracy. Hence the polynomial identity is **necessary and sufficient**. Order three alone could admit fixed vectors in other representations.

Any realization of $Q(x)$ as $B(x,Tx)$ by a product of charged turns needs at least eight turns. The polynomial identity forces $I+T$ invertible, while the entire difference $x+Tx$ lies in the span of the actors. This is a length optimum among such fixed products with that readout. The static F9 product count is a different price. The listed order attains the turn optimum. It was the supplied ordering, not a consequence of positivity.

## What is true in every order

Let $p_1,\ldots,p_n$ be **any** ordered basis of charged operands in a nonsingular binary quadratic bank. Put $y_0=y$ and $y_i=T_{p_i}y_{i-1}$, and set $T y=y_n$. If $Ty=y$, the sum of the hit multiples of those basis elements is zero. Independence implies every hit bit is zero, so $y$ compares silently with the whole basis. Hence $y=0$. The map $I+T$ is invertible in every order.

Given a desired change $x$, there is therefore a unique initial grade $y$ making the sweep produce that change. Its hit bit at position $i$ is $x_i$ in the ordered basis. The original F15 recovery problem, determining the initial grade from the observed total change with the program supplied, has the explicit solution

$$B(p_i,y)=x_i+\sum_{j<i} B(p_i,p_j)x_j.$$

All right sides are F7 constructions. The full comparison coordinates determine $y$. In particular

$$D(x,h)=B((I+T)^{-1}x,h)=\sum_i h_i\left(x_i+\sum_{j<i} B(p_i,p_j)x_j\right).$$

This is the classical Wall form up to operand convention. The diagonal equals $Q(x)$, since $x=y+Ty$, and the symmetrization equals $B$. In the original order $(I+T)^{-1}=T$. For other orders the one direct uncorrected comparison can fail while the **recovery** construction always works. Recovering a unique grade uses the known whole basis sweep. A single endpoint after an unknown actor does not have that property.

Equivalently every invertible bilinear directed split with diagonal $Q$ gives a unique fixed-point-free $Q$-isometry. Write $D(x,h)=B(Px,h)$, put $T=I+P^{-1}$ and expand $Q(Px+x)=Q(Px)$ using $D(x,x)=Q(x)$. Conversely $P=(I+T)^{-1}$ works for every such isometry. This says nothing about whether the isometry uses each original port once. It separates this construction from the [15-by-15 solution](RECIPROCAL.md), whose $P$ has rank four.

## A common answer without a first-phase sensor

Every split with the same diagonal has the same exchange law. On a list of frame letters the signed product is determined by these relations up to the bit naming at each grade. Indeed for two splits the difference is a symmetric bilinear form with zero diagonal. It is the polarization of a quadratic $g$ vanishing on the frame letters, obtained from the strictly upper triangle. The change of accumulated answer is then $g$ of the endpoint by telescoping from zero. Thus the **equality of signed frame words** is independent of the directed implementation. Relabeling is essential if the letter alphabet is enlarged to composite displacements, where extra one-letter terms can enter.

With serial composition as in [Delay](DELAY.md), the single terminal coefficient of $B(TX,X)$ for the listed order is identical to that of every corrected split on the repeated input $X$. Pair opposite arrival orders and use the exchange law, keeping $Q$ at the center. Hence all the [future bounds](FUTURES.md) can be implemented with ordinary F8 measurements. [Echo](data/Echo.obl) verifies 42 stops using the eight original turns and ordinary comparisons, independently of the four-gate serial calculation.

For a static circuit the distinction is sharp. A directed measurement $B(Tx,h)$ has full bilinear rank eight and costs eight scalar products for independent inputs by the polar rank bound. The rank-four table is cheaper in that measure. The terminal calculation can use the relation $B(x,Tx)=Q(x)$ on the center and combine opposite terms before evaluation. This is a functional implementation of the phase response. It establishes no physical pin update or event schedule.
