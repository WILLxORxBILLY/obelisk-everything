# Computing the universal record from the relationships

Obelisk · 16 December 2026 · [Interactive 3D proofs](index.html) · [Calculator](direct.py) · [Replay](replay.log) · [Experiment](Contract.md)

**A relationship belongs to the record if adding it can never again increase the required dimension.** There are now direct algorithms for several families, including two that work without materializing the ambient universe. General polynomial time remains open.

Fix n cells. The labels are 2n-bit words, m = 4ⁿ, q = 2ⁿ. In U put all sorted triples (a,b,a XOR b) of distinct nonzero labels with B(a,b)=0 for the paired-bit form in the experiment. β is the minimum common local dimension under full offset calibration and the selected zero-offset products. The future can add any subset of U. Define

    C(S) = { t ∈ U | for every T ⊆ U, β(S ∪ T) = β(S ∪ T ∪ {t}) }.

Call members free, and the rest live. S is contained in C(S). A free relationship stays free under additions. We can therefore add all of C(S) without affecting any future, and two selections have the same record exactly when all their future costs agree. Indeed equal futures give equal answers to every membership test. This is the previously established Future Closure Theorem. Computing this record and reading out its price are different problems.

| Input | Exact result | Work |
|---|---|---|
| Two cells | Every selection | Binary elimination and a small exception test |
| ≥4 cells, at most five triples | Repeatedly complete triangles of products | Only the labels in the input |
| Sparse incidence forest, fewer than m/8 active labels | C(S) = S | Forest recognition |
| Disjoint-cell product base, arbitrary extra triples | A canonical record and a separating future for each live query | Polynomial in cells and extra rows |
| Subsets of [the 26 triples](lines.json) | C(S) = S | Test containment once, then keep 26 bits |
| Small group with the order certificate below | One elimination after group certification | Group enumeration may be expensive |
| Any input | Certified upper and lower sets, plus an exact quantified test for unresolved entries | Polynomial formula construction in m per target and budget. Solving can be prohibitive |

## Use

Run from this directory with Python 3.9 or newer. Use normal assertion-enabled Python. Each input file is a JSON array of integer triples. An empty array is valid.

    python3 direct.py 3 lines.json --query 1 24 25
    python3 direct.py 3 lines.json --query 5 43 46
    python3 direct.py 3 lines.json --include-base --query 1 24 25
    c++ -O3 -std=c++17 table.cpp -o table
    python3 direct.py 3 central16.json --group

The first two queries give false and true. The third **adds the entire disjoint product base by convention**. Only use that flag when those products are intended. Otherwise the calculator checks for the explicit base. The group option tries a bounded table. Use it for small ambient alphabets. Large dense cases can require O(m²) storage even before group enumeration.

For explicit records, closed lists proven members. Every triple outside closed and unresolved is proven live. A null query result means undecided. For the phase case the output is a compact canonical encoding and queries give a separating future when live. See [phase_record.py](phase_record.py) for signed-row input. The cube shortcut uses the proved family identity below. Its search and independent replay use only the 26 input triples as problem data.

Run `./check.sh --rebuild` to rediscover the 28 supports, replay the proofs and rebuild the offline visualization. Omit the flag to check the saved supports. [regression.json](regression.json) holds earlier two-cell closures and deletion counts for comparison only. [tests.py](tests.py) also recomputes the two-cell reference from the earlier orbit classification. Browser checks use Playwright through PW_PATH and optionally CHROMIUM. Run `EXPORT=1 node test.cjs` to regenerate the SVG and 8200 × 5860 plates.

## The Constant Component Theorem

[Elimination](mat.py) · [Two-cell regression](audit.py)

Assign the Hermitian tensor Pauli word to each label using digits I,X,Z,Y. In a compatible triple the product is a sign. Write its negative bit as bₜ and the incidence vector as hₜ. Changing signs on individual words gives equations hₜ·s=bₜ. Regard uₜ=(hₜ,bₜ) as a column and e=(0,1) as the contradictory constant. The equations are consistent iff e lies outside the column span.

Suppose S is consistent. Reduce all columns modulo the span of S. Start a basis with e. Join each nonbasis column to the basis columns in its unique expansion. **Every triple in the connected component of e is live.** This test is exact for whether the original sign equations can become inconsistent on adding that triple to a consistent extension.

