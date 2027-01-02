# How an end-relative law follows from serial composition

## Start without a clock table

Use ticks as formal positions in the free one-letter trace monoid of F20. Take finite binary streams with pointwise F7 fusion, $e_i$ a single pulse at position $i\ge0$, and $L$ a one-position delay. There are two distinct constructions.

* Evaluating F9 independently at every position gives pointwise AND.
* Representing an operand by a **linear response to a pulse**, running two such responses in series, and combining coincident arrivals by F7 gives a product $*$ of impulse lists. The response at zero delay is the unchanged input, and delaying a component delays the assembled response by the same amount.

The second is a supplied interpretation of composition. It is executable with ordinary scalar F9 for each pair of bits, F7 for sums and a declared wiring of positions. There is no modification of the native meaning of `change`. In this interpretation the timing law is forced:

**Lemma.** Among products distributing over disagreement, $e_0*e_0=e_0$ and $(LX)*Y=L(X*Y)=X*(LY)$ hold iff

$$(X*Y)_t=\sum_{i+j=t} X_i Y_j.$$

Indeed move the $i+j$ delays out of each basis product, then distribute. Conversely the displayed rule has the laws. Equivalently, a linear system commuting with delay acts on each pulse by delaying its response to $e_0$. Composition of systems multiplies these impulse responses. This is classical convolution. The index arithmetic is the length of concatenated delay words.

For a bilinear device $D$ on grades this gives $\mathcal D(X,Y)_t=\sum_{i+j=t} D(X_i,Y_j)$. No harmonic analysis, distance, probabilities, cycle or time-dependent gate choices are involved. There is a useful weakening. With only independent delay covariance and a fixed nonzero common output filter $k$, the result is convolution followed by $k$. At a stop one must then account for any latency. An all-zero filter erases the result. Pointwise AND distributes and is jointly shift-equivariant, yet fails independent delay covariance already on $e_0,e_1$.

## Can the linear bypass be forced to vanish?

Use a corrected comparison table $D$ from [Reciprocal](RECIPROCAL.md), so $D(x,x)=Q(x)$. Fix any constant-free four-product realization on two grade inputs. Its product pins are linear by the full-rank argument there. Write its direct linear bypass as $\ell_1(x)+\ell_2(y)$. Define $\lambda=\ell_1+\ell_2$ on one grade. Lift the program **as written** to serial responses, with a one-tick delay denoted by the formal indeterminate $z$.

A scalar identity $p^2=p$ at a single time becomes $p(z)^2=p(z^2)$ for binary polynomials. After expansion all off-diagonal quadratic coefficients agree with $D$ by uniqueness of Boolean algebraic normal form. Only the square monomials and the direct bypass can cancel when time is forgotten. Consequently the lifted response differs from the true bilinear lift by

$$\ell_1(X(z))+\ell_1(X(z^2))+\ell_2(Y(z))+\ell_2(Y(z^2)).$$

Here applying a linear form to a polynomial means coefficientwise application. On the two swapped calls together the discrepancy is $\lambda(X(z)+Y(z))+\lambda(X(z^2)+Y(z^2))$.

**Exact criterion.** The ordinary reciprocal F8 output remains silent when one operand is zero and the other is a single delayed impulse of arbitrary grade iff $\lambda=0$. Test only tick 1 on inputs $zh,0$. The answer is $\lambda(h)$. This same condition gives exact reciprocal F8 on **all** streams and exact directed diagonal $\mathcal D(X,X)$ on all histories. No observation of a pin change is required.

In this minimum class even the literal bypass on the separate inputs then vanishes. To see this, choose dual coordinates with $D(x,y)=b_x^t a_y$. The polar form of this quadratic on 16 bits has rank eight. All eight raw pin forms must span its eight-dimensional row space, since the radical contains their common kernel. Thus every product depends only on $(b_x,a_y)$, and the direct linear part does too. The two bypass forms refer to complementary coordinates on identifying inputs. Their sum is zero only if each is zero. In these coordinates a four-product dot product is an explicit attaining program.

This also proves that *without any delay premise*, the zero-bypass program can be **constructed** at the minimum cost. Selection among tied circuits requires more. Replacing the product $ab$ by $a(b+a)$ and adding $a$ in the final XOR leaves every static answer and the number of products unchanged. In a serial calculation it adds $a(z)+a(z^2)$, detected by a unit impulse. The physical wiring is not fixed by static truth tables.

### Six charged experiments are necessary and sufficient at J8

The possible $\lambda$ are exactly $B(v,-)$ for the 136 grades with $Q(v)=0$. In the effective eight coordinates $(b_x,a_y)$ the independent pin pairs give a split quadratic on identifying arguments. Its difference from $Q$ is $\lambda$, so the shifted count in [Reciprocal](RECIPROCAL.md) proves necessity. Conversely precompose the eight effective bits with the linear turn $T_v$ and evaluate the four products, then compensate with the linear difference in the final XOR. This realizes the same static $D$ with the given bypass.

A set of tests on grades $A$ therefore forces zero bypass iff $(\operatorname{span}A)^\perp$ has no nonzero singular vector. A space whose every nonzero member has charge one has dimension at most two. Otherwise for independent $a,b,c$ all three pair comparisons must be one, giving $Q(a+b+c)=0$. Hence at least six tests are necessary, even adaptively along the all-zero transcript. Six **produced** grades suffice. In positive-frame masks take

$$12,\ 20,\ 31,\ 36,\ 68,\ 132.$$

They span the orthogonal complement of the plane generated by masks 1 and 2. Its three nonzero members all have charge one. The [native tests](data/Neutral.obl) and [audit](audit.py) give a counterexample for every removed test. This threshold concerns single delayed grade versus neutral experiments and a fixed four-product compiler for the corrected table.

## A single response with no chosen pulse sequence

Feed the same list $X=(x_0,\ldots,x_{M-1})$ to both operands. Read **only the coefficient available at the current tick**, $t=M-1$. For the calibrated lift,

$$Y_t=\sum_{i<j,\ i+j=t} B(x_i,x_j)+[t\text{ even}]Q(x_{t/2}).$$

This follows by pairing the swapped terms. It is independent of the two complementary subspaces, the pin order and the factorization. It can be computed entirely from ordinary F8 comparisons and panel membership. In particular an actual intermediate phase need never be read. The expression is also an implementation using F8 on an operand and its projected component, in serial response semantics.

The timing origin is supplied by the first pulse. An end-relative partner $t-i$ is forced by serial composition and reading the current coefficient. The view is a single scalar function of a prefix. Asking only for the final static membership of the fused grade instead makes every reordering agree. D6, F12 and F21 do not order a machine to realize the response interpretation or emit this particular coefficient.

## F21 can force histories even before calibration

With an uncalibrated optimal compiler the observed coefficient acquires just

$$\lambda(x_t)+[t\text{ even}]\lambda(x_{t/2}).$$

For a fixed prefix length $m$ and an appended suffix of length $1\le r<m$, the center remains in the prefix. The last term of the new input is known. The unknown central error is independent of the suffix choice at that length. The extra term at the last input may be removed using a known compiler or canceled by comparing two histories under the **same** continuation. Thus the history separation in [Futures](FUTURES.md) still works, even when the serial experiment would fail the calibration. In particular exact trace retention by itself does not force a zero-bypass program.

The distinction between ordinary truth, a transfer through a composable device, and a physical observation is essential. The duration of a tick and even the existence of a physical signal remain independent of the formal position law.
