# What a quantum boundary must retain

**Exact finite theorem.** Let all input states be allowed. Fix a family of binary projection tests on a finite Hilbert space and total quantum channels as commands. Only one final measurement is required, chosen after any word of length at most T including the empty word. Suppose every pulled-back test remains a projection through this horizon. The simulator uses a fixed CPTP preparation, a unitary per command, and a fixed effect per test, with no free side register, disposal during updates or external clock.

Generate $A_j$ from identity and all tests pulled back through at most j commands. Write $A_j\simeq\bigoplus_i M_{d_{ji}}$. Restriction along inclusion or one Heisenberg command $g:A_{j-1}\to A_j$ decomposes each simple representation i into $B^g_{i\ell}$ copies of simple representation $\ell$. With one initial copy of every block of $A_T$, the exact minimum persistent dimension is

$$m_{T,i}=1,\qquad m_{j-1,\ell}=\max_g\sum_i m_{j,i}B^g_{i\ell},\qquad D=\sum_\ell d_{0\ell}m_{0,\ell}.$$

[Full proof and growth classification](logic/QuantumReview.md). The key point is that pulling sharp generators to sharp effects makes the channel multiplicative on their algebra. If $L$ is any Kraus operator of the preparation followed by an allowed prefix and F a device suffix effect, exactness gives $\sum_L L^*FL=p$ for a projection p. Positivity for F and its complement forces $FL=Lp$ separately. Thus on the span of reached supports every polynomial relation of the remaining tests holds. This yields a representation and the lower bound by comparing multiplicities. For attainment, initial compression drops off-block coherences and traces multiplicity spaces. At each step, intertwiners already prescribed on earlier layers consume identical subrepresentations on the two sides. Removing them leaves the same inequalities. Extend on the complements, then complete to one stationary unitary per command. This works even when device effects are unsharp off the reached subspaces.

## Consequences

