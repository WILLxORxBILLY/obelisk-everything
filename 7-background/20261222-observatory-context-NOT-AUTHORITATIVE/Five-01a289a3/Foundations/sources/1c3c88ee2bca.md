# The cost of enacting a constructed charge

A comparison rule alone assigns no extra cost to a constructed name. There is a sharp price once the apparatus specifies which charges can directly drive it. The price below is about producing a physical rotation on **every input**. Evaluating a Boolean expression on a recorded string is a different task.

## The Flat Price Theorem

Use the [earlier completion](../charge-separation/README.md) of binary comparison reports under XOR, with identical reports identified. It has a nondegenerate alternating pairing \(B\) over \(\mathbb F_2\). The elementary turn on labels is \(T_q(x)=x+B(x,q)q\). Every nonzero label can be carried to any other in at most two unrestricted turns. Indeed a common positive neighbor exists by nondegeneracy and binary addition, and for \(B(x,y)=1\) the turn about \(x+y\) sends \(x\) to \(y\).

Therefore every price invariant under all these symmetries is constant off zero. The same follows for conjugation-invariant prices of turns since \(T_qT_vT_q=T_{T_qv}\). See [Prices.lean](Prices.lean). Even on a single qubit, the product label of \(X\) and \(Z\) is \(Y\), up to phase. If all three are directly driven with equal maximum strength, they have the same quarter-turn time. A finite selector can choose among all three.

A name can also have arbitrarily long redundant descriptions. A physical cost assigned to its action cannot increase whenever somebody supplies a longer description of that same action.

## Apparatus and task

For \(n\) qubits take the Hermitian Pauli basis \(P_x\), \(x\in V=\mathbb F_2^{2n}\), with \(P_0=I\). Labels add under products up to phase. The sign of commutation is \((-1)^{B(x,y)}\). This is the signed quantum interpretation of comparisons. We do not derive this interpretation, finite dimension or a control menu from the primitive.

Let \(S\) be the set of nonzero data labels the apparatus can directly drive. Define
\[
 w=w_S(v)=\min\{|A|:A\subseteq S,\ \bigoplus_{a\in A}a=v\},\qquad v\ne0 .
\]
The empty minimum is infinity. This is the shortest description in the **installed** controls. It ignores the order, phase and angles needed for physical execution.

The goal is the unitary channel of \(R_v=(I+iP_v)/\sqrt 2\), including preservation of entanglement with an arbitrary reference. One pulse has the form
\[
 \exp(i\theta P_s\otimes H)=\cos\theta\,I+i\sin\theta\,P_s\otimes H,\qquad
 s\in S,\quad H=H^\dagger,\quad H^2=I.
\]
Angles are arbitrary and signed. A one-dimensional auxiliary system gives ordinary Pauli rotations. Arbitrary auxiliary dimension, a fixed purified initial state, arbitrary unitaries on that auxiliary system between pulses and discarding it at the end are allowed. The data axes and angles form a fixed sequence. Classical mixtures of such circuits, each meeting the pulse budget, are allowed. This does not include free operations on the data, general joint Hamiltonians, postselection or outcome-dependent changes of later axes. A pulse on a composite axis is allowed directly if it is already in \(S\).

## The Double-Cost Theorem

**Fewer than \(2w-1\) pulses cannot beat the identity's process fidelity \(1/2\) with the target.** This remains true with the auxiliary systems above. If the target has a shortest expression \(s_1+\cdots+s_w\) with
\[
 B(s_1+\cdots+s_{j-1},s_j)=1\quad(2\le j\le w),
\]
then \(2w-1\) pulses implement it exactly. Thus the cost of any strict improvement over the idle fidelity equals the exact synthesis cost on this family.

The condition on the partial sums is sufficient. Other menus may require more pulses or forbid the target entirely. For example, rotations of \(ZI\) and \(IZ\) alone without ancillary coupling give only product unitaries, whereas the \(ZZ\) quarter-turn can entangle. For \(w=\infty\), even the label is absent from every product.

### Why the lower bound survives arbitrary angles

