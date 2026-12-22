# A light-driven quantum probe

## What the construction proves

There is an explicit unitary probe whose **relative packet centers** respond to a supplied electromagnetic field with the right coefficient structure for gravitational focusing. It requires an added continuous transverse degree of freedom, free propagation, a controlled sequence of qubit rotations and a chosen spin orientation. It does not assume an area equation or use a spacetime metric to evolve the probe. Identifying these separations with spacetime distances is a subsequent physical assumption. The probe is a model of relative coordinates around a chosen central trajectory.

Use dimensionless screen coordinates $x=(x_1,x_2)$, an affine clock $u$, step $h$ and $\hbar=1$. Fix a normalization of that clock. Take a bounded, continuously differentiable external doublet $q=(p,q_2)$ on a finite interval and a gain $\gamma>0$. Results extend to finitely many smooth pieces by splitting at the breaks. Put $R(a,b)=(-b,a)$, and use Pauli matrices $X,Y,Z$.

### The Obelisk input

In the ordered two-form basis $01,02,03,23,31,12$, the two choices

$$
q_\pm=(F_0\pm F_4,F_1\mp F_3),\qquad |q_\pm|^2=P_\pm
$$

come directly from [NullEnergy.lean](../chatgpt-intake/core/ObeliskV6/Bridges/NullEnergy.lean). [Source.lean](Source.lean) checks this representation via $H(a)=a_1X+a_2Y$ and $H(a)^2=|a|^2 I$. Extending to real fields is polynomial. Linear coupling to this doublet is a choice. The categorical overlap index alone specifies neither a clock nor this coupling.

## A loop made of linear interactions

Let $Q$ multiply by the two screen coordinates and $P=-i\nabla$ on $L^2(\mathbb R^2)$. Include a qubit initially in $Z=+1$. Use the two linear functions of $x$

$$
a(x)=(q\cdot x,\det(q,x)),\qquad b(x)=Ra(x).
$$

They are invariant under simultaneous proper rotations of the field and screen, and $|a|^2=|q|^2|x|^2$. For $\epsilon=\gamma\sqrt{h}/2$ use the following multiplication operator, written with the rightmost factor acting first,

$$
L(t)= e^{-itH(a)} e^{-itH(b)} e^{itH(a)} e^{itH(b)},\qquad
U_h=e^{-ih|P|^2/2}\,L(\epsilon/\sqrt2)L(-\epsilon/\sqrt2).
$$

Sample $q$ at the left endpoint of each step. No spin measurement or reset occurs between steps. The paired loop is used for accuracy. A single $L(\epsilon)$ has the same limit. Multiplication by the phases and the free Fourier multiplier are unitary for each $h$.

Since $[H(a),H(b)]=2i\det(a,b) Z$,

$$
L(t)=I-2it^2 |q|^2|x|^2 Z+O(|t|^3|q|^3|x|^3).
$$

The linear terms cancel. Pairing the signs also cancels degree three. Consequently the paired kick differs from

$$
V_h=\exp\left(-\frac{ih}2\,\gamma^2 |q|^2 |Q|^2 Z\right)
$$

by at most $C h^2 |x|^4$ pointwise in matrix norm, uniformly over the interval. To justify a global estimate, Taylor expand the product at zero through degree three. Each fourth derivative is bounded by $C|x|^4$ by unitarity, the product rule and the bounds on $q$. For $V_h$ use the quadratic remainder bound for the exponential of a skew-Hermitian matrix after its linear term in $h$. No expansion in operator norm on the full Hilbert space is needed.

### Convergence of the observable

**Claim.** For any finite set of normalized Schwartz packets initially in the positive spin branch, the position and momentum means at grid times approach the solution of

$$
x'=p_x,\qquad p_x'=-K(u)x,\qquad K(u)=\gamma^2|q(u)|^2 I
$$

with their own initial means, uniformly with error $O(h)$ over a fixed finite time interval.

**Proof.** Write $D_h=e^{-ih|P|^2/2}$. Compare the actual sequence with the sequence of ideal steps $D_h V_h$, which preserves the positive spin state. Conjugating by the two ideal factors gives the exact linear operator update on that branch

