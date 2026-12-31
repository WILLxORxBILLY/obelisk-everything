# What a genuine comparison can buy a common sector converter

[Report 39, opposite sectors](../../ground/kernel/README.md) · [Sharp binary receipt](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md) · [Exact trials](checks.json) · [Lean](Selector.lean)

A converter can use information weaker than a complete record of the answer to its controlling comparison. At the three-axis entropy fixture, zero conversion error costs minimum protected leakage **1/6** with full task access, **2/9** with access to just one nonconstant Boolean comparison, and **4/9** if that comparison must remain perfectly readable. With a constant reply conversion error is at least **1/12** at unit radius. These prices allow general quantum programs, including nonorthogonal ones.

## Interface and conclusion

Use the opposite irreducible Clifford blocks from Report 39. For odd $k\ge3$ and $d=2^{(k-1)/2}$ let $A_i$ be Hermitian anticommuting involutions, $B_i=A_i$ for $i<k$ and $B_k=-A_k$. With common radius $0<t\le1$ the input for task $i$ and sign $s=\pm1$ is
$$
 X_{is}(p)=p(I+stA_i)/d \ \oplus\ (1-p)(I+stB_i)/d .
$$
The desired output replaces $p$ by $q$, with $0\le p<q\le1$. Exchange the sector conventions for the opposite orientation. Equal masses need no program.

* An actual source supplies task information to a program encoder. Model this as an isometry from a label register to the returned register and an initially clean apparatus. Use the full retained apparatus as program, including any workspace. For input label $i$ let the program state be $\sigma_i$ after tracing out the returned register. If the available source is a partition of tasks, require $\sigma_i$ constant within each class. The attaining encoder is controlled solely by that class and returns the label unchanged. No program can see the sign.
* One common CPTP map on program and payload must convert $\sigma_i\otimes X_{is}(p)$ to within worst half trace norm $E$ of $X_{is}(q)$ for every $i,s$. This is the unconditional output after internal outcomes are forgotten. No aborts, independently selected decoders, second look at the source, or direct access to the returned label. In particular, the program is the only extra task input to the processor.
* Separately test the **same encoder** on $|\Omega\rangle=k^{-1/2}\sum_i |i,i\rangle$ with an untouched reference. Leakage $D$ is one minus the returned label/reference weight in $|\Omega\rangle$. No task-dependent payload is supplied during this calibration. This is the protected-reference test of the shared packet. Requiring coherent conversion on a superposition of entangled payloads would impose another constraint.

Set $\delta=q-p,\ \rho=\delta/(1-p),\ \eta=E/[t(1-p)]$. For $0\le E\le t\delta/k$ the exact minimal leakage with full task access is

$$
 D_{\rm all}=\frac1k\left(\sqrt{\rho-\eta}-\sqrt{(k-1)\eta}\right)^2.
$$

If the encoder can learn **only a single binary split** of sizes $a,b>0$, $a+b=k$, the sharp value is
$$
 D_{\rm bit}=\frac{ab}{k^2}\left[
 (\sqrt{\rho-b\eta}-\sqrt{a\eta})^2+
 (\sqrt{\rho-a\eta}-\sqrt{b\eta})^2\right].
$$

At or above $t\delta/k$, constant programming and zero leakage suffice. With a constant source no lower error is possible. Below this threshold the least **retained program dimension at optimal leakage** is $k$ for full access and two for a binary split. These dimensions exclude the live label, the inaccessible reference, the incoming payload and processing hardware. For example the attaining full-access read uses $k+1$ possible instrument outcomes, implementable by a POVM on a $k$-dimensional program. It does not require $k+1$ orthogonal stored messages.

## A common omission measurement forced by any processor

The key reduction is that every successful processor induces **one POVM on its program**, independent of the task and sign. It need not expose this POVM at run time. There is a stay outcome and a move outcome labeled by one omitted axis $j$. Write $P_{ij}$ for move probabilities on program $i$, $c_i=\sum_jP_{ij}$, $z_i=P_{ii}$. Then
$$
 z_i\le\eta,\qquad c_i-z_i\ge\rho-\eta . \tag{1}
