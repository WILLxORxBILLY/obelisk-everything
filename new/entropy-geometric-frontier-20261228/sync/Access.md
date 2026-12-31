# What can physically attain or read the bound?

[Report 31](README.md) · [Equality criterion](Recovery.md) · [Ten protected taps](pair/Pair.md) · [Controls](spin.py)

## 1. Creating the equality geometry

Fix the actual complex quantum model and a **known** old canonical state. For any finite canonical decomposition $\omega_b=\sum_j p_j\omega_{a_j}$ one instrument has Kraus operators
$$
 K_j=\sqrt{p_j}\,\omega_{a_j}^{1/2}\omega_b^{-1/2}
$$
on the support, extended to a channel on its complement by a separate Kraus operator if needed. The sum of squares $K_j^\dagger K_j$ is the support projector and each unnormalized output is $p_j\omega_{a_j}$. A coherent implementation writes $j$ to orthogonal flags in the isometry $\sum_j |j\rangle K_j$. Reading or losing a flag changes the available reversal. The same construction works for a known noncanonical decomposition. It does not certify a preexisting label in an unknown mixture.

**One binary equality step without a spin projection.** Suppose $a_\pm=b\pm c u$, $\|u\|=1$, $u\perp b$. Set $\beta=\|b\|<1$ and $z=c/\sqrt{1-\beta^2}$. Use the two effects $(I\pm z A(u))/2$ with their positive square roots as the measurement. Outcomes are fair. Expanding in the signed projectors and using anticommutation gives conditional vectors
$$
                \sqrt{1-z^2}\, b\ \pm z u .
$$
Their squared length is exactly $\beta^2+c^2$. Rotate each in the plane to $b\pm c u$ by the corresponding oriented angle. The unitary $\exp(\theta A(u) A(b/\beta)/2)$ sends the old axial generator to the cosine times itself plus the sine times $A(u)$ by direct expansion. At $\beta=0$ take the identity. The nonselective result restores this input. Without feedback this particular measurement shortens the old vector whenever $\beta z>0$. At the counted transverse chart $\beta=6/7$, $c^2=4/147$, so $z^2=4/39$ exactly. This is a quantum state construction in the chart. F18 does not by itself supply those unitaries or this instrument.

**Uniform preservation obstruction.** If one quantum instrument preserves all question means on every input, its total channel fixes each $Q_i$ in the Heisenberg picture. Each of its Kraus operators commutes with every $Q_i$. Indeed input in either signed eigenspace has maximal absolute output mean, so every Kraus image stays in that eigenspace. On a canonical input, an outcome then gives no change in the means. To see this, the effect $B$ commutes with the generators, so $\operatorname{tr} B Q_i=0$ and $\operatorname{tr}B Q_iQ_j=0$ for distinct indices by conjugation. Thus every nonzero conditional mean remains $b$. A nonzero transverse equality split requires a specified preparation, a controlled instrument or correlated side information. Merely demanding universal nondisturbance excludes it.

## 2. Holevo and accessible information