Fix a word of \(k\le 2w-2\) pulses, counting repetitions as distinct positions. Expand its joint unitary as
\[
 U=\sum_x P_x\otimes C_x,\qquad C_x=2^{-n}\operatorname{Tr}_{\rm data}[(P_x\otimes I)U].
\]
Every coefficient has operator norm at most one since normalized partial trace is an average of diagonal compressions. We prove the stronger inequality
\[
 \boxed{\|C_0\|+\|C_v\|\le1.}
\]
If \(v\) is outside the word span this follows immediately. Otherwise we need a way to handle all linear dependencies of the pulse labels.

**Step 1. Separate a dependent subset.** Write \(r(T)\) for the rank of the position labels in \(T\) after quotienting by the line of \(v\). Choose \(T\) maximizing \(|T|-2r(T)\), taking the empty set if the maximum is zero. Let \(W\) be the span of the original labels in \(T\). Then \(v\notin W\). Indeed if \(v\in W\), a basis of \(W\) expresses \(v\) in at most \(r(T)+1\) terms, so \(r(T)\ge w-1\). This contradicts \(|T|>2r(T)\) and the pulse budget. The empty case uses \(v\ne0\).

For every subset \(A\) of the remaining positions maximality implies
\[
 |A|\le 2[r(T\cup A)-r(T)] .
\]
The bracket is precisely the rank of those labels in \(Q=V/(W+\langle v\rangle)\). See [Packing.lean](Packing.lean) for this counting step.