$$

To prove it, take Kraus maps of the common processor. For program vector $v$ their blocks from payload sectors one and two into output sector one are matrices $K_\ell(v),L_\ell(v)$ linear in $v$. Equip this matrix space with normalized Hilbert–Schmidt norm. The operators $L\mapsto A_i L B_i$ are commuting self-adjoint involutions. Their product is $-I$ because $B_i$ differs by exactly one sign and right multiplications occur in reverse order. Partition their joint eigenspaces by assigning each sign vector **one** of its negative coordinates. Let $\Pi_j$ be the corresponding orthogonal projections. The positive quadratic forms
$$
 v\longmapsto \sum_\ell\|\Pi_j L_\ell(v)\|^2
$$
sum to at most $\|v\|^2$ by trace preservation on the maximally mixed second-sector input. Complete them by the leftover effect to obtain the stated POVM. This step covers arbitrary coherent processing of the program.

On input program $i$ let $e_i$ be the first output mass averaged over signs. Let $x_i$ be the signed first-block expectation against $A_i$, averaged over signs and divided by $t$. For pure program $v$, $e_i$ is the sum of squared norms of the two blocks weighted by $p,1-p$. For $x_i$, replace each squared norm by the corresponding quadratic form with involution $K\mapsto A_i K A_i$ or $L\mapsto A_i L B_i$. The same bounds extend by linearity to mixed programs. Thus
$$
 e_i\le p+(1-p)c_i,\qquad
 x_i\le e_i-2(1-p)z_i.
$$
Use $sA_i$ on the first output block and a scalar sign on the second to test the target minus actual discrepancy. Average over $s$, choosing that scalar to make the second contribution nonnegative. The operator norm of the test is one, hence
$$
 2E\ge t(q-x_i)+|q-e_i|.
$$
Since $t\le1$, this implies $\eta\ge z_i+(q-e_i)_+/(1-p)\ge z_i+(\rho-c_i)_+$. This proves (1). If all programs coincide, then one row of move probabilities works for every axis. Every entry is at most $\eta$ and the other $k-1$ must sum to at least $\rho-\eta$. This yields the threshold.

## Protected leakage and tightness

For the complete row including stay, put $v_i=(\sqrt{P_{ij}})_j$. Let $e'_i$ be the encoder's program amplitude at the correctly returned label $i$. Its outer product is bounded above by $\sigma_i$. The retained weight on the matched reference is $\|\sum_i e'_i/k\|^2$. Resolve each inner product in the common POVM and apply Cauchy–Schwarz per outcome to get
$$
 D\ \ge\ 1-\left\|\frac1k\sum_i v_i\right\|^2
   =\frac1{k^2}\sum_{i<j}\|v_i-v_j\|^2 . \tag{2}
$$
A class-controlled isometry returning $|i\rangle$ and appending $v_i$ attains this inequality. Later processing on the program alone cannot undo the leakage on the protected registers.

For full access, retain in each pair distance only the two coordinates of that pair. Their sum over pairs is
$\sum_{i\ne j}(\sqrt{P_{ij}}-\sqrt{P_{jj}})^2$.
The two arrays have norms at least $\sqrt{k(\rho-\eta)}$ and at most $\sqrt{k(k-1)\eta}$ respectively. The reverse triangle inequality gives $D_{\rm all}$. Set $P_{ii}=\eta$, $P_{ij}=(\rho-\eta)/(k-1)$ for $i\ne j$ and stay $1-\rho$.

For the binary split, merge move outcomes by class, which can only reduce root distances. In the row for group A the total mass on its own $a$ coordinates is at most $a\eta$ by (1), since that row serves every task there. The mass on B is at least $\rho-a\eta$ by subtracting the other $a-1$ own coordinates from (1). The opposite inequalities hold with classes exchanged for row B. Each of the $ab$ crossing pairs contributes at least the displayed two squared gaps. Attain them by giving each index in the task's own class probability $\eta$, distributing the remaining move mass uniformly over the other class, and staying with probability $1-\rho$.