For the sign claim, a shortest path from e to t gives a circuit containing both. XOR the fundamental dependencies of its nonbasis vertices. Each internal basis vertex on the path cancels, and a dependence supported on the result must use either both or neither of its neighboring nonbasis vertices. A shortest path has no chord. This forces all nonbasis vertices together, and their basis coefficients are unique. The endpoints remain. Conversely any minimal dependence is confined to one component because the spans of its different basis components are independent. Adding the other triples in the circuit leaves consistency until t is added. A transition from consistency to inconsistency also gives such a circuit by minimizing the expression for e.

Why does a failure for this particular Pauli choice imply a cost change for arbitrary devices? Enlarge the consistent extension P by compatible triples whose wedges a∧b extend the present wedge span to the hyperplane annihilated by B. Different-cell coordinate pairs plus (e₀+e₂ⱼ, e₁+e₂ⱼ₊₁) for j≥1 span it. The linear map taking each label symbol x to the list of xᵢxⱼ for i<j takes hₜ to a∧b. Each new wedge direction therefore gives a fresh incidence row, preserving sign consistency. The target wedge was already dependent. Every nonsingular commutator form at dimension q must now be B. Before the target, signed words attain q. Afterwards the [Native Rank Theorem](Contract.md) gives at least 2q. This proof needs the full compatible universe.

**Two cells.** For consistent inputs take the complement of the component. For inconsistent inputs return S when it has size ten and every one-deletion system is consistent, and all U otherwise. The converse in this size follows by exhaustive finite comparison of the rule against independent cost partition refinement on all 32,768 inputs. There are 23,713 distinct answers. The six exceptional inputs have dimension 8.

The census starts with the earlier two-cell classification. [lift.py](lift.py) enumerates achievable signed lifts and checks the grid, Petersen and eleven-triple orbits. Ordinary signs give 28,626 cases of cost 4. For the six Petersen cases the native floor fails, so the [doubling gap](Contract.md) gives at least 8. The binary presentation has dimension six and admits a rank-six alternating form passing all sign checks. Put its three pairs on three qubits. The map to native labels makes the required shift functionals linear, and dependency consistency gives signs. This attains 8.

The other 4,136 cases contain a grid or an eleven-triple witness. [Menus.lean](Menus.lean) checks the two representative word deductions. In the eleven-triple witness all 16 labels commute. In the grid the four generating involutions commute. Identity and the nine displayed products give ten of the sixteen formal binary words. Every nonzero formal word is the difference of two displayed ones, since a ten-element set intersects each of its translates. Thus every nonidentity product has zero marginal expectation by orthogonality. Each of the sixteen joint sign projectors has expectation 1/16, requiring dimension at least 16. The classical construction attains 16. Relabeling through symplectic bases transports the certificates.

## The Fresh Grid Theorem

[Sparse calculator](sparse.py)

Suppose S has consistent B signs and uses fewer than m/8 distinct labels. **Every free triple has signed column in the span of S.** If hₜ is dependent with the wrong sign then t already contradicts the sign equations and the wedge completion above applies. Otherwise consider a target (a,b,a+b) whose incidence is independent.

Choose c with B(a,c)=0, B(b,c)=1, then d with B(a,d)=1, B(b,d)=B(c,d)=0. There are m/4 then m/8 choices. Use the rows and columns of

    a      b      a+b
    c      d      c+d
    a+c    b+d    a+b+c+d

The four generating labels are independent by their pairings. All six lines are compatible. In each of the three nonzero classes of (B(a,x),B(b,x)) there are two new labels, each marginally uniform on its class. For d this follows by counting c for fixed d, using three independent constraints. For c+d fixed at z use B(c,z)=0 as the third constraint. Hence the expected number of hits on old labels is at most 8 times the active label count divided by m. Some grid has all six new labels fresh.

The other five lines are independent modulo S. Canceling all fresh labels forces every one of the five lines or none, by connectivity of the two rows and three columns. Their sum is hₜ. The five can thus be consistently added. All six contradict B signs because equating the two expressions for the bottom right product requires swapping b and c, which anticommute. Wedge completion finishes the proof.

This gives a compact algorithm. Only pairs of active labels can produce additional free triples. Reduce their signed columns, and check surviving possibilities by word consequences. If the incidence graph between selected triples and labels is a forest, any k selected rows have at most k−1 repeated occurrences beyond first occurrences. Their XOR has weight at least k+2. Thus they are independent, and only a single row can give weight three. In this family C(S)=S.

