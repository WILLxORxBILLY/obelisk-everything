# Why would the capacity to enact charge distinctions be finite?

The primitive does not force finitude. A closed statistical experiment can force it. The decisive issue is whether an independently selected turn can leave the population of active charges unchanged while every turn remains accessible.

## Scope

Work in the binary comparison model used in the earlier separation and composition studies. We already allow addition of reports by XOR, identify identical reports and assume a symmetric comparison with zero diagonal. Completing by finite sums gives a binary vector space \(V\) with an alternating pairing \(B\). Bilinearly extend the table on formal sums, then quotient by the radical. This identifies exactly the equal reports on the original probes and makes the form nondegenerate. No bound on dimension is built in. Assume at least one active charge.

A charge is an element of \(V^\times=V\setminus\{0\}\). Use the previously studied turn
\[
 T_qx=x+B(x,q)q .
\]
It is involutive since \(B(q,q)=0\). When \(B(x,y)=1\), the turn about \(x+y\) sends \(x\) to \(y\). Two active charges always have a common positive neighbor. Indeed their two nonzero binary linear functionals either coincide or are independent, so both can be made 1 simultaneously. Thus two unrestricted turns suffice between any two active labels. See [Cone.lean](Cone.lean).

Capacity here counts distinct sharp charge turns that can be selected exactly. It does not count arbitrary states, all possible rotation angles, or the number of operations in a time interval. The probabilistic and Hilbert space realizations below are additional structures.

## The Stationary Charge Theorem

Let the input charge \(X\) and controller \(Q\) be independent, with discrete probability masses \(w,d\) on the active set. Give zero mass to the zero label. Suppose \(d(q)>0\) for **every** active \(q\). No lower bound on these probabilities is assumed. Then
\[
  T_QX\ \overset{\mathrm{law}}=X
  \quad\Longleftrightarrow\quad
  |V|<\infty\ \text{and}\ w\ \text{is uniform on}\ V^\times.
\]
In particular one population can supply both draws. Every label having positive mass permits countably infinitely many labels.

**Proof.** By independence and involutivity the outgoing mass at \(x\) is
\[
 (Pw)(x)=\sum_q d(q)w(T_qx).
\]
Every discrete probability has a positive largest atom \(M\). Pick any atom of mass \(b>0\). Only finitely many can have mass at least \(b\), and their maximum works. At any maximizer, stationarity makes a weighted average of numbers at most \(M\) equal to \(M\). Each positive-weight summand must attain \(M\). Propagate this statement through the two turns above. Every active label has mass \(M\), so there are exactly \(1/M\) of them. Conversely every turn permutes the active labels, hence preserves the uniform law. This direction needs no support assumption. The forward implication is checked in [Stationary.lean](Stationary.lean).

The same maximum proof works whenever finite words in the supported turns act transitively. More generally the law must be constant on every orbit. To see this, apply the maximum argument separately inside each positive-mass orbit. Infinite orbits must carry zero discrete stationary mass. Any mixture of uniform laws on finite orbits is stationary.

## The Collision Theorem

There is an observable cost to discarding the independent controller. For two independent copies the chance of equal charge readings is \(C(w)=\sum_x w(x)^2\). With \(w_q(x)=w(T_qx)\),
\[
 C(w)-C(Pw)=\tfrac12\sum_{q,r}d(q)d(r)\sum_x(w_q(x)-w_r(x))^2 .
\]
Expand the squares and use that each turn is a permutation. All sums converge since the laws are normalized and the squared distances are bounded. Under full active support, equality implies all \(w_q\) coincide. At each active \(x\), the choice \(q=x\) fixes \(x\), so their common value there is \(w(x)\). The stationary theorem applies. Hence **on an infinite fully driven discrete repertoire each independent turn strictly decreases collision probability** when its controller is ignored. Conditional on a known controller the distribution is merely permuted. This calculation assigns no thermodynamic work.

