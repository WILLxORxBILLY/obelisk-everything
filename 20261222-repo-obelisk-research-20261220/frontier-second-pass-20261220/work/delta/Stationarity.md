# Four-mode stationary curve with a regular quadratic term

Use four commuting occupation involutions $Z_j$ and the even operator map $K(T)=\tfrac12\sum_{a=1}^8\gamma_aT\gamma_a$. In their common sign basis set
$$
A=Z_1+4Z_2+2Z_3+3Z_4,\quad D=Z_1Z_2,\quad
x=(+,+,-,-),\quad y=-x,\quad B=|x\rangle\langle y|+|y\rangle\langle x|.
$$
Here $A$ is pure degree two. Both $D$ and $B$ are pure degree four. For $B$, the off-diagonal rank-one term is a product of one creation or annihilation operator from each of the four modes, since exactly those four occupations change and there are no spectators. The choice of sign convention for $Z_j$ just switches which product is called creation on that mode.

Let $t,\delta\in\mathbb R$ and
$$
h(t)=\frac12\log\frac{\cosh(3t)}{\cosh(t)},\qquad
X(t,\delta)=\exp\bigl(tA+h(t)D+\delta B\bigr).
$$
All three exponent terms commute, as the two resonant basis vectors have the same $A$-eigenvalue zero and the same $D$-eigenvalue one. The off-diagonal part of $X$ is a multiple of $B$. The two Majorana conjugations for any mode cancel on an off-diagonal matrix element when its two occupations in that mode differ. Thus $K(B)=0$. On diagonal matrices $K$ sums the four adjacent one-mode flips. Neither one-flip neighbourhood of $x,y$ intersects $\{x,y\}$, so the amount of mixing within their two-dimensional block does not enter their $K(X)$-diagonal entries.

Writing these entries as $K_x,K_y$, the first two neighbouring flips change the sign of the $D$-value and the last two preserve it. Consequently
$$
K_x-K_y=-2e^{-h}\bigl(\sinh(2t)+\sinh(8t)\bigr)
+2e^h\bigl(\sinh(4t)+\sinh(6t)\bigr)=0.
$$
The equality follows from the sum-of-hyperbolic-sines formula and the definition of $h$. Therefore $[X,K(X)]=0$ at every $(t,\delta)$. Choosing $\delta=t^2$ gives an analytic stationary curve through $I$ with $h(t)=2t^2+O(t^4)$, regular quadratic leading term and a nonzero hopping part at order two.

For $t\ne0$, the frequencies $1,4,2,3$ have nonzero, distinct squared values. The corresponding skew form has four uniquely determined two-dimensional eigenspaces of its square. Its centralizer within real skew forms is the span of these four occupation planes. If a spin-rotated occupation algebra contained $X$, it would contain $\log X$ by functional calculus and its homogeneous degree-two part $tA$ because spin conjugation respects grading. The associated plane span would then contain $A$ and commute with it, so it would be the original occupation Cartan. But $\log X$ has a nonzero off-diagonal entry there for $\delta\ne0$, a contradiction.

At $t=\delta=\log 2$, multiply $X$ by $e^{h(t)}$ to obtain a rational witness. Its two special diagonal values are $65/16$, its off-diagonal value is $39/16$, and the other diagonal values are $2^{E(z)}$ times $13/4$ when $D(z)=+1$ or times 1 otherwise. The corresponding $K_x=K_y=66625/256$. All 256 entries of the commutator vanish in the independent exact Jordan–Wigner check. [Python check](stationarity.py) [Result](Stationary.txt)

The published-style local assertion being challenged is the broad no-analytic-bifurcation sentence in §2 of the [secular unification README](../../../fourth-moment-all-n/secular-pte-karamata-bifurcation/README.md#2-theorem-2--all-k-vandermonde-secular-master-factorization--odd-pte-irreducibility-ladder), and its predecessor’s claim that a genuinely nonoccupation stationary state requires a singular quadratic term. With the diagonal counterterm held at zero, their single-hopping secular moment obstruction at $k=2$ is compatible with this example. The curve makes no claim about the entropy inequality on the unrestricted domain.

There is another limited correction to §1 of the secular README. If modes are spectators, the hopping operator is supported on a direct sum of resonant blocks. The active and spectator exponentials factor. The spectator factor commutes with its own $K$, so the whole commutator is $[X_{\mathrm{act}},K_{\mathrm{act}}(X_{\mathrm{act}})]\otimes X_{\mathrm{sp}}^2$. The written formula without that invertible factor applies to the all-active case. The secular zeros themselves persist under the multiplication.
