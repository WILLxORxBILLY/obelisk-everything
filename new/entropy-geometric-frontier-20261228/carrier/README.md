# 20 · Can the signed return run?

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Static plates](atlas/Plates.pdf) · [Source data](atlas/source.json) · [Scope and replay](Replay.md)

## 1. What is forced

**Two read schedules distinguish a literal return from the original counted point. The second lag detects when four real dimensions suffice at rational posteriors.** These tests compare terminal statistics from specified preparations. They are predictions for an apparatus, conditional on having it.

* At the counted coordinates, a hidden-plane repair with rational record masses cannot have finite-order turns. Its required diagonal misses the recurrent range by at least $5/14$. An irrational split can buy exact period 12. It still cannot buy a binary reflection.
* With no auxiliary, the smallest space for repeated use of the two operators on the constant input has **six** real dimensions. With 13 uniform labels it has **four**. An exact arithmetic test for every label count finds a third possibility at 17. It needs **five**.
* On the actual unassisted repair two existing leaves and one additional binary control reading achieve the best stationary dispatch. Publishing the pivot necessarily destroys the crossing. Publishing the next sign can preserve it for one step.
* For a different task, generating the original waiting signs, the minimum excess information decays as $\exp(-\Gamma h^2+O(h))$ with $h$ hidden phases. We determine $\Gamma$ even with arbitrary phase sharing.

[Appendix A](Native.md) gives the dispatches. [B](Capacity.md) treats measurement and reversible resources. [C](Waiting.md) proves the information law. [D](Path.md) measures the full path error. [Replay](Replay.md) separates the Lean results, native checks and written proofs.

### 1.1 The actual geometry

Use the [December reconstruction](../fork/README.md) on a specified occurrence law. Let $e=1$, $X\in\{-1,1\}$, $T=M_X$, $P$ conditional expectation onto the selected observation, $J=2P-I$ and $Q=JT$. In normalized record indicators $e_i$ let $M_i$ be the masses, $m_i=E[X\mid i]$, $\delta_i=1-m_i^2$. Then
$$
 A=PTP,\quad L=(I-P)TP,\quad D=PT(I-P)TP=L^*L.
$$
On the record $A,D$ multiply by $m,\delta$. With $f_i=Le_i/\sqrt{\delta_i}$ on mixed rows, centering and $T^2=I$ give
$$
 T_i=\begin{pmatrix}m_i&\sqrt{\delta_i}\\\sqrt{\delta_i}&-m_i\end{pmatrix},
 \qquad J_i=\operatorname{diag}(1,-1).
$$
Pure rows have only $e_i$. Put $d=EX\ge0$, $U=E\delta$, $s=\sqrt U$, $t=r^2=d^2+U$, $V=1-t$. The cone chart uses depth $d$, height $1-d$, $d\le r\le1$. The transverse radius is $s$. On the wall the sphere's azimuth and depth scales $\sqrt{1-d^2}$ and its reciprocal give the unit cylinder area element $d\theta\,\mathrm d d$. This identity sets no clock.

The counted crossing $4k^2(r^2-d^2)=r^4$ at $k=4/\sqrt3$ reads $64U=3t^2$. All three observations below have
$$
 d=6/7,\quad U=4/147,\quad s=2/\sqrt{147},\quad t=16/21,\quad V=5/21 .
$$
The [atlas](atlas/Atlas.html) keeps the chart and changes the observation at those same coordinates.

### 1.2 The three observations

Keep all 4,382 words. Of the 286 flats, 269 are positive and 17 negative, each of weight 512. The 4,096 early words use the actual twelve leaves, sign the total product and group by the three parities $z_j\oplus z_{j+3}\oplus z_{j+6}$ for $j=0,1,2$. At the counted pole each early word weighs one. Each active name has 256 words of each sign.