Two limits matter.

* For exact stationarity without full access, take a direct sum of countably many binary planes. Select plane \(i\ge1\) with probability \(2^{-i}\), then one of its three active labels uniformly. Every sampled turn permutes its own triple and fixes all the others. This law is stationary, and these labels span the entire space. A label combining different planes never drives the apparatus.
* For full access and approximate stationarity, choose \(w=d=(1-h)u+h v\), where \(u\) is uniform on the active labels of one finite nondegenerate block and \(v\) has full support on the countable active set. Conditional on both draws coming from \(u\), the output law is \(u\). Thus the total variation distance between output and input is at most \(1-(1-h)^2+h\le3h\) by comparison with \(u\). No fixed positive tolerance in that distance certifies finiteness.

## The Infinite Processor Theorem

Charge and otherness, even with all the turns and a bounded Hamiltonian, permit a countably infinite set of exact choices. Use
\[
 V=\bigoplus_{i\ge1}\mathbb F_2^2,\qquad
 B((a,b),(c,d))=\sum_i(a_i d_i+b_i c_i)\pmod2 .
\]
A nonzero coordinate has a partner in its own plane, so all profiles separate. Each charge has finite support.

For a quantum realization use the Hilbert basis indexed by finite subsets of the positive integers. Let \(X_i\) toggle membership of \(i\) and \(Z_i\) multiply by minus one on subsets containing \(i\). The finite products \(P_v=i^{\sum a_i b_i}X^a Z^b\) are Hermitian involutions with commutation sign \((-1)^{B}\). The quarter turn \(R_v=(I+iP_v)/\sqrt2\) fixes commuting Pauli labels and takes an anticommuting label \(x\) to \(x+v\) up to phase, by direct multiplication.

Use a program register with orthonormal basis indexed by all active \(v\). On program times data set
\[
 H=\bigoplus_{v\ne0}(I-P_v),\quad 0\le H\le 2I,\qquad
 e^{-i\pi H/4}(|v\rangle\otimes\psi)=e^{-i\pi/4}|v\rangle\otimes R_v\psi .
\]
This is one fixed unitary in units with \(\hbar=1\). All choices use the same time, preserve their program and work on every input. The infinite program space is charged in full. The model does not bound the number of orthogonal low-energy states, the cost of preparing a program, spatial locality or the sum of strengths of separately installed control terms. A bound on the norm of the whole Hamiltonian alone cannot supply those restrictions.

