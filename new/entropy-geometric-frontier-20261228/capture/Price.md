# The loss, fidelity and entropy region

[Report 30](README.md) · [Exact controls](price.py) · [Data](price.json) · [Native contact](native/Native.md)

## 1. One causal cut

Every formula specifies a recipient. Condition on the actual start and intervention contract. Use the [full transcript budget](../receipt/Budget.md) separately for command choice, address, realized delay, actual response, completion and retained evidence. A private instruction, a trusted indication that its intended site really moved, a report of the returned bit and a permanent receipt are distinct fields. If selection is based on unobserved state, its likelihood enters before the answer. When doing counterfactual tests each setting must be applied to the same parent input. [All selected settings can otherwise pass](../receipt/Closure.md) when the interventional tests disagree.

For an old record $R$, let $P_R$ be conditional projection, $T$ sign multiplication, $m_R=E[X\mid R]$. Then $D_R=P_RT(I-P_R)TP_R$ is multiplication by $1-m_R^2$ on visible coefficients. Denote its mean by $U_R$. At fixed law and fixed target a specified future service requires distinguishing its operational alternatives $J$. Include guards and required restoration. With full appendable scripts take the joint response vector. Two inputs may be identified only if the required outputs coincide. This is the attained-fibre algorithm. A comparison can implement this partition only with access to its determining data.

If the service must decode from the retained record alone, the least observation retaining $R$ is $K=(R,J)$. Every sufficient record $Z$ refining $R$ obeys
$$
 U_R-U_Z=\underbrace{E(m_K-m_R)^2}_{\text{mandatory}}+
            \underbrace{E(m_Z-m_K)^2}_{\text{additional}}.
$$
The first operator difference is $P_RT(P_K-P_R)TP_R$. Its expectation on the constant vector is the mandatory charge. Conditional sign entropy drops by $I(X;J\mid R)+I(X;Z\mid K)$, in bits. Orthogonality and the probability chain rule prove the identities. Each pair of corresponding terms vanishes together. The smallest additional Shannon label cost given $R$ is $H(J\mid R)$ and the smallest shared fixed alphabet size is the largest number of required classes at a given $R$, by local enumeration. These are cut prices only. A claimed label supplied without the physical distinction fails to authenticate $J$.

If $R$ already attains either constrained maximum, any refinement still attaining it must keep $m_R$ unchanged. The required squared magnitudes are fixed per name, so the total squared gain vanishes. Conversely unchanged predictions suffice. Thus the least loss is zero exactly when the new target is conditionally independent of this sign given the existing record. On an optimal 256-word cell the exact nonzero deterministic gap is [proved in Lean](lean/Lean.md). Taking all other cells untouched, separating 66 agreements and five errors costs $1/31634964480$ in whole-packet variance. [The file](price.json) lists an actual attaining subset of raw words at address zero. With raw flags and the name gate it can be issued by XOR of 71 disjoint nine-literal products inside that address, at most $71\cdot8+1$ binary products with constants and the gate, followed by a separately installed contact. This is an upper bound on selection. The [actual linear turns](Rig.md) have different constraints.

## 2. The entire balanced site region

All 129 deterministic choices in the apparatus have the same program shape. At each active name the site $G=\pm1$ is balanced, oriented to give $E[X\mid G]=bG$ with $b=1-n/128$. The active share $a=4/147$, depth $d=6/7$ and all 286 individual flat names stay fixed. Assume honest completion in these population calculations. Omission controls concern the ability to detect failure. A failure probability would be another input.

Let $Y$ be any further channel **from the captured site alone** on active names. Write $z=E[G\mid Y]$, $t=Ez^2$, $u=E|z|$, and $f(x)=h_2((1+\sqrt x)/2)$. Use the same channel at all addresses. The following is the exact region over finite channels:
$$
 \begin{aligned}
 E z&=0,\qquad u^2\le t\le u,\qquad
 \epsilon_{\rm site}=(1-u)/2,\\
 U&=a(1-b^2t),\quad r^2=d^2+U,\quad S=f(r^2),\\
 C&=aE f(b^2z^2),\quad I(G;Y)=1-E f(z^2).
 \end{aligned}
