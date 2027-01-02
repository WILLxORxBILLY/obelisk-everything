# From a distinction to the fermion algebra

**Question.** What has to be preserved beyond the ordinary endpoint of an insertion? The answer below is exact for reversible, binary refinements of a Boolean bank. There is no unconditional spin-statistics theorem in F1–F22.

## 1. Obtain a bank from actual grades

Use the historical J8 otherness rows in mask notation
$22,41,73,134,97,146,148,104$. Use F8's alternating pairing $B$ and the [historical odd squares](SOURCES.md) on its eight ports. They fix
$q(x)=\sum x_i+\sum_{i<j}B_{ij}x_ix_j$ over the binary field. The first term is a convention about square returns. Changing it by a linear form keeps all comparisons. Positive productions close on the 120 odd grades. A reproducible mutually positive list found inside them is
$$
(e_1,\ldots,e_8)=(1,2,5,34,63,69,185,209).
$$
[Native receipts](data) check actual production, comparisons, turns and signed square returns. These eight **grades** are distinct from the eight initial coordinate ports. Their comparison matrix is zero on the diagonal and one elsewhere. In even size $n$ this matrix squares to the identity over the binary field. The list is a basis. Consequently each subset $S$ is a different observable profile $x_S=\sum_{i\in S}e_i$. All membership bits are comparisons, for example $1_{i\in S}=B(x_S,\sum_{k\ne i}e_k)$. The state profiles may be even. Confining all states to the odd production panel would invalidate this construction.

For any pair, $e_i+e_j$ is produced, has odd square, and
$$
 B(e_i+e_j,x_S)=1_{i\in S}\oplus1_{j\in S}.
$$
Its F18 turn **transposes exactly those two occupancy bits**. This is also the recipient update of F19. F18 realizes all permutations of the frame. No positions or distances have entered. The subset size is conserved by these turns, though it is different from the quadratic charge $q(x_S)=|S|+\binom{|S|}{2}\pmod2$.

For the sequence of larger banks the additional supply is explicit. With an independent orthogonal copy of J8 append each of its frame vectors plus the sum $w$ of all previous frame vectors. When the earlier size is a multiple of eight, $q(w)=0$ and $B(w,e_i)=1$ on the earlier frame. The new frame has the same mutual law and odd squares. This uses F8 sum formation across copies. Positive production alone cannot join orthogonal copies. A finite historical bank does not generate an infinite stock. The theorems work at every even size with such a frame.

## 2. One order witness is enough

Compare two insertions of distinct missing grades. Either order ends at $S+i+j$. The ordinary endpoint has forgotten the order. Allow one additional binary label per subset, and take insertion from $S$ to $S+i$ to be a reversible bijection of these two labels. There is initially **no** rule for which bijection. Write it as addition of $b_i(S)\in\mathbb F_2$. Removal is the inverse edge. The insertion is restricted to an empty site. It is formation with a domain test, distinct from the F18 swap.

Measure the disagreement of the two paths by
$$
d_{ij}(S)=b_i(S)+b_j(S+i)+b_j(S)+b_i(S+j).
$$
A local relabeling by $g(S)$ adds $g(S)+g(S+i)$ to $b_i(S)$ and changes no disagreement. Require only that the **observed disagreement** be equivariant under relabeling the frame. This symmetry is available on base grades. Its extension to the reading is a premise.

**Rigidity.** In this class there are precisely two lifts up to local relabeling. A single observed disagreement anywhere is necessary and sufficient to select the fermionic one.

*Proof.* Symmetry makes the disagreement a bit $d_k$ depending only on the number $k$ of spectator grades present. Around any three-dimensional face of the Boolean cube, each edge is used twice, so the XOR of the six face bits is zero. The three lower and three upper faces give $d_k=d_{k+1}$. This propagates from $0$ to $n-2$, with one face sufficient for $n=2$. Write the common bit as $d$. In any enumeration of the frame,
$$
b_i^0(S)=d\,\#\{j\in S:j<i\}\pmod2
$$
has precisely these face bits. The difference between lifts with identical face bits sums to zero on every face. Integrate the difference along any increasing-by-inclusion route from the empty set to $S$. Adjacent interchanges of insertion order preserve the sum and connect all routes. This defines the required $g(S)$ on every vertex. Conversely distinct face bits cannot be gauged together. There are $2^{2^n-1}$ labeled choices per class since only the constant relabeling fixes every edge. This proves the result without hypotheses of projective group multiplication, linear edge functions or context independence.

**Sharpness.** An endpoint-only bank cannot answer if the routes agree when their label differs. One extra bit attains the minimum to transport this distinction, since every subset admits two sheet values once one negative loop can be traversed and transported there. Without the order witness, the all-zero lift shares every ordinary endpoint, comparison, production and turn. Without equivariance, $b_2(S)=1_{1\in S}$ and all other bits zero gives one negative pair and all others positive in sign. More generally the precise replacement for symmetry plus a witness is unit disagreement on every square. For an arbitrary lift the number of independent face tests is $n2^{n-1}-2^n+1$. Indeed the kernel is the vertex relabelings just proved, so this is the rank and is optimal for binary linear tests. More than two sheets can carry other information. The bit theorem concerns the minimal reversible repair.

## 3. What the historical square law buys

