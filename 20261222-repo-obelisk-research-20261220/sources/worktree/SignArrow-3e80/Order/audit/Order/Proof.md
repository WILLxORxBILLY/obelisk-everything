# Who moves first?
### Causal Boundary Rigidity · Six occurrences · Proof and finite certificates

Two equally legitimate updates can leave different live records. Quantum coherence lets the two records interfere. Exchange symmetry still forbids a unique, readable, anonymous winner. On the smallest conflicting orbit the alternatives have an exact price.

| Exact task | Minimum complex dimension |
|---|---:|
| Auxiliary register for reversible balanced motion on the conflicting triangle, no standing still | **2** |
| Distinguishable joint tags, phases immaterial, both public lines supplied | **169** |
| Same tags with exact coherent relabeling on a fixed private carrier | **171** |
| Coherent tags and arbitrary coherent first-mover bit on that same kind of carrier | **340** |
| Coherent tags and a physically separate order qubit | **342** |

The last four rows allow a joint encoder. The public frame has 560 possibilities and is counted separately. In the coherent cases it stays available coherently. The 340 result requires a full input and output order register on the logical subspace. A device preparing just one prescribed superposition need not implement that interface.

## 1 · The Exchange Triangle Theorem

Start with the fifteen partitions of six occurrences into pairs. Superimpose two partitions and pair antipodes on each alternating cycle, retaining doubled edges. In the labeling given by `swap.tab` this operation is x ★ y = x XOR y for distinct labels, x ★ x = x. This finite identity is checked on every ordered pair by tracing the alternating cycles. Zero is a coordinate convenience, never a matching. Endpoint permutations preserve ★ and therefore extend linearly fixing zero.

Here are the extra rules of the experiment. A live register T contains three distinct matchings. Its public line L = D(T) consists of the three pairwise comparisons. The partners' public lines L,M must be disjoint. In four binary dimensions their two planes are complementary, so their entries and cross sums supply all 15 nonzero probes. A probe p replaces each x by x ★ p, written Cₚ(T). A moves the left register with the unique probe in T ∩ M if available, otherwise holds. B acts on the other side by the same rule. Each reads the current partner line. These choices define a test of perfect combinations. The partitions alone prescribe no update.

**Proof.** A triple has the form δ + L where δ is its three-way XOR, and δ can be anything outside L including zero. For a hit p in M the triple is {p,p+b,p+c} for distinct b,c in L. Its image is {p,b,c}. The new line {p+b,p+c,b+c} misses M and p is still the unique hit. Repeating undoes the move. The same holds for B. Therefore U = BA (left first) and AB = U⁻¹ (right first) are inverse permutations. Exchange conjugates U to U⁻¹.

Take these three states in cyclic U order, with numbers denoting the matching labels.

| state | left triple | right triple |
|---|---|---|
| s | 6 7 15 | 2 9 15 |
| y | 1 6 9 | 6 13 15 |
| z | 8 9 15 | 6 9 11 |

Substitution gives U s = y, U y = z, U z = s. Exchange followed by endpoint permutation (0 5)(3 4) fixes s and interchanges y,z. Updating simultaneously with stale probes at s gives {1,6,9} and {6,9,11}. Their lines both contain 15. So both serial routes are safe and this simultaneous prescription fails. There is no inference that every other possible joint operation fails.

Across each of 560 ordered public frames, exactly 16,45,36,72 of the 169 states have U periods 1,2,3,4 respectively. The stale update fails precisely at period 3. These are finite enumeration claims verified by `verify.py`. Only the displayed triangle is needed for the following obstructions.

## 2 · The Anonymous First-Mover Theorem

Let r be that stabilizing exchange. An equivariant selector would satisfy f(rs) = flip(f(s)), impossible since rs = s. For an invariant density matrix and any covariant two-outcome measurement, conjugation interchanges the effects and leaves their expectations equal. Each probability is ½. The same conclusion holds after any equivariant channel on an invariant input. A third abstention outcome leaves equal unconditional probabilities for both orders.

A definite **relative** outcome is possible. Prepare a qubit |+⟩, let exchange act by X on it and implement

    V = |0⟩⟨0| ⊗ U + |1⟩⟨1| ⊗ U⁻¹.

Conjugation swaps both terms. The output at s is (|0,y⟩ + |1,z⟩)/√2. Each branch tells who went first relative to the chosen roles. The full state is invariant. A classical fair coin gives the same order frequencies. The observable distinction is the off-diagonal coherence.

For pure data ψ the X-plus probability after a relative phase φ and attenuation of off-diagonal blocks by η ∈ [0,1] is

    P(+) = (1 + η Re[exp(iφ) ⟨Uψ | U⁻¹ψ⟩])/2.

