# 08 · A strict separation at every interior tolerance

Here the **same partial reset graph** of 03 requests a qubit with Bloch vector $(a,0,\pm b)$ according to the current vertex. Assume $a,b>0$ and $a^2+b^2<1$. Only the stop channel emits a qubit. In the classical model a label can prepare an arbitrary qubit. The whole persistent register, including any initial randomness, is classical and subject to permutations. In the quantum model it is subject to unitaries. There is no supplied history. The optional identity letter is legal at just one vertex.

Write $f(v)=1-h_2((1+\sqrt v)/2)$, and define the compact lens
$$
 \mathcal L_e=\{(x,z): x,z\ge0,\ x^2+z^2\le1,\
                  (x-a)^2+(z-b)^2\le4e^2\}.
$$
For $e<b/2$ one has $z>0$ throughout.

**Theorem 9.** Calling the asymptotic bits per reset $R_C,R_Q$, one has
$$
 R_C(e)=\min_{\mathcal L_e} f\left(\frac{z^2}{1-x^2}\right)
 \qquad(0\le e<b/2),
$$
$$
 R_Q(e)=\min_{\mathcal L_e}\big[f(x^2+z^2)-f(x^2)\big]
 \quad\text{and}\quad R_Q(e)<R_C(e)
 \qquad(0<e<b/2).
$$
At and above $b/2$ both rates vanish and a constant midpoint works. The classical expression includes exact error zero. The quantum formula at the right limit $e\downarrow0$ is also the vanishing-error rate. The proof does not set the **exact** quantum rate at zero.

**Classical converse.** Give a fair sign $S$ as reset at each step. Given the entire post-update label $l$ let $m_l=E[S\mid l]$. Write $X_l,Z_l$ for the two Bloch components prepared by its terminal channel. Set $x=E X_l$ and $z=E[S Z_l]$. Average the two output vectors after reflecting the negative one about the $X$ axis (conjugation by $X$). Projection to the $xz$ plane gives a vector in the error disk of radius $2e$ about $(a,b)$, inside the unit ball. Taking $|x|$ only helps. No symmetry of the register is assumed. Then
$$
 z^2=(E m_l Z_l)^2\le E m_l^2\, E Z_l^2
 \le E m_l^2 (1-x^2).
$$
The function $f$ is increasing and convex, for example by the positive power series of its derivative below. Hence the entropy gained by the average device on this reset is
$$
 I(S;l)=E f(m_l^2)\ \ge\ f(E m_l^2)\ \ge\ f(z^2/(1-x^2)).
$$
Sum and divide by horizon as in 03.

**Classical construction.** For a minimizing pair use the exact crossover code of Theorem 5 with crossover $(1-z/\sqrt{1-x^2})/2$. On its two terminal values prepare the pure vectors $(x,0,\pm\sqrt{1-x^2})$. The resulting stop vectors are precisely $(x,0,\pm z)$ on every word. The binary variable is internal to the terminal channel. There is no extra emission. The initial vertex can use its own answer in the zero-reset clock layer. This attains the variational minimum in the exponent.

**Quantum comparison.** The quantum value is the minimax formula of 03 under the same reflection and conjugation average. Signs of the remaining coordinates can be made nonnegative without worsening error. At a classical minimizer one has $x>0$. For if a minimizer has $x=0$ it must use the lowest allowed $z=b-\sqrt{4e^2-a^2}$. This is strictly below 1. Increasing $x$ slightly decreases that lower admissible $z$ to first order or faster, while the denominator changes only quadratically. This contradicts minimality. Also $z^2/(1-x^2)<1$ by comparison with the faithful center of the lens.

For $0\le u<1$,
$$
 f'(u)=\frac1{2\ln2}\int_0^1\frac{dt}{1-ut^2}.
$$
At $v=x^2>0$ and $0\le s<1$ this gives $(1-v)f'(v+(1-v)s)<f'(s)$ by comparing denominators. The strict difference in the cross-multiplied numerators is $v(1-t^2)$ on $0\le t<1$. Integrate to $z^2/(1-v)$ to get the strict inequality at the classical minimizer. The quantum minimum is at most that value. This suffices even if the two optimal output pairs differ.

## A rational separating test

Take $a=1/5,b=4/5,e=1/20$. The pair $(1/5,7/10)$ is feasible and gives
$$
 R_Q\le f(53/100)-f(1/25)<0.397299 .
$$
The entire disk is outside the ellipse $x^2+z^2/(71/100)^2\le1$. The linear functional $7x/50+z$ on that disk is bounded below by
$$
 207/250-\sqrt{1+(7/50)^2}/10>29/40,
$$
while the ellipse support is $\sqrt{(7/50)^2+(71/100)^2}<29/40$. Thus
$$
 R_C> f((71/100)^2)>0.402814 .
$$
The [certificate](certificates/separation.json) records squared rational margins and Arb brackets. These are interior separating tests and not numerical minimizers. The general formulas are sharp by construction. They concern a single qubit indexed by the **last reset**. They would not be valid for the two-qubit hidden predecessor by treating it as a freely supplied input. There the shared decoder and same-letter orthogonality are essential, as in 04 and 07.