In either construction measure in the program outcome basis. Stay keeps the input, a move $j$ keeps sector one and transports sector two to one via $U_j=A_j A_k$ ($U_k=I$). This conjugates each $B_i$ to $A_i$ except for a reversal on $i=j$. Sector dephasing is allowed. Total move probability $\rho$ gives exactly the target mass $q$ and every task suffers half trace error $t(1-p)\eta=E$. A single processor implements every case. One can instead use a constant program with uniform omissions at the threshold. The underlying controlled encoding requires coherent access to the specified source distinction and the ability to uncompute temporary causes. If the hardware hands over a permanently readable classical bit, that additional record must itself be charged.

**Dimension at the frontier.** For full access equality in the bounds forces $P_{ii}=\eta$ and all outside row sums $\rho-\eta$. The dropped distances vanish, so each move column is constant away from its diagonal and stay is constant. The common row sum then forces all off-diagonal entries equal. Equality in (2) forces correct label return with unit amplitude norm, hence pure programs. Their Gram matrix agrees with that of the root rows by equality in Cauchy–Schwarz. This matrix has diagonal one and constant off-diagonal entry strictly between zero and one below the threshold. It has rank $k$. Compress to the span and transport the measurement to prove sufficiency. With a binary source, dimension one would be constant and the two displayed vectors suffice. A **separately required perfect report of the binary value** forces the two classes into orthogonal program supports. Equation (2) applied to that report gives $D\ge 2ab/k^2$. Returning the label, copying the class into orthogonal states and conditionally omitting an outside axis achieves zero conversion error at that leakage.

## Several correlated Boolean answers

For a finite panel, partition the tasks by the **joint** value actually available before conversion. This includes history-dependent observations if their class is a deterministic function of the task in this experiment. Assume at least two classes $c$, sizes $n_c$ and weights $\lambda_c=n_c/k$. The following one-simplex optimization gives the exact joint price. It need not be evaluated for the binary and full-access cases above.

Let $\alpha_c=n_c\eta/\rho$. Define
$$
 f_c(b)=\begin{cases}
 1& b\le\alpha_c,\\
 \sqrt{\alpha_c b}+\sqrt{(1-\alpha_c)(1-b)}& b>\alpha_c.
 \end{cases}
 \qquad C=\max_{b_c\ge0,\ \sum b_c=1}\sum_c\lambda_c f_c(b_c).
$$
Then $D_{\min}=\rho(1-C^2)$. For $m$ equal classes the formula reduces to the full-access formula with $k$ replaced by $m$ and $\eta$ by $k\eta/m$.

**Proof.** Merge the POVM outcomes by class as before. A move row for class $c$ has own mass at most $\rho\alpha_c$ and outside mass at least $\rho(1-\alpha_c)$. First require total move probability exactly $\rho$ in every row. Write its vector of square roots as $\sqrt\rho\,x_c$ with $x_c$ nonnegative unit and $x_{cc}\le\sqrt{\alpha_c}$. Maximize the Euclidean norm of the mean of the $x_c$ by taking the largest inner product with a common unit vector $u_j=\sqrt{b_j}$. For fixed $u$ the best inner product on row $c$ is exactly $f_c(b_c)$, by Cauchy–Schwarz off coordinate $c$. Thus the best norm is $C$. Split each move outcome uniformly within its class. This can only cost at most $\eta$ on the true axis, and preserves all root distances. The preceding processor attains the price.

It remains to prove that the extra total-mass constraint loses nothing. First take $0<\eta<\rho/k$. At a maximizing $b$, every $b_c>\alpha_c$. Indeed some coordinate is strictly above its cap since the caps sum below one. Moving mass from such a coordinate to one at or below cap would increase the objective, since the latter has zero right derivative there. The optimal vectors therefore have
$$
 x_{cc}=\sqrt{\alpha_c},\qquad x_{cj}=u_j\sqrt{(1-\alpha_c)/(1-b_c)}\quad(j\ne c),\qquad
 \sum_c\lambda_c x_c=C u.