**Static price.** At depth zero the cost is $\sum_i d_i$, with $M_d\otimes I_m$ costing d. Even the sector identity is charged. A set of sharp generators suffices even if products are never requested. Compare [Bluhm, Rauber and Wolf](https://arxiv.org/abs/1708.04898), where the hybrid budget permits classical storage. The static reduction uses standard operator algebra.

**Classical and quantum answers together.** Diagonal tests and deterministic maps recover [the release theorem](Memory.md). For a spectator $M_b$ observed by sharp generators in addition to all classical labels and left unchanged by the commands, the blocks become $M_b$ and the restriction matrices stay unchanged. Thus the exact optimum for the graph with a retained b-level quantum system is

$$b\big(\min(\chi,r)+2^{T+1}\tau_r\big).$$

This allows arbitrary correlated inputs across the classical sectors and the quantum system. The retained subsystem cannot absorb the missing classical history for free.

**Independent composition.** Give each factor a physical idle and allow all pairs of commands with separate tests. The algebras tensor by padding and the restriction matrices tensor. The maximum of a product of nonnegative demands over independent choices factors. Hence dimensions multiply. One visible bit with a single reset costs $T+2$, two independently resettable bits cost $(T+2)^2$, simultaneous reset of both costs $4+3T$. Synchronized controls can break equality.

**Unlimited horizon.** If sharpness holds for every word, the algebras stabilize at A. Bounded dimension for all horizons is equivalent to every command acting by automorphism on A. On stable layers inclusion retains every multiplicity. Bounded iteration from all ones must reach a stationary positive vector. Unitality preserves the weighted sum under each restriction, hence each one attains equality in every component at that vector. Its restricted representation is faithful, making the endomorphism injective and therefore surjective. Conversely automorphisms permute equal-size blocks and the minimal faithful representation implements them.

**Noncommuting example.** On $M_2\oplus\mathbb C\oplus\mathbb C$ use sharp tests resolving sectors and both X and Z within the qubit. Take the Heisenberg command $(B,c,d)\mapsto(\operatorname{diag}(c,d),c,d)$. The qubit representation restricts to two distinct scalar representations. After t steps the multiplicities are $(1,1+t,1+t)$, hence $4+2T$ dimensions. Adding another command with its diagonal conjugated into the X basis costs exactly the same. The two commands still require distinct actions.

**Failure tests.** A single binary effect with three distinct eigenvalues strictly between zero and one generates a three-block commutative algebra, yet a qubit suffices by measuring it at preparation and storing the binary answer. Restricted inputs can also defeat the operator-identity step. Repeated measurements and general process tensors are outside the theorem. The candidate contribution is the dynamic recurrence with its stationary realization. Priority against the dilation literature remains unresolved. This is a written argument.

## The Majorana graph target from the research memo

Take an even number N at least two of Hermitian Clifford generators in the complex irreducible Fock representation, restricted to **one fixed total parity** for even observables. Include isolated vertices. Let o and e count connected components of odd and even orders respectively. Put $\delta=1$ if $o=0$ and zero otherwise. For edge involutions $B_{ij}=i\gamma_i\gamma_j$ the algebra on this parity sector is

$$\bigoplus_{1}^{2^{e-\delta}} M_{2^{(N-o)/2-e}}(\mathbb C),\qquad
D_{\min}=2^{(N-o)/2-\delta}.$$

Charge all classical labels and require exact statistics on every state in that parity sector. A binary involution is equivalent to its positive spectral projection. The static theorem therefore applies even if only individual edge measurements are demanded.

**Proof.** Along a path the product of successive bilinears gives the endpoint bilinear times a known phase. Thus each component of order s generates its whole even algebra. A direct check uses s−1 generators $i\gamma_1\gamma_j$ with one root per component. They are pairwise anticommuting involutions. Their ordered monomials span all even monomials on the component and are independent in the full Fock representation. Pairing the generators two at a time by Pauli X and Y and multiplying remaining generators by their Z gives the usual two-generator recursion. Hence order $2a+1$ gives $M_{2^a}$ and order $2a$ gives two copies of $M_{2^{a-1}}$ distinguished by component parity. Different components commute and their monomials are independent before global restriction, so the full algebra is their ordinary tensor product.

If all orders are even, total parity fixes the product of the e central signs up to the orientation convention. Exactly half the sectors remain and each remaining block acts faithfully. If there are odd components, conjugation by the product of all Majoranas of one odd component commutes with the componentwise even algebra and exchanges the global parities. Thus the two restrictions are equivalent, neither loses any block. Counting block sizes gives the formula, including isolated vertices. For example, with four Majoranas one connected component costs two dimensions, two disjoint edges cost two classical labels, and no edges cost one. The two answers of size two support different algebras.

**Local forcing.** A unital completely positive map fixing $B_{12}$ and $B_{23}$ has both in its multiplicative domain since it sends each unitary to a unitary. As $B_{12}B_{23}=i B_{13}$ it fixes $B_{13}$ as well. Iterating gives every reachable endpoint. This establishes retention. A physically permitted instrument implementing the product with a fixed factor budget is a separate requirement.

**Quantitative check.** For a unital CP map $\Phi$ with $\|\Phi(B_e)-B_e\|\le\epsilon$ on every edge, errors in a length-l path product are at most $l\epsilon+(l-1)\sqrt{2\epsilon}$ in operator norm. Indeed write $\Phi(a)=V^*\pi(a)V$. The defect $\Phi(ab)-\Phi(a)\Phi(b)$ has norm at most $\|a\|\sqrt{\|I-\Phi(b)^*\Phi(b)\|}$ for unitary b. Apply this to the last edge and telescope. This is an upper bound, without a sharpness claim. If all minimal diagonal block projections are themselves answered to probability error at most ε by a single decoded channel, then $D\ge (1-\epsilon)D_{\min}$ by preparing one state on each projection and summing the traces of the corresponding decoding effects. This final bound needs the joint measurement or a common decoder. It does not follow merely from independent approximate edge tests.
