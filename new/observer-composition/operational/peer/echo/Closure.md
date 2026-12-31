# The information price of closing a display

[Report 26](README.md) · [Exact controls](meridian.py) · [Lean](lean/Lean.md) · [Packet data](packet.json)

## 1. One intrinsic refinement relative to a menu

Specify a finite set of possible starts, the retained record $R$, the allowed letters and required answers including any public refusals. This is the [Obelisk test](../../../algorithm-20261223/ALGORITHM.md) applied to the actual request. First take total permutations. Work with real functions on these cases and the unital algebra $\mathcal A$ of the display. Put $J_af=f\circ G_a$ for action pullback and $P$ for conditional expectation onto $\mathcal A$ with *any* strictly positive weights. Iterate
$$
 \boxed{\mathcal A_{n+1}=\operatorname{Alg}\big(\mathcal A_n,
 \ \operatorname{im}((I-P_n)J_aP_n): a\ \text{admitted}\big).}
$$
Here $P_n$ is the projection onto the current algebra. This is an exact way of adjoining the directions lost on a step. It adds precisely the functions $J_af$ for $f\in\mathcal A_n$ modulo known functions. Products are necessary because two tests may be run on the same possible origin. They need not be available jointly as a physical measurement.

By induction the cells after $n$ steps are the equality classes of the complete answer rows through length $n$. On a finite set their indicator functions are obtained by multiplying individual answer indicators. A strict step splits a cell, so stabilization takes at most the number of starts minus the number of old labels in strict steps. The final algebra is unique, independent of all positive weights and the least updating refinement. Its states are the attained future rows. Finiteness and surjectivity of each letter imply a permutation of those rows. The exact supplementary alphabet size is the largest number of distinct rows over any old label, by separate indexing inside that label. These last facts are [formalized in Report 25](../action/lean/Scope.md). A device restricted to chosen actuators must still implement the quotient.

This is a canonical **action-dependent** refinement. For any chosen sign the induced path in the December chart has fixed axial height and nonincreasing squared radius. [Appendix A](Meridian.md) gives its exact area loss at every cut. The chart by itself does not specify which pulled comparison each letter supplies. With zero weights include all possible cases in the equality test separately. An undefined letter with observable refusal can be totalized with a failure label, including the guard in the required answers. The resulting quotient need not be a permutation. If availability is a promise with no refusal test, the questions on comparable pairs change.

## 2. Comparison geometry gives a closed form

Let $B_0$ be a separated alternating comparison on binary profiles in $N$ dimensions. Start with comparison span $U_0$. For fixed total linear reversible words take
$$
 W=\operatorname{span}\{G_w^\dagger u : u\in U_0,\ w\text{ admitted}\}
$$
using the incidence adjoint. This works for a set of complete scripts as a static question and for a concatenation-closed menu as a reusable one. In the latter case the comparison record on $W$ gives exactly the final partition. For individual total turns the adjoint sends $u$ to $u+B_0(u,a)a$. Thus add each actor meeting the current span. Equivalently take the connected components of the bank's incidence graph containing any actor meeting $U_0$, and span them with $U_0$. Induction along a path proves equality. Short algebraic dependencies can cause a new test to be determined on the restricted support even earlier. A fixed composite is one letter if intermediate observations are unavailable.

