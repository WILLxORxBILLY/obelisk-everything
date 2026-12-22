# What a public row schedule buys

A station can erase every random choice before storage yet use a public row number to change its encoding. This changes the statistical problem. At eight generators, nine classical bits across the two stations or five qubits with a separable source suffice to attain the clean 95% trial count. These totals are sharp for whole binary registers. The controller genuinely makes a random choice between two late questions on every trial. The clock tells the writers the menu but does not tell them the selected question.

### The experiment

Let $n=2k\ge2$, $D=2^n$ and $N=D-1$. The input alphabet is a binary vector space of size $D$ with real characters $\chi_t$ indexed by the dual space. Fresh input pairs $(X,Y)$ are independent samples from an unknown common joint law. Decide $\Pr(X=Y)=0$ versus $\Pr(X=Y)\ge 2/D$. The success requirement is at least $19/20$ for every such law.

As before, the separately encoded inputs disappear before a common nonzero question $t$ is selected. Only the product of local answer signs is reported. Its conditional mean on row $r$ must be $\beta_{r,t}\chi_t(x+y)$ for **every** input and **every** nonzero mask, with $0<\beta_{r,t}\le1$. No shared label, private workspace or source system persists across the delay outside the priced registers. There is no communication or fresh shared assistance at readout. A fresh input-independent shared state or classical draw is allowed at writing. Its preparation and the schedule are unpriced. Classical correlations at writing suffice for the constructions.

The change is that each row has its own deterministic program fixed in advance and known to the stations and controller. Only that public index, never an outcome or a fresh seed, selects the program. Questions may depend on the row number, earlier answers and fresh controller coins. The writers never learn the outcome of the question draw before storage. The trial cap and storage reservations are paid in full. A requirement of uniform uncertainty over all masks conditional on the public clock would be stronger than this rule.

## The Erased Seed Rank Theorem

Write $M_i$ for the real dimension of the Hermitian observable space of station $i$'s retained register. A classical alphabet of size $d$ gives $M=d$, a full quantum register gives $M=d^2$, and a direct sum of blocks of sizes $d_j$ gives $M=\sum_j d_j^2$. A single row can have nonzero strengths on all masks exactly when
$$
(M_A-1)(M_B-1)\ge N.
$$
This condition allows arbitrarily weak answers. It does not assert they are good enough at the clean trial count.

**Necessity.** Let $\rho_{xy}$ be the joint retained state. Put $T_t=D^{-2}\sum_{x,y}\chi_t(x)\chi_t(y)\rho_{xy}$. Each marginal of $\rho_{xy}$ depends only on the corresponding local input, so both partial traces of $T_t$ vanish. Thus $T_t$ belongs to the tensor product of the two traceless Hermitian spaces. There is no surviving label to choose a different product observable on different hidden branches. For each nonzero $u$ the readout $A_u\otimes B_u$ has inner product $\beta_u[t=u]$ with $T_t$ by calibration and character orthogonality. These $N$ matrices are therefore linearly independent, even for an entangled source.

**Sufficiency.** Choose trace-orthonormal traceless Hermitian bases $F_i,G_j$ on the two registers. Each matrix has operator norm at most one. Inject the masks into distinct pairs $(i(t),j(t))$. Draw a common uniform nonzero mask $U$ and a fair sign $\sigma$ at writing. Write
$$
\frac{I+\sigma\chi_U(x)F_{i(U)}}{d_A},\qquad
\frac{I+\sigma\chi_U(y)G_{j(U)}}{d_B},
$$
where $d_i$ is the total Hilbert dimension. Erase both choices. At question $t$, measure contractions $F_{i(t)}$ and $G_{j(t)}$, using effects $(I\pm F)/2$ and similarly for $G$. The product mean has strength $1/(Nd_A d_B)$ by orthogonality. The records are separable. ∎

## The Unequal Vote Theorem

For independent Bernoulli votes with probabilities $p_1,\ldots,p_R$ of being correct and $\mu=\sum_i p_i>h+1$ for a nonnegative integer $h$, the probability of at most $h$ correct votes is no greater than for a binomial variable with parameters $R,\mu/R$.

**Proof.** If $\mu=R$ this is immediate. Otherwise the equal vector has a positive lower tail. Maximize the lower tail at fixed $\mu$ and among maximizers minimize $\sum_i p_i^2$, possible by compactness. For any pair of probabilities $x,y$, write $T$ for the sum of the other Bernoulli variables. At fixed $x+y$ the only varying term is
$$
xy\big[\Pr(T=h)-\Pr(T=h-1)\big].
$$
Two unequal interior probabilities would either benefit from moving farther apart or allow averaging to lower the square sum. Thus there are $r$ ones, $m$ copies of one interior value $a$, and perhaps some zeros. Positive lower tail and $\mu>h+1$ imply $r\le h$ and $m>0$. For a pair $0,a$ the bracket compares consecutive masses of $\operatorname{Bin}(m-1,a)$ at $h-r$ and its predecessor. For $1,a$ it does so at $h-r+1$. Both indices are nonnegative and strictly below $ma=\mu-r$. The binomial ratio makes the bracket positive, with probability at $-1$ interpreted as zero. Averaging therefore strictly improves the tail whenever a boundary entry exists. This proves the claim. ∎