$$
Let $v^*_{cj}=\sqrt\rho\,x_{cj}$ and $v^*_{c0}=\sqrt{1-\rho}$ for stay, numbered 0 outside the class indices. Write $\bar v^*$ for the weighted mean. For arbitrary alternative root rows $v$, Cauchy–Schwarz separately on each coordinate gives
$$
 \|\bar v\|^2\le\sum_c\lambda_c\sum_j d_{cj} v_{cj}^2,\qquad
 d_{cj}=\bar v^*_j/v^*_{cj}.
$$
Use $d_{c0}=1$ even for $\rho=1$, by Jensen on the stay coordinate. Equality holds for $v^*$. On outside coordinates the common coefficient in row $c$ is $C\sqrt{(1-b_c)/(1-\alpha_c)}<1$. On its own coordinate the coefficient is greater than one, since each *other* row has $x_{dc}>u_c>\sqrt{\alpha_c}$. The allowed changes can only decrease own mass and increase outside mass, so each row's upper bound cannot improve. This proves optimality without assuming calibrated output mass on each program branch. The endpoint $\eta=0$ follows by continuity of the compact maximum and by direct attainment with the zero caps. At $\eta=\rho/k$ constant programming suffices.

For example $k=5$ and class sizes $(1,2,2)$ at zero error give $b=(7,1,1)/9$ by Cauchy–Schwarz on $\sum n_c\sqrt{1-b_c}$. This yields $C^2=18/25$ and price $7\rho/25$. Neither independent prices for the bits nor their raw count give this value.

## The Boolean input and its physical boundary

The [published six-axis twin](../../ground/peer/Action.md) gives a literal split. Use a contract with three tasks. The source at task 1 has frame E and at tasks 2 and 3 has frame U. This assignment to the three external Clifford labels is **specified for the experiment**. It is not a correspondence between the two algebras. With the published comparison form, the actual same-resident Boolean output $Y(16,32)$ is 0 on E and 12 on U. Reading against 1 yields $0,1,1$. The aggregate operator is identical. Both candidate frames separately meet every algebraic reuse test. A calculator that always uses E instead would be associative and deliver a constant. If this is the only source information, the constant-program bound applies regardless of the size of its receiver's memory.

Take $p=1/2,\ q=3/4,\ t=1$. With no distinguishing observation the minimum error is $1/12$. A genuine split permits exact conversion by retaining superpositions of a common stay label and group-specific omission labels. The protected cost $2/9$ requires coherent access to that split, with no compulsory permanent sharp copy. A required sharp retained answer raises the cost to $4/9$. Full task access lowers it to $1/6$ but attaining that lower cost needs program dimension three. The numerical answer at the wrong source can suffice for this conversion whenever it induces the same grouping. It proves nothing about historical attachment. If the distinction between equal-valued source and copy is itself the demanded task input, the partition must be recomputed on those histories.

This is a conditional theorem about a common consumer of genuinely acquired information. The CPTP channel, task correspondence, preparation of the protected reference and coherent control are extra experimental resources. F18 alone supplies none of them. We have not charged a logical or temporal issuer as part of the leakage. Neither branchwise accuracy, reversible environment reset nor independent certification of the control's physical wire follows from these error bounds.

## Check scope

Run `bash verify.sh` with Lean 4.36 and Python with SymPy. [Selector.lean](Selector.lean) checks nine declarations, including the rational normalized dual implying (1), the three-axis intersection and group inequalities, two polynomial distance lemmas, exact endpoint arithmetic and a Boolean selector. [checks.py](checks.py) checks the actual binary table, all cross-sector matrix sign signatures through nine axes, exact signed conversions, program ranks and leakage on the [listed fixtures](checks.json), and 104 rational row lower-bound checks. The general operator, variational, leakage and dimension proofs are written mathematics. The binary table check is algebraic. It does not execute a quantum source instrument in `.obl`.