With the full bank and a nonzero span this gives the whole separated space. In fact **every** invariant partition on the nonzero profiles is trivial or discrete. To see this, isometries carry any ordered distinct pair to any other with the same comparison, by extension of their matching partial bases using the [two-turn procedure](../action/Control.md#5-the-actual-fixed-word-construction). They are therefore available as total words. Identifying one pair identifies the edges of an entire comparison type. Hit edges connect all nonzero vertices since two independent silent vertices have a joint hit. Silent edges in dimension at least four connect the ends of each hit via a nonzero common orthogonal vector. In dimension two only hit edges occur. This proves the assertion without linearity of the proposed partition.

The smallest failure of individual spectral data for a **nonzero comparison seed and two distinct nonstable individual actors per menu** is at rank four. Pair adjacent bits. Keep probe 1 and take actors $(2,3)$ or $(2,6)$. Each has exactly the same individual transition counts, including the actuator sign conditional on either old label. Both first-step action defects agree as matrices. The first bank closes at dimension two, the second at three. The first answers are related by the known comparison with 1. The second answers have an extra independent direction. Rank two already reaches the whole space with one nonstable actor. The [guard control](native/Native.md) is different. Actor 4 leaves the comparison with 1 unchanged on every total call. Inputs 1 and 8 have that same reading, but the latter alone permits a hit.

## 3. The exact gap between information and common choice

Fix one attained old cell, a law $\mu$ with exactly that support $S$, and its affine hull $F=x_0+K$ of dimension $k$, avoiding zero. Allow the full separated bank for counting common effective actors, independently of the smaller bank being executed. Every common actor annihilates $K$ and pairs to one with $x_0$. Thus $q=2^{N-1-k}$ by [Relational Origin 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6333ecd0/new/relational-origin/REPORT-12.md) applied to the hull. When the hull contains zero, $q=0$ and log ratios are undefined. In particular the punctured zero label needs separate treatment.

Let $Y$ be all newly required **linear comparisons**, with redundant coordinates removed on $F$. Their rank is
$$
 l=\dim W-\dim(W\cap K^\perp).
$$
Thus $l=\dim W-\dim U_0$ on a whole affine fibre of the original comparisons. At output $y$ let $k_y$ be the affine dimension of supported origins there, $q_y$ their common count, and $e_y=k-l-k_y\ge0$. The exact conditional information in the response is $I=H(Y)$. Define the mean log growth in common choice as $G=E\log_2(q_Y/q)$. Then
$$
 \boxed{\begin{aligned}
 I&=l-D_{\rm KL}(\mu_Y\Vert{\rm Unif}_l),\\
 G&=l+E e_Y,\\
 G-I&=D_{\rm KL}(\mu_Y\Vert{\rm Unif}_l)+E e_Y.
 \end{aligned}}
$$
Indeed projection of $F$ has $2^l$ labels and its full cuts have dimension $k-l$. The KL term charges both bias and unoccupied labels. A cell can lose further affine dimensions even if no output is missing. The supplementary alphabet is exactly $|\operatorname{supp}\mu_Y|$ here. Averaging uses the old label law, while worst-case storage takes the maximum.

This gives the **largest equality class for each linear experiment**. All new labels must be equally represented, and each supported child must span the full corresponding affine cut. Neither condition alone suffices. Bias the two ends of a line for the first failure. For the second take four independent profiles at rank four uniformly and divide them into two equal pairs with one comparison. Then $k=3,l=1,k_y=1$ and $I=1,G=2$. All child hulls avoid zero. Already three independent profiles with weights $1/2,1/4,1/4$ and a cut isolating the first give $I=1,G=3/2$. Two points cannot have a further rank deficiency. Rank four is the smallest separated space with a common hit for three points. For nonlinear partitions without the linear cut hypothesis, the hull entropy identity still yields $G-I$ as the decrease of the KL deficit to the uniform hull, which can be negative. Partition a uniform binary three-flat away from zero into the origin of its local coordinates and its three unit vectors versus their complement. Both cells still span the three-flat. Then $G=0,I=1$.

## 4. When entropy, area and common action have the same price

On each old cell and for every character $\chi_a(Y)=(-1)^{a\cdot Y}$ write $m_a=E\chi_a$, $\delta_a=1-m_a^2$. After adjoining $Y$ the sign is decided. Each local December annulus therefore sweeps exactly $\pi\delta_a$. By character cancellation
$$
 2^{-l}\sum_a\delta_a=1-\sum_y\mu_Y(y)^2 .
$$
Simultaneous maximal area for all nonzero $a$ is equivalent to uniform $Y$ by inversion, hence $I=l$. On an affine-uniform origin, any $l$ independent new comparisons attain this maximum and every child is affine-uniform, so $G=I=l$. Exactly $k-l$ jointly fair independent comparison bits can still be hidden given $Y$, by completing the basis of tests on $K$. For an arbitrary posterior the exact criterion on any proposed subspace of further readings is that each nonzero character be balanced on **each** attained child. Equivalently its nonzero vectors avoid the union of the conditional Fourier supports. This is necessary and sufficient for joint uniformity, with the size bound from the least supported child. For invisibility under additional scripts impose it also on their pullbacks. The [packet construction](Packet.md) realizes the bound on the specified residues.

There is a global rigidity theorem. The equality $G=I$ for **every individual comparison** already forces $\mu$ uniform on $F$. Indeed each nonconstant comparison must be balanced. These are all nonconstant affine characters of the hull, so inversion proves uniformity. The converse holds for every linear bank.

**The fourth return is an area-weighted certificate of exactly this rigidity.** For each test $a$ of the whole comparison bank write $G_a,I_a$ for its one-cut prices, and $e_a$ for its mean additional rank loss as in section 3. Use an arithmetic bank average, including zero. Let $\bar b_j=E_a[\delta_a m_a^j]$ now for this full bank. Then
$$
 \boxed{ E_a[\delta_a(G_a-I_a)]
 =E_a[\delta_a e_a]+\sum_{j\ge1}\frac{\bar b_{2j}}{2j(2j-1)\ln2}
 \ \ge\ \frac{\bar b_2}{2\ln2}. }
$$
For a nonconstant cut substitute $G_a=1+e_a$, $I_a=g(m_a)$ and expand $1-g$. Constant cuts vanish after area weighting. The series converges even at the endpoints. The coefficient is sharp by giving a line masses $(1\pm\epsilon)/2$ and taking $\epsilon$ to zero. The average is zero exactly for an affine-uniform posterior. In fact $\bar b_2=\bar W$ is collision probability minus the fourth XOR sum as in [Report 25](../action/origin/Origin.md). This arithmetic identity supplies no rule for the frequency of the actors. Under *any* linear disclosure the exact potential consumed is
$$
 G-I=D_{\rm KL}(\mu\Vert{\rm Unif}(F))
       -E D_{\rm KL}(\mu(\cdot\mid Y)\Vert{\rm Unif}(F_Y)),
$$
where $F_Y$ is the child hull. This follows by subtracting the two hull entropy identities. It telescopes along every nested refinement. A posterior may spend many dimensions to disclose one bit.

## 5. What must be added to a marginal invariant?

For a given linear display take the joint conditional means indexed by the quotient comparisons on the old hull. Their inverse Walsh transform gives the probability of each future label, including its support. Together with the child hull dimensions this suffices for every price above. If working from the **full named** comparison means on each old cell, inversion on the actual origin space also gives those child dimensions. Naming actual actors requires the child hulls themselves. Recovering an entire origin requires distinguishing its points. A law of actor selection would be yet another datum.

No list of just proper marginal tests suffices in general. Tilt a uniform binary answer law by $1+\epsilon\chi_a$ for one omitted nonconstant character and $0<|\epsilon|<1$. It changes entropy and preserves all other character means. On the original packet masks $2,4,6$ and $2,4,7$ give equal one- and two-command laws even jointly with the initial sign. In the first triple their XOR is zero, in the second it is sign. Closure dimensions differ by one and only the former preserves the counted crossing. More generally XOR constraints of arbitrary order work in a sufficiently large cube. Even the exact joint label law alone does not give $G$, as the uniform pair cut in section 3 compared to a uniform affine flat shows. In a fixed ambient space with fixed parent dimension three, compare the independent four-point cut there to the same fair cut on a whole three-flat.

Thus a spectrum alone cannot answer all questions. For **paired** turn spectra an even sharper loss of information is available. On the abstract weighted exchange tables in [Appendix D](lean/Lean.md), the hit-weighted mean contrast defect has a sharp interval at a fixed meridian. Even fixing *all* signed returns can leave it variable. Use four cell masses $2,2,1,1$ with transfer one at each end. Pair equal masses or pair across mass classes. Either way the means are $0,0,-1,-1$. The hit-weighted action losses are $1/2$ and $3/4$. A single mixed partner moment resolves this one number. This experiment uses the uncalibrated move sign. The counted packet has inactive negative labels and must use its actual flat readout.