## The Five-Relationship Theorem

[Explicit obstruction](obstruction.json) · [Reproduce](obstruction.py)

**For n≥4 and at most five selected triples, repeatedly completing Pasch configurations gives the exact record. Five is the first possible failure of the constant component shortcut in this range of cell counts.**

A Pasch completion uses three lines meeting pairwise in three distinct labels. The unshared labels are products ab, bc, ca of involutions. Multiplying these three products gives identity by cancellation. Hence their line, when compatible, is forced on every zero support and is free.

To prove completeness take a minimal incidence dependence. Each label appears evenly, the number of lines is even, and two different triples meet at most once. In four or six lines no label can occur four or more times. Four lines through one label would have eight distinct remaining incidences and at most two other lines to match them. Thus the lines form vertices of a simple cubic graph with their shared labels as edges. On four vertices it is the complete graph and gives a Pasch. On six vertices the complement is two triangles or a six-cycle, so the graph is K₃,₃ or a triangular prism.

In particular S alone has only Pasch circuits and consistent signs. The fresh grid bound applies since at most 15 labels occur. Every extra free line therefore completes a circuit of four or six lines. In the prism, complete the triangle opposite the target. Its three shared labels are pairwise B-orthogonal, so their three pair sums form a compatible line. Then use that line and the two remaining known lines to force the target. In K₃,₃ the labels are the nine entries of the displayed grid, with the target placed first. They are distinct so a,b,c,d have rank four. Compatibility forces all pairings zero except B(a,d)=B(b,c). If these are one the sign equations already rule out the target. If zero the span is totally isotropic. This last case requires a different commutator form.

Take (a,b,c,d)=(1,4,16,64). In this grid the five known lines imply the sixth signed column for B. The component test misses it. Add the six lines of another grid on (164,32,82,193) and the 16 additional lines listed in the certificate. The checker permutes bit positions by (0,6,2,4,3,5,1,7), pulls B back to a second nonsingular form K, and verifies sign consistency on these 27 lines. The native linear tests have rank 27 in 28 coordinates with kernel generated by K. The target (1,4,5) raises the rank to 28. Thus the dimension goes from 16 to at least 32.

This example transfers to every ordered independent isotropic four-frame. Extend the frame to a symplectic basis by choosing dual vectors with prescribed pairings, adjusting each successive dual by the original frame to make the duals mutually orthogonal, and completing in the perpendicular complement. In larger n put the example on those first four pairs and add all cross-coordinate pairs joining that block to the rest. The direct sum of K and the remaining standard form still works, using tensor products on mixed labels. After the target, any native form must vanish on the first block and across blocks and so is singular. This proves liveness for the last case. With four or fewer selected lines every dependent candidate already comes from a Pasch, proving minimality.


## The 26-Bit Theorem

[3D explorer](index.html) · [315 triples](plates/triples.svg) · [Shared additions](plates/additions.svg) · [Commuting labels](plates/commuting.svg) · [Search](build.py) · [Certificates](proofs.json) · [Independent checker](certify.py)

Let M be the supplied 26-triple family on three cells. **With all 315 triples available as future additions, C(S)=S for every S⊆M.** Exactly 26 predictive bits are required on this input domain. The previous 15-bit result allowed future tests only from M. Changing the future alphabet changes what can be forgotten.

For each t∈U find P containing M minus t, excluding t, with β(P) strictly smaller than β(P plus t). For any S⊆M missing t, the same P is a common continuation witnessing liveness. All 315 such witnesses together give the identity for every input. Two different subsets are separated by any target in their symmetric difference. This covers 2²⁶ = 67,108,864 selections without traversing them.

| Target | Count | Before, upper bound | After, lower bound |
|---|---:|---:|---:|
| Internal, constant component | 8 | 8 | 16 |
| Internal, commuting labels | 18 | 16 | 42–56 |
| External, commuting labels | 289 | 32 | 39–51 |

Each range shows the smallest and largest certified lower bounds across the indicated targets. For example (5,43,46) gives ≤16 versus ≥52. The comparisons refer to the constructed common futures. They do not specify the exact price of each starting subset.

