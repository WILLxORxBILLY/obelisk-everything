# 35.1 · Dimension 19 fails without a readable label

## What is forced

**Theorem 1.** For the two-write service of [Integration 34](../report-34/01-reduction.md), at minimum persistent memory the unrestricted perfect coherent recovery price satisfies
$$
                         20\le Q\le64 .
$$
The exclusion applies to complex isometries of every retained rank. It uses two sources of obstruction. At 19 sent dimensions, the only surviving support size from volume and the exterior test is 14. A positive combination of 21 squared norms rules out exactly that corner. The upper endpoint has an [explicit sender](../report-34/04-construction.md) losing all sharp local questions. No improvement to either qubit endpoint is inferred.

## What is supplied

The operations, signed lines and phase convention are those of the [parent](../report-34/README.md). The 256-dimensional writer must implement each legal command reversibly. The possible latest-line test after any prefix and the mutually exclusive coherent recovery branch use the same writer. Only the path owner at recovery has the declared coherent path control. There is no intermediate output, free index, preshared entanglement or additional persistent space. The sender has one quantum message. Hilbert space, positive operators, coherent control, topology and polynomial identities are supplied mathematical structure. The native vocabulary is unchanged.

We use the [turn theorem](../report-34/02-group.md) including its external ordinary character data. That argument uses F8 charge and F18 signed turns to remove hidden changes of real form from the feasibility question. Its conclusion is equality of the retained marginal on **all real product inputs**, even for arbitrary legal writer twists. Equivalently the unrestricted question is the [Choi rank problem](../report-34/03-price.md) in the parent. The numerical issue in this report is the exact rank of that Choi matrix. A rank factor is used as an unknown in the proof, never given as advice to a device.

## Minimum repair and proof

Set $d=16$, $D=d^2$. Factor the retained channel using its message index. Let $V:\mathbb C^D\to\mathbb C^r\otimes\mathbb C^Q$ be the resulting isometry and $x={\mathrm{vec}}(V)/d$, with tensor legs $A,B,E,Q$ in that order. Write $\rho=xx^*$ and denote partial traces by subscripts. Let $\mathcal S_i(X)=(X+X^{\Gamma_i})/2$. The exact equations are
$$
 \rho_{AB}=I_D/D,\qquad
 \mathcal S_A\mathcal S_B(\rho_{ABE})=I_D/D\otimes\rho_E .                 \tag{1}
$$
In particular $\|x\|^2=1$. The Choi matrix is $D\rho_{ABE}$ in the input-first convention. Conversely any such vector gives a valid rank factor, with earlier stops covered by a real product tape. A lower message dimension can be embedded into a larger one in the converse. Zero retained rows may also be appended in a mathematical feasibility test. The actual support is compressed before using any inequality involving $r$.

**Step 1. Volume and the exterior test.** Isometry and Schmidt rank give $Qr\ge256$, $r\le Q$. Fix one real slot and vary the other over the real sphere. Whiten the common positive column Gram on its support. The resulting $Q$ by $r$ matrix pencil is an isometry at every real unit input, hence embeds $r$ copies of the complexified tautological line $L$ into a trivial $Q$-bundle on real projective 15-space. As in [§32.2](../report-32/02-lower.md), $L^2=1$ and $L-1$ has additive order 128 in reduced complex K-theory. The complement has exterior series $(1+z)^Q/(1+Lz)^r$. Above its rank the coefficients vanish. At $L=1$ these coefficients have rank zero, so each reduced coefficient is $b(L-1)$ with $128\mid b$. Thus its formal value at $L=-1$ vanishes modulo 256. This requires exact divisibility of $(1+z)^Q$ by $(1-z)^r$ modulo 256. Expanding about $z=1$ gives
$$
          256\mid {Q\choose a}2^{Q-a}\qquad(0\le a<r).                  \tag{2}
$$
At $Q=19$, $a=14$ gives residue 128. Hence $r\le14$ while $19\cdot13<256$. At $Q=32$ the first failure is $a=28$ with residue 128, so $r\ge29$ is impossible at five qubits. The [replay](verify.py) checks the whole divisibility test against the exterior recurrence. The use of K-theory is a written argument with the stated standard input.

**Step 2. Three-copy exclusion.** Even allowing unused zero levels, (1) has no solution for $(Q,r)=(19,14)$ or $(18,18)$. In [§35.2](02-certificate.md) form the 112 symmetrized third moments $z$ of $\rho$, with normalization coordinate $z_{81}=1$. The multiplied equations imply $Rz=0$ with 136 integer rows. For each capacity box, 21 explicit positive tests give rows $C_i$ satisfying $C_i z\ge0$. The certificates are integer identities
$$
 \sum_{i=1}^{21} w_i C_i + h^t R = -b\, e_{81}^t,\qquad w_i>0,\quad b>0 .    \tag{3}
$$
For $(19,14)$ the scale $b$ has 97 digits. For $(18,18)$ it has 89. All coefficients are pinned. Acting on $z$ gives a nonnegative left side and a strictly negative right side. This uses no tolerance, randomness or inference about numerical matrix rank. Three copies occur in a polynomial proof about one vector. The sender has exactly the original inputs.

Pad any alleged smaller sender to 19 sent levels and apply Step 1 with its original retained support. Step 2 excludes every remaining case. The second certificate shows what can already be excluded even if Step 1 is limited to volume.

## Next irreducible reduction

The obstruction stops sharply for the proof method. A rational moment table passes **every** degree-six sum-of-squares test for (1) at $(19,15)$, where topology fails. At $(20,13)$ even topology passes. At $Q=32$ tables pass at all 25 ranks, including the four which independently fail (2). These are positive functionals on a restricted polynomial space. They supply no physical path, isometry or feasible Choi matrix. The next two sections prove and delimit these statements.