$$
The information and error are conditional on activity. The entire distribution of $D$ on the retained cells is zero on flats and $1-b^2z^2$ on active outputs. This follows by conditioning twice. The error is the Bayes site decision error, using the more probable sign on each receipt. Every finite mean-zero distribution on $[-1,1]$ works. Send label $y$ with probability $p_y(1+gz_y)$ given site $g$. Nonnegativity, normalization and the posterior follow directly. For given $u$, mix magnitudes constant $u$ with magnitudes zero or one of mean $u$, and orient symmetrically. This fills the claimed interval for $t$. The equations with the distribution retained describe joint achievability, even where separate scalar bounds cannot all be tight at once.

At fixed $t$ the sharp bounds are
$$
 a[1-t+t f(b^2)]\le C\le a f(b^2t),\qquad
 1-f(t)\le I(G;Y)\le t .
$$
The chord and Jensen inequalities prove both. Revealing the site with probability $t$ and otherwise erasing it attains the first and last. A symmetric binary channel of reliability $\sqrt t$ attains both other ends. Strict concavity gives the equality magnitudes, apart from degenerate constant objectives. These concern information in the receipt. A user unable to lose a single service must demand $t=1$ regardless of how close another point lies to equilibrium.

If the allowed site error is at most $\epsilon\le1/2$, put $u_0=1-2\epsilon$. With arbitrary private stochastic recoding, the sharp maximum of $S+C$ occurs at
$$
 b_{\rm eff}=\operatorname{clamp}\left(\sqrt{\frac{d^2+a}{1+a}},\,bu_0,\,b\right).
$$
Indeed at fixed $t$ take constant magnitude. For $x=b^2t$ differentiate $f(d^2+a-ax)+a f(x)$ to get $a[f'(x)-f'(d^2+a-ax)]$. Its unique interior optimum equates the arguments. Every $x$ from $b^2u_0^2$ to $b^2$ is realized by the binary channel. Handle $b=0$ directly. An exact answer to the original sign can be softened to the weighted optimum only by accepting enough uncertainty about that site. This differs from building a different physical site and authenticating **that** site perfectly.

## 3. Sharp charge under arbitrary recoding

Before conditioning on the name, consider the merger of a balanced opposite flat pair $B$ with one active address $A$. The site receipt is idle on both flats and has separate active outputs. Fix the test sign. Demand robustness under every recoding of this receipt, including questions that pool the idle symbol with selected output labels. Let $s=2/294$, $w=1/294$. A group containing idle and active subset $E$ adds, after weighting by its probability, exactly
$$
 L(E)=\frac{sw b^2}{p(s+wp)}\left(\sum_{y\in E} p_y z_y\right)^2,
 \qquad p=\Pr(E\mid A).
$$
The value is zero for $p=0$. Other groups are vacuous. This is the original merge formula applied after the recoding. Binary subset questions attain the worst such cost. Here a recoding is a deterministic function of the receipt. A stochastic recoding has a different bound.

One of the strictly positive and strictly negative sets of $z$ has probability at most $1/2$ and both have absolute signed sum $u/2$ when $u>0$. Therefore
$$
 \max_E L(E)\ \ge\ \frac{sw}{2s+w} b^2 u^2=\frac{a b^2 u^2}{20}.
$$
A symmetric binary receipt attains equality. Its gain about the sign on the full retained names is $ab^2u^2$, exactly **twenty times** the worst added merger cost on this pair. For arbitrary channels the gain is $ab^2t$ and the two numbers need not be proportional. This sharp lower bound simultaneously attains the least site information $1-f(u^2)$ at the given reliability, by Jensen. At exact site fidelity $u=1$ the same merger price is compulsory. The [checks](price.log) include all 784 three-output paired rows on denominator six.