At the algebraic level it supplies the witness **if the observed return is the transported label**. Suppose an unrestricted toggle $U_i$ has a central double return bit one, and the composite $U_j U_i$ also has double return one. Then reversing the two toggles changes the order bit, since the two individual double returns cancel. Equivalently the commutation bit is
$q(e_i+e_j)+q(e_i)+q(e_j)=B(e_i,e_j)=1$.
A representative realizing all these laws adds $b_i^0(S)+1_{i\in S}$ on a toggle. The extra term marks the downward toggle. Undoing an insertion uses the inverse, not a second positive toggle. For an arbitrary subset of toggles the squared return counts one per toggle and one per distinct interchange, recovering $q$. Thus the signed word contract of the actual dictionary already **implements** the right algebraic choice. It does not prove that every executed profile addition transports that label. A bank with an independent signed-word calculator and unsigned insertions passes the calculator's tests. The identification is falsifiable by a single transported diamond under the symmetry condition.

There is a combinatorial alternative to measuring signs. Keep ordered lists of distinct insertions at a fixed subset, identifying histories up to even reordering. For size at least two this has the two orientations. Stabilize the empty set and singletons with the same two reference labels. Appending a label and sorting gives a representative of the above lift (reverse the enumeration if using the opposite sorting convention). Demanding retention of the parity distinction is the extra reading. Quotient by all permutations and it disappears.

## 4. Representation from counting

Form formal integer differences of the two label counts at each subset. Exchanging labels is now negation by subtraction. The sum of the counts instead gives the unsigned representation. This splitting can be used without a scalar product. On basis symbols $[S]$ in the difference ledger, define
$$
D_i[S]=
\begin{cases}
(-1)^{b_i(S)}[S+i]& i\notin S,\\
0&i\in S ,
\end{cases}
\qquad C_i=D_i^{\mathsf T}.
$$
Transposition just reverses an admitted edge. With the order witness the relations are
$$
D_iD_j+D_jD_i=0,\quad
C_iC_j+C_jC_i=0,\quad
C_iD_j+D_jC_i=\delta_{ij} I.
$$
Two opposite routes on a square have opposite signs, also when one or both edges are reversed. If one order is blocked so is the other for distinct sites. At a single site the two backtracks are complementary identity restrictions. This proves the canonical anticommutation relations (CAR) **over the integers**, without a primitive Hilbert space. Conversely applying the first relation to every admissible subset forces every face bit one. In characteristic two a sign test is lost. The subtraction here is of ordinary integer multiplicities.

These operations generate all integer matrix units. $\prod_i C_iD_i$ isolates the empty subset. Left creation and right removal then give every $[S][T]^{\mathsf T}$ up to sign. Conversely in the abstract unital CAR algebra the relations sort words to at most $4^n$ normal monomials. Mapping this spanning list onto the $4^n$ independent matrix units shows it is a basis over the integers (a surjective square integer matrix has determinant a unit). Thus the algebra itself is $M_{2^n}(\mathbb Z)$. Every nonzero unital representation over a field has dimension at least $2^n$ by the equivalent diagonal matrix units. Over complex numbers it is copies of the defining module, unitarily so for adjoint-preserving representations. The normalized count pairing below will provide a positive functional. A physical complex amplitude or controllable phase is a different requirement.

**Dimension warning.** The historical eight signed axes on four wires generate a Clifford algebra of eight odd generators. They certify the comparison and square convention. Our eight **occupation addresses** give 256 profiles and eight creation/removal pairs. The latter algebra includes all the membership projections. The four-wire carrier alone cannot represent that full algebra.

## 5. Which turns can all be counted without signs?

On an undirected edge $ij$ count a turn only on a hit. Require its transport on the difference ledger to remove the occupied endpoint and insert the other,
$D_jC_i+D_iC_j$. This lift of the recipient change is an additional composition rule. Allow a single common relabeling of subsets and require all admitted transports to have coefficient $+1$ in that labeling. This means counting accepted words by ordinary multiplicity even on the difference ledger. Include every occupation sector.

**Classification.** A graph permits such a labeling iff it is a disjoint union of paths. A maximal admissible graph on all sites is one path, unique up to relabeling and reversal. There are $n!/2$ labeled maximal choices for $n\ge2$. This is a special case of the classical [balanced exterior-power criterion](SOURCES.md).

*Proof.* A hop has sign given by the number of occupied sites strictly between its endpoints in the chosen enumeration. Equivalently it records the permutation of particle labels needed to sort them after the move. Along any closed sequence the sign is their net permutation sign, invariant under relabeling the sheets. A degree-three star with center $o$ and leaves $a,b,c$ allows
$a\to o\to c,\ b\to o\to a,\ c\to o\to b$
from two particles on $a,b$. This exchanges them and returns the set. On any cycle label consecutive vertices $1,2,\ldots,k$. From $\{1,2\}$ move $2$ through $3,\ldots,k$, then $1$ to $2$, then $k$ to $1$. This also exchanges the particles, even for a triangle. Both are forbidden. Remaining components are paths. Lay them consecutively in path order and no allowed hop changes sorted order. Endpoints of distinct paths can still be joined after choosing a fresh common enumeration. Maximality gives one path. A connected graph already suffices. Only the one- and two-particle sectors are needed for the obstruction.

For the unsigned lift **every graph** works. If individual negative hops are permitted, all pair turns remain available in the signed model too. If the lifted turn can silently discard and reinitialize the label, permutation of the underlying bits always works. Neither the path nor its orientation is forced by otherness alone. A choice among relabelings cannot be made equivariantly from a fully symmetric frame of size at least three, since no path edge set is invariant under all permutations. What is forced is the isomorphism class under maximal positive transport. This order need not coincide with a separate instrument's arrival order.
