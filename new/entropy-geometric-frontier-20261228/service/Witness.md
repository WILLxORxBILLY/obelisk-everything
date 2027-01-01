# Terminal and temporal evidence in the same experiment

## A.1 What returns

The [pinned handoff](https://github.com/WILLxORxBILLY/obelisk-everything/blob/236709c22440870b68d6deb5b2673135c3f27af8/new/joint-acquisition-frontier/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md) and its [signed replay](peer.js) fix the comparison. Take slots 0 through 7 in order, starting with $(1,2,4,8)$ or $(14,13,11,7)$ followed by $(16,32,64,128)$. Retain the positive product of the first two in slot 8, then use the stipulated reversible silent addition by 64 to obtain 67. Ordinary refusal would leave 3. With actor slot first the five positive calls are

* E uses $(8,5),(0,1),(5,1),(1,2),(2,6)$ giving $(1,96,100,8,16,99,36,128,67)$.
* U uses $(8,5),(5,3),(3,6),(0,1),(5,1)$ giving $(14,96,11,100,16,99,36,128,67)$.

Keep the axes $(A,B,C,D,E)=(36,96,67,99,100)$ and use target $X$ in slot 7. [Report 39](../gate/Histories.md) derives the 44 legal successful words with two of each A through D and a refused E after four hits. Their signs split 28 and 16. A distinct first four restricts them to 16 split eight each. These numbers count alternatives. On the pinned pair the intermediate grades at attempts seven and eight are $(163,195)$ and $(196,164)$. An unchanged target between attempts four and five cannot certify the fifth request.

Write $\nu$ for the inversion bit of the successful word. Under the supplied signed lift the target returns as $(-1)^\theta X$ with $\theta=\nu$ on faithful service and $\theta=\nu\oplus f$ allowing one unobserved central insertion $f$. Actor orientations used twice cancel. Changing just one occurrence negates the result. With the ten-role terminal reference retain a genuine ordered child $W=XA$ of grade 164 before service. Then
$$
 W^{-1}X'A=(-1)^\theta .
$$
The nine-role temporal alternative samples the same signed section before and after service, obtaining $a,a\oplus\theta$. Their XOR is the identical answer given stable section, same target versions and no disturbance from reading. Without one bit surviving the gap two first values with a common second value require opposite answers. A hidden change of section acts as an extra fault. Neither an equal-grade child nor a copy with the correct displayed sign authenticates continuity. With independent witness drift $w$ and temporal drift $t$ the reports become $\theta\oplus w$ and $\theta\oplus t$. Agreement only tests $w=t$. Simultaneously flipping all three unknowns preserves both replies. One reference known stable removes this ambiguity.

The structural count before correction is $7+8+7=22$ using the separated opening and its actual inverse. Add birth and closure of W for 24. Add one refused request and a relative read separately. For a minus apply a direct central flip if authorized, or six H hits ABCABC, before discharging W and undoing the opening with signed inverses. The respective terminal worst cases are 25 and 30. In the temporal experiment add the section samples, retained control and its reset to the 22. [Native checks](native/Native.md) and [action counts](clock/Clock.md) price specific implementations. Reading, storing and delivering a sign are distinct. No operation here grants source custody or causes issue.

## A.2 Exact trade between a child and a temporal register

Generalize to $n$ outside slots independent modulo the stable actors, each hitting a stable actor. Their signed changes form $x\in\mathbb F_2^n$. This larger discrepancy contract allows arbitrary outside changes. On the preannounced gate only $x=\theta e_t$ is required. Do not infer a distribution on all $2^n$ vectors from that experiment. By [the terminal character theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c81cebcb7cc2a973c47df31e82aa25c7dcf1ac4c/new/correspondences/12/Sign.md), all invariant terminal products on the returned nine are blind to these changes. Each stable retained positive child supplies a row of a matrix $M$, an outside edge XOR or a singleton ground against a stable actor. Eliminate children in reverse order of creation. A product involving one earlier stable child adds at most a ground and two earlier children give no new discrepancy. This proves exhaustion in this menu.

Put $K=\ker M$. Differences are constant on each selected connected component and vanish on grounded components. If $C_1,\ldots,C_h$ are the ungrounded components, their indicators form a basis of $K$. A measured syndrome determines $x$ up to their span. For a requested parity bank $J$, define
$$
 v_j=\bigoplus_{i\in C_j} J_i,\qquad
 l=\operatorname{rank}(v_1,\ldots,v_h)
   =\operatorname{rank}\binom{M}{J}-\operatorname{rank}M ,
$$
where $J_i$ is column $i$. Precisely $l$ **additional bits across the temporal gap** are necessary and sufficient, assuming section samples, unrestricted binary processing, and an unrestricted initial orientation in each outside slot. If each sample reads one slot, exactly one before and one after in each component with $v_j\ne0$ suffice and are necessary in the worst case.

To prove necessity fix the final section vector and vary the initial vector by $k\in K$, changing the discrepancy by $k$ too. All stored children and current signs agree, but $Jx$ has $2^l$ different values. Initial sample addresses or control states surviving until the end count toward capacity. A component never sampled initially can be flipped this way. For final reads fix the initial vector and flip the final component. Without a final sample there no invariant comparison distinguishes it. Conversely choose a representative in each required component. The edge readings determine all other changes from these representative changes. Accumulate the initial sum of sample bits times $v_j$ in coordinates of their span. XOR the corresponding final sum and the known edge corrections. This proves the bounds even against nonlinear encoders. It charges neither a standalone physical realization of the samples nor cleanup of the delivered answer.

Let $G$ be the original outside hit graph. With at most $b$ such carried bits, the least simultaneous extra children for all of $J$ are
$$
 n-\max_{\dim L\le b}\ \max_{\mathcal F}|\mathcal F|,
 \qquad \bigoplus_{i\in C}J_i\in L\quad(C\in\mathcal F),
$$
where $\mathcal F$ consists of disjoint nonempty connected subsets of $G$. A component without ground saves at most one birth relative to grounding its vertices. Its label must belong to the same carried subspace as all the others. For attainment take spanning trees of the chosen sets and ground all remaining vertices. This proves both directions. Under a restricted support rerun the separation argument on possible differences. In particular the known slot-7 problem has exactly the two extremes of the handoff.

[All panels](hybrid.json) and [two independent calculations](hybrid.py) give 64 E and 256 U choices of distinct useful rows. They agree on the minimum for every one of the 67 possible parity banks and budgets zero to four. For E, six rank-two banks can cost four children with no temporal carry, two with one bit and zero with two. One carried bit can stand for more than one birth.

## A.3 What the read does to F09

Use attained counts. Let $R$ contain the addresses, grades, witness replies, timing or other fields the observer keeps. For each cell $y$ let $\mu_y(x)$ be relative counts there. Put $\chi_a(x)=(-1)^{a\cdot x}$ and $m_a(y)=\sum_x\mu_y(x)\chi_a(x)$. On real functions with product form given by averaging over this ledger, $P$ averages within cells and $T_a$ multiplies by $\chi_a$. Thus the original [F09](../marked/Arc.md) operator
$$
 D_a=PT_a(I-P)T_aP=L_a^*L_a,\qquad L_a=(I-P)T_aP
$$
acts on the cell by $1-m_a^2$. Its rank counts mixed cells and equals the minimum increase of the indicator span for repeated signed multiplication. Orthogonality, quarter turn of $(2P-I)T_a$, full scalar defect and one conditional bit coincide on a fair cell. None is a physical rotation of the grade roster.

On refining $R$ to $(R,Z)$, the reduction of the averaged defect is the mean squared change of conditional mean. For one cell split into two parts of sizes $s,t$ and means $u,v$, the **unnormalized** reduction is $st(u-v)^2/(s+t)$. The entropy reduction is conditional mutual information. Both vanish precisely when every attained subcell keeps that mean. These identities follow by expanding the square and by strict concavity of binary entropy. Applied to coarsening they give the exact price of discarding evidence.

Always sum over the **same ambient** $2^n$ parity questions. For the refinement above with conditional laws $\mu,\mu'$,
$$
 2^{-n}\sum_a E D_a=1-E\|\mu\|_2^2,\quad
 2^{-n}\sum_a E(D_a-D'_a)=E\|\mu'-\mu\|_2^2 .
$$
The coarse law is evaluated at the containing cell. Indeed the sum of $\chi_a(x)\chi_a(x')$ is zero for unequal vectors and $2^n$ otherwise. All signed means invert to the law. Defects alone forget signs, for example any translate has identical squared means.
On an affine syndrome fibre with $h$ remaining bits the maximum normalized defect is $1-2^{-h}$, and
$$
 H(X\mid y)=h-\mathrm{KL}_2(\mu_y\,\|\,\mathrm{Unif}(x_0+K)).
$$
Both maxima require uniformity on the whole fibre. Keeping $l$ further independent component comparisons then leaves $h-l$ hidden bits, reduces entropy by $l$ and reduces normalized defect by $(2^l-1)2^{-h}$. Under arbitrary counts use the preceding exact differences. If only $s$ vectors are attained the entropy ceiling on that support is $\log_2 s$ and the reusable character span has dimension $s$. Restrict character inversion to the support to see this. An independent row need not reveal anything on a restricted support.

## A.4 Reversible use

Conditioning on the delivered sign makes its own prediction loss zero. If concealed by repair, the signed sample must still exist somewhere to be scored. In a closed implementation repairing arbitrary discrepancies on the same grade bank maps many inputs to one output. Conditional on a retained record, omitted registers must distinguish every preimage required to be reversible. The largest such fibre is the exact state count in an unrestricted finite coding model. Index locally to attain it. A clean all-zero repair with syndrome alone therefore needs $2^h$ residual states on unrestricted inputs. If the entire $J$ answer is also delivered, this drops to $2^{h-l}$. Coarsening the record can increase this cost. These counts concern closing the full discrepancy.

A corrected sign with the discrepancy no longer in the bank cannot be reversibly forgotten on both fault branches of the same word. One bit must leave or survive, unless an independent reversible path still supplies it. For $m$ independently variable final fault choices with the same ordinary transcript, preserving ordered answers needs $2^m$ alternatives. The cumulative parity needs just two if that alone is the task, but the other distinctions cannot be deleted in a closed reversible realization. If every permitted grade, sign, report and delivery is identical under a source substitution, no amount of this memory proves identity. A binding between the issued and returned occurrence is still a premise.