This follows by expanding the squared norm or taking the trace of the two cross terms. For s the overlap vanishes. Apply V† before reading X and the overlap becomes one. At zero phase perfect coherence now gives certainty while an incoherent lottery gives ½. Undoing also removes the routes from the data. Before undoing, a uniform basis input has mean plus probability 115/169 at full coherence and zero phase, since exactly 61 rows have identical endpoints. A nonzero analyzer phase is an experimental setting and reverses sign under exchange.

The controlled sweep has an ordinary fixed circuit description. Apply A conditioned on 0, then B unconditionally, then A conditioned on 1. Hence these input-output statistics cannot certify indefinite causal order of two single-use unknown devices. The matching operations here are available permutations.

## 3 · The Two-Flag Theorem

Suppose an isometry on the triangle always returns one of the two neighboring data states with positive probability for each, with arbitrary auxiliary output. Write each column as a sum of the two basis outputs tensored with flag vectors. Two different columns share exactly one data output. Their inner product is just the inner product of the two flags there. Orthogonality demands two nonzero perpendicular vectors at **each** output. Thus the auxiliary dimension is at least two, even with complex phases and unequal branching. V with a fresh |+⟩ attains the balanced bound, using six joint basis slots on the triangle. If row-dependent flag spaces are allowed their dimensions still sum to at least six. This argument requires reversibility on superpositions of all three inputs. A single prescribed input alone has no such lower bound.

Tracing the flag implements the equal mixture of the two conjugations. Any pure-environment realization of that channel also needs dimension two because its output at s has rank two. A classical random choice suffices if no interference is requested.

## 4 · The One-Ninth Theorem

Allow staying put, remove all flags, require a unitary on the triangle commuting with r. Even with unequal neighbor probabilities the **least possible worst-input hold probability is 1/9**.

In the ordered basis s,y,z the matrix has rows (a,b,b), (c,d,e), (c,e,d). On the antisymmetric line |d−e| = 1. On the symmetric plane the two-by-two unitary has diagonal a,d+e, so |d+e| = |a| by row and column normalization. Consequently 2|d| ≥ 1−|a|. At least one of |a|,|d| is at least 1/3. Equality is attained by twice the projector onto the uniform vector minus identity. Every column then has probabilities 1/9,4/9,4/9 in self,forward,backward order. For the entire plotted family take the symmetric block with rows (−t,√(1−t²)), (√(1−t²),t) and antisymmetric eigenvalue −1, for 0 ≤ t ≤ 1. Then a = −t and d = (t−1)/2. This proves an exact tradeoff without imposing equal branching. It bounds the worst input, not the probability of holding at s alone. The matrix describes endpoint motion without an independent record of microscopic order.

## 5 · The Joint Record Theorem

Apply **Obelisk.recovery_iff_constant_on_fibres** to the public frame plus private message and the full row of delayed answers. A probe outside T translates uniformly, leaving D unchanged. For p in T, write T = {p,p+b,p+c}. The new line is {p+b,p+c,b+c}, equal to L exactly when p = b+c (the zero-tag case). Thus the changed-line row has support T for nonzero δ and empty support for δ = 0. It distinguishes the 13 possibilities per side. The two menus distinguish 169 pairs. For a readable order bit append its answer to this row.

By **Obelisk.recovery_iff_constant_on_fibres**, two distinct rows cannot use the same private symbol at the fixed frame, and indexing the rows suffices. The exact classical minima are 169 and 338. The quantum lower bound uses an additional fact. Any pair of states giving opposite certain answers to one effect E must have supports in its eigenvalue-one and eigenvalue-zero spaces, by positivity of E and I−E. Hence all rows have orthogonal supports. With unconstrained frame-dependent coordinate changes the ordinary basis realizes both bounds. This argument prices readable labels, independently of the two-flag unitary argument.

## 6 · The Two Extra Dimensions Theorem

Take G = S₆ × C₂ acting by endpoint permutations and exchange of ordered roles. Write P(g) for the literal permutation of logical labels, including a flip of the order bit if present. Require one ordinary unitary representation R on the private space, independent of public frame F, and isometries satisfying

    E_{gF} P(g) = R(g) E_F.

This equality is on vectors. It preserves relative phases even across coherent frames. Projective actions, noisy recovery, hidden references, separated encoders and a permanently fixed initial control are different optimization problems.

**Claim.** The respective minima are 171 without order and 340 with order. Merely identifying rays costs 169 without order.