Given the old record, accessible information optimizes classical mutual information over measurements on the system. The Holevo upper bound follows by channel data processing. Equality for a finite ensemble requires commuting states. A sufficient measurement can be reversed on the ensemble by channel sufficiency, so the classical output can be copied and recovered twice. Apply [the no-broadcasting theorem](https://arxiv.org/abs/quant-ph/9511010). Conversely a common eigenbasis works. The finite-dimensional optimum can be taken over finite POVMs since one can optimize distributions of normalized effects with a fixed matrix barycenter and a continuous linear payoff, retaining a finite convex decomposition.

For the fair canonical transverse pair above the **exact** accessible information is $F(c^2)$, attained by the $u$ question. Indeed the root fidelity of the two qubit states is $\sqrt{1-c^2}$. Square it using $\operatorname{tr}(\rho_+\rho_-)+2\sqrt{\det\rho_+\det\rho_-}$ on their two-axis factor. Measurement only raises the classical root affinity, by Cauchy–Schwarz on each effect applied to the polar-decomposition overlap. If the outcome posterior bias is $w$, that affinity is $E\sqrt{1-w^2}$. The function $g(\sqrt{1-x^2})$ is increasing and convex on $[0,1]$, with second derivative $(\operatorname{atanh}r-r)/(r^3\ln2)$ for $r=\sqrt{1-x^2}$. Jensen proves conditional entropy at least $g(c)$. Thus a nonzero old radius and a nonzero transverse gain make the Holevo price strictly larger than the information retrieved in a single measurement. The same formula holds for the noncollinear equality pair in [Recovery](Recovery.md) because its spectator is common.

**Sharp dimension-dependent guarantee.** Even for arbitrary matrices with the stated means, a measurement chosen with the old record known can retrieve at least
$$
      \Phi_k(v)=E_{n\sim\mathrm{sphere}} F(v n_1^2).
$$
Measure a random unit direction $A(n)$ and retain the direction. The binary information per direction is $E[F((n\cdot a)^2)-F((n\cdot b)^2)]$. Sphere averaging gives the same expression with $\Phi_k$ on squared lengths. Its power series has positive coefficients. The conditional proof of [Spin](Spin.md) applies again. A best fixed direction per old cell does at least as well. At zero center use the uniform canonical sphere of radius $\sqrt v$ to show sharpness. For any POVM, each normalized effect has mean vector of norm at most one. The information per effect averaged against this prior is at most $\Phi_k(v)$ by isotropy. A signed direction attains it. Finite antipodally balanced approximations approach the same bound by uniform continuity on the compact product of spheres. This is a universal infimum, without a sphere prior being imposed on the packet.

## 3. One copy of the ten-axis preparation

On the independent [positive cube](pair/Pair.md), set $k=10$ and use the supplied uniform law. The full classical label contains ten bits. The conditional states $\omega_{\epsilon/\sqrt k}$ have total Holevo information one bit. Their exact single-copy accessible information is
$$
 I_{\rm acc}=2^{-k}\sum_{j=0}^k\binom kj F((1-2j/k)^2).
$$
For an effect with normalized vector $x$, its contribution per unit output probability is $E_\epsilon F((x\cdot\epsilon)^2/k)$ by sign symmetry. This is maximized at equal absolute coordinates $1/\sqrt k$. Indeed the even moment of every order of $x_i\epsilon_i+x_j\epsilon_j$ is the average of $(x_i^2+x_j^2\pm2x_ix_j)^n$. At fixed sum of squares this increases under equalization by binomial expansion. Independent symmetric remaining terms preserve the inequality. Iterate averaging and apply the nonnegative series. Measuring one diagonal axis attains the result. The diagonal measurement optimizes **information**, without necessarily guaranteeing balanced worst-case action on all inputs.

Suppose $b$ distinct bits are already authenticated, leaving $l=k-b>0$. Fix the revealed positions and values and allow any completion. The next index is one of the remaining positions. For a single additional quantum copy there are two different exact worst-case prices.

* If the index arrives before measurement, measuring its axis succeeds with probability $(1+1/\sqrt k)/2$ on every label. Average over uniform remaining signs to bound any procedure. Opposite conditional averages differ by $2Q_i/(D\sqrt k)$ and the trace-norm decision bound gives the same value.
* If only a classical measurement record can survive until the index arrives, the sharp value is $(1+1/\sqrt{kl})/2$. Write each effect's trace weight as $\lambda$ and normalized vector as $x$. The average bias for uniform remaining indices and signs is at most $\sum\lambda\sum_{i\ \mathrm{unknown}} |x_i|/(l\sqrt k)\le1/\sqrt{kl}$. This uses the unnormalized signed output difference, so the known-coordinate offset cancels. Measure a uniformly random signed diagonal on the remaining positions. Retain its direction and output sign. Multiply the sign by the chosen direction sign for the requested bit. Averaging the private choice cancels every other coordinate, attaining this bias for every completion and every fixed index.

These guarantees assume the challenger cannot inspect the private coins before choosing the index. With a private uniform $b$-subset and an index fixed beforehand, the unconditional success is $b/k$ plus $(1-b/k)$ times the respective value above. This attains the uniform-average upper bound for a classical tap policy followed by one measurement, with the tap selection independent of the unmeasured system conditional on tapped labels. Reading the quantum system first to choose taps would be a different policy. Given all classical taps exact service is possible without that copy.

## 4. Which future questions cost anything?

For a finite calibrated set of genuine histories $x$, let $C(x)$ be the possible measured records under the specified errors or omissions. Connect two histories when their sets intersect. A target list $J$ admits an exact deterministic decoder iff it is constant on every connected component. Necessity follows by substitution at a shared measured value and transitivity. Sufficiency follows because a reported value belongs to at most one such component. If a set of questions may be requested after erasure use their whole answer vector, including any requested undo or temporal information. A minimum exact code has as many symbols as attained vectors given the old record. In a quantum implementation exact deterministic answers to distinct vectors require mutually orthogonal supports since some measurement perfectly separates each pair.

For a specified fixed law on latent histories, if the minimum target can be acquired then the least possible sign displacement is the conditional variance of its predictor given the old record. It is zero iff every requested answer-vector class has the old sign bias. An added wire that leaks more can only increase this cost. For robust observations that never confuse target classes this minimum is attained by retaining only the decoded vector. This tests the **releasable receipt**. Acquisition itself may briefly expose more to a different observer. For stochastic tolerances, performance or expected entropy depends on a law or a stated adversarial game. The [ten-read calculation](pair/Pair.md) specifies each separately.