For the first eight the checker reconstructs circuits and wedge completions. The remaining 307 use 28 signed Pauli supports. The search lifts the six native bits by up to two binary functions additive on the selected lines. It solves alternating-form and sign constraints, then tries to enlarge the supported sets and find commuting cliques after adding a target. Its heuristic limits affect discovery only.

For each witness, the checker constructs an injective binary map from the lifted u-dimensional coordinates into b qubits. If the alternating form has rank 2p, take p symplectic pairs and extend their coordinate functionals to a basis by u−2p extra commuting X coordinates. Thus b=u−p. The checker verifies rank, all original six bits of every label, the form on every basis pair and the signed product of every line in P. The map from native labels to lifted words can be nonlinear. Nevertheless projection onto the first six bits is linear on the lift space. Each offset character therefore extends through the injective map and is implemented by a Pauli shift. Distinct labels yield orthogonal words, so [the calibration construction](Contract.md) applies.

For the lower bounds work on the invariant zero support. Involutions give ab=cd ⇒ ba=dc and ca=db. [words.py](words.py) records each deduction, then independently replays its premises in an equivalence relation on ordered pairs. For each claimed clique every pair commutes. The labels are orthogonal under marginal expectation, hence linearly independent. Commuting Hermitian matrices simultaneously diagonalize and at most D independent diagonal matrices fit in dimension D. This proves each bound without assuming Pauli behavior on the expensive side.

## The Phase Elimination Theorem

[Compact solver](phase_record.py) · [Phase reduction and separating probes](Phases.md)

Include every disjoint-cell product, either explicitly or via the canonical generating base. Each extra relationship becomes one signed row of even support over ℤ/4. At a cell use +1 or −1 for the two orientations of the three distinct nonzero digits and zero otherwise. Let A be the row matrix and H its nullspace over ℤ/4.

**Elimination alone gives both a canonical predictive record and a test for any new triple.** With k extra rows, O(kn²+n³) elementary digit operations and O(n²) retained bits suffice. A query takes O(n²) digit operations after reduction. These are arithmetic bounds for the algorithm, independent of any Python integer representation. The base can be implicit. Explicitly reading an exponentially large base costs its input length.

1. Use an odd entry as a unit pivot, multiplying by ±1 to normalize. Clear earlier pivots from each incoming row. Reduce leftover even rows against all final units, divide by two and use binary elimination. The latter constraints are exactly parity constraints on the free coordinates.
2. Extend a binary basis of allowed free parities by reverse substitution through the unit rows. This yields a basis of possible odd patterns. Also lift each free coordinate set to 2 with the others zero. Together these generate H, since after removing a parity combination only even free coordinates remain.
3. No odd patterns means every query is free. A single basis vector of weight one means a query is free exactly when it avoids that position. Otherwise some pattern has at least two ones, either a basis vector or a sum of two distinct unit patterns.
4. In that last case a query is free iff its row reduces to zero. Indeed a nonzero odd remainder can be detected on a doubled free coordinate. An even remainder outside the binary span is detected by a free parity solution. Either changes H. The [Phase Separation Theorem](Phases.md) distinguishes every such shrinkage when the original maximum is at least two. The other two cases follow from the same theorem.

For a canonical code, take the reduced binary basis of the low bits of the row module, retaining lifts modulo four. Take the reduced binary basis E of all even rows divided by two, generated by the low bits of the unit rows and the residual halves. Reduce high bits of each low basis lift modulo E. Any two lifts differ by twice a member of E, so the result is independent of input order and generators. Store just the terminal tag or single position in the first two cases. The signed-row annihilator argument in step 4 gives the same row module for equal nullspaces, so this encoding is canonical for the full case.

For a live query, [witness](phase_record.py) tests a polynomial list of visible generators. Promote a weight n−1 vector to all odd at its unused coordinate and retain that coordinate's unit when needed. Choose one visible u of weight at least two. Replace every even generator e by u+e, retaining u. Split a weight-one generator into its unit and even part. These vectors still generate H. A violating one yields at most n−1 actual triples by the earlier probe construction. With a single possible odd position its unit alone suffices.

The audit independently minimizes states by cost and transitions, checking 226,358 queries over all 3,906 reachable systems from two through five cells. The 1,024-cell difference chain is a separate timing example with 1,023 extra equations. It measures construction, canonicalization and two queries. Reading out β involves a maximum-weight problem which this calculation avoids.

## The Single Commutator Theorem

[Calculator](central.py) · [Table construction](table.cpp) · [Replay](replay.log)