$$
P_{\rm new}=P-hK_nQ,\qquad Q_{\rm new}=Q+h P_{\rm new}.
$$

The phases preserve Schwartz space. The matrix of each update has norm at most $1+Ch$ for $h\le1$. All partial products are bounded by $e^{CT}$. In particular $\||Q|^4\psi_n^{\rm ideal}\|$ is uniformly bounded. Conjugating the polynomial through the product reduces it to a finite sum of ordered words of length four in the initial $Q,P$ with bounded coefficients. Each such word has finite norm on the initial packet. Telescoping the difference of the two unitary products, with ideal steps before each replaced factor and actual steps after it, yields a norm error bounded by $C_T h$.

A norm bound on states alone does not control an unbounded position or momentum. Let $M_h$ be the actual paired kick. Each spatial derivative of $M_h$ vanishes at the origin because the signed generators cancel. Its second spatial derivatives have norm at most $Ch$ globally by the product rule and linearity of $a,b$. Thus $\|\nabla M_h(x)\|\le Ch|x|$. The kick leaves $\|Q\psi\|$ fixed and increases $\|P\psi\|$ by at most $Ch\|Q\psi\|$. Free drift leaves $\|P\psi\|$ fixed and increases $\|Q\psi\|$ by at most $h\|P\psi\|$. Iteration bounds both norms uniformly, also for the actual product. For each component $B$ of $Q,P$ the difference in means is bounded by

$$
\|\psi-\phi\|\,(\|B\psi\|+\|B\phi\|).
$$

