# The Tetrahedral Parity Theorem

For holes **01,02,03,12,13** in the split exterior model, every finite-dimensional solution has a simultaneous Pauli replacement in no greater dimension. This includes all 30 relabelings. The exact finite dimensions at the minimum are 8, 16 and 32. No central commutator assumption is needed. The proof below is mathematical. The two programs test the construction independently of the proof.

## 1. Model and inherited reduction

The five core rows have even incidence in every column and an odd number of minus signs. The three extra rows a,b,c have private columns at a and b, none at c, and both exterior types ac and bc. A hole is a two-core-row support admitting a column on none of the extra rows. A solution is a list of Hermitian involutions on a common nonzero finite-dimensional complex space. Each row commutes pairwise and has its prescribed scalar product. Identity and repeated values are permitted. A Pauli solution uses signed Hermitian tensor Paulis.

Use [the prior reduction, §1](prior/Proof.md). Reserve the private products for the final reset. Drop exterior ab and absorb abc into ac. Write W,V for the ac,bc products. W fixes every a tag and V every b tag. Both fix all c tags and commute with each other. Their product is, up to the prescribed sign, the product C* of core c tags. The core weight-four columns commute with the entire core. Marked ones commute with W,V by one direct test and the product equation, so fix their signs on a nonzero sector. Retain all unmarked weight-four columns, called heavies. Do not restrict either exterior factor to a heavy sector.

Use masks with weights a=1,b=2,c=4. Merge identical supports and absorb strict supersets into a present submask. When c membership is lost also multiply the moved factor into W if it bears a, otherwise V if it bears b. Its row tests give the necessary commutations. Retain c-only over the empty mask at each hole. Thus the active masks form an antichain, and a hole g has an empty tag and optionally a c tag G_g. Let D be the holes with such a tag available. At every site i write P_i for its total, C_i for its c aggregate, and D_i=P_i C_i for its non-c product.

Recall why this gives a three-qubit core. On a joint heavy sector the five products of incident totals are signs with product −1. Eliminating the edges through 0 gives
\[
(12\ 13\ 14)(12\ 23\ 24)(13\ 23\ 34)(14\ 24\ 34)=-I.
\]
Incident commutations cancel 12,34, then 14,23 in nested order. Thus 13 and 24 anticommute. Relabeling proves anticommutation precisely at disjoint sites, called neighbors. The six totals away from 0 form three independent anticommuting pairs. Diagonalizing one of each pair and translating by the other splits off three qubits. All other totals are signed products. Every tag has just I and its own P_i components over the multiplicity space, since its incident totals including itself span the five-dimensional perpendicular (at 12 use 12,13,14,23,24). Thus conjugation by *any* neighbor implements the same flip, written prime. These identities hold across all heavy sectors. Tested commutations between distinct sites persist under independent flips, since a neighbor can be chosen that neither equals nor neighbors the other site, by the Petersen graph's girth five and degree three.

## 2. The Common Center Theorem

The active path is 04–23–14. Its isolates are 24,34. The four arms 04,14,24,34 all meet at core row 4. All their tags commute across arms.

Call a central mask viable if at each leaf there is a mask disjoint from it. A nonviable central tag commutes with the entire total of a blocking leaf. By the common flip it commutes with **both** leaf totals and also P_01. Some central mask must be viable since P_23 anticommutes with P_04.

If a viable mask other than c exists, give that mask the center total and give each leaf total to a disjoint mask. Put each isolate on any mask, each hole on its empty tag, and all heavies at identity. For center a,bc or ab take W=I. For center b or ac take W=C*. In the ab case both leaves must be c and their two exchanges with the center cancel. For the other cases one private family has no contact with the c product. With V=±WC* all tests hold. A viable c with a common private singleton at the two leaves also gives dimension eight, using W=I for two a's or W=C* for two b's. These are direct solutions.

Henceforth only c is viable, and the leaves have no common private singleton. The central c tag is unique by the antichain rule. Every other central tag is even under the flip. Consequently C_23 is **odd** under the common flip. The other central masks are a subset of a,b or ab alone. Put t=1 or 2 for an available private singleton, choosing either if both occur. Set t=0 when neither occurs.

When t=0 the hole 01 cannot have a negative flip. For no other central tag this is immediate from P_23=C_23. Otherwise the central ab commutes with each leaf total by nonviability and with each leaf non-c tag by its private tests. It therefore commutes with each leaf c aggregate too. So P_23 fixes both leaf aggregates, and it fixes C* by rigidity. The only remaining neighbor is 01, proving the assertion. An even G_01 need not be scalar.

## 3. The Tetrahedral Record Theorem

Use the arms as four vertices. Each of the six sites away from 4 is an edge joining the two arms it neighbors. This is the complementary edge correspondence of a tetrahedron.

