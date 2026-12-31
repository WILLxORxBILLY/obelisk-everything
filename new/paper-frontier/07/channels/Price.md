# Sharp distortion on the actual five-axis fixture

Use the matrices and real twirl $G$ from [Channel](Channel.md). All statements here concern one use of an unconstrained complex CPTP channel on the given eight-dimensional system. Trace distance means $d(R,S)=\|R-S\|_1/2$. Gains refer to expectation values. These are different objectives from reproducing the numerical value of a single entropy difference.

## 1. Admissible source families and answer

For $0\le\lambda\le1$ consider the nested promise
$$\mathcal S_\lambda=\left\{\tfrac{1+\lambda}2\sigma+
\tfrac{1-\lambda}2\overline\sigma:\sigma\text{ a density matrix}\right\},$$
in the **source basis**. The bar indicates entrywise conjugation. These are source promises. No physical conjugation oracle is assumed. At zero these are exactly the real densities, at one they are all densities. For any positive $\lambda$ the real-linear span of the promised inputs is all Hermitian matrices.

Define $T_{x,y}$ by applying $G$, keeping its scalar part, scaling its five spin coefficients by $x$ and its ten bivector coefficients by $y$. For the full minimax over all channels,
$$\min_{T\ {\rm CPTP}}\ \max_{R\in\mathcal S_\lambda} d(T(R),E(R))
=\min\left\{\lambda/2,\ \lambda/(1+3\lambda)\right\}.$$
For $\lambda\le 1/3$ take $(x,y)=(1,1)$, the real twirl itself. For $\lambda\ge 1/3$ take
$$x=\frac{1+\lambda}{1+3\lambda},\qquad y=\frac1{1+3\lambda}.$$
At the threshold, the whole line segment joining these choices minimizes. At one the optimal error is $1/4$, with gains $(1/2,1/4)$. Under the additional constraint of exact spin preservation on all inputs, $G$ attains the optimal $\lambda/2$. For positive $\lambda$ exact preservation on the promise already extends by linearity.

## 2. Why a two-parameter test suffices

Precompose and postcompose with $G$. The promise is invariant under the four real conjugations and convex, $EG=GE=E$, and trace distance contracts. Thus worst-case error cannot increase. On the resulting reduced system $M_4$, channels act between states $\tau$ identified with $\tau\otimes I_2/2$ in the algebra. Reduction and lifting by dropping and replacing multiplicity are CPTP and preserve trace distances for such states.

Average the channel by simultaneous input/output changes of coordinates preserving the target, first under conjugations by $\mathcal P$, then under signed axis permutations realized by $(I+Q_iQ_j)/\sqrt2$ interchanging two axes up to signs. These are real orthogonal transformations on the three wires up to scalar phases. The action on coefficients is finite. They leave the promise invariant. Each averaging step preserves feasibility and cannot raise the supremum by convexity. Conjugation by an axis gives signs on the basis $\mathcal P$. Its five generators of sign tests separate all sixteen basis elements. Hence off-diagonal entries of the channel vanish after averaging, including scalar-to-traceless terms. Permutations equalize the spin diagonal, and separately the bivector diagonal. Trace preservation fixes the scalar eigenvalue. The result is exactly $T_{x,y}$.

On $M_4$, conjugations by $\mathcal P$ diagonalize in the same basis. The sixteen sign vectors of their action are the characters of a group of order sixteen. They are orthogonal, as a nontrivial product of characters changes sign under some group element. Inverting this sign matrix expresses the reduced map as a weighted sum of conjugations. The three weights **per unitary** are
$$p_0=(1+5x+10y)/16,\quad p_1=(1-3x+2y)/16,\quad p_2=(1+x-2y)/16$$
with multiplicities $1,5,10$. Indeed conjugation by $Q_i$ flips the other four axes and the four pairs containing $i$. A bivector flips its two constituent axes and the six pairs meeting just one constituent. A normalized maximally entangled vector acted upon by these sixteen unitaries on one side gives sixteen orthonormal vectors by trace orthogonality. The $p$'s are therefore the normalized Choi eigenvalues. Nonnegativity is necessary and sufficient. The formulas immediately give Kraus probabilities for the actual realizations by following $G$ with the indicated random conjugation.

## 3. Finding the exact worst input