This is a special case of the independent-trial comparison studied by [Hoeffding](https://repository.lib.ncsu.edu/bitstream/1840.4/2268/1/ISMS_1955_128.pdf). The proof above supplies exactly the range used here.

## The Two-Choice Schedule Theorem

Let $R_0$ be the least trial count giving 95% majority success at per-vote correctness $(1+1/N)/2$, with fair ties. For all $n\ge4$ the following symmetric whole-unit caps are exact at $R_0$.

| Storage type | Minimum common cap per station | Minimum total across stations |
|---|---:|---:|
| Classical | $k+1$ bits | $n+1$ bits for $n\ge4$ |
| Quantum | $\lfloor k/2\rfloor+1$ qubits | $k+1$ qubits for $n\ge6$ |

The total column allows different capacities on the two arms. All upper bounds use a separable source. No design can reach the target with fewer trials. Thus in the indicated ranges the least reserved total storage bill is the total column multiplied by $R_0$, even if widths vary by row. This comparison prices one kind of register at a time.

**Trial lower bound.** Take $X=0$ and give $Y$ either of the laws
$$
P_\pm(y)=D^{-1}\left(1\pm N^{-1}\sum_{t\ne0}\chi_t(y)\right).
$$
The character sum is $N$ at zero and $-1$ elsewhere, so the two laws have the prescribed endpoint match probabilities. Every question on every row then has mean $\pm\beta_{r,t}/N$. Even an adaptive transcript can be simulated from independent signs of bias $\pm1/N$, adding independent flips conditional on each choice. Majority is the likelihood test at equal priors. This proves the lower bound. An even jury with fair ties has the same success as its odd predecessor, by deleting a uniformly random vote. Hence $R_0$ is odd. The clean success at $R_0$ is strictly above $19/20$ since the single-vote probability is $2^{n-1}/N$ with odd denominator.

We use $R_0/N>2$. For completeness, the two clean sign product laws must have total variation at least $0.9$ to support the required decision. The squared affinity is $(1-N^{-2})^{R_0}$, and total variation squared plus affinity squared is at most one by applying Cauchy–Schwarz to the sum of $|\sqrt p-\sqrt q|(\sqrt p+\sqrt q)$. Bernoulli's inequality yields $R_0\ge0.81N^2$.

**Storage lower bound.** The rank inequality forces $M_A M_B>D$, hence at least $n+1$ total bits or $k+1$ total qubits. Under a common cap, $(M-1)^2\ge N$ requires $M\ge2^k+1$. The binary cap formulas follow. For an unequal split take $k,k+1$ bits, or $\lfloor(k+1)/2\rfloor,\lceil(k+1)/2\rceil$ qubits respectively. Both arms then have at least two binary units in the indicated ranges. Their observable dimensions meet the rank condition because on each side $M_i\ge2^k$, and on at least one side $M_i\ge2^{k+1}$.

**Balanced late choice.** Enumerate the $N$ masks cyclically, with indices $0,\ldots,N-1$. Put $a=R_0/N$ and
$$
m_i=\lfloor(i+1)a\rfloor-\lfloor ia\rfloor,\qquad
f_i=a/2-\{(i+1)a\},
$$
where braces denote fractional part. Use $m_i$ rows with the menu consisting of masks $i$ and $i+1$ in cyclic order. On each such row choose the second mask independently with probability $f_i/m_i$ after writing. This probability is strictly between zero and one because $a>2$. Summing $m_i$ gives $R_0$, and every mask has the same total selection weight $m_i-f_i+f_{i-1}=a$, including at the wraparound.

**A calibrated register for each menu.** The two late choices $t,u$ are distinct nonzero binary characters. Use traceless Walsh signs for classical storage or Pauli strings for quantum storage, orthonormal in normalized trace. Reserve the three aligned observable pairs for the first two binary slots and their product. These are the two diagonal $Z$ signs and $Z\otimes Z$ on the quantum side. Assign them to $t,u,t+u$ respectively. Inject the other $N-3$ masks into unused observable pairs. The assignments are deterministic parts of the row program.

With probability $1-\epsilon$ draw two independent fair signs $Z_1,Z_2$ common to the two writers and store the two values $Z_1\chi_t(x),Z_2\chi_u(x)$ on the left and the analogous values for $y$ on the right. Spare slots are independently maximally mixed. Averaging over the pads, the three reserved pairs give their exact products. All other assigned pairs have zero expectation, since only the aligned diagonal signs on the first two slots survive the pad average.

With probability $\epsilon$ draw $U$ uniformly among the remaining $N-3$ masks and use the rank construction with the corresponding normalized-trace Walsh or Pauli basis. The state is $(I+\sigma\chi_U(x)F_{i(U)})/d_A$ and likewise on the right. The coefficient for the assigned pair is now one conditional on $U$, because $\operatorname{Tr}(F_i^2)=d_A$. All choices, including the branch flag, are discarded before the question. The readout is identical on both branches. Thus the strengths are exactly $1-\epsilon$ on the three reserved masks and $\epsilon/(N-3)$ elsewhere.

**Confidence.** After averaging the fresh late choices the signs are independent but generally need not have identical distributions. For $\theta=\Pr(X=Y)$ their average mean is
$$
\frac{1-\epsilon}{N}\sum_{t\ne0}\mathbb E\chi_t(X+Y)
=\frac{(1-\epsilon)(D\theta-1)}N .
$$
Thus the average correctness is at least $p_\epsilon=(1+(1-\epsilon)/N)/2$ under either hypothesis. Choose $\epsilon>0$ small enough that the binomial majority at $p_\epsilon$ still exceeds $19/20$ and $R_0 p_\epsilon>(R_0+1)/2$. Such a choice exists by strict slack and continuity. Apply the Unequal Vote Theorem with $h=(R_0-1)/2$ and use binomial monotonicity. Majority therefore works for every input law. ∎

### Eight generators

For $N=255$ the clean count is $175{,}927$. Taking $\epsilon=10^{-7}$ gives a certified majority success above $0.95000041198$. The schedule has 689 or 690 uses of each adjacent menu. The controller's two probabilities are both close to one half. The sharp total bills are 1,583,343 classical bit uses or 879,635 qubit uses, conditional on the free writing source and public program. A fixed encoder without a clock has a different bound. The schedule has made the set of likely questions partly predictable, even though each actual choice occurs after storage.


## The Three-Qubit Obstruction Theorem

At $n=4$, the rowwise rank lower bound of three total qubits cannot be attained at the clean count of 607 by a **separable** source. In fact every sequence of rows with a one-qubit arm on each row fails, even if the smaller arm changes sides, the larger arm is unrestricted and the controller is adaptive. This qualification explains the size restriction in the total-qubit column.

**Proof.** On one row condition on a product component $\lambda$ of the separable source. On the one-qubit side write $\rho_{x,\lambda}$ for the encoded state and $A_t$ for the readout. Let $a_{t,\lambda}$ be the uniform-input Fourier coefficient at $t$ of $\operatorname{Tr}(A_t\rho_{x,\lambda})$. By Hilbert–Schmidt Cauchy–Schwarz and Parseval,
$$
\sum_{t\ne0}|a_{t,\lambda}|^2
\le 2\left(\mathbb E_x\operatorname{Tr}\rho_{x,\lambda}^2
-\operatorname{Tr}(\mathbb E_x\rho_{x,\lambda})^2\right)\le1 .
$$
The corresponding coefficient on the other arm has absolute value at most one. Averaging their products gives $\beta_{r,t}$ by calibration, so $\sum_t\beta_{r,t}^2\le1$ by Jensen's inequality. Designate a highest-strength mask on each row, breaking ties deterministically. Any other strength is at most $1/\sqrt2$.

Take the eight masks with lowest designation counts. Together they are designated at most 320 times. Otherwise their largest count is at least 41, so the remaining seven each have at least 41, giving at least $321+7\cdot41=608$ rows. Assign those eight masks weight $v=1/15+1/1000$, and the remaining seven weight $u=1/15-8/7000$. The weights $w_t$ sum to one and $v/\sqrt2<u$. Take the populations $X=0$ and
$$
\Pr_\pm(Y=y)=\left(1\pm\sum_{t\ne0}w_t\chi_t(y)\right)/16.
$$
They are valid opposing laws with match fractions zero and $1/8$. Every selected sign has mean $\pm w_t\beta_{r,t}$. Its magnitude is bounded by the weight of that row's designated mask, even if a different one is chosen. Thus by adding independent sign noise and assigning stronger trials to the high-weight designations, the entire adaptive transcript can be simulated from 320 independent signs of bias $\pm v$ and 287 of bias $\pm u$.

The two positive-sign counts suffice for the equal-prior likelihood test. Write $P_{ij}$ for their product-binomial probability at individual positive probabilities $(1+v)/2,(1+u)/2$. Its optimal average success is
$$
\frac12\sum_{i=0}^{320}\sum_{j=0}^{287}\max\{P_{ij},P_{320-i,287-j}\}
<0.949983<0.95.
$$
The last inequality is an integer comparison in [Clock.py](Clock.py). Hence worst-case success also falls short. ∎

This obstruction concerns the clean trial count. It does not decide the least extra charge at four generators and it does not apply to an entangled source. At two generators the single-row rank characterization still applies. The two-slot schedule proof does not establish a sharp total charge there.

### Reproduction

[Clock.py](Clock.py) checks the threshold intervals, menu balancing, observable pair assignments, the pad cancellation, the width minima and the finite obstruction. [Clock.log](Clock.log) records the output. The all-size arguments and the independence assumptions are written mathematics.