The repairs from [report 19](../signed/README.md#36-attaining-the-minimum-with-and-without-an-auxiliary) are incomparable changes of observation. $H$ copies mean an independent uniform label in addition to each word. Each retains its word weight. In the following counts divide by $150528H$ to obtain probabilities.

* **Original.** The eight mixed names each have counts $(256,256)$. All flats stay pure.
* **[H=1](../signed/atlas/partition1.csv).** A has $(9248,578)$ and B has $(5600,525)$, giving $15/17,29/35$. They absorb 16 and nine positive flats respectively. Positive early ranks use A below $j=1056$, B above or at it. Negative early ranks use A below 578, B from 578 through 1102, then a pure negative output. Here $j=256R+\lfloor\mathrm{rank}/2\rfloor$ for old active address $R$.
* **[H=13](../signed/atlas/partition13.csv).** The sole mixed row has $(186368,14336)$, giving $6/7$. Pool the first 24 positive flats, all early positives and the first seven copies of every early negative. Leave other early negatives pure.

Keep each untouched flat distinct. The original pivotal flag remains a fact about the old address. A mixed repaired label, a dispatched turn and a measured sign change are three other events.

### 1.3 An observable test for the hidden plane

In the plane spanned by $e$ and a unit hidden vector $f$, request
$$
 B=\begin{pmatrix}d&s\\s&-d\end{pmatrix}.
$$
The off-diagonal saturates Cauchy, hence $f=Le/s$. Its true diagonal is $-a$ with $a=E[m\delta]/U$. Thus literal means exactly $a=d$. The original counted observation gives zero. Both repairs give $6/7$.

**Measurement theorem.** Draw the record by its declared mass, prepare $e_i$ and rotate by $Q$ once. In one run read $T$ at the end only. In a second run read $T$ both before and after, averaging over the first result. Use projective reads with Born probabilities. The terminal means are
$$
 C_1=E[4m^3-3m],\qquad F_1=E[m(2m^2-1)].
$$
Indeed $Q$ rotates by $-\arccos m$ and the positive sign axis is at half the corresponding positive angle. A read removes the cross term. Thus
$$
 (F_1-C_1)/2=E[m\delta]=Ua.
$$
This oriented difference of positive probabilities equals $dU$ iff the plane is literal. It vanishes at the original pole. Both repairs give $8/343$, from terminal means $262/343$ and $278/343$. A difference of absolute values would lose orientation.

The calculation is [Lean-checked](CarrierCost.lean). Realizing the preparations and the two incompatible read schedules is a separate condition. [Appendix B](Capacity.md) inverts the higher measured moments and proves that even the full unlabelled sequence can lose the name required for an action.

### 1.4 One invariant, two entropy minima and closure

Now assume literal and $U,V>0$. Set $\nu_i=M_i\delta_i/U$ and $W=\operatorname{Var}_\nu m$. Define $G_n=E[S_0 S_n]$ with sign read initially and after **every** tick. A free block flips with probability $\delta_i$, so $G_2=E(2m^2-1)^2$. Expanding gives
$$
 1-4d^2U-G_2=4UW,\qquad
 \operatorname{Var}\delta=U(V-W).
$$
This gives an operational meaning to the [old four-direction test](../fork/README.md#two-endpoints-and-the-cost-of-a-fifth-direction). Put $w=Te-de-sf$, $z=Tf-se+df$. These orthogonal remainders have norm $\sqrt V$. The hidden part of $z$ has squared norm $W$, since its $f_i$ coefficient is $\sqrt{\nu_i}(d-m_i)$. The four-space is $J$-closed iff $W=0$ or $W=V$. Indeed $Pz$ is orthogonal to $e,f,w$, so would have to equal zero or $z$.

For rational posteriors at the counted point, $W=V$ would require $m_i^2=143/147$ everywhere, impossible. Hence here the following are equivalent.

1. The minimal one-application dilation is already closed under the observation.
2. $G_2$ reaches its unrestricted literal ceiling.
3. Either the initial conditional sign entropy or the transition entropy given name and preceding sign reaches its unrestricted literal minimum.
4. Every mixed posterior equals $d$.

For 3 use strict convexity after division by $1-m^2$ under $\nu$, proved for both functions in [B](Capacity.md). The mass at $d$ is $4/39$. H=13 attains all four. H=1 has $W=3/4165$ and misses the $G_2$ ceiling by $16/204085$.

### 1.5 Where balance really is distinguished

Return to the original names with uniform occupation. Write $u,q$ for the mean and mean square of the eight active biases. On the [seven-sphere](../clocks/README.md#19-all-crossings-with-uniform-attained-names),
$$
 d=6/7+4u/147,\; U=4(1-q)/147,\;
 t=\frac{2d^2}{1+\sqrt{1-3d^2/16}},\quad q=1-441t^2/256.
$$
For $-0.1309836883\ldots\le u\le0$ the eight deviations sum to zero and have length $\sqrt{8(q-u^2)}$. The six-spheres close at both ends. The exact lower pole solves $q=u^2$ away from zero. All active magnitudes are below $0.253$.

**Exactly the zero pole** has each of these properties within this family.

* The named signed pair is realizable by signed permutations on the minimal blocks. The mixed columns are orthogonal quarter-turn data, $m=0,\delta=1$.
* A stationary, record-preserving binary action can give $JX$ exactly, under unrestricted binary coupling. With the original counted words the actual $c_0$ swap works.
* All turns have finite order. Necessity follows even from periodic constant-vector readings by the [conjugate bound](../signed/README.md#18-finite-repetition-singles-out-the-counted-pole). Sufficiency uses the displayed blocks.
* Conditional sign entropy reaches $8/294$ and the measured transitions are deterministic. The fair-start waiting minimum is zero and attained by a finite-state source under the conditions of [C](Waiting.md).

The equivalences follow by strict binary entropy, $|2m-X|>1$ on a minority at nonzero mixed bias, and strict information cost away from zero. **No point of this family gives the literal plane**, since $a<d$. The intersection including that last demand is empty.

### 1.6 The entropy loci and lost distinctions

Let $g(x)=h_2((1+x)/2)$. The spectral entropy $g(r)$ reaches one at the centre of the closed cell, the axial $g(d)$ on the disk $d=0$ and the conditional $E g(m)$ on its rim. The joint entropy is $H(\mathrm{record})+E g(m)$ and depends on label splitting. On that disk the equilibrium circle $t=1/2$ splits $U=V$. Saturating the spectral plus conditional bound there also needs constant $|m|$. See the [original proof](../fork/README.md#why-the-equilibrium-circle-recurs). The counted point lies off that disk. Its repaired conditional minima concern a different constrained problem.

The prediction loss in [report 19](../signed/README.md#14-a-common-invariant-for-losing-an-observation) also governs the observed dispatch. Revealing a report alongside the record reduces $U$ by
$$
 K=E(E[X\mid\mathrm{record,report}]-m)^2 .
$$
The crossing residual drops by $[64-3(t+t')]K$. At fixed $d$ any positive $K$ destroys it. By contrast, merging A and B increases $U$ strictly. No sequence of purely nested changes preserving the crossing can manufacture their different posteriors from the original observation.

There is no single invariant of the signed blocks that prices every type of retained information. Holding their masses and signs fixed, the $c_0$ overlap can take **every integer from 0 through 1,103** [A](Native.md). Holding even the measured sign law fixed, the minimum inverse receipt radix with the slot available can be one or two [B](Capacity.md). The first collision loses the placement of signs on the raw carrier. The second loses how counterfactual inputs share a command.

## 2. What is supplied

Follow the [pinned algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c675c0adaeb22f5d374cffd6f8806888fa2f260c/algorithm-20261223/ALGORITHM.md) on enactment and memory. The F12 inputs, readings, joint target, actions and costs change with the experiment.

* **Raw action.** Inputs are words and any declared copy label. Read a specified part of the address, sign and gate. Require the repaired label and mass law preserved, and minimize squared error to $JX$. Test actual F18 public turns with the pulse choices declared in [A](Native.md). Multiple commands may be permissible. Recheck the resulting bijection and published outputs.
* **Signed geometry.** Inputs are normalized vectors. Require both reflections or only a specified compression, and count dimensions. Linear superposition, phases, state preparation and projective measurement are adjacent mathematical or physical hypotheses. No register reading or control primitive implies these operations.
* **Trajectory.** Inputs include every supplied seed and schedule. Require specified joint output laws, separately pricing phases, receipts and the retained transcript. With D6/D7 selection the complete deterministic input must contain the choices a stochastic description integrates out. No law on those choices is derived from their availability.

The archive supports the [reconstructed December reading](../history/README.md). The originally cited Return executable and native T04 view are still unverified. F19 ordered private products and F20–F21 trace requirements are not licensed to disappear by the public-leaf calculation. The exact clocks, sources, controls and noise tolerances below are hypotheses. No requirement to minimize entropy, information, memory or clock cost has been added.

### 2.1 What repeated application means

For a literal plane and $V>0$, $B^2=tI$. A single unitary dilation needs at least two extra dimensions by $\operatorname{rank}(I-B^*B)=2$. The four-space from 1.4 gives
$$
 \begin{pmatrix}B&\sqrt V I\\ \sqrt V I&-B\end{pmatrix}
$$
in the normalized basis, uniquely on that span for a self-adjoint involution by $T^2=I$. Two applications return the input. Two applications **with projection between them** return $t$ times the input.

Suppose instead a single orthogonal or unitary $R$ must have compressions $B^n$ for $0\le n\le N$. The sharp dimension is $2(N+1)$. Let $E$ embed the plane isometrically. The columns at time $j$ have cross Gram matrices $B^{j-i}$ against those at $i\le j$. For each $j>0$ the two columns
$$
 R^j E - R^{j-1} E B
$$
are orthogonal to all previous columns and have Gram matrix $VI$. This proves necessity. Conversely set $E_0=E$, $E_j=E_{j-1}B+\sqrt V Z_j$ in successive fresh orthogonal two-frames $Z_j$. These have exactly those Gram matrices by induction. The shift on frames through $N-1$ is isometric and extends to an orthogonal map of the whole space. This is a finite horizon dilation, with no fixed finite solution over all horizons. A finite unitary has arbitrarily late near-returns by simultaneous phase approximation, so even uniform operator error below one is impossible over all positive times.

Closing the action under both $J,T$ is a third question. It retains the residue instead of repeatedly discarding it.

### 2.2 Which clock and which path?

In the waiting experiment the unmarked names are supplied independently, with return probability $p_i$ per attempt. A fresh parser installs a name, holds its starting mark through the next hit of that name and becomes fresh again. The mean wait is $1/p_i$. The **installed** law is proportional to $p_i$, elapsed waiting time weights it by $1/p_i$, and the **completed** law is again proportional to $p_i$. Counting installation as well changes the elapsed weights to $1+p_i$. See [reports 18](../clocks/README.md) and [19](../signed/Trajectory.md). The parser's almost-sure path theorem needs its specified source. Reweighting a snapshot gives no such path theorem.

For the eight original active names at the all-ready source $p_i=3/620$. A fair starting sign may depend on the future name path. Its held mean is $m_i=E[X(p_i T_i-1)]$ where $T_i$ now denotes the waiting time. These $m_i$ parametrize the original sphere. The repaired mixed outputs in 1.2 are **different records**. A new waiting experiment on them would need new return and mark hypotheses. In particular the logistic cost below cannot be read off by substituting $15/17$ for a feasible original tilt.

In the hidden-return [move-parity comparison](../clocks/Bridges.md#2-the-move-receipt-and-the-original-compression-defect) the final sign times the parity sign recovers the initial sign exactly. Here the pivot and next sign together likewise reveal the initial sign. The Beal [selection and execution distinction](../clocks/Bridges.md) separates two clocks on one computation. The prediction-loss identity applies to nested information about the same target. It supplies neither an equality of these targets nor the probability law for a move.

## 3. The minimum repair

Count first the span reached from $e$ by both operators. For any finite observation this dimension is
$$
 \#\{\text{distinct pure posteriors}\}+2\#\{\text{distinct mixed posteriors}\}.
$$
Indeed polynomials in $A$ isolate the mass-weighted vector at each distinct posterior. Applying $L$ supplies exactly one more orthogonal direction at each mixed value. The block equations close their span. Keeping **named** inputs instead replaces distinct values by rows. Thus the original, H=1 and H=13 respectively require $4,6,4$ dimensions from $e$ and $302,266,265$ with all names. If the entire raw function space must survive, its dimension is already $4382H$.

**Minimum over arbitrary partitions of the original weighted words with $H$ uniform copies.** Four iff $13\mid H$. Otherwise five iff the test in 3.1 passes. Otherwise six. The lower bound four comes from the plane. By 1.4 four forces every mixed posterior to equal $d$. The total negative count there must be $28\cdot512H/13$, hence the divisibility. H=13 and repetitions attain it. H=1 ignoring the auxiliary gives six for every $H$. The five test below is exact even when many labels share a posterior.

This is a dimension minimum for a faithful signed pair on its reachable subspace. It does not charge for preparing the initial vector, computing a label, retaining the old name, or sampling a trajectory. For the distinct cost of originally positive flat names touched, [report 19](../signed/README.md#35-what-a-classical-repair-must-sacrifice) gives 24 when divisible and 25 otherwise.

### 3.1 When exactly five directions work

There must be one pure value and two mixed values. Orient signs temporarily so the pure value is negative. Write $D_0=\pm6/7$ in this orientation, $q_0=143/147$. The first three posterior moments must be $D_0,q_0,D_0 q_0$ by the literal identity. Tilt by $(1+m)/(1+D_0)$. Only positive counts remain. Their total $S$, tilted mean $p$ and variance $v$ are
$$
 (139776H,269/273,20/10647)\quad\text{or}\quad
 (10752H,17/21,20/63)
$$
respectively, since $p=(D_0+q_0)/(1+D_0)$ and $v=q_0-p^2$.

For each integer $0<n<S$ set
$$
 R=\sqrt{v n(S-n)},\quad x=p-R/n,\quad y=p+R/(S-n).
$$
Require rational $R$, $-1<x<y<1$, and integer negative counts $n(1-x)/(1+x)$ and $(S-n)(1-y)/(1+y)$ leaving a positive remainder. These conditions are necessary by the two-point variance identity. Conversely fill the remainder with pure negatives. Inverting the tilt restores all three moments successively. The counts are realizable on the actual words. For each sign, take the residues of the three counts modulo 512 from the $2048H$ unit atoms. These suffice since $3\cdot511<2048H$. Bundle the remaining unit atoms in groups of 512 and allocate these and the flat copies to fill the remaining multiples.

[Exact enumeration](geometry.py) by integer square roots excludes five for $H<17$ outside the four case. At 17 take $(6272,4704),(2369920,14812),(0,163268)$, giving $1/7,159/161,-1$. [Lean checks](CarrierCost.lean) include the necessary square identity and the three moment equalities.

### 3.2 The finite-order obstruction

Assume rational posteriors first. If $Q^n=I$, each $2m$ is a rational algebraic integer, being a sum of inverse roots of unity. Thus the mixed posteriors can only be $0,\pm1/2$. Conversely all such blocks have order dividing 12. It follows that $a\le1/2$ and the diagonal error $d-a$ is at least $5/14$.

There is an exact lattice correction on the raw words. Write $j_+,j_-$ for the minority counts in the two half-biased groups and $b$ for the count of either sign in balanced groups. Then
$$
 3(j_++j_-)+2b=4096H,\qquad
 a=\frac{3(j_+-j_-)}{8192H}.
$$
The largest possible sum of the two minority counts is $j=2\lfloor4096H/6\rfloor$ by parity. Put all $j$ in the positive half group, $b=(4096H-3j)/2$ in the balanced group and the remainder in pure rows. This uses $4096H-b$ positives, supplied by four positive flats with all copies and $2048H-b$ active positives. There are enough active negatives for $j+b$. Thus the sharp gap is
$$
 6/7-\frac{3j}{8192H},
$$
equal to $5127/14336$ for H=1 and $5/14$ exactly when $3\mid H$. This construction holds scalar geometry fixed. It changes the observation and fails the literal test.

A periodic return of just $\langle e,Q^n e\rangle$ to one also forces every positive-mass block to return, since each cosine is at most one. No unseen finite signed permutation or enlargement by finite reversible classical memory can evade this conclusion.

### 3.3 Even rational masses suffice for the obstruction

Allow arbitrary real posteriors and rational $M_i$, keeping rational $d,U$. Suppose $Q$ has finite order $N$. Put $m_i=\cos\theta_i$ and $c_j=E\cos(j\theta)$. The moments $c_1=d$ and $c_2=1-2U$ are rational. The third need not be.

**Two conjugates suffice.** Pick $k$ so $k,3-2k,3+2k$ are all units modulo $N$. This is always possible. Take $k=1$ at primes other than five dividing $N$, and $k=2$ at five, by the Chinese remainder theorem. For any unit $j$ the cyclotomic automorphism taking the primitive root to its $j$th power fixes the weights and these first two rational moments. So $c_j=d$ and $c_{2j}=1-2U$. Consequently
$$
 d=\tfrac12(c_{3-2k}+c_{3+2k})=E[\cos(3\theta)\cos(2k\theta)]
$$
and we obtain a sum of nonnegative terms,
$$
 2U-4Ua=E[(1-\cos(2k\theta))(1+\cos(3\theta))]\ge0.
$$
Indeed $4Ua=d-c_3$. The first factor vanishes only on pure rows since $k$ is a unit. Among mixed rows the second vanishes precisely at $m=1/2$. This proves the actual gap, with no rationality requirement on $a$. The same argument works under the weaker hypothesis of these conjugate moment equalities alone.

This obstruction is stable in those readings. If both side readings differ from $d$ by at most $e_1$ and $c_{2k}$ differs from $1-2U$ by at most $e_2$, then $4Ua\le2U+e_1+e_2$. Thus literal at counted requires $e_1+e_2\ge 40/1029$.

### 3.4 A shortest periodic extension

Drop rational masses. A literal finite-order repair now exists and its **least possible period is 12**. For order $n\le11$ every mixed cosine is at most $\cos(2\pi/11)<6/7$ (use $\pi>3.14$ and the fourth-degree cosine upper bound). At order 12 take mixed values $\sqrt3/2,1/2$ with defect-weighted probabilities
$$
 w=5(1+\sqrt3)/14,\qquad 1-w .
$$
They give mean $6/7$. Give them actual masses $4Uw,4U(1-w)/3$. Their total is at most $4U<1-d$, leaving room for both pure signs to restore the original mean. Split each old sign conditionally in these proportions after converting masses to sign counts. This preserves the raw marginal using a supplied irrational channel. Both turns divide 12 and the first has exact order 12.

Finite-order amplitude data admit a signed-permutation embedding by the regular orbit construction $x\mapsto(|G|^{-1/2}gx)_{g\in G}$ for the finite dihedral group generated by the reflections. This still needs a real encoding and decoding. A binary value cannot equal $2m-X$ on its minority.

### 3.5 What coherent control would suffice

On the named carrier one may realize $J$ by a phase on the residual coordinates and $T$ by the two-dimensional orthogonal blocks. On raw normalized atom coordinates, $T$ is a diagonal sign. The required $J$ at label $i$ is reflection through the conditional amplitude vector $v_i$ with entries $\sqrt{\Pr(w\mid i)}$. Prepare $v_i$ from a reference vector by an orthogonal $V_i$. Then $J_i=V_i(2|0\rangle\langle0|-I)V_i^*$. This is an exact reversible synthesis given branch access and the indicated coherent preparation. A reversible classical predicate can control a phase given a suitable ancillary state. The required interference between atoms does not follow from that predicate.

For the two rational repairs **real signed permutations alone fail** on every finite invariant encoding. Otherwise the entire turn would have finite order. More generally arbitrary complex phases on permutations can have infinite order, but a finite group of permutations still makes some powers of both reflections' product diagonal. In an arbitrary complex encoding this last observation alone does **not** preclude synthesis. Indeed in each free plane choose the two complex circular polarizations. $Q$ is diagonal in that basis and $J$ swaps the polarizations. Now $T=JQ$ is monomial too. This gives a second minimal realization by coherent relative phases with interfering preparation and readout. In raw coordinates, no composition of phase permutations with clean basis ancillas can mix input basis states. Thus control costs depend on which interface is fixed.

A uniform pulse $Q$ on the H=1 mixed blocks has dense powers in the two-torus. Its phases are $(15+8i)/17$ and $(29+8\sqrt{-6})/35$ up to inversion. Neither is torsion. Conjugating just the first in the compositum of the two distinct quadratic fields excludes every nonzero integer relation modulo roots of unity. The torus density criterion gives the claim. The H=13 closure is one circle. This approximation result presupposes the pulse and does not mix labels.

### 3.6 The exact cost of rational real controls

Demand Euclidean coordinates with rational orthogonal matrices and rational orthonormal **record** inputs. Count the dimension of the ambient space, allowing unused coordinates. The residual vectors $Te_i-m_i e_i$ must be mutually orthogonal, rational, perpendicular to the records, of squared lengths $\delta_i$. This condition is sufficient. Align the record inputs with coordinate axes by rational Householder reflections. Given the residuals, map each $e_i$ to $m_i e_i+v_i$ by reflection normal to $(1-m_i)e_i-v_i$ on a mixed row. The normals are mutually orthogonal, and the formulas use only rational dot products and division. Set pure signs separately and take $J$ diagonal. Conversely necessity is the Gram identity $D=L^*L$.

* At H=1 the A residual has length $8/17$ and can itself be aligned rationally with one axis. The B residual needs a sum of squares for $6(8/35)^2$. The integer 6 is $1+1+4$ and is no sum of two rational squares. Indeed $x^2+y^2=6z^2$ in integers forces $3$ to divide $x,y$, then $z$, contradicting primitiveness. See [Dispatch.lean](Dispatch.lean). The two mixed names therefore need **four** residual coordinates, giving **268** in total.
* At H=13 one needs $13/49=(2/7)^2+(3/7)^2$, a nonsquare. This gives **266**. Original remains **302**.

This specifies the exact extra Euclidean carrier needed to avoid irrational matrix entries at that interface. Sampling a name remains supplied. A coherent superposition with prescribed square-root masses has its own preparation requirement. Neither rational controls nor arbitrary quantum rotations appear as native rules.

### 3.7 A signed estimator with a sharp price

Keep a mixed repaired label and orient $m\ge0$. On **values** at the two signs (not normalized Hilbert coordinates), put $p=(1+m)/2$. The desired action is
$$
 J=\begin{pmatrix}m&1-m\\1+m&-m\end{pmatrix}
   =(1+m)K-mI,\quad
 K=\begin{pmatrix}m/p&(1-p)/p\\1&0\end{pmatrix}.
$$
$K$ is stationary for $(p,1-p)$. It is the sign transition obtained by pairing every minority unit with a majority unit and averaging over the input conditional on label and sign. The actual optimal permutations in [A](Native.md) attain that transition. To estimate $J$ on a sign function, choose between that exchange and hold in proportions $1+m$ to $m$, negating the hold contribution and scaling by $1+2m$. The sign function on the minority input requires value $1+2m$, hence any linear combination of stochastic responses needs coefficient absolute sum at least $1+2m$. Equivalently this is the least uniform bound on an unbiased output for all sign functions of norm at most one. It equals $47/17,93/35,19/7$ respectively. This buys an ensemble estimate with signed readout.

**Exact scalar read.** If only the value of $JX$ is requested, the observed label and input sign suffice by the formula $2m-X$. An output alone must separate every distinct value. There are exactly six at H=1 (the pure signs and $13/17,47/17,23/35,93/35$), four at H=13 (the pure signs and $5/7,19/7$). This is ordinary reversible evaluation into supplied scratch with the input retained. It does not turn a sign into the requested real amplitude.

**Pointwise failure.** Every law-preserving permutation on the actual atoms preserves their weights. A positive flat in a mixed repair has weight 512, and no negative of weight 512 is in its bin. Thus no linear combination of such permutations that fixes constants and labels can realize $JX$ there. Averaging inside signs is essential. Even with arbitrary permutations, if only these positive flats may be subdivided and all minority atoms stay unit, every piece must itself have unit weight to have a negative partner. Exactly **512 pieces per such flat** suffice. After splitting, average all maximal matchings inside each bin to get $K$ pointwise on sign functions. This extension changes the carrier and grants the larger control set.

### 3.8 A trajectory is a stronger test

For a repaired named row let $m=\cos\theta$. The coherent rotation reading $\cos n\theta$ has **sharp worst-time error one** against arbitrary finite nonnegative matrix ratio devices returning a signed mean, with time-homogeneous control and all times legal. On some arithmetic progression each such answer converges by [Integration's positive loop argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-03/02-conditioned.md). On that same progression the target is dense in $[-1,1]$, since the repaired rational cosines are nontorsion. The zero forecast attains one, with a transient state if time zero must match. For a periodic forecast matching time zero exactly the sharp error is **two** by returning along multiples of the period. These are signed mean errors, twice the corresponding binary TV errors.

The measured path has a different price. With one read every tick the contrast decays as $(2m^2-1)^n$. A fresh independent slot can implement each flip reversibly if the inverse gets the slot. Adding constant commands with the same aggregate kernel changes the necessary local receipt radix. A private uniform initial seed for arbitrary read schedules through $N$ needs exactly $354025^N$ values common to H=1's bins, or $49^N$ for H=13, excluding the starting sign. [B](Capacity.md) proves these prices and the distinct terminal-only bounds. They quantify different legal continuations.

The positive loop and profile tests apply to **specified nonnegative targets**. A two-dimensional coherent block escapes the loop limit by interference. A stochastic generator for an emitted transcript escapes the closed-device assumption by using fresh randomness or retaining a growing source. Neither is a counterexample to the other theorem.

### 3.9 A path meaning for the discrepancy

Compare the joint law of the repaired label and the entire sign transcript against stationary classical competitors with the same conditional initial sign law. The reference is measured at every tick starting at zero. [Appendix D](Path.md) proves three sharp separations.

* **One step.** The least total variation is $8/343$ for either repair. The maximal native switch and the independent-next-sign switch both attain it, despite their different pivot rates and different prediction losses. The same third moment $E[m\delta]$ measures the hidden diagonal times $U$, the two measurement schedules' discrepancy, and now this unavoidable path error.
* **All horizons with fresh slots.** The least worst-horizon error is the mixed mass weighted by absolute bias. Apply the maximal matching with independent probability $\delta$ inside each bin. This realizes the upper bound. Time-averaging the sign proves necessity. The values are $13745/150528$ and $8/91$.
* **Fixed finite deterministic source.** Every genuinely biased mixed row becomes completely distinguishable in the limit. Holding the pure signs gives limiting joint errors $5317/50176$ and $4/39$.

At counted, the unique literal posterior distribution minimizing either long-path obstruction is once again the H=13 distribution. This connects the second-lag invariant, the two measured entropy minima and both trajectory costs. The result charges the label as observable. Summing it out can hide a discrepancy.

### 3.10 The quantitative information frontier

Fix the starts in 2.2, exact fairness and held means. Minimize information about the entire future unmarked name path conditional on each selected start. [Report 19](../signed/WaitInformation.md) proved that the unique optimal conditional sign mean is $\tanh(a_i+b_i(p_i T_i-1))$. It has infinite Hankel rank at nonzero interior tilt.

**Sharp phase theorem.** For fixed nonzero interior tilts $i$ and any fixed positive averaging weights, grant a single stationary homogeneous hidden Markov edge source with $h$ phases and arbitrary real transition probabilities. Count every private parser phase affecting generation. Require the independent unmarked process and the exact moments. For the infimum excess in bits over the logistic lower bound,
$$
 \ln\Delta_h=-\Gamma h^2+O(h),\qquad
 \Gamma=\left(\sum_i (4p_i|b_i|)^{-1/2}\right)^{-2}.
$$
Thus the minimum number of phases for excess at most $\epsilon$ is $\sqrt{\ln(1/\epsilon)/\Gamma}+O(1)$. At zero tilt there is no such cost. The constants are for fixed parameters and do not give finite cutoffs near zero.

The key to the lower bound is to compare a first hit with a neutral draw after a common string of neutral draws. Differences isolate the addressed kernels even in a shared phase space. A telescoping identity restores a block diagonal Cauchy matrix. Its least singular value forbids a better exponent. The construction uses two matched moments per mode, grouping alternating coefficients into positive two-state survival processes and correcting two early probabilities. Concatenating disjoint stopping blocks gives an actual path. [C](Waiting.md) proves both directions, including positivity, exact corrections, stationary implementation and the cost of conditioning. Its reversed transition probabilities are stochastic, without implying a closed reversible circuit.

## 4. The next irreducible reduction

**The operational choice is which equality must survive the next use.** The counted word law supports a genuine binary quarter-turn on the old mixed signs. A literal return with that same scalar geometry requires a new observation. Under rational record masses it forces a nonperiodic coherent degree of freedom. Keeping all labels, making one terminal read, exposing the pivot and issuing an undoable command require different information.

If the specification grants an exact amplitude interface, the rational Gram test gives a carrier and the first two measurement comparisons certify the diagonal and the entropy extremum. If only the public native leaf controls are granted, the binary endpoint and its exact error are sharp. Replacing the readout by a signed estimator buys a different equality. No law here supplies the initial distribution, the clock, the real transition precision, or a reason to optimize information. In particular the balanced pole is uniquely recurrent and conditionally maximal **on the original sphere**. The rational literal repairs cannot share that recurrence.

Two residual questions have precise boundaries. The sharp phase exponent charges no transition precision or reversible storage of the random branch. Its extension to a fixed gate library with a bit budget would require specifying the allowed approximation of probabilities and the external ports. Even in the measured model with arbitrary seed masses and adaptive read schedules, [B](Capacity.md) gives an exact two-tick minimum and separate longer-horizon bounds. The equiprobable-seed answer does not settle that other optimization.
