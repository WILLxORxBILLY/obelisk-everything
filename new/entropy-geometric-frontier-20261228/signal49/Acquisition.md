# How much calibration buys a return?

## One fixed experiment

Use [the angular ball](Blind.md) at $\sqrt{35}\tau=1/20$, so $\tau^2=1/14000$. Ask for worst false return at most $1/100$. This is an explicit tolerance, relaxed from the ideal calibrated $1/225$. The data input is always the same 120-dimensional carrier $Z_x h$. The target z is late. All grades are possible for each h. In the proof apply $Z_z$ to the data so its corrected state is $Z_d h$, $d=x+z$. Matched calibration of h must arrive independently of grade and target. The decoder receives no privileged description of a preparation or of a random seed. We compare three resources with different physical assumptions.

The following three results even allow the additional requirement of [Integration's nominal agreement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/00ca83bf602561e19aabee09a855c6e2c0f41fb0/new/integration/report-29/02-prices.md). This means that at $h=u$ the agreement probabilities must be those of $M=(I+A/56)/2$ on the corrected data, with return implying agreement everywhere. The nonnominal agreement probabilities beyond that inclusion are unspecified.

## 1. A countable index cannot guarantee zero miss

For any list of K distinct possible amplitudes in this ball, **exactly K classical symbols suffice and are necessary**, or $\lceil\log_2 K\rceil$ worst fixed-length bits, for zero miss under the false cap. Randomization on a countable calibration alphabet cannot serve the entire ball.

For each possible message m take the span $W_m$ of all h that emit it with positive probability. Fix a single late target. On zero miss the corresponding corrected return effect must dominate the projection $P_m$ onto this span, since every conditional success probability is at most one. Suppose h can only emit messages with span dimension at least two. For each such m, character orthogonality yields
$$
 \sum_{d\in V}\langle Z_d h,P_m Z_d h\rangle
 =256\sum_i h_i^2(P_m)_{ii}
 \ge256\left(\frac1{120}+\min_i h_i^2\right).
$$
Indeed the diagonal includes the contribution of h and at least one orthogonal unit vector, and $\sum_i h_i^4\ge1/120$. This inequality survives averaging over m because at this h the message law is the same for every d. Subtract the on-target one. The worst false is at least
$$
 \frac1{225}+\frac{256}{255}\frac{(19/20)^2}{120(1+\tau^2)}>\frac1{100}
$$
by the coordinate bounds. Therefore every h needs a rank-one message with positive probability. Such a message identifies a unique h by positivity and unit length. A countable alphabet can provide only countably many such identities. Any additional shared randomness seen by the decoder would also have to be accounted for in the side information.

For sufficiency transmit the index and project onto h. The matched false probability is at most $(1/15+2\tau+\tau^2)^2<1/100$ by expanding about u and using the unit norm of $Z_d$. At the nominal index use agreement M, which dominates $uu^\top$. At every other index take agreement equal to return. A finite list implementation presupposes the indexed effects are available. It costs a description of the list and effect synthesis in addition to the message. If the exact real h is available at readout the same argument applies, without claiming finite classical precision for the entire ball.

## 2. The exact price in identically prepared quantum copies

Instead grant t additional systems prepared in the product state $h^{\otimes t}$, without the index. **Exactly 173 more copies are necessary and sufficient for zero miss under the same false cap on the full ball.** No assertion is made about arbitrary quantum side encodings or an arbitrary finite list. These copies must be supplied from a preparation process. They are not produced from a single unknown state.

Put $W=\operatorname{ran}P$ where $P=P_0+P_+$ has rank 36. Zero miss requires the joint effect to fix every $h^{\otimes(t+1)}$. Their span is the entire symmetric power of W. A functional orthogonal to every such tensor gives a homogeneous polynomial vanishing on an open real cone around u in W, hence every coefficient vanishes, also for complex coefficients. This step uses the full amplitude family. The least accepting effect F projects onto that symmetric power. The use of symmetric projection for comparing unknown states is classical prior art in quantum information. See [Jex, Andersson and Chefles](https://arxiv.org/abs/quant-ph/0305120) and [Chefles, Andersson and Jex](https://arxiv.org/abs/quant-ph/0402125).

Project the first register into W and average its position among the $t+1$ registers. The resulting acceptance on the corrected data and the references is exactly
$$
 \frac{\|P Z_d h\|^2+t|\langle h,Z_d h\rangle|^2}{t+1}.
$$
This is a projection probability, with no adjustment of a measured magnitude. Both numerator terms have the same maximizing input. For the first term [the two-plane proof](Blind.md) gives $R=132731/210015$ at a charged d, $v=w$ and $\tan\theta=\tau$. Write $\alpha=1/15$, $\beta=2\sqrt{35}/15$, $y=\tan\theta$ and $c=\langle v,w\rangle$. For the second term, the signed inner product times $1+y^2$ is at most
$$
 \alpha+2\beta cy+y^2(c^2/3+1-c^2)
$$
by contraction on the perpendicular subspace. This increases in c since $\beta>2y/3$. The signed product is positive for charged d by $\alpha-2\beta\tau-\tau^2>0$. At $c=1$ the resulting ratio increases in y since $\beta(1-y^2)+(1/3-\alpha)y>0$. On singular d the absolute numerator is at most $\alpha+y^2$, which gives no larger ratio. Thus the exact maximum squared overlap is
$$
 C=\left(\frac{\alpha+2\beta\tau+\tau^2/3}{1+\tau^2}\right)^2
 =\frac{11296321}{1764252009}.
$$
The false cap now reduces to $(R+tC)/(t+1)\le1/100$. [Exact arithmetic](copies.py) rejects 172 and accepts 173.

For joint agreement let $V:y\mapsto y\otimes u^{\otimes t}$. Compression gives $E=V^* F V=P_0+P_+/(t+1)$, by the same averaging. For $t\ge1$ we have $E\le M$. In the polar decomposition $(I-F)V=U\sqrt{I-E}$ put
$$
 D=(I-E)^{-1/2}(M-E)(I-E)^{-1/2}
$$
using the support inverse. Then $0\le D\le I$ and $F+UDU^*$ is an effect dominating F, with compression M. This supplies a joint measurement without any nominal flag.

The program states alone span dimension $\binom{208}{35}$, requiring 133 qubits for lossless isometric storage, excluding the data. This is a span cost. It supplies neither a native compressor nor a lower bound for task-specific lossy processing. Directly holding 173 further 120-level registers avoids compression. Exact joint measurement and shared nuisance preparation are additional costs. The verifier uses the symmetric formula and never builds that tensor array.

## 3. A small miss can eliminate acquisition

Return by $P_0$ alone. The true miss is at most $1/14001$, and the maximum false probability is $(1+2/20)^2/[225(1+\tau^2)]<1/100$. Nominal agreement M works. Thus a specific small miss tolerance already suffices without calibration. In fact the **least** miss for this false cap without calibration is
$$
 \epsilon_* = \frac{1-(1/100-p)/r}{14001}
             = \frac{2612617}{36851098700}.
$$
Indeed invert [the frontier](Blind.md) on its first branch with $a=1$ and $b=(1/100-p)/r$, which lies strictly between zero and $4/7$ by [rational replay](copies.log). The discontinuity comes from exact support containment under unknown amplitudes. No theorem here turns the same unknown amplitude into additional preparations, or turns a bank of binary grades into this carrier.
