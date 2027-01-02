# 30.2 · Reconstructing a reference from the tests

### Theorem 2 · Algebraic completion

In the real or complex involution algebra of the 600 hidden line relations, every representation is an amplification of the same 16-dimensional representation (unitary or orthogonal equivalence). Restriction from all 1,575 lines has a unique inverse on labeled operators. The game certifies a matrix factor **without** a prior dimension cutoff, a prescribed Pauli strategy, an accessible complex phase or possession of any of the missing tests. The converse is conditional on the tensor-product measurement model below.

Use $X_{ij,ab}$ for the reoriented hidden generators in §30.1. Reverse one edge by changing sign. The six equations on each triangle pair and their commuting pairs give, for distinct vertices on either side,
$$
 X_{ij,ab} X_{jk,bc} = X_{ik,ac}.
$$
This identity follows from the line signs alone. We now deduce a factorization in an arbitrary representation.

**First recover the lost minus sign.** Fix adjacent right edges $f,h$. For adjacent left edges $e,d$ set $U=X_{e,f}, V=X_{e,h}, W=X_{d,f}, Y=X_{d,h}$. The two ways of using the remaining cell have opposite signs, so $UY=-VW=-WV$. Multiplying by involutions gives $UV=-YW$ and $VU=-WY$. In particular for each row $e$ the product $P_e=X_{e,f}X_{e,h}$ satisfies $P_e=-P_d^*$ across an adjacency. Around a left triangle this implies $P_e=-P_e^*$ and $P_e=P_d$. Thus the two entries anticommute. Connectedness gives independence of row. Interchange left and right for the column assertion. Neither conclusion was imposed on disjoint contexts.

**Then extract both halves.** For distinct intermediate vertices define
$$
 L_{ik}^{(j)}=-X_{ij,f}X_{jk,f},\qquad
 R_{ac}^{(b)}=-X_{e,ab}X_{e,bc}.
$$
These are skew-adjoint unitaries, independent of $f,e$ respectively. Choosing $f=ab,e=jk$ makes the middle terms cancel, giving
$$
 L_{ik}^{(j)}R_{ac}^{(b)}=X_{ik,ac}.
$$
Vary one intermediate vertex at a time and cancel the opposite unitary. This removes both superscripts. Self-adjointness of the product proves that the halves commute. Reversal negates each extracted symbol. With $o$ distinct from $i,j,k$ one obtains
$$
 L_{ij}L_{jk}=X_{io,f}X_{oj,f}X_{jo,f}X_{ok,f}
             =-X_{io,f}X_{ok,f}=L_{ik}.
$$
Likewise for $R$. Therefore the four $L_{0i}$ square to $-I$ and anticommute pairwise, as do the four $R_{0i}$. They generate every hidden entry.

**Identify the type.** These relations span at most $2^8=256$ ordered monomials. For a concrete model take the full signed chart algebra. On each side the four star differences are a binary basis with the same relations. The two halves commute. The full basis has 256 independent elements in the twisted group algebra (associativity follows by bilinearity of $\eta$). The extracted products map onto that basis. Thus the presented algebra is exactly the full signed algebra. For a real model choose a hyperbolic basis of the split quadratic space (136 zeros including zero), realize each pair by real $X,Z$ on a distinct two-state factor, and correct the section by signs as in §30.1. The 256 signed monomials are an orthogonal basis of $M_{16}(\mathbb R)$ for trace inner product. Complexification gives $M_{16}(\mathbb C)$. Equivalently each half is the real Clifford algebra $\mathrm{Cl}_{0,4}=M_2(\mathbb H)$, and the two quaternionic types cancel. A single triangle on each half generates $\mathbb H\otimes_{\mathbb R}\mathbb H=M_4(\mathbb R)$, as also follows by the same extraction inside one triangle (the triangle products follow directly by cancelling the repeated entry). Finite representations of a full matrix algebra are amplifications by the matrix-unit decomposition.

Every missing singular grade is the sum of a hidden pair, so its operator is prescribed by that line product. The chart model realizes all those requirements with the original signs. This proves existence and uniqueness on the original space. It does **not** yield simultaneous classical values for all the operators.

### From a win to the relations

Use separated finite-dimensional parties sharing an arbitrary density. A perfect win must obey every supported incidence, with no communication. Purify by an inaccessible register. For each binary entry let $A,B$ denote the signed marginals of the respective local measurements. These are Hermitian contractions, even for joint POVMs. On the purification $\psi$, consistency implies $\langle A\psi,B\psi\rangle=1$, so $A\psi=B\psi$ and both norms are one. Consequently $A^2,B^2$ are identity on their reduced supports. Moving an operator to the other party also proves that it preserves its local support. Compress the line POVM there. A joint POVM with projection marginals has commuting marginals, since each positive refinement is supported inside the corresponding projection. The parity rule on its outcomes gives the signed product. Transporting products in reverse order to Bob yields exactly the line relations on his support. Conversely projective joint measurements for Alice and transposed single tests for Bob on a maximally entangled pair implement the game.

The same reasoning works on the span of a family of preparations served by the same questions. Equality of two copies of a marginal on each purification implies equality on the span of their local supports. In particular Alice's choice of a late comparison need not be sent to Bob. There is a single representation on his side. On Alice's side the common marginals exist on that span for every context appearing at each history. This is the point of charging the **incidence label**. If Bob is told the square, the representations need agree only within each square. Reusing one dimension-four pair wins them all. With the square index given to both, the classical incidence value becomes $17/18$ (one bad equation per square). The peer row/column version has value $8/9$ by the parity contradiction and one-cell adjustment. It also forces dimension four. Transport each intersection to Bob, then use both row and column parities on his support. In contrast the unlabelled 600-line game forces 16 and has classical value $14/15$.

**Hiding versus supplying a reference.** The reconstructed operators act in a representation forced by the perfect correlation. A player with only the product panel and no signed rotations has no such operational permission. Even in a successful strategy the decomposition is fixed only up to local basis and unused multiplicity. It authenticates no physical orientation. A real 16-space for the composite does not give two real four-space models for its halves. Each $M_2(\mathbb H)$ needs eight real dimensions in isolation. Product tests here mean compatible tests in commuting subalgebras or their separate complex realizations, with an explicitly supplied common frame.
