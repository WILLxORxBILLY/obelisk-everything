# What an observer can recover across clocks

## 1. A common linear test before normalization

Use columns of masses. An edge can be a transition with its hidden phase, a whole selected block, or a finite path with a receipt. Keep enough of the description that each requested quantity is an additive total over these objects. A path law and its one-edge histogram may answer different questions.

Suppose the possible masses are $w\ge0$ satisfying $Aw=b$, with a strictly positive feasible $w_*$ on the surviving support. Include normalization and any prescribed flow conservation in $A$. Restrict to this full affine family. Let $Z$ span $\ker A$ by columns. For exposure $T$ and reward $Y$, both rows on these objects, let $c=Yw_*/Tw_*$ with $Tw_*>0$. Then
$$
\text{all defined observations equal }c
\quad\Longleftrightarrow\quad
(Y-cT)Z=0 .
$$
Subtract $cTw$ to prove sufficiency. For necessity perturb $w_*$ both ways in each direction. Possible zero denominators require their own availability test. On a smaller family this criterion still suffices, and using the actual span of feasible differences with positive exposure restores necessity.

For the [Blueprint split graph](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afdf646838a887b51d47c240601bdad01da5d24e/new/blueprint-memory/graph/OBSERVABLE.md#L8-L41) the columns are alternating cycles. On a directed stationary flow with only conservation and normalization they are differences of normalized circulations. There $(Y-cT)_e$ must be a potential difference on every surviving edge. Indeed the row is in the span of the incidence rows and the constant, and evaluation on $w_*$ kills the constant. The same fact follows by summing around every directed cycle. For linear totals $F$ the exact number of additional unrestricted linear measurements is $\operatorname{rank}(FZ)$ by the [kernel test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afdf646838a887b51d47c240601bdad01da5d24e/new/blueprint-memory/graph/OBSERVABLE.md#L56-L75).

For a clock changed by positive factors $d_e$ with the same local read $f_e$, take $T_e=d_e$, $Y_e=d_e f_e$. In [Blueprint's exact square](synced/records.json), stationary edge masses are $((u,4-u),(4-u,u))/8$ for $0\le u\le4$. Every row and column margin is uniform. Give edge $00$ double duration and each other edge one unit. The first vertex now occupies $(4+u)/(8+u)$. The missing direction is one cycle, even with detailed balance and unchanged margins. For example $u=1,3$ both have full support.

The [whole-record quotient](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afdf646838a887b51d47c240601bdad01da5d24e/new/blueprint-memory/REPORT-01.md#L38-L68) requires agreement for every legal suffix in the chosen output convention. Apply the row test to every requested plan, including branch masses whenever they are observations. Adding a duration question can refine that quotient. This test applies to mass. Force on legal zero-weight witnesses needs separate support information.

## 2. The move receipt and the original compression defect

In the [passive service experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/65d657a7bc8a9b8d0fe5a093a2ea88cd8d0d67e3/new/hidden-return/02/REPORT-02.md#L187-L198), write the initial sign as $X$ and the final sign as $X_t=X(-1)^{L_t}$ for the accumulated move parity $L_t$. Give $X$ equal prior odds and observe $O=(J,X_t)$ where $J$ is a receipt. Suppress the other cuts, or fix their pullback. No random table prior from the other branch is needed.

For **any** such binary input channel set $m=E[X\mid O]$ and $w=\operatorname{TV}(\mathcal L(O\mid X=1),\mathcal L(O\mid X=-1))$. The half-difference of the two rows is the output mass times $m$. Hence $w=E|m|$. The [December signed defect](../fork/README.md#L29-L53) uses $P=E[\cdot\mid O]$, $T=M_X$ and $D=PT(I-P)TP$. Its mean $U_O=\langle 1,D1\rangle=1-E m^2$ obeys the sharp bounds
$$
1-w\le U_O\le1-w^2,\qquad
1-w\le H(X\mid O)\le h_2((1-w)/2).
$$
Use $m^2\le|m|$, Jensen's inequality and the endpoint chord of binary entropy as a function of $|m|$. Both lower bounds require $|m|\in\{0,1\}$ almost surely. Both upper bounds require constant $|m|$. The conditional redraw $X\to O\to X'$ has contrast multiplier $E m^2$, since $E[XX']=E m^2$ and both signs have zero mean.

**Opposite extrema on the identical physical preparation.** At one fixed varying name take independent guest attempts with hit probability $p$, fair matched signs and a perfect intervention. The categories miss, agree, move have probabilities $1-p,p/2,p/2$ independently of the starting sign. Thus $(J,L_t)$ is independent of $X$ for receipts of those categories. The posterior magnitude is $|E[(-1)^{L_t}\mid J]|$.

* Erasing all receipts gives constant magnitude $w=(1-p)^t$.
* Keeping every match flag gives magnitude one on no hit and zero otherwise. The mean is the same $w$.
* Keeping move parity gives unit magnitude even with a hit.

The first two protocols have identical transmission and attain opposite extrema for both the defect and conditional entropy. For $p=1/294$ at one tick the defects are $587/86436$ and $1/294$. This sign channel is distinct from the original packet comparison conditioned on a name. The time index, success probability and a single transmission coefficient do not determine all these operators.

## 3. Which hidden phases preserve a parity signal?

Let $P^+_{xy},P^-_{xy}$ be the joint probabilities from phase $x$ of reaching $y$ with sign unchanged or reversed. Assume independence of the absolute sign. Define $P=P^++P^-$ and $C=P^+-P^-$. For initial phase law $\nu$ independent of the fair sign, erased transmission at step $t$ is $|\nu C^t\mathbf1|$, by multiplying signed edge weights. With receipts on edges use matrices $C_j$ split by the observed letter $j$. For a full receipt word $v$ multiply the matrices in order. Sum these products within each reported bin to obtain $C_B$. Then
$$
w=\sum_B|\nu C_B\mathbf1|.
$$
The same formula works on finite stopped paths by summing the appropriate products. At an unbounded almost surely finite stop, absolute convergence follows by domination by the total stopped path mass.

A single multiplier works on **all signed phase differences** $\eta$, in the sense $\sum_B|\eta C_B\mathbf1|=w|\eta\mathbf1|$, exactly when each $C_B\mathbf1$ is constant across starting phases. Test differences of two point masses for necessity. This is the quotient test on the forgotten phase. Two phases suffice for failure. When the transition depends on the absolute sign, retain both signs in the full state and compare the two output rows directly as in section 2.

**Exact long-time obstruction.** Suppose $P$ is finite, irreducible and aperiodic with stationary law $\pi$. Erased transmission decays exponentially from every initial phase law unless there are signs $d_x$ and $\epsilon$ such that each positive edge from $x$ to $y$ has sign $\epsilon d_xd_y$. In that exceptional case the stationary-start transmission tends to $(\sum_x\pi_xd_x)^2$, which can itself vanish.

Indeed $|C|\le P$ entrywise implies spectral radius at most one. At a unit-modulus eigenvalue $\zeta$, take an eigenvector of maximum modulus one. Equality in the triangle inequality propagates that modulus by irreducibility. On every edge of sign $\sigma$ one has $\sigma v_y=\zeta v_x$. Along every closed walk of length $l$ this implies $\zeta^{2l}=1$. The gcd of the lengths is one, so $\zeta=\pm1$. Fixing the common phase leaves a sign vector $d$. Conversely the displayed rule gives $C=\epsilon\,\operatorname{diag}(d)P\operatorname{diag}(d)$. Convergence of $P^t$ gives the claimed limit after taking absolute values. If the spectral radius is below one, powers are bounded by a constant times any strictly larger geometric factor below one.

## 4. A reversible phase law and a clock change

Use the same independent guests. On disagreement pivot with probabilities $1$ and $1/2$ in phases zero and one respectively. Switch phase precisely on a pivot. The probabilistic choice is supplied. The sign reversal is the existing effective turn. This is a statistical transition model with detailed balance. A closed deterministic realization of its random inputs is a separate question.

For $0<p\le1$ the two phase transition rates are $a=p/2,b=p/4$, with stationary weights $(b,a)/(a+b)=(1/3,2/3)$. The two lifted moves $(x,X)\to(1-x,-X)$ balance in both directions at fair independent initial sign. The product $(-1)^xX$ is conserved. The stationary move rate $p/3$ equals that of a memoryless pivot with probability $2/3$ on disagreement. The one-step erased coefficients agree. At every $t\ge2$ the two-phase value is strictly larger.
$$
w_{\rm phase}=\frac19+\frac89(1-3p/4)^t,\qquad
w_{\rm iid}=(1-2p/3)^t .
$$
The first follows by splitting $d=(1,-1)$ into its stationary mean and its centred eigenvector. Strict Jensen proves the difference. Two phases are minimal within homogeneous sign-independent channels with fresh randomness, since one phase has scalar $C$.

Now retain a step at phase $x$ with probability $h_x>0$ up to one, otherwise take a neutral holding tick. This supplied clock gives $P'=I-H+HP$ for $H=\operatorname{diag}(h)$. Its stationary law is proportional to $\pi_x/h_x$ by substitution. The positive eigenvalue twist $\epsilon=1$ survives, since the new loops are neutral. For $(h_0,h_1)=(1/2,1)$ the stationary law is uniform and transmission is $(1-p/2)^t$. For $(1,1/2)$ the weights are $(1/5,4/5)$ and the limiting transmission is $9/25$. The same moving edges preserve a sign exactly while a clock alone can erase its stationary public contrast. [Exact traces](synced/transport.csv)

## 5. Selection and execution in the Beal experiment

The [F18 preparation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/801e1d9b895eecebf33db5cee5fd781fbf7804db/new/open-exploration-20261228/beal/Experiment.md#L13-L23) samples a request count $T$ independently of the actors. Even a silent turn consumes one request. Under fresh repeated blocks, the [execution clock](https://github.com/WILLxORxBILLY/obelisk-everything/blob/801e1d9b895eecebf33db5cee5fd781fbf7804db/new/open-exploration-20261228/beal/predictive/Clock.md#L36-L42) includes one delimiter per block for predicting requests. Equal stationary frequencies for ages and remaining counts follow by counting visits, despite their different access to the draw.

For two positive pairs we used the [reported support](https://github.com/WILLxORxBILLY/obelisk-everything/blob/801e1d9b895eecebf33db5cee5fd781fbf7804db/new/open-exploration-20261228/beal/Certificates.py#L5-L8) $T=0,2,3$. Enumerating all sixteen actor turns and solving for the conditional target gives selection weights $(3,24,64)/91$. Multiplying by $T$ and dividing by $E T=240/91$ gives weights $(0,1,4)/5$ among requested turns. Including delimiters, the stationary ages $0,1,2,3$ have probabilities $(91,88,88,64)/331$.

Write $L_j$ for the law of the intersection dimension after $j$ requests. The terminal law $E L_T=(3,3,1)/7$ differs from the execution law just after a typical requested turn, $E[\sum_{j=1}^T L_j]/E T=(21,45,14)/80$. This calculation uses independence of the count and actors. For adaptive stopping use the actual joint path distribution. A selector, a duration and a successful terminal observation answer different questions even on a single fully specified process.

## 6. Verification boundary

[Exact checks](sync.py) · [Output](sync.log). Run `python3 -I sync.py | diff -u sync.log -` here. Add `--git` to compare the archived bytes against the three exact source objects when fetched. The [receipt rows](synced/receipts.csv), [Blueprint examples](synced/records.json) and [Beal census](synced/certificates.log) are byte copies. The checks independently compute all 35 receipt rows and their defects, the small Blueprint examples and the two-pair Beal law and census entry. Other rows in the imported census and the Blueprint menu minima are untouched source evidence. The long-time and general quotient arguments above are written proofs.