In the $+i$ eigenspace of $J_2$ the reduced matrices on wires one and three are
$$X_1,\ Z_1,\ J_1J_3,\ iJ_1X_3,\ iJ_1Z_3.$$
The antiunitary $\Theta=J_3 K$ with $K$ ordinary conjugation in that basis fixes each of them and negates the ten $iQ_iQ_j$. This is exactly the action induced by source conjugation **after** $G$, by comparison on the Hermitian basis. Since $\Theta^2=-I$, every vector is orthogonal to its transform. Every reduced state is obtained from the full system, including rank-one $P$. By convexity of the error the maximum is attained among inputs reducing to
$$\tau=\tfrac12(P+P')+\tfrac\lambda2(P-P'),\qquad P'=\Theta P\Theta^{-1}.$$
On this input the target is $(P+P')/2$. The traceless even and odd parts are $(P+P')/2-I/4$ and $\lambda(P-P')/2$. Thus the reduced difference has eigenvalues $(x-1\pm2\lambda y)/4$ and twice $(1-x)/4$. Every such $P$ attains
$$L_\lambda(x,y)=\frac{1-x+\max\{1-x,2\lambda |y|\}}4.$$
Here $x\le1$ follows from positivity. An explicit source witness for this twirled class starts with wires one and three in $|0\rangle$, and wire two in $(|0\rangle-i|1\rangle)/\sqrt2$, then uses the promised mixture with its conjugate. The lower bound for an arbitrary untwirled channel follows by averaging. A single fixed witness need not defeat every such channel.

The CP inequalities force $2y\ge3x-1$. For $x\le1/3$, $L\ge1/3$. On $[1/3,1]$ the smallest allowed absolute $y$ is $(3x-1)/2$. The loss is then the larger of $(1-x)/2$ and $(1-x+\lambda(3x-1))/4$. The latter has slope $(3\lambda-1)/4$. Their intersection and the endpoint $x=1$ give the stated cases. This also gives the sharp frontier when requiring a specified isotropic spin gain anywhere in $[1/3,1]$. If a lower bound on the gain is required, minimize along the allowed interval.

## 4. Reference-assisted price

For the full complex target as a **linear map**,
$$\min_{T\ {\rm CPTP}}\tfrac12\|T-E\|_\diamond=5/8.$$
This norm comparison is formal because $E$ cannot serve as one of two candidate physical channels. The same pre/post and symmetry averages contract the diamond norm. Reduction loses nothing for $T_{x,y}-E$, by CPTP lift and restriction in both directions. The reduced target has signed weights $(6,-2,2)/16$. Any probability vector costs at least the negative mass $10/16$ in half the $\ell_1$ distance. This distance equals the half diamond norm by the orthogonal maximally entangled outputs for the lower bound and the triangle inequality for the upper bound. Gains $(1/2,1/4)$ attain it. In fact $y=(3x-1)/2$, $1/3\le x\le1/2$ all attain it by entrywise comparison of positive weights. The entangled obstruction persists even with maximally mixed system marginal, which itself is a real density matrix.

## 5. If the output must be canonical

Suppose all complex inputs must have outputs in the spin ball. In the symmetric reduction $y=0$, so $x\le1/3$. The optimal uniform trace error on all complex inputs is $1/3$, attained at $x=1/3$. The same holds for the promises above if the output must always be canonical, even off the promise. Sending only **promised** inputs to canonical outputs is equivalent for $\lambda>0$ by spanning, while at zero $G$ achieves zero error on the promise.

For a sharper directional test prescribe nonnegative diagonal gains $t_i$ on the five mean coordinates. The canonical-output map then has weights $(1+\sum_i s_i t_i)/16$ for the sixteen possible sign vectors $s$ with an even number of minus signs. Thus its exact CP condition is
$$\sum_i t_i -2\min_i t_i\le1.$$
For $m$ selected axes the largest common guaranteed gain with the other axes left free is $1/\min(m,3)$ for $m=1,\ldots,5$. This upper bound also applies if only those $m$ gains are specified and arbitrary cross terms on other outputs are permitted. Sign averaging kills cross terms, permutation averaging equalizes selected gains to $t$ and the others to $u$. Whenever at least two axes are free, put a minus sign on every selected axis. Uniformly average all parity-compatible choices on the remaining axes. The free signs then have zero mean. Therefore $mt\le1$. For $m=4$ the patterns with four selected negatives and with three selected plus one free negative give $4t-u\le1$ and $2t+u\le1$. For $m=5$ the four negatives give $3t\le1$. The gains are attained by zeroing unselected axes for $m\le3$ and using $1/3$ on all axes for $m\ge4$. If the fifth gain is forced to zero, the four-axis optimum drops to $1/4$.

An isotropic gain $x$ scales a squared displacement and its folded sweep by $x^2$. At canonical output gain $1/3$ only one ninth remains. The canonical entropy comparison then uses the attenuated radii and $v/9$. For the minimax $x=1/2,y=1/4$ residual bivectors remain. A quarter of the sweep survives but computing output entropy from the spin means alone would generally be wrong. In contrast the exact real channel keeps all the sweep. These conclusions concern operations allowed in the matrix model, with no claim of a hardware run.

## 6. Sharp recovery of the entropy comparison

Here is a more direct optimization for [Q1](../quantum/Spin.md). Require a **single** CPTP map taking every input to a canonical output, with the unbiased input $I/8$ left unchanged. It is chosen before the ensemble. A conditional ensemble may be any finite complex family with initial mean radius $b_0$ in every record and normalized sweep $v$, where $0\le v\le1-b_0^2$. Use base-two $g(r)=h_2((1-r)/2)$. Then
$$\max_T\;\inf_{\rm ensembles}\chi_{\rm out}
=g(b_0/3)-g\big(\sqrt{b_0^2+v}/3\big).$$
For the lower bound use $T_{1/3,0}$. The initial radius is divided by three and sweep by nine on every input family. The fixed-radius theorem gives the claim. For the upper bound an adversary needs only canonical inputs, which are all real.

Indeed a centered channel acts on canonical inputs by a real linear map $L$ of five-vectors. Left and right rotations in $SO(5)$ lift to real orthogonal conjugations, using $\exp(\theta Q_iQ_j/2)$ for plane rotations. Put $L$ in signed singular value form, with the first four gains its four largest singular values in descending order and the last gain either sign of the smallest one. Sign averaging of this channel preserves its diagonal gains and kills other input coordinates after preprocessing by $G$. In particular the Choi sign test with four initial negatives gives
$$s_1+s_2+s_3+s_4\mp s_5\le1,\qquad s_3\le1/3.$$
Here $s_j$ are the nonnegative singular values. This argument uses averaging only to constrain gains. It does not average an information objective.

Take two orthogonal right singular directions $u,w$ for $s_4,s_5$. One record with equiprobable canonical endpoints $b_0u\pm\sqrt v\,w$ has the required sweep. Its output information is
$$g(s_4 b_0)-g\big(\sqrt{s_4^2 b_0^2+s_5^2 v}\big).$$
The difference is increasing in each squared contribution, since $q\mapsto1-g(\sqrt q)$ is increasing and convex. This gives the upper bound. Thus the factor of nine on the sweep has a sharp **information** consequence even against arbitrary anisotropic centered competitors, including channels that react to hidden coordinates on noncanonical inputs. The condition that outputs always be canonical and the unbiased calibration are part of this theorem. Without canonical output the identity channel already preserves all input Holevo information. If only real inputs are required and only those outputs must be canonical, $G$ attains the full unattenuated price by [Channel §3](Channel.md). The entropy minimax concerns Holevo information. The lower bound is not a guarantee for the outcome of a single measurement.

## 7. Retention under iteration

Require the same physical operation $T$ on each pass, without new side information. Then the sharp reusable price on **every** promised family is
$$\min_{T^2=T}\max_{R\in\mathcal S_\lambda}d(T(R),E(R))
=\min_T\sup_{n\ge1}\max_{R\in\mathcal S_\lambda}d(T^n(R),E(R))
=\lambda/2.$$
Both minima are over CPTP channels with the indicated extra constraints. The twirl $G$ attains both by idempotence and §3. No symmetry or unbiased calibration is required in the converse.

For an idempotent $T$ of rank below six, the five-dimensional traceless real span of the axes has a kernel vector because trace is preserved and the full Hermitian image has dimension below six. Thus two antipodal unit-radius canonical states have identical outputs. Their targets have orthogonal support, forcing worst distance at least $1/2$ already on real inputs.

Otherwise let $P$ support $T(I/8)$. All outputs are supported there by positivity and domination by a multiple of identity. Restrict to the corner $P M_8 P$. This preserves the full image by idempotence, and gives a faithful stationary state on the corner. The fixed space of the adjoint is a unital matrix algebra of dimension at least six. Indeed its dimension is the rank by idempotence and adjunction. For a fixed $A$, the Schwarz difference $T^*(A^*A)-A^*A$ is positive and has zero pairing with the faithful stationary density, so it vanishes. The same holds for $AA^*$. The isometry calculation in [Channel §2](Channel.md) therefore gives the multiplicative domain and closure under products.

A finite-dimensional complex matrix algebra of dimension at least six has three mutually orthogonal nonzero projections, by its decomposition into full matrix blocks (at most two minimal summands in a complete orthogonal family would permit dimension at most four). One projection $F$ has rank at most two since $D=8$. Start with a state supported there and apply $T$. The result $R$ is fixed and still supported there because $T^*F=F$. Now
$$R_\lambda=\tfrac{1+\lambda}2 R+\tfrac{1-\lambda}2\overline R$$
is admissible. Testing $F$ gives output probability at least $(1+\lambda)/2$, whereas the target probability is at most $2/4=1/2$ since $\|E(R_\lambda)\|_\infty\le1/4$. This proves the lower bound.

For an arbitrary repeated channel, the Cesàro means of its powers converge to a CPTP idempotent. In finite dimension the powers are bounded by trace-norm contraction on Hermitian inputs, so there are no growing Jordan blocks on the unit circle. Averaging leaves just the eigenvalue-one projection. By convexity the same lower bound holds for the supremum over powers, even for the limit superior of their worst errors. For example at $\lambda=1$ the single-pass optimum $T_{1/2,1/4}$ has gains $(2^{-n},4^{-n})$ after $n$ passes and its error tends to $1/2$. Thus improving the universal one-pass price to $1/4$ has a genuine compositional cost. Real-table calibration avoids this loss on its own domain.
