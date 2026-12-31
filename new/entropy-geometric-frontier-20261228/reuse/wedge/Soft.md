# A later cubic distinguishes coherent from read-out receipts

[Rank-six panel, §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md) · [Frame hypothesis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md) · [Exact certificates](verify.log)

## 1. A real future query on the actual panel

Use the mathematical family of 32 unordered rank-six frames and the supplied five triples
$$
 (1,2,4),\ (3,5,8),\ (3,5,16),\ (3,9,17),\ (5,9,17).
$$
Let $X_i=(-1)^{C_F(q_i)}$ be their five answer signs. These are distinct codes on all 32 frames. A further genuine scalar cubic query $(1,6,26)$ has sign
$$
 Y=X_1 g(X_2X_3,X_4X_5),\qquad g(u,v)=(1+u+v-uv)/2 .
$$
[Direct enumeration](verify.py) computes this identity from the frame columns. In fact signs of scalar cubics and the constant span all 32 real functions. The code certifies rank by an exact nonzero minor. These identities concern a common frame. The input here presumes that the implemented queries act on the true source. No combination of these calculations establishes that attachment.

A positive family of frame laws $2^{-5}(1+\theta X_1X_2X_3X_4X_5)$, $|\theta|<1$, agrees through all four-coordinate marginals and therefore on all wedge Gram readings involving products of at most two signs each. Yet $EY=-\theta/2$. Different absolute parameters even change its defect. Revealing only first moments and pairwise geometry misses the cost of this continuation.

## 2. The receipt at minimum disturbance

For the remainder **supply a uniform prior on the 32 frames**, on one matched record cell. No clock or incidence forces it. Require a joint five-bit apparatus measurement with conditional error at most $0<\epsilon<1/2$ on each coordinate given every source and each earlier outcome prefix of positive probability. The apparatus can either be read in this basis or kept coherent. Fix the protected-reference conditions of [Receipt](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md). Write $\alpha=2\sqrt{\epsilon(1-\epsilon)}$ and $\delta=1-2\epsilon$.

The minimum total leakage is $1-((1+\alpha)/2)^5$. At equality the whole coherent receipt is forced up to an isometry on its used subspace. Its states are
$$
 |s_x\rangle=\bigotimes_{i=1}^5
 (\sqrt{1-\epsilon}|x_i\rangle+\sqrt\epsilon|-x_i\rangle).
$$
Indeed for two sources, Cauchy–Schwarz in each measurement sector bounds the old-label overlap by the affinity of their transcript laws. On a conditional branch, the one-step affinity is at most $\alpha$ for opposite true signs and one otherwise. Backward summation over the outcome tree gives $\alpha^{d_H(x,x')}$, with $d_H$ the Hamming distance. Average over all source pairs. The displayed states attain every inequality simultaneously by keeping the live label and appending the indicated vector.

At equality every pair is tight because all source masses are positive. Diagonal tightness forces full basis return. For each coordinate compare two inputs differing only there. At every common prefix the opposite-sign affinity is maximal only at both error limits. Starting at the first coordinate, positive probability of both outputs then gives all prefixes by induction. Thus each conditional channel is the specified symmetric channel. Equality in the sector Cauchy–Schwarz and real-part inequalities forces identical normalized apparatus directions for every source within a sector. Distinct sectors are orthogonal in the retained dilation. This proves the isometry assertion and rules out hidden excess distinguishing information. Five compulsory conditionally accurate bits are stronger than five marginal tests.

The minimum-disturbance carrier has rank 32 since each one-bit pair is independent. The equally weighted average density has entropy $5h_2((1-\alpha)/2)$. A classical transcript requires 32 distinct strings for literal replay. It is uniform, with mutual information $5(1-h_2(\epsilon))$ with the source. A bare claim of five possible measurement settings or five marginal error tests would not give these costs.

## 3. Sharp reuse on that boundary

Ask for $Y$ with the best **average** success under the declared uniform law, using just the receipt. No access to the source, live labels or reference remains for this decoder. A transcript that has been dephased in its measured sectors allows exactly
$$
 p_{\rm read}=\tfrac12+\tfrac{\delta}{4}\max\{1,(1+\delta^2)^2/2\}.
$$
An intact receipt with arbitrary joint measurement allows exactly
$$
 p_{\rm coh}=\tfrac12+\tfrac{\delta}{4}(1+\delta^4).
$$
The improvement is strict throughout the open interval. At $\epsilon=1/5$ both receipts cost $1-(9/10)^5$ leakage, while their success fractions are $13/20$ and $2092/3125$.

For a proof covering any three disjoint nonempty groups of independent fair signs, replace $X_1,X_2X_3,X_4X_5$ by the respective group parities. Permit unequal per-coordinate errors. Write $a,b,c$ for the products of the corresponding $\delta_i$ in each group. After classical readout each individual posterior mean is $\delta_i$ times its reported sign. Thus
$$
 E[Y\mid R]=aR_A(1+bR_B+cR_C-bcR_BR_C)/2 ,
$$
where $R_A,R_B,R_C$ are the reported parities. Its mean square is $a^2(1+b^2)(1+c^2)/4$, giving the exact [residual wedge variance](Wedge.md) by subtraction from one. The mean absolute value gives
$$
 p_{\rm read}=1/2+(a/4)\max\{1,(1+b)(1+c)/2\}.
$$
This follows by the four parity pairs, since only the all-minus pair can change the sign of the parenthesis.

For coherent reuse put $D=E[Y|s_X\rangle\langle s_X|]$. Maximizing a two-outcome decision over effects gives $(1+\|D\|_1)/2$ by projecting on its positive eigenspace. In the sum and difference basis write $|s_{x_i}\rangle=\sqrt{p_i}|0\rangle+x_i\sqrt{1-p_i}|1\rangle$ with $p_i=(1+\alpha_i)/2$. For any group $J$ let $R_J^0$ denote its mean density and $D_J$ its parity-weighted density. $R_J^0$ is diagonal with product entries $r_t$. $D_J$ connects $t$ to its complement with coefficient $d_J=\sqrt{r_t r_{\bar t}}=\prod_{i\in J}(\delta_i/2)$. Thus $\|D_A\|_1=a$. The remaining tensor factor is
$$
 R_B^0\otimes R_C^0-\tfrac12(R_B^0-D_B)\otimes(R_C^0-D_C).
$$
On each product of two complement pairs this is a positive diagonal with four entries $l_j$ minus $uu^T/2$, where $u_j^2=l_j$. Indeed each $R_J^0-D_J$ on a pair has rank one. There is at most one negative eigenvalue. It is $-d_Bd_C$, since the entries come in pairs of product $(d_Bd_C)^2$, so $\sum_j l_j/(l_j+d_Bd_C)=2$ and the eigenvector has entries $u_j/(l_j+d_Bd_C)$. Summing over all $2^{|B|+|C|-2}$ blocks adds twice their negative weight to the trace $1/2$, giving norm $(1+bc)/2$. Hence
$$
 p_{\rm coh}=1/2+a(1+bc)/4,\qquad
 p_{\rm coh}-p_{\rm read}=\tfrac a8\min\{2bc,(1-b)(1-c)\}.
$$
The endpoints follow by continuity. This compares two available decoders of the minimum-disturbance apparatus. It provides no simultaneous delivery of all five classical answers and the coherent advantage. That advantage requires access to undephased sectors and the indicated joint measurement, neither of which follows from native binary composition.
