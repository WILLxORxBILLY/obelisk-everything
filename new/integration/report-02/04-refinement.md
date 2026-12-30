# 04 · Efficient physical states must split predictive rows

The [local problem](03-bloch.md) permits two encodings with the same full future law to differ internally. Is this freedom essential even if one allows arbitrary quantum dimension? **Yes.** The exact uniform-prior minimum with one encoding per predictive row, also its worst-prior optimum, is
$$1+\Delta,\qquad
\Delta=S(b)-S(b+d)
=h_2(3/5)-h_2((5+\sqrt{17})/10)
=0.542240522847745\ldots.$$
This is a local information restriction. No new rule of row identification is imposed on the original machine.

Write $S$ for the selected sign and $L$ for the other one. Conditional on the destination take $I,S,L$ independent and fair. Write $M$ for the local memory **before** the common terminal decoder, and
$$\eta=I(L;M\mid I,S).$$
These are classical labels of the ensemble in the proof. If the states depend only on $(i,s)$, every cross-origin pair is orthogonal because for every $s,t$ the command $(s,t)$ is permitted at both sources. Thus the two entire origin spans are orthogonal. Within each origin the information about $S$ is at least $\Delta$ by the terminal channel. Equality uses two direct-sum qubits, each storing $b+sd$. The decoder on the first block appends $b$ on the right, on the second it appends $b$ on the left. No origin is released. For any prior the origin costs at most one bit and each binary ensemble costs at most $\Delta$ by sign symmetry and concavity. This dimension-four construction also attains the orthogonal dimension minimum. The lower bound persists under vanishing output tolerance by finite-output continuity. More generally, tying states on predictive classes forces orthogonal spans across two classes of origin labels whenever every cross pair of their rows occurs together for some legal letter. Checking only a chosen representative letter can miss this condition.

## A dimension-independent stability inequality

For **every** exact local family, possibly distinguishing both unused signs, the uniform Holevo cost $C$ in bits satisfies
$$ C\ \ge\ 1+\Delta+\eta-4\sqrt{\eta}.$$
In particular, cost at most $1.270541306944$ forces **more than $1/225$ bit** of conditional information about the unused sign. This is a requirement on the hidden ensemble, not a license for an external observer to access that sign.

**Proof.** Let $\rho_{is}$ be the equal average over the unused sign, $\rho_i$ the average over $s$, and $\eta_{is}$ the binary Holevo information for the first average. Fix $s,t$ and take the orthogonal split distinguishing the actual states at command $(s,t)$. On $\rho_{0s}$ the wrong-origin outcome has probability at most $\eta_{0s}$, because it is impossible for one value of the unused bit. Its occurrence determines that fair bit. The classical information is at least the occurrence probability and Holevo bounds this from above. Likewise on $\rho_{1t}$. By monotonicity of root fidelity under this measurement,
$$F(\rho_{0s},\rho_{1t})\le\sqrt{\eta_{0s}}+\sqrt{\eta_{1t}}.$$
For the two averaged states concatenate square roots $\sqrt{\rho_{is}/2}$ horizontally into $A_i$. Polar decomposition gives $F(\rho_0,\rho_1)=\|A_0^* A_1\|_1$. Summing the four block norms and using concavity yields $F(\rho_0,\rho_1)\le\sum_{is}\sqrt{\eta_{is}}\le4\sqrt{\eta}$.

A fair binary ensemble of root fidelity $f$ carries at least $1-f$ bits of Holevo information. For faithful states measure in an eigenbasis of the positive solution $X\rho_0 X=\rho_1$ given by conjugating $(\sqrt{\rho_0}\rho_1\sqrt{\rho_0})^{1/2}$ with $\rho_0^{-1/2}$. The classical affinity is $\mathrm{Tr}\rho_0 X=f$. Its posterior entropy is at most that affinity by $h_2(p)\le2\sqrt{p(1-p)}$. For instance with $x=|2p-1|$, the derivative of the difference of right and left sides changes from positive to negative once since $\operatorname{atanh}(x)\sqrt{1-x^2}/x=u/\sinh u$ decreases for $x=\tanh u$, and both endpoint differences vanish. Use continuity for singular states. Applying this bound to the origin and data processing to the selected sign in
$$C=I(I;M)+I(S;M\mid I)+\eta$$
proves the claim. Even dropping $+\eta$, $1+\Delta-4/15>1.270541306944$. For approximate output replace $\Delta$ by the attained conditional output information, which converges uniformly to $\Delta$ at vanishing tolerance. Orthogonality is exact in the local variational law.

The number $1/225$ is a conservative analytic witness. The inequality is a constraint on near-optimal encodings, not an improvement of the sequential lower endpoint. It explains why compressing a search to four distinct requested density matrices by identifying all duplicate histories would exclude the good couplings. In contrast the three-dimensional static construction need not distinguish the duplicates at all.