**Step 2. Split the rest into two independent lists.** The preceding inequalities are the hypothesis of [Edmonds' matroid partition theorem](https://nvlpubs.nist.gov/nistpubs/jres/69B/jresv69Bn1-2p67_A1b.pdf#page=1). Repeated positions are permitted. Partition them into lists \(L,R\), each linearly independent in \(Q\).

For completeness, take the two candidates \((u,0),(0,u)\in Q\oplus Q\) for each remaining vector \(u\). Every subset of positions has candidates spanning at least as many dimensions as positions. Thus one can pick one vector per position independently. Here is the short induction. One position is immediate. If a nonempty proper subset attains equality, select its representatives by induction and quotient out their span. The union inequalities ensure that the remaining positions still satisfy the condition. Otherwise choose a nonzero representative for one position and quotient by its line. All nonempty subsets of the remaining positions previously had an extra dimension. In either case the independent choices lift. The two coordinate summands give the required partition.

**Step 3. Expand only \(L,R\).** Keep all pulses at positions in \(T\) intact, in their original order. For every remaining pulse choose the cosine or sine term. For a choice \(a\) in \(L\) and \(b\) in \(R\), the magnitude of the scalar multiplier is \(\alpha_a\beta_b\), with
\[
 \sum_a\alpha_a^2=\sum_b\beta_b^2=1 .
\]
After extracting the scalar, each branch is still unitary. The auxiliary operations may be noncommuting. Every data label in the branch belongs to the coset \(x_a+y_b+W\), where \(x_a,y_b\) are the respective sums of sine-selected axes. This follows by expanding the remaining intact factors for support only. Since \(v\notin W\), that coset contains at most one of \(0,v\).

A contributing pair must satisfy \([x_a]+[y_b]=0\) in \(Q\). Each of the two subset-sum maps in \(Q\) is injective by independence. The contributing pairs are therefore a **partial matching**. The triangle inequality, the norm-one bound per branch, and Cauchy–Schwarz give
\[
 \|C_0\|+\|C_v\|\le
 \sum_{(a,b)\text{ matched}}\alpha_a\beta_b \le 1.
\]
[Match.lean](Match.lean) checks the one-coset exclusion and matching estimate. No assumption that the original labels were independent was needed.

**Step 4. Test a maximally entangled input.** Let \(|x\rangle=(P_x\otimes I)|\Phi\rangle\) for a normalized maximally entangled data/reference pair. These are orthonormal. For initial auxiliary vector \(|e\rangle\), the output before tracing the auxiliary system is \(\sum_x |x\rangle C_x|e\rangle\). Its squared overlap with the ideal data/reference output, summed over auxiliary states, is
\[
 F_{\rm pro}=\tfrac12\|(C_0-iC_v)|e\rangle\|^2\le \tfrac12 .
\]
The same bound holds for probabilistic mixtures by linearity. The identity attains it. This fidelity convention is the squared overlap with the pure target Choi state, not the average fidelity over individual inputs.

### Why the bound is sharp

Start with the rotation about \(s_1\). When the next axis anticommutes with the running sum, conjugating the current rotation by a quarter-turn about that axis changes its generator into the sum up to a sign. Choose the sign of a pulse to obtain the desired orientation. Each insertion adds two pulses. This gives \(1+2(w-1)=2w-1\). [Prices.lean](Prices.lean) checks the unsigned transvection construction. The signed identity follows by expanding the two half-angle factors.

For any \(w\) take \(P_1=X_1\) and \(P_j=Z_{j-1}X_j\) for \(2\le j\le w\). Only neighboring generators anticommute. Their labels are independent because the \(X\) coordinates give separate markers. Even adding all single \(Z_i\) axes leaves \(w\) unchanged for the full sum. The target needs \(2w-1\) pulses for every length of this chain.

## The Three-Plateau Theorem

Use error \(d_\diamond=\frac12\|\mathcal E-\mathcal R_v\|_\diamond\), allowing mixtures of fixed words. For the sharp family above, the optimal error with **at most** \(k\) pulses is
\[
 \boxed{
 d_\diamond^{\min}(k)=
 \begin{cases}
  1/\sqrt2 & k<w,\\
  1/2 & w\le k<2w-1,\\
  0 & k\ge2w-1 .
 \end{cases}}
\]
The first two cases hold for every finite \(w\). The middle interval is empty at \(w=1\).

If \(k<w\), the output Choi state is supported orthogonally to \(|v\rangle\). Project onto the span of \(|0\rangle,|v\rangle\) and replace the discarded complement by \(|0\rangle\). This channel fixes the target and sends the actual state to \(|0\rangle\langle0|\). Trace distance cannot increase, giving \(1/\sqrt2\). Doing nothing has exactly that diamond distance since \(|\langle\psi|R_v\otimes I|\psi\rangle|^2=(1+\langle P_v\rangle_\psi^2)/2\) on every pure input with reference.

For \(k<2w-1\), the target-projector measurement on the Choi state gives distance at least \(1-F_{\rm pro}\ge1/2\). At \(k=w\), randomly do nothing or apply the Pauli \(P_v\) with equal probabilities. The latter is a product of \(w\) primitive rotations of angle \(\pi/2\), up to phase. The resulting channel differs from the ideal on an input \(\rho\) by the commutator term \(\pm i[P_v\otimes I,\rho]/2\), whose trace norm is at most one. This proves the middle plateau. The final plateau is the exact construction.

## The Bounded Drive Theorem

Pulse count does not by itself measure elapsed time. Allow simultaneous controls, \(\hbar=1\), and a time-dependent Hamiltonian
\[
 H(t)=I\otimes K_0(t)+\sum_{s\in S} P_s\otimes K_s(t),\qquad
 \sum_{s\in S}\|K_s(t)\|\le J.
\]
Here \(K_s\) are Hermitian, and the strength bound is a physical resource hypothesis. Work on a maximally entangled data/reference input and track the observable \(L|x\rangle=w_S(x)|x\rangle\) on reachable Choi labels, with \(w_S(0)=0\). Left multiplication by \(P_s\) permutes labels by \(x\mapsto x+s\) up to phases, changing the length by at most one. Thus its commutator with \(L\) has norm at most one. The auxiliary-only term commutes with \(L\), so \(|d\langle L\rangle/dt|\le J\).

An exact target raises the mean from zero to \(w/2\). Hence
\[
 \boxed{JT\ge w/2 .}
\]
If the half diamond error is at most \(\epsilon<1/2\), measuring the target label \(|v\rangle\) still gives probability at least \(1/2-\epsilon\), so \(JT\ge w(1/2-\epsilon)\). The sharp family also admits \(JT\le(2w-1)\pi/4\) for optimal exact time by the serial construction when each drive can use the full budget.

A primitive quarter-turn is realizable in \(\pi/(4J)\) under that normalization. Already for \(w=2\), the exact lower bound \(1/J\) is strictly longer. The argument covers arbitrary coherent auxiliary controls in this Hamiltonian model. No claim is made that the coefficient \(1/2\) is the optimal time constant. Neither the budget nor an absolute time unit is supplied by otherness.

## The Control Capacity Theorem

How much can a designer gain by choosing the \(M\) available axes optimally? Let \(K(n,M)\) be the minimum possible worst pulse budget for every nonzero target to achieve process fidelity strictly above \(1/2\) with at most \(M\) installed Pauli axes. The designer chooses one menu, then the user names the target. The same leading answer holds for exact synthesis. Set \(L=\log_2(M/n)\). When \(L\to\infty\) and \(L=o(n)\),
\[
 \boxed{K(n,M)=(4+o(1))\,n/L.}
\]

**Lower bound.** With pulse budget \(k\), let \(d=\lfloor(k+1)/2\rfloor\). The Double-Cost Theorem requires every label to be the sum of at most \(d\) axes. Counting also the zero label,
\[
 4^n\le \sum_{j=0}^d {M\choose j}\le(eM/d)^d
\]
for \(1\le d\le M\), with larger \(d\) already sufficient for the lower bound. Substituting \(d=(2-\delta)n/L\) gives a base-two logarithm at most \((2-\delta)n[1+O(\log L/L)]<2n\) for fixed \(0<\delta<2\) and large \(n\). Monotonicity rules out smaller budgets. The same count implies that a uniformly chosen target falls below this width with exponentially small probability.

**Upper bound.** Reserve one data qubit as a hub. Divide the rest into \(b=\lceil(n-1)/\ell\rceil\) blocks, \(\ell=\lfloor(L-2)/2\rfloor\). Install every nonzero axis supported on the hub together with any one block. This uses at most \(4b4^\ell\le M\) for sufficiently large \(n\).

If the target has a nonzero hub label and \(h\) active blocks, use one term per active block. Require the running hub label to stay nonzero and change at every addition, ending at the desired label. Such a sequence is obtained backwards by choosing any different nonzero predecessor on the hub. Each increment is the sum of successive hub labels accompanied by the desired fresh block. The pairing at each step is one because any different nonzero hub labels pair positively. A hub-only target is itself installed.

If the hub label must vanish, split the first active block target \(p\) into \(r\) and \(p+r\) with \(B(p,r)=1\), possible by nondegeneracy on the block. Use the preceding construction starting with \(p+r\) on this block and ending with some nonzero hub label. Append the same hub label together with \(r\). The hub cancels and the first block supplies the required positive pairing. Thus at most \(b+1\) growing terms and \(2b+1=(4+o(1))n/L\) pulses suffice for every target. In this upper bound the representation need not be shortest.

The resource \(M\) is the size of a direct control library. If implemented by a fixed deterministic exact programmable processor, distinct nonproportional unitary choices require orthogonal program states, as in [Nielsen and Chuang](https://arxiv.org/abs/quant-ph/9703032). A one-call program space of dimension \(m\) can then select at most \(m\) such choices. This interpretation counts a direct axis selector and treats angle control separately. A hardware inventory is not automatically a quantum memory bound. The result does not solve an unrestricted quantum processor model or the Majorana memory-rate problem.

## What this does and does not derive

The extra expense comes from making the identity and the constructed label interfere with the correct relative phase. The installed controls constrain that interference. The symmetry of the completed comparison table by itself sets no price difference. A finite but large system could install every axis. A restricted control set can also contain highly nonlocal shortcuts. The result gives a cost in control operations and a conditional speed bound. Deriving a particular spatial geometry or gravitational coupling would require additional physics.

## Verification

[Prices.lean](Prices.lean), [Packing.lean](Packing.lean) and [Match.lean](Match.lean) prove the indicated algebraic lemmas. The four upstream Lean dependencies are unchanged copies from [charge-separation](../charge-separation/README.md). The matrix, channel, Hamiltonian, combinatorial partition and asymptotic arguments above are paper proofs. [Checks](verify.log) independently enumerate short multisets and target labels in dimension four over the binary field, check signed chain words through four axes, sample 1,000 real-angle auxiliary-assisted circuits, and test every hub target up to six qubits. The numerical tests do not certify the general results. No literature priority claim is made.

Run `shasum -a 256 -c SHA256SUMS`, `./check.sh /path/to/built/obelisk-v6` and `python3 -B verify.py`. The replay used the built v6 checkout `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` and Lean 4.36.0. The finite checks use NumPy.
