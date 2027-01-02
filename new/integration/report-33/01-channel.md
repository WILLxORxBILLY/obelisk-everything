# 33.1 · Three readable labels already force six qubits

## What is forced

**Theorem 1.** For the two-write problem of [Integration 32](../report-32/01-writers.md), suppose the retained system can read a three-dimensional binary space of logical Pauli labels exactly. Then $Q\ge64$. Equality is attainable in this class. The lower bound permits arbitrary terminal isometries, nonstabilizer ancillas and arbitrary legal history rotations. Even $Q=63$ fails.

The labels include their products. They need not commute and they need not be jointly measured. The result concerns one common isometry. Reading means the full logical operator can be pulled back from a retained Hermitian contraction. It is stronger than matching its expectations on a list of histories. The theorem does **not** require every successful sender to have such labels.

## What is supplied

Use the same minimum service dimension $D=16^T$, with one unitary per legal write or turn. No intermediate answer, preshared entanglement, classical message, free flag or uncharged persistent environment. One terminal branch asks a binary line test on the latest state. The alternative restores every coherent path, including its phase and external reference. Only the receiver of this alternative has the declared orthogonal path control. All actual signed turns belong to the original orbit. As before, fixed final entanglement is allowed. Probability, Hilbert space, controlled matrix operations and operator norms are adjacent mathematics. No law on histories is posited.

We use the proved [simultaneous tensor chart](../report-32/01-writers.md). At two writes the rays have coordinates $y\otimes W_y x$, where $x,y$ range independently over the 4,320 real lines and $W_y$ is a unitary on the old 16-space. Use the historical signed coordinates on the front factor and any fixed four-qubit Pauli basis on the old space. Only this subset of legal paths is needed for exclusion. Upper constructions must also handle earlier stops and turns. The [source replay](orbit.py) checks the orbit from the ten-case tables, all coordinate and pair lines, all 270 maximal singular supports and their signed bases.

For a purified sender $V:\mathbb C^D\to\mathbb C^Q\otimes E$ put
$$
 \Phi(H)=V^*(I\otimes H)V,\qquad N=\Phi_*,\qquad
 \tau=N(I/D),\quad r=\operatorname{rank}\tau .
$$
Compress $E$ to the support of $\tau$, since the input spans. Perfect recovery forces $N$ constant on path projectors by testing superpositions of two paths. Conversely equality of this marginal permits the path owner to align purifications coherently. Thus $Qr\ge D$, $r\le Q$. The coordinate histories form a full basis even with the rotations, so all scalar expectations of $\Phi(H)$ on paths equal its normalized trace.

## Minimum repair and proof

**F12.** Cases are logical Pauli addresses $v$ in a fixed binary order. The target is whether $v$ can occur outside a chosen readable space $W$ in the Pauli expansion of any $\Phi(H)$. We derive a necessary finite list of cases for nonzero coefficients. The readings are comparison bits with three generators, and the repair measure is the number of linear parity tests separating the zero signature from that list. The target equality for execution is the full marginal equation. A test in the proof is a mathematical operation, never a free invocation of a device.

Write $P_v$ for Hermitian Paulis modulo the choice of sign, $p$ for projection to the front and
$$
 f(v)=q(pv),\qquad g(v,w)=B_{\mathrm{old}}(v_{\mathrm{old}},w_{\mathrm{old}}).
$$
Here $q(a,b)=a\cdot b$, and its polar is the front commutation pairing. A plane is forbidden if all its front values are singular and the old pairing vanishes. Its two generators then commute on both factors. Zero or repeated projections are included. The signed grade, square and commutator are the F8–F9 input. The generator action is the original F18 turn.

**Channel support lemma.** If $W$ is readable and the coefficient of $v\notin W$ in some $\Phi(H)$ is nonzero, then $W+\langle v\rangle$ has no forbidden plane. Nor can $W$ have one.

To prove this, if $\Phi(H_w)=P_w$ with $\|H_w\|\le1$, compression of an involution forces $(I\otimes H_w)V=VP_w$ by equality of norms. Products are readable with the required phases. Consequently $P_w\Phi(H)$ belongs to the image, also for non-Hermitian $H$. A plane in the extension meets $W$ in at least a line. Write its generators as $d\in W$ nonzero and $z=v+u$ with $u\in W$ for an external plane. Set $M=P_u\Phi(H)$, so its $z$ coefficient is the proposed coefficient up to a unit phase. For an internal plane use its two generators $d,z$ and $M=P_z$.