**Reduction.** At a representative frame its stabilizer H must act on the image as the logical module. Conversely, an intertwining isometry for each orbit representative transports by the displayed equation. Two transports differ by a stabilizer, so agree. With a coherent frame register these maps combine by direct sum. Any equivariant logical unitary, including V, extends by identity on the orthogonal complement of the total encoded subspace. No external symmetry reference is needed for this abstract implementation.

**Integer obstruction.** The four frame orbits have stabilizer orders 12,6,72,8. The following columns give endpoint cycle types first without exchange, then with exchange. The first trace counts fixed tag pairs. For coherent order, double the unswapped traces and set the swapped traces to zero.

    type    111111 21111 2211 222 3111 33 6 | 21111 2211 321 411 42
    tags       169     9    9  35    1  4 2 |    13   13   1   3  3
    weight       1     7    7   9    8  8 8 |    10   14   8  14  2

For every G representation the weighted trace sum vanishes modulo 16. Here is a reproducible certificate. Let a be the six-point permutation character minus one, c its exterior square, d = a²−c−a−1 and e the fifteen-matching permutation character minus 1+d (subtract both terms). Use the list 1,a,e,d,c, their sign twists, then ae−sign·d. For c use (a(g)²−a(g²))/2. The checker sums the products over all 720 permutations and obtains 720 times the identity. These virtual characters have positive degrees 1,5,5,9,10,1,5,5,9,10,16. Hence they are irreducible and exhaustive. Indeed averaging an inner product gives invariant complements, averaging on Hom has trace equal to the character inner product, and an irreducible endomorphism is scalar by taking an eigenvalue. Thus virtual norm one and positive degree imply a single irreducible. Eleven orthogonal class functions span the eleven cycle types. Splitting the central exchange involution into ± eigenspaces gives the 22 columns for G. Direct dot products confirm the congruence on all 22.

The target residues are 10 and 4. One extra dimension would add a one-dimensional character at each H. Each H is generated by involutions, checked by products of length at most six, so only signs occur. The checker enumerates the 4 × 2 × 4 × 4 choices by propagating multiplication, retaining the eight tuples agreeing on shared G classes. Their weighted residues lie in {0,14,10}. None cancels either target. This excludes zero or one extra dimension.

**Attainment.** In the character order above, first exchange-even and then exchange-odd, take these multiplicities.

    171   4 0 2  6 0 0 1 0 1 1 0 | 0 0 0 2 0 0 0 0 1 2 2
    340   0 0 5 11 2 0 2 0 3 4 2 | 0 0 1 7 0 0 2 0 1 0 0

For every element of each H the checker verifies the restricted character equals the target plus two explicit sign characters, with repetitions allowed. Their counts in generator enumeration order are the final 14 entries of each certificate in `verify.py`. Equality of characters gives unitary equivalence by the same Hom argument. This proves both upper bounds. A separate factor with an independently usable 171-dimensional coherent data representation and a two-dimensional order representation instead costs 342. Both 340 and 342 require nine qubits if rounded to whole qubits.

**Rays.** If label-dependent phases are harmless, decompose each H-set of messages into orbits H/K. Choose a sign character of K and transport a unit vector around the orbit. For coset representatives r the action h sends r to r′ with coefficient χ(r′⁻¹hr). Multiplication telescopes, so this is a representation on orthogonal rays. The trace sums χ(r⁻¹hr) over fixed cosets. The certificate `rep.json` gives 22 carrier multiplicities followed by one-hot choices for each orbit. The checker verifies all character identities at dimension 169. Transporting rays to the other frames proves attainment. Tensoring with the order bit gives 338 for phase-insensitive records with readable order. These signed embeddings alone do not establish vector covariance.

## 7 · The Stationary Extension Theorem

Any static matching configuration admits the identity evolution, equivariant under every relabeling and preserving all records. Even if both safe serial sweeps are available, the set of permitted transformations still contains identity unless a separate progress condition excludes it. If progress is required on the triangle, reversing the roles exchanges the two safe paths. A unique named first mover would violate the fixed-point argument. A coherent state can carry both alternatives and a measurement can produce a correlated winner. Neither supplies an intrinsic temporal orientation. The obstruction forces a resource **conditional on motion**, while the same underlying combinations admit complete stillness.

### Verification boundary

Run `python3 verify.py` in Order with assertions enabled. It uses standard-library exact integers and the supplied certificates. Run `sh check.sh` under Lean 4.36.0. Lean checks the fixed-point contradiction, unreadability of a hidden bit, the finite row price via Arrow.exactRepair, conjugation, undoing and the final residue exclusion. The complex Hilbert-space arguments and character reduction are written proofs. The exhaustive computations are Python checks outside Lean.