Finally, the ideal means follow the displayed update exactly. Substitution of the exact differential solution gives a local error $O(h^2)$ because $K$ is bounded and Lipschitz. The same product bound gives global error $O(h)$. This proves the claim. The proof uses just the two elementary conjugations. For background on exact quadratic evolution see [Combescure and Robert](https://arxiv.org/abs/math-ph/0509027).

**What is measured.** Subtract the mean of one reference packet from the means of two others. Arrange the differences as columns of $J$. Choose initial separations $I$ and relative momenta $B$ by translations and modulations of a common packet. Then $J''=-KJ$, $J(0)=I$, $J'(0)=B$. The normalized oriented area is $\det J$. No claim about the spreading of an individual packet follows. With $B=0$ one gets $J=j I$, $j''=-\gamma^2|q|^2j$. The continuum limit precedes differentiation of the observed areas.

### Independent tidal information

One further paired loop using $a=x$, $b=RS(u)x$, $\epsilon=\sqrt h/2$ contributes $\det(a,b)=x^\top Sx$ to the quadratic coefficient. Here $S$ is a supplied symmetric trace-free $2\times 2$ matrix. Both ideal kicks commute. The same proof, with two bounds added per step, gives $K=\gamma^2|q|^2 I+S$. The input $S$ supplies precisely the missing tidal information. This realizes prescribed plane gravitational waves. It leaves open the law that generates them from initial geometry and remote sources.

### Controls and costs

* Replace $b$ with $a$. Each loop is the identity. Interchange $a,b$ or reverse the spin preparation singly and the limiting sign flips. Replace $q$ by $-q$ and the sign of the focusing is unchanged. The initial orientation, ordering and preparation select attraction. An unrestricted negative spin branch would see an inverted oscillator.
* This mechanism uses controls of size $\sqrt h$ per step. Fitting them into time $O(h)$ requires amplitudes of order $h^{-1/2}$ at fixed nonzero $x,q$. With bounded generators at fixed $x$ and ordinary pulse areas $O(h)$, the commutator over $O(1/h)$ steps vanishes. Neither a finite energy implementation nor backreaction of the control system has been established.
* The position is relative to a chosen center. The carrier here includes a continuous canonical pair per transverse dimension. Recovering these pairs and the clock from finite cells, and obtaining the same result for arbitrary neutral probes without the spin preparation, are open. A rescaling $k\mapsto c k$ gives $q\mapsto c q$ and $h\mapsto h/c$. The limiting separation equation transforms consistently. The quantum protocol as written fixes the clock. With drift $|P|^2/(2m)$ and $\epsilon=\gamma\sqrt{mh}/2$ the matter protocol is unchanged under $m\mapsto m/c$ as well.

## A separate two-sample description

[Source.lean](Source.lean) checks an alternative discretization. For a scalar width let $j_{n+1}=a_n j_n+b_n j_{n-1}$. Preserving the determinant of each pair of solutions forces $b_n=-1$. Requiring that $j_{n-1}=c_n j_n$ gives $j_{n+1}=c_n j_n$ forces $a_n=2c_n$. One possible choice is

$$
c_n=\tfrac12\operatorname{tr}\exp(-i\gamma h H(q_n))=\cos(h\omega_n),\qquad \omega_n=\gamma|q_n|.
$$

The signed half-trace uses a phase reference or a calibrated branch. It is not determined by an arbitrary unitary channel without that information. This choice yields exact samples for constant $\omega$ with the appropriate starting pair. For variable $\omega$ it is a separate integrator from the quantum loop. The two share a limit.

To see this, write $d_h=2(1-c_n)/h^2=\omega_n^2+O(h^2)$ and $v_n=(j_n-j_{n-1})/h$. The step is $v_{n+1}=v_n-hd_hj_n$, $j_{n+1}=j_n+h v_{n+1}$. For $\omega^2$ of class $C^2$, substitution of the exact solution of $j''=-\omega^2j$ in the centered recurrence gives residual $O(h^4)$, hence $O(h^3)$ in the scaled state. The initialization $j_1=c_0j_0+h j'_0$ errs by $O(h^3)$ in position and $O(h^2)$ in the backward difference. Each scaled step has norm at most $1+Ch$, giving $O(h^2)$ global error in position and in the backward difference compared with the exact sampled backward difference.

Unit determinant preserves a Wronskian. It does not imply preservation of a Hilbert norm. Coherently multiplying one qubit rotation for $q$ by the opposite rotation for $-q$ gives identity. For two constant pulses each of phase $\arccos(4/5)$, reversing the second field still gives the continuous width $2(4/5)^2-1=7/25$, and area $49/625$. This separates a memory of relative motion from a direct readout of the accumulated two-level rotation.


## The Bell pair can play both roles

A neighboring [record-pulse calculation](../gravity-record-pulse/gravity.tex) compares focusing with the entropy lost by a fresh crossing pair. That comparison can be made on the same two-qubit hardware using **separate preparations**. For the isotropic loop replace $H(a),H(Ra),Z$ by
$$
A=H(a)\otimes I,\qquad B=H(Ra)\otimes Z,\qquad C=Z\otimes Z .
$$

Prepare $\Phi=(|00\rangle+|11\rangle)/\sqrt2$. Then $C\Phi=\Phi$, $B=iAC$, and $[A,B]=2i|a|^2C$. The paired loop proof on the positive branch therefore applies unchanged. For a second experiment fix $|x|=1$, hold the field constant, and apply only $e^{-itB}$. For $a\ne0$,
$$
e^{-itB}\Phi=\cos(t|a|)\Phi+\sin(t|a|)\frac{A\Phi}{|a|},\qquad
\rho_1(t)=\frac{I+\sin(2t|a|)H(a)/|a|}{2}.
$$

The zero input has constant state. The two marginal probabilities are $(1\pm\sin(2t|a|))/2$. Hence $-S_1''(0)=4|q|^2$ in nats with respect to $t$. The $A$-only drive is local to the first qubit and gives zero loss. For independent pairs the $B$ losses add. Correlated multi-pair interactions need a separate test of additivity.

If the open drive has clock $t=\beta s$ in affine units, the relation $-S_{1,ss}(0)/\ln 2=-A_0''(0)$ requires
$$
4\beta^2/\ln 2=2\gamma^2 \quad\text{for nonzero input}.
$$
Thus two independently calibrated rates must agree in a specific ratio. Setting one rate from the other would build in the match. Also, changing the loop order leaves the separate $B$-only entropy experiment unchanged and reverses the signed area response. **Entropy loss alone cannot select attraction.** The closed loop and the open readout are different operations, and no entropy loss of the closed loop is used in the argument.

