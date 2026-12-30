# 04 · Rigidity at the negative price, including the closure

Use [Report 03 §03](../report-03/03-information.md) throughout. At a fixed readable destination let $i$ be the hidden predecessor and $(a,c)$ the two supplied signs, with all three inputs fair and independent in the information calculation. Put $b=(I+X/5)/2$, $d=2Z/5$, $u_s=b+sd$, $B=b\otimes b$. The shared decoder must return
$$
 A_a=u_a\otimes b \quad(i=0),\qquad D_c=b\otimes u_c\quad(i=1).
$$
Neither the predecessor nor command history is provided. For each fixed $(a,c)$ the two encoded states must be orthogonal. Write $r$ for the pair of predecessor and used sign, $L$ for the unused sign, $C=I(r,L;M)$ and $\eta=I(L;M\mid r)$. Let $F(\eta)$ be the lower boundary of the **closed** attainable set, $\Delta=S(b)-S(u_+)$. The fair law measures information. The sequential guarantee remains worst-case over legal histories and stopping requests.

## Theorem 6 · Equality forces complete unused-sign retention

For arbitrary sequences of finite-dimensional encoders satisfying these equations,
$$
 C-\eta\longrightarrow\Delta\quad\Longrightarrow\quad
 \min_r I(L;M\mid r\text{ fixed})\longrightarrow1 .
$$
In particular the entire line $C=\Delta+\eta$ is excluded except for $(1,1+\Delta)$, **even in the closure**. This is stronger than nonattainment in each fixed dimension. At the signed price of Report 03 this gives
$$
 J_{-1}=\Delta\ln2,\qquad J'_{-1+}=\ln2,\qquad
 F(y)-F(x)< y-x\quad (0\le x<y\le1).
$$
For the last inequality use convexity and the strict comparison with the endpoint chord to 1. For the derivative, all minimizers as the price tends to $-1$ converge to the unique exposed point by compactness. The matching local construction at that price appends the **internal** sign $(-1)^i ac$ to the required state. Opposite origins have opposite tags at a common command. Row averaging makes the tag independent and fair. The used information is $\Delta$ and each row has a perfect copy of the other sign conditional on that row. Sequential achievability and the converse transfer by the two-coordinate coding law, without making this tag an output.

### Step 1 · A fixed small channel forces product row averages

Dilate the decoder isometrically into $Q E$, with $Q$ the prescribed two qubits. Denote the encoded states there by $\tau_{iac}$ and the averages within rows by $\rho_r$. Isometries preserve both informations. Now
$$
 C-\eta-\Delta=I(r;E\mid Q).