| Site | Arms affected | Opposite site |
|---|---|---|
| 23 | 04,14 | 01 |
| 01 | 24,34 | 23 |
| 02 | 14,34 | 13 |
| 13 | 04,24 | 02 |
| 03 | 14,24 | 12 |
| 12 | 04,34 | 03 |

For each arm use type A or B if just that private singleton occurs, F if both occur, R if ab occurs, and C if all tags contain c. This exhausts the reduced masks. Types R,C are rigid. C occurs only at isolates, since c is viable at the center. In the programs these five types have codes 1,2,5,3,4 respectively. The code F is a choice of singleton masks, not a mask ac.

Choose a subset U of D, excluding 01 when t=0, and put S={23}∪U. Its vertices have degree parities q_i. Require every R vertex to have even degree, and every C vertex to have degree zero. Call such S admissible. Define

\[
 r(S)=\#\{\text{opposite edge pairs entirely in }S\},\qquad
 b=\min_{S\ \mathrm{admissible}}r(S).
\]

For the second minimum choose A or B at each F. Require in addition that the number of odd B vertices be even. Call this the parity test and denote the resulting minimum by f. Empty minima are infinite. Let h mean that an available unmarked heavy contains row 4. Let l mean that some F arm neighbors the center or a hole in D, including a hole whose aggregate must be even. Then in this residual case

\[
\boxed{d_{\rm unitary}=d_{\rm Pauli}=8\,2^k,\qquad
 k=\begin{cases}
 \min(f,b+1)&h\text{ or }l,\\
 f&\text{otherwise}.
 \end{cases}}
\]

The convention for infinite k is infeasibility.

## 4. The Cut Parity Theorem

For a product of arm totals P_T fixed by C*, conjugating C* gives the product of the flip ratios Q_g=C_g'C_g over the edges crossing the cut T equal to identity. Arm c factors do not participate. Ratios at distinct sites commute by independent flips. Each edge in this cut can be flipped *alone* by its opposite site among the six. This inverts its ratio, so each participating ratio is involutory. Those ratios commute with all totals, all heavies and every c aggregate, by involutivity locally and independent flips elsewhere.

Apply this first to every rigid arm. Type C actually forces each touching ratio positive since P_i=C_i. The central ratio is already −I. Take joint sectors of the heavies and the involutory ratios just obtained. In any such sector select the negative edges among these known ratios, omitting unknown holes. This gives an admissible S. Unknown signs were not assumed positive in the operators. The only constraints used so far involve known ratios.

On that sector Y_g=P_g C_g for selected edges commute with every core total. Their exchange matrix is exactly adjacency on selected opposite pairs. Indeed the c factors commute, and on an opposite pair the core exchange and two crossed exchanges give three minus signs. Hence each sector has dimension divisible by \(8\,2^{r(S)}\). This is the eigenspace translation argument of §1 applied to r further pairs. In particular b is a lower bound on the number of auxiliary qubits in the dimension bound. Neither W nor V has been restricted.

If h and l are both false, let T be the B arms. W fixes all other arm totals. In particular any F arm has no neighboring c action, so C* fixes its individual private tags and W fixes its b tag too. The product of all arms is scalar by core row 4 after marked heavy restriction. Therefore W fixes P_T. V fixes it directly. Apply the cut argument also to T before counting sectors. Its equation is exactly the parity test since the cut parity equals the sum of degrees in T. F arms have degree zero. This proves the lower bound f. The argument still applies if the heavy product on row 4 is scalar on the entire space under consideration.

At dimension eight all heavies are scalar and each site tag is ±I or ±P_i, by the two-component rule and the involution equation. At least one tag per arm carries P_i. Read every negative edge, including unknown ones, since all flips now have signs. An F arm can use the private color of a carrying tag, or either if c carries the total (then q_i=0). Each B choice requires W's exchange bit q_i, whereas other choices require zero. The arm product is scalar, so their sum must vanish. Thus dimension eight requires f=0.

For later use, if l holds and b is finite with f>b, then b=0. Indeed a b-minimizer fails parity. All F vertices must be even, else changing a single choice would repair it. Odd A and odd B vertices both exist since the total odd count is even. With an F present this leaves at most one rigid vertex. If neither leaf is rigid the center alone is admissible. Otherwise a rigid leaf needs one incident hole in addition to 23, and there is an available one by feasibility. Its other endpoint is nonrigid. Selecting just this hole with 23 has cost zero.

These facts prove the full lower bound. If f>b and b=0, dimension eight fails and dimensions are multiples of eight. If f>b and b≥1, l is false. With h present any dimension below twice the sector bound would consist of a single sector of dimension \(8\,2^b\). All heavies would then be scalar, so the cut argument for T gives the stronger bound f, a contradiction. This uses saturation only after sector counting. If b is infinite the original rigidity tests have already excluded any solution.