For exact deterministic unitary programming the dimension cost is sharp. In an isometric implementation a pure program \(p\) must give \(U_p\psi\otimes e_p\) with a fixed environment vector, since the data output is pure and linearity on superpositions makes the environment independent of the input. Inner products give
\[
 \langle p|r\rangle I=\langle e_p|e_r\rangle U_p^\dagger U_r.
\]
Different actions up to phase therefore require orthogonal programs. Mixed programs give the same conclusion by decomposing into pure states, since a pure output cannot be a nontrivial mixture of different states. Distinct active labels induce different turns because the image of \(T_q-I\) is the line generated by \(q\). The minimum program dimension for this menu is exactly the active count. This is the exact programming setting of [Nielsen and Chuang](https://arxiv.org/abs/quant-ph/9703032). The processor need not sample programs from a stationary law.

## The Reciprocal Probe Theorem

There is a second criterion that works even for uncountable label sets. Let \(\mu\) be a countably additive probability on the same \(V\), with measurable singletons, \(\mu\{0\}=0\) and \(B\) measurable for the product sigma algebra. Define
\[
 p(x)=\Pr_{t\sim\mu}[B(x,t)=1],\qquad
 \Pr[B(x,t)\ne B(y,t)]=p(x+y).
\]
Call the law faithful if \(p(x)>0\) for every active \(x\). It need not place positive mass on each label. For faithful laws
\[
 |V|<\infty \quad\Longleftrightarrow\quad \inf_{x\ne0}p(x)>0 .
\]

**Proof.** The finite implication is immediate. Suppose the floor is \(\delta>0\). Any set \(G\) of probes with mass greater than \(1-\delta\) separates every pair. Otherwise their difference would have detection probability below \(\delta\). A finite such set implies \(|V|\le 2^{|G|}\), settling all discrete laws.

In general approximate the event \(B(x,t)=1\) in product probability by a finite union of measurable rectangles to error less than \(\delta^2/4\). This approximation follows because the sets approximable to arbitrary accuracy by the rectangle algebra form a sigma algebra. Complement preserves the error, finite unions add errors, and every countable union can first be truncated in probability. By integration over \(x\), the set \(G\) of rows whose error is less than \(\delta/2\) has mass greater than \(1-\delta/2\). Two different rows in \(G\) cannot have the same approximating row, since they would disagree with probability less than \(\delta\). A finite rectangle union has only finitely many different rows. Hence \(G\) is finite and, by reciprocity of the population, consists of legitimate probes. This completes the proof.

The distinction between an internal and an external probe is essential. For the infinite direct sum, an infinite string of independent fair bits pairs with every finite-support charge, and every active charge has hit probability \(1/2\). Almost surely that string is outside the direct sum. Conversely a tailored internal probe can always detect a known nonzero difference with certainty.

## The Hidden Subspace Theorem

For an infinite system with a faithful internal law and every \(\varepsilon>0\), there is an infinite-dimensional subspace \(W\) of mutually commuting labels such that
\[
 \Pr_t[B(w,t)=0\ \text{for every }w\in W]>1-\varepsilon .
\]
The same draw misses the whole subspace.

**Proof.** There are infinitely many active labels with \(p(x)<a\) for every \(a>0\). Finitely many would give a positive global minimum using faithfulness. Having chosen \(x_1,\dots,x_{j-1}\), write \(L\) for their finite span. Among infinitely many labels with \(p<\varepsilon 2^{-j-2}\), infinitely many have the same comparison pattern on \(L\). Select two in that class in different cosets of \(L\). Their sum \(x_j\) lies outside \(L\), commutes with \(L\), and has \(p(x_j)<\varepsilon 2^{-j-1}\) by the union bound. Their span \(W\) has the asserted property by the countable union bound over the basis and bilinearity. These turns can remain perfectly distinct for separately chosen tests.

## The Bounded Amplification Theorem

Suppose some active charge \(y\) has \(p(y)>0\). If a common finite \(K>0\) satisfies \(p(T_qx)\le Kp(x)\) for every turn and every label, then \(V\) is finite. Indeed two turns reach \(y\), giving \(p(x)\ge p(y)/K^2\) for every active \(x\). Conversely any faithful finite law has a finite gain bound. This is sensitivity relative to a fixed experiment. Unitary conjugation preserves the quantum trace distance between states.

If each permitted step of duration \(\tau\) amplifies this probability at most by \(e^{\gamma\tau}\), the total time to move \(x\) to a more detectable \(y\) is at least \(\ln(p(y)/p(x))/\gamma\) for \(\gamma>0\) and \(p(x)>0\). This extra rate assumption has physical content. It does not follow from an operator norm bound in the infinite processor.

## The Half-Swing Theorem

For a faithful internal law write \(A=\sup_{x,q}|p(T_qx)-p(x)|\). Then **\(A<1/2\) forces finitude**, and no larger universal threshold works.

For each active \(x\), neighbors satisfy
\[
 \sup_{y:B(x,y)=1}p(y)\ \ge\ (1+\mu\{x\})/2 .
\]
To see this, form \(Y_n\) by summing \(n\) independent probes, each included independently with probability \(1/2\). For each fixed \(t\),
\[
 \mathbb E(-1)^{B(Y_n,t)}=(1-p(t))^n=:f_n(t).
\]
Condition on \(B(Y_n,x)=1\), an event of probability \((1-f_n(x))/2>0\). Multiplying by its indicator shows that the conditional expectation of the sign at \(t\) is
\[
 \frac{f_n(t)-f_n(t+x)}{1-f_n(x)} .
\]
It tends to zero except at \(0,x\), where the signs are respectively \(+1,-1\). Integrate in \(t\) and use bounded convergence to obtain the neighbor estimate. These integrals only require the finite XOR of the measurable comparisons, even if addition is not assumed measurable as a map into \(V\).

Every such neighbor is reached in one turn. Hence \(p(x)\ge1/2-A\), which proves the implication. For sharpness take the direct sum of blocks of \(m\) binary planes. Choose block \(i\ge1\) with probability \(2^{-i}\), then a uniform active charge inside it. The law is faithful and
\[
 p(x)=c_m\sum_{i:x_i\ne0}2^{-i},\qquad c_m=\frac{4^m}{2(4^m-1)}.
\]
The swing is at most \(c_m\). Choose \(x\) supported in block \(j\), and \(y\) nonzero in every block through \(j\), zero afterwards, with \(B(x_j,y_j)=1\). Their one-turn difference in exposure tends to \(c_m\) as \(j\to\infty\). Thus \(A=c_m\downarrow1/2\) as \(m\to\infty\). Sharpness here concerns the infimum, with no claim of attainment at equality.

## The Charge Census Theorem

With a faithful internal probe, if the detection probability is invariant under all turns, transitivity makes it a single positive number \(p\) off zero. The reciprocal probe theorem gives finitude. In a finite nondegenerate alternating space, splitting off planes of positively paired vectors and passing to their orthogonal complements gives \(N=|V|=4^n\). For every active probe precisely \(N/2\) labels have positive comparison, by the kernel count for a nonzero linear functional. Averaging over active labels therefore gives
\[
 p=\frac{N}{2(N-1)},\qquad |V^\times|=\frac1{2p-1}.
\]
The same average holds for unequal exposures, so uniform active probing maximizes the minimum and the optimum is unique. Indeed \(\sum_t\mu(t)(-1)^{B(x,t)}=1-2p(x)\). Multiply by \((-1)^{B(x,y)}\) and sum over \(x\). Character cancellation gives \(N\mu(y)\) on the left. Constant active exposure gives \(2p\) on the right for each active \(y\).

For independent draws from a stationary population with full access, the coincidence rate is \(1/(N-1)=2p-1\). This is an exact identity of probabilities, and finite observations cannot by themselves certify exact stationarity.

## Verification and dependencies

Run `./check.sh /path/to/obelisk-v6` using a built checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` with Lean 4.36.0, Mathlib and the existing Obelisk bridge dependencies. Then run `python3 -B verify.py`. The archive includes the local source files and logs. It depends on that external build.

* Four foundational modules were copied from the preceding charge separation study. [Finitude.lean](Finitude.lean) checks the finite panel argument, the implication from finite approximation to finitude, the rare-label result, bounded amplification and the half-swing implication given the neighbor estimate. [Discrete.lean](Discrete.lean) proves the approximation premise for arbitrary normalized nonnegative discrete masses. [Stationary.lean](Stationary.lean) proves the central forward stationary theorem independently of any detection or approximation premise.
* The general product-measure approximation, infinite constructions, collision identity, hidden subspace, neighbor estimate, sharpness and census arguments are mathematical proofs in this note. They have no claim of full Lean formalization. [verify.py](verify.py) checks finite cases in exact arithmetic. See [Lean log](check.log) and [finite checks](verify.log).

These deductions identify what a stationary, fully accessible population would require. Independence of the controller, stationarity, unrestricted access, selection of a discrete law and the quantum implementation are additional hypotheses. None establishes spatial finitude, a temperature, a gravitational field equation or a limit on all possible physical information.