$$
By [Fawzi–Renner recovery](https://arxiv.org/abs/1410.0664), as this tends to zero there is one channel $Q\to QE$ recovering all four row averages to vanishing trace norm from their outputs. The theorem gives joint fidelity approaching one on the classical-quantum state, which implies this assertion for each of its four equiprobable blocks.

Here is the fixed-channel fact used twice below. If a channel on $Q$ fixes $B,A_{\pm},D_{\pm}$, it is identity. Whiten the channel $\Phi$ by
$$
 T(H)=B^{-1/2}\Phi(B^{1/2}H B^{1/2})B^{-1/2}.
$$
It is unital CP and preserves the functional $\operatorname{Tr} B\,\cdot$. Since $b^{-1/2} d b^{-1/2}$ is a nonzero multiple of $Z$, $T$ fixes both coordinate $Z$'s. These unitaries belong to the multiplicative domain by equality in Schwarz. Thus every diagonal projector belongs, and each matrix unit is mapped to a multiple of itself. Since every matrix entry of $B$ is nonzero, preservation of the functional forces every multiplier to be one. This works for any common positive definite one-site mean $\beta I+\gamma X$ with $\gamma\ne0$ and difference a nonzero multiple of $Z$, also with unnormalized inputs.

By compactness on $Q$, the recovered marginal channel converges to identity. The joint normalized Choi state then has marginal tending to a pure maximally entangled state. Projecting onto that ray succeeds with probability tending to one, so by gentle measurement the joint state is within vanishing trace norm of the ray times some environment state $\xi$. Evaluation on any density matrix costs at most the fixed input dimension in this norm. Thus
$$
 \rho_{0a}=A_a\otimes\xi+o_1(1),\qquad
 \rho_{1c}=D_c\otimes\xi+o_1(1).
$$
Here $o_1$ denotes vanishing trace norm and $\xi$ can change dimension at every step. Compactness has been used only on a fixed four-dimensional input and output.

### Step 2 · Orthogonality saturates a weighted projection inequality

Write $\tau_{0ac}/2=\sqrt{\rho_{0a}}P_{ac}\sqrt{\rho_{0a}}$, and analogously use $Q_{ac}$ in row $1c$ (these effects are distinct from the space $Q$). They exist by sandwiching on the support since the half states sum to the row state. Extend off the support to ensure
$$
 P_{a+}+P_{a-}=I,\qquad Q_{+c}+Q_{-c}=I .
$$
Set $R=A_a\otimes\xi$, $S=D_c\otimes\xi$, $\Omega=I_Q\otimes\xi$. The Powers–Størmer inequality gives $\|\sqrt{\rho_{0a}}-\sqrt R\|_2=o(1)$ in Hilbert–Schmidt norm, and likewise for $S$. Thus replacing the two row states by $R,S$ changes the half states by $o_1(1)$. Taking their output marginals and using faithfulness gives
$$
 \operatorname{Tr}_E(\Omega P_{ac})=I_Q/2+o_1(1),
 \qquad \operatorname{Tr}_E(\Omega Q_{ac})=I_Q/2+o_1(1).
$$
The column ranges of $\sqrt{\rho_{0a}}\sqrt P$ and $\sqrt{\rho_{1c}}\sqrt Q$ are orthogonal at fixed signs. Their cross product remains $o_1(1)$ after replacement by Hilbert–Schmidt Hölder, hence $P\sqrt R\sqrt S Q=o_1(1)$ as well.

Use the polar factors
$$
 k_s=(\sqrt b\,u_s\sqrt b)^{1/2},\qquad
 V_s=\sqrt{u_s}\sqrt b\,k_s^{-1},\qquad
 G_{ac}=k_a\otimes k_c\otimes\xi.
$$
Then $\sqrt R\sqrt S=(V_a\otimes I)G_{ac}(I\otimes V_c)^*$ with environment identities implicit. Rotate $P$ back by the left unitary and $Q$ by the right, calling the results $P',Q'$. Each rotation is constant within its row. Complementarity survives, $P'GQ'=o_1(1)$, and $\operatorname{Tr}G(P'+Q')=\operatorname{Tr}G+o(1)$. In particular
$$
 \operatorname{Tr}G\left[(P'+Q'-I)^2+(P'-P'^2)+(Q'-Q'^2)\right]=o(1)
$$
by expansion, cyclicity and the cross product. Each summand is positive. All four $G$ are bounded above and below by fixed positive multiples of $\Omega$. In the seminorm $|H|_\xi=\|H\sqrt\Omega\|_2$, the two rotated effects therefore sum to identity up to $o(1)$ and have vanishing weighted projection defects.

Replace $Q'$ by $I-P'$ in $P'GQ'$ at trace-norm cost $o(1)$ by factoring $G$ into square roots and using the seminorm on the self-adjoint difference. Taking adjoints and subtracting gives $[P',G]=o_1(1)$. The row sums and the approximate complements imply that each $P'_{ac}$ equals $P'_{++}$ for $ac=+1$, or its complement otherwise, up to $o(1)$ in the seminorm. Indeed changing $c$ complements exactly, and changing $a$ complements through the $Q'$ row. Thus **one** effect approximately commutes with all four $G$ in trace norm. For this transfer, $\|HG\|_1,\|GH\|_1\le O(1)|H|_\xi$ for self-adjoint $H$.

### Step 3 · The projection must live in the environment

Round $P'_{++}$ spectrally at $1/2$ to a projection $J$. The scalar squared change is bounded by $p(1-p)$, so the change is $o(1)$ in the seminorm. The Hermitian unitary $H=2J-I$ now fixes all four $G$ under conjugation up to $o_1(1)$. Hence the channel
$$
 Y\mapsto\operatorname{Tr}_E H(Y\otimes\xi)H^*
$$
approximately fixes $k_a\otimes k_c$. The mean of $k_\pm$ has form $\beta I+\gamma X$ with $\gamma>0$ and their difference is a nonzero multiple of $Z$. Indeed $\sqrt b\,u_s\sqrt b=b^2+s(2/5)\sqrt{\det b}\, Z$, and the positive square root of a positive two by two matrix $M$ is $(M+\sqrt{\det M}I)/\sqrt{\operatorname{Tr}M+2\sqrt{\det M}}$. The fixed-channel fact applied to sums and differences gives convergence to identity once more.

For clarity, write $H_{ij}$ for its environment blocks. Testing matrix units gives
$\operatorname{Tr} H_{ij}\xi H_{kl}^*\to\delta_{ij}\delta_{kl}$.
Thus the off-diagonal blocks vanish in weighted Hilbert–Schmidt norm and diagonal blocks converge to one another in that norm. The Hermitian contraction $H_{00}$ has $\operatorname{Tr}\xi(I-H_{00}^2)\to0$. Round to a Hermitian unitary $W$ by sign (choose + on zero). The same bound on squared change gives $|H-I\otimes W|_\xi\to0$. Substitution on both sides of a single $G$ by Hölder yields $\|W\xi W^*-\xi\|_1\to0$. By Powers–Størmer, $[W,\sqrt\xi]$ tends to zero in Hilbert–Schmidt norm.

Undoing the rotations leaves environment projections unchanged and preserves the seminorm. Thus the original effects in each row approach the two complementary projections $(I\pm W)/2$ on $E$, in one order or the other. For the corresponding projection $K$ the state $2\sqrt R P\sqrt R$ differs from $2K R K$ by $o_1(1)$, first by the seminorm estimate, then by commuting $K$ through $\sqrt R$ using the preceding square-root bound. The same argument holds for $S$. Measuring these projections conditional on a row guesses its unused sign with error tending to zero. Binary Fano proves the claim. This is a proof test on the dilation, not a new terminal request.

## What is determined at other prices

The [single-row bound](../report-03/06-every-row.md) excludes near-zero splitting in **any** row for a competitive encoder. The present theorem excludes any near-saturation of the selected-sign information bound away from full splitting. For each fixed $u<1$ compactness gives $\min_{\eta\le u}(F(\eta)-\eta-\Delta)>0$ without a numerical modulus. In particular any zero-price minimizer obeys $\eta<R-\Delta$, strictly. The two arguments act on opposite sides of the tradeoff. Neither evaluates its interior. The unrestricted sequential interval remains
$$
 1.270450366546<R<1.270541306944 .
$$
The price $-1$ certificate does not establish equality at price zero. No dimension cutoff, exchange of error and horizon limits, or grouped command access is inferred. The classical balanced-flow penalty $I(I;A\mid J,Y)$, the fixed nonfaithful obstruction and the faithful family without a uniform dimension cap retain [their original hypotheses](../report-02/README.md).