Form the group G of label involutions with g₀=1 and the selected product relations. Its abelianization has size 2ʷ where w=m−1−rank(hₛ). A complete right multiplication table obtained by introducing word names and merging only provably equal words gives an upper bound on |G|. In the table, xa=y implies ya=x. If also xb=z and ac=b then yc=z. All names come from words, so once every transition is defined each word reaches a name. Stopping at the cap gives no bound.

If the bound is 2ʷ, G is abelian and every triple is free, since already β=m. Suppose instead the bound is 2ʷ⁺¹ and a nonzero native form K passes the commutation and sign tests. The signed Pauli realization makes some commutator nontrivial, so the derived subgroup has exactly two elements and is central. Write J for its nonidentity element.

On a zero-support irreducible block J acts by a scalar sign. At +1 all generators commute. At −1 every exchange is exactly the sign from K, because the Pauli realization distinguishes both possible commutator values. The same dichotomy persists under all additions. A negative block requires that every new pair commute under K and that the signed incidence equations be consistent. To see necessity, multiply any dependency of product equations and sort it. Its sign depends only on exchanges. Conversely consistency gives a signed Pauli realization, using radical coordinates as in the 26-bit proof.

For rank 2p, this realization costs m/2ᵖ. On a negative irreducible, words of the same native sum modulo the radical differ by a scalar, since their quotient commutes with every generator. The word span has dimension at most 4ᵖ and also at most d² on a block of size d, hence at most d·2ᵖ. Positive irreducibles have size one. Summing and using independence of m labels proves the lower bound m/2ᵖ. Without a negative block the price is m.

Thus **discard every noncommuting triple, then remove the constant component in the remaining K-sign system. What remains is exactly C(S).** A noncommuting addition kills the cheaper case immediately. The circuit equivalence handles all other transitions because only this sign system matters. No wedge completion is needed here. This gives the same extra-member counts as the earlier continuation calculations on every deletion from [57](sharp57.json) and [247](sharp247.json), and gives β=16 and no extra free triples on [central16](central16.json).

## The Two-Device Theorem

[SMT-LIB generator](formula.py) · [Pure-source proof](Arithmetic.md) · [Parser check](parser.log)

For an unrestricted instance, write F(X) for calibration at budget D, and Lᵤ(X) for the zero-support product equation of u. A target t is live iff **some** integer q≤D<m satisfies

    ∃X ∀Y
      F(X) ∧ (∧_{s∈S} Lₛ(X)) ∧ ¬Lₜ(X)
      ∧ ¬[ F(Y) ∧ Lₜ(Y) ∧ (∧_{u∈U} (Lᵤ(X) ⇒ Lᵤ(Y))) ].

If a common future distinguishes, choose D at its cheaper optimum and X realizing it. A Y preserving all of X's lines and adding t would contradict the higher price. Conversely take every line of X as the common future. This is the earlier replacement criterion expressed with two quantified devices.

A smaller variable count follows by keeping the detectors explicitly. The pure-source proof permits a single coefficient matrix Z_d per offset. Use Hermitian involutions Aₓ and Bₓ, with Bₓ the transposed second detector, and identities at label zero. Padding to D preserves all constraints. Introduce W only as an expression via a local let binding.

    W_dx = Aₓ Z_d = χₓ(d) Z_d Bₓ
    tr(W_dx* W_dy) = [x=y]
    L_(a,b,c) = (Aₐ W_0b = W_0c)

Transfer and the Gram equation recover all moments. The columns of Z₀ span an invariant support, so the product equation gives the required joint test there. Conversely every calibrated device has this form after pure-source reduction. Consequently each quantified block uses **2(3m−2)D² real scalars**, compared with 2m²D² in the earlier quadratic array. Expanded degrees are at most four. The formula size is polynomial in m and D. This trades higher degree for fewer variables.

    python3 formula.py 2 menus-input.json 4 1 4 5 > query.smt2

Here [menus-input.json](menus-input.json) is an empty selection. A satisfiable result at even one budget proves liveness. Unsatisfiability at all budgets proves membership. Unknown yields no inference. The example parsed with 1,472 variables in each block. The replay evaluated every device equation and line predicate on a known Pauli assignment. It did not solve the general quantified problem. The [finite grid](tensor.py) remains a theoretical exact fallback. Neither construction gives an unrestricted polynomial-time solver.