Complete the two front directions to a totally singular four-space $L$. This uses ordinary Witt extension in the split eight-space, or the finite incidence check in the replay. Its sixteen eigenlines $y$ occur in the experiment. For every such line, compress to the old space using $W_y$ as its coordinate change. The compression $X$ of $M$ has the form $\alpha I+$ a transpose-skew matrix, where $\alpha=\operatorname{Tr}(M)/D$. This follows from the real coordinate and pair tests on $x$, even for complex $M$. The compression $A$ of $P_d$ is an involution with $A^t=-A$ by the same test and zero trace globally. The compression of $P_d M$ is $AX$, because the front line is an eigenline of its first factor. Hence
$$
 X^t=2\alpha I-X,\qquad (AX)^t=2\beta I-AX,\qquad
 (X+AXA)/2=\alpha I+\beta A ,
$$
where $\beta=\operatorname{Tr}(P_dM)/D$. The last identity uses $A^t=-A$.

The old observable of $z$ commutes with $A$. Its coefficient in $X$ therefore equals its coefficient in the last right hand side. Undo the common $W_y$ **separately on each line**, weight by the front eigenvalue of $z$, then average over the sixteen lines. The left side gives the full $z$ coefficient of $M$. The right side gives the coefficient of $\alpha I+\beta P_d$, which vanishes since $z\notin\{0,d\}$. This proves the lemma including the case where an old factor is identity. No cancellation across different hidden bases was assumed.

**The finite step.** [Section 2](02-force.md) proves that when $\dim W=3$, at most two binary linear tests on $v$ separate every potentially surviving external coefficient from zero. Each test is the commutation sign against some logical Pauli by nondegeneracy. Average the input over those at most four Pauli conjugations as a proof device. The resulting channel $\bar N$ has Choi rank at most $4Q$. Its only possible Pauli coefficients are in $W$ and its average output remains $\tau$. The averaging need not be a legal command and introduces no runtime randomness.

**Rank lemma.** For any such trace-preserving channel supported on $k$ Pauli labels the normalized Choi state has rank at least $Dr/k$. Indeed, put $\sigma_v=\bar N(P_v)/D$. Then
$$
 J=D^{-1}\sum_v P_v^t\otimes\sigma_v,\qquad -\tau\le\sigma_v\le\tau .
$$
Whiten on the output by $\tau^{-1/2}$. The resulting positive matrix has trace $r$ and squared Hilbert–Schmidt norm at most $kr/D$, since each whitened coefficient is a contraction. Cauchy–Schwarz on the nonzero spectrum proves the claim. With $D=256,k=8$, we obtain $r\le Q/8$.

**Why the integer matters.** Suppose $Q<64$. Then $r\le7$. The readable algebra acts faithfully on $E$. Indeed the span of partial contractions of $V$ against message vectors fills $E$ by support. All multiplication, adjoint and linear identities on the input lift to this span by intertwining. The alternating commutator on a three-space has rank zero or two.

* If zero, the eight joint character projections are nonzero by Pauli trace orthogonality. Thus $r\ge8$.
* If two, one central sign splits the input into two 128-spaces. Each has a noncommuting Pauli pair acting as $M_2$ with multiplicity 64. In each matching retained sector the pair has multiplicity $n_\pm$. Intertwining gives $Q n_\pm\ge64$, so both multiplicities are at least two. Thus $r=2(n_++n_-)\ge8$ again.

This contradiction closes the price in this class. The rank inequality alone would permit dimension 46. The two central sectors cannot borrow the same multiplicity space at will.

**Attainment.** The two one-slot quaternionic maps of [Report 32](../report-32/02-lower.md) send six qubits. For each real unit vector $(a,b)$ they form the two columns $[a+ib,J(a-ib)]/\sqrt2$ with $J$ a real skew quarter-turn on four planes. They give a complex-linear unitary on basis extension, equal column Gram on all real paths and a Clifford implementation. Two retained qubits provide four independent logical Pauli labels. The path owner aligns the columns. One may compose with a fixed non-Clifford rotation on the sent system and invert it at reception without changing the proof or the price.

## Next irreducible reduction

Any improvement below 64, even from arbitrary non-Clifford processing, must have at most **two** independent readable Pauli labels in every permitted fixed chart. The proof does not extend mechanically. On two coordinates take $f=x_1+x_2+x_1x_2$, which vanishes only at zero. A third vector with zero front and commuting old label has both comparison signatures zero and produces no forbidden plane. The next section gives an actual grade witness and explains the limitation of these tests.