## 5. The Opposite Pair Construction Theorem

Take a parity minimizer. Use the usual three-qubit core totals (labels in [base.py](base.py)). For each fully selected opposite pair give its ends X and Z on a new qubit. Call these labels Y_g. Use identity Y for every unpaired selection. Give each selected edge its c tag P_g Y_g and a companion Y_g on the empty tag for holes or on t at 23. For t=0 this companion is identity. Give other holes just the empty total. Give each arm its total on the chosen singleton, on ab for R or on any available c-bearing mask for C. No selected edge touches the latter. At opposite selected edges the auxiliary sign exactly cancels the core sign between c tags. Other core and private tests follow by nonadjacency or the separate auxiliary qubits.

Prescribe W's core bit on each arm to be q_i for B and zero otherwise. Prescribe its bit on P_23 to be 1 only for t=2 with 01 selected. The latter is precisely the requirement that the b companion be fixed by V. Require bit zero on every unpaired selected hole.

Here is why these core signs extend. The arms span a three-dimensional maximal commuting subspace with sole relation their sum. The parity test respects this relation. Modulo that subspace a site is determined by the pair of arms it touches, as seen by its four pairing bits. The center gives a nonzero vector. There is at most one singleton from each of the two other opposite pairs. One extra vector is independent of the center. The only possible dependence with two extras is a triangle in this tetrahedron, consisting of the center and two edges meeting at the same isolate. If 01 is selected in this case, deleting it leaves every degree even and strictly decreases cost. This contradicts minimality. Without 01 all requests are zero in this triangle case. Thus a core Pauli exists by nondegeneracy. On each full pair choose the auxiliary part of W to supply its two requested core signs against the Y's. This makes W fix all c tags. Then V=±WC* has every b test by construction, and W has every a test. The ab arms use q_i=0.

Any finite f is at most two. A cost-three selection uses all six edges and all degrees are odd, so there are no rigid arms. The leaves must have opposite singleton colors. Select 23 and a single available edge joining one leaf to an isolate whose available color matches the other leaf. The two odd vertices can now take the same color. This costs zero. Likewise b cannot require three pairs.

## 6. The Two Repairs Theorem

Suppose f>b+1 with b finite. The following changes cost one additional qubit. If f≤b+1 use §5 whenever applicable.

**A heavy through 4.** Take a b-minimizer and choose any singleton at F. Its arm requests have odd parity or it would pass. Write Z on one available heavy through 4 and append Z to the core totals at sites with bit one in an edge word y. Specify y on arms and on 23 by the same requests as in §5. Require its vertex sums to be the incidence of that heavy. The equation at 4 holds by odd parity. The remaining four demands sum to zero after subtracting specified edges, and the five holes form a connected graph there. Hence solve on a spanning tree. Append Z also to Y_g on selected sites with y_g=1. Missing companions require no change. Take W=X on this new qubit. Each c tag loses both copies of Z, every companion has the requested exchange, and the corrected core stars close. The heavy commutes with the entire core. This realizes b+1.

**A flexible arm.** Suppose l holds, h is absent, and f>b+1. By §4, b=0 and at most one vertex is rigid. If neither leaf is rigid take just 23. Otherwise take it and a single hole incident to the rigid leaf. This costs zero. No F leaf is possible because in this choice any nonrigid leaf is odd, which would allow parity repair if flexible. Thus a live F arm is an isolate i. Its degree is even, so the possible single selected hole misses i.

No available hole from i to a leaf is possible. If it meets the rigid leaf, replace that leaf's selected hole with this one. If it meets a nonrigid leaf, add it. In either case i becomes odd and repairs parity at cost at most one, contradicting f>1. Hence 01 must be available. This deduction permits G_01 even when it cannot be negative.

On a fresh qubit put Z on G_01 and P_01 Z on the empty complement. At i put X on a and P_i X on b. Keep the rest of the preceding cost-zero assignment. Choose W on the core with its bit at i changed to one. This repairs the odd arm parity. The bit at 23 and the possible one other selected hole are zero and extend as in §5. The new G_01 commutes with the other c tags and W. It touches i, so there is no core commutation test with the split X there. It contributes exactly the extra sign needed for V to fix P_i X. This realizes dimension 16.

Finally choose Hermitian phases, restore the desired core signs by pairing discrepancies and negating a tag at each corresponding edge, choose V's sign using the c row and reset the private products. The odd total sign is unchanged by the extras since the correcting Z factors occur evenly in each corrected star. All unused columns can be identity. The construction replaces the representation. It does not assert a basis change preserving the original operators.