**If fresh randomization is permitted**, the worst recoding has another exact formula. Separate each output by its incoming active label, splitting its idle mass in proportion to active mass. This preserves the idle-to-active ratio and only increases the score by Jensen on the squared means. For each active label, combine the resulting pieces by concavity of $xy/(x+y)$, with identical bias. Thus it suffices to retain all active labels and distribute idle mass $s$ among them. Put $w_i=wp_i$. Differentiating $s_i w_i z_i^2/(s_i+w_i)$ gives $w_i^2 z_i^2/(s_i+w_i)^2$. The maximizing allocation and loss, unless all biases vanish, are
$$
 s_i=w_i(|z_i|/\lambda-1)_+,\qquad
 \sum_i s_i=s,\qquad
 L_{\max}=b^2\sum_i w_i|z_i|(|z_i|-\lambda)_+ .
$$
The unique positive threshold equalizes the derivatives on used labels and dominates them elsewhere, proving optimality by concavity. Proportional idle allocation already gives $sw b^2t/(s+w)$, sharp at constant magnitude. Thus the sharp universal factor at fixed reliability changes from $a/20$ to $a/12$ multiplying $b^2u^2$. Neither extra randomness nor a stochastic merge is implicit in the earlier deterministic test.

Zero at this sign and zero after all words are different demands. Even $b=0$ can hide a delayed distinction. By the [posterior theorem](../receipt/Closure.md), under the full rank-three bank with connected flat comparisons, every binary recoding passes every merger exactly for kernels constant within each of the active and flat blocks. The four-pulse device always leaves activity distinguishable under honest operation. Just keeping this bit passes that test, but cannot route the two sites. Requiring the original crossing on every posterior as well forces word independence. None of these conditional properties is imposed by actuation.

## 4. Irrational equilibrium has a different memory obstruction

The same two-slot apparatus realizes the continuous optimum in distribution by an extra private setting. Put
$$
 \eta=\tfrac12(1-\sqrt{112/151}),\quad j_*=256\eta.
$$
Select $n=17$ or $18$ independently of the start with probabilities $18-j_*$ and $j_*-17$. Reveal only the actual completed site. Its active error rate is $\eta$ and $r^2=112/151$. A finite uniform batch cannot give these probabilities exactly. Revealing the setting changes the objective. In fact **no additional nontrivial deterministic evidence inside a site cell is compatible with the weighted maximum** for this experiment with only these two hidden settings.

To see this, choose any refinement event inside a fixed active name and site. Let $n_1,n_2$ be its sizes among the 256 inputs per setting and $q_1,q_2$ the numbers of disagreements, bounded by 17 and 18 respectively. Write $N=18n_1-17n_2$, $Q=18q_1-17q_2$ and $\Delta n=n_2-n_1$, $\Delta q=q_2-q_1$. A free refinement must obey
$$
 Q+256\eta\Delta q=\eta(N+256\eta\Delta n).
$$
Since $\eta$ is irrational and $\eta^2=\eta-39/604$, this forces $Q=-2496\Delta n/151$ and $256\Delta q=N+256\Delta n$. Now $|Q|\le306$ and $151$ is coprime to $2496$. Hence $\Delta n=0$. The second equation forces the common size to be a multiple of 256. Thus only the empty or full cell works. The [exact check](price.py) also tests all 66,049 size pairs. This proof permits a refinement depending on the hidden setting itself. Independent new randomness would change the trial space.

In contrast a counted optimum admits a new deterministic split of 119 agreements and nine errors inside each 256-word orientation. Only in the stated irrational experiment must every such split change the sign prediction. In that experiment the second consecutive capture of the same installed setting must split a cell, since otherwise the balanced binary labels would evolve by identity or swap on each 512-cycle, contradicting rank 259. A transported repeat can be constant on the old site.

Lastly transfer one of the original 150,528 units from positive flat 1 to positive flat 0. This changes no displayed sign score at any setting. The original crossing survives. The pair with flat 269 now has bias $1/1025$. Even with no site data its merger costs $1/463174950$. At the deterministic optimum recoding idle with either active polarity now gives distinct losses [computed exactly](price.log). Thus even the entire curve of sign and spectral entropies does not determine the robust merger cost.
