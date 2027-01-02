# What can force a new boundary?

[Interactive observations](index.html) · [Native register](../substrate-29078/Words.md) · [Complexity](../substrate-29078/Complexity.md) · [Lean proofs](Probe.lean) · [Axiom output](Lean.log)

## 1. The distinction that cannot be erased

Let h be the full live history, r(h) its proposed surviving record and T(h) the row of answers to every required future question, including refusal when relevant. For deterministic evolution the shortest precise description of the obligation is

    r(h) = r(k) and T(h) ≠ T(k)  ⇒  w(h) ≠ w(k).

This is necessary and sufficient for recovery from (r,w), by [Recovery](../../obelisk-v7/core/Obelisk/Recovery.lean). The pairs on the left form the exact mandatory separations. The set of pairs is canonical even if there is no preferred choice of labels or port. On a finite domain the minimum unrestricted number of new labels is max over attained r of the number of distinct T rows at r. Necessity is by counting. Number the rows locally within each fibre to attain it. This allows r at decoding. A fixed width uses the ceiling of the binary logarithm. If r alone is already the whole live state, every deterministic w computed from r is constant on each fibre. Then any nonempty set of mandatory separations proves infeasibility. Extra time or random coins independent of the hidden history cannot restore exact recovery.

For reuse take T over all common future words. Equality at T persists upon appending a common action because its subsequent words are among the original tests. For only instantaneous answers one must still check reuse. For decisions with several acceptable outputs, the correct condition is nonempty intersection per record and context, as in [ONE BIT](../preservation-foundations/REPORT.md). For instance three allowable sets {1,2}, {2,3}, {1,3} intersect pairwise but lack a simultaneous answer. Allowing arbitrary choices among them changes the recovery question. [Admit](../self-admit-29199/Read.md) similarly distinguishes marginal force from simultaneous possibility. Without required future tests the need to retain a hidden label does not follow.

## 2. Removing the previous external port

The [previous construction](../necessity-29078/Twin.obl) included S with b(S,R)=1. The live family was A, B, A+R, B+R with b(A,B)=1. Removing S in [Closed.obl](Closed.obl) makes the R row zero. In this evaluator a profile coordinate already represents its comparison row [engine](../fundamental-9d56c052/rust/src/engine.rs#L543). It assigns A and A+R the same coordinate. A case position can still carry an externally supplied label. Interrogating that position would add a read.

In an ambient binary space, every allowed starting profile has zero comparison with R. Each other, turn or produce expression remains perpendicular to R by induction. Hence every generated probe agrees on x and x+R. [Lean](Probe.lean) proves this for arbitrary finite expression trees in an ambient BinaryRigidity pairing. For the degenerate restriction only bilinearity and comparison with zero are needed. Braid is a sequence of such turns and permutations. Branches selected only by internal comparisons make the same choice on comparison-equivalent inputs. Neither syntax checking nor the recovery judgment enacts a port. [Core](Core.out.json) still finds rows 0 and 1 after every available probe.

### The exact extension cost

Let H be a k-dimensional ambiguity space inside an alternating space U, perpendicular to all of U. In the preceding study H was the translation periods intersected with the internal orthogonal complement. Suppose all differences in H must remain distinguishable. A larger alternating comparison space E must induce a map

    E/U → H*     [z] ↦ (d ↦ b(z,d)).

This is well-defined since U is blind to H. Annihilating no nonzero d requires rank k, by finite-dimensional duality. Therefore at least k new independent comparison directions are necessary. To attain the bound choose a basis of H, extend it to U, and adjoin k formal partners whose cross readings are the dual coordinate functionals, with mutual comparison zero. This gives an alternating extension. Only separation of H is claimed. When H is the entire radical this extension is nondegenerate. An invertible response matrix between the new directions and hidden differences is exactly the condition needed at minimum dimension.

The dual space of responses is intrinsic. A specific new participant need not be. On A,B,R the linear responses detecting R have values (a,b,1) with four choices. The comparison-preserving substitutions A ↦ A+uR, B ↦ B+vR act transitively on the four choices and preserve the unlabelled live set. No choice is invariant under both substitutions. Naming preferred representatives would break this symmetry. [Enumeration](extensions.log). The construction is a minimal mathematical completion, not an execution of port creation in the closed evaluator.

## 3. Use the interaction before its projection

Write P=produce(a,x), K=other(turn(a,x),P). On positive comparison P=x+a and K=0. On silence P=0 and K=x. In both cases

    x = turn(a,other(K,P)).

The sum inside is the original turn. Applying it again restores x. Hence every target of x can be answered given a,P,K. Among records preserving all x with P, K has a stronger property. Every sufficient extra record must distinguish all x in the silent hyperplane, where P is constant. On the positive part P already recovers x. K ranges exactly over the silent hyperplane, so for nonzero a in a nondegenerate n-dimensional space it attains 2^(n−1) labels, or n−1 bits. At a=0 the whole space is silent and n bits are needed. K as a stored machine profile need not have this compressed bit width.

On the plane with a=A the only silent inputs are 0 and A. The reading b(B,K) is the necessary bit. Feeding K to turn(K,B) makes that very bit readable by comparing its result with B. [Split.obl](Split.obl) checks all four arguments, the two coordinates of the inverse and the action. Core requires one extra probe for the inverse and for this specified next effect. With uniform x the conditional Shannon entropy H(x|P) is 1/2 bit because the two-element fibre occurs half the time. The binary reading itself has entropy h₂(1/4). Exact fixed width, conditional uncertainty and marginal entropy differ.

The same calculation generates the prior [two-history mark](../generated-29078/Return.obl). That witness distinguishes paths before their results are identified. A separate live dependency is still needed. The [recurrent handoff](../fourth-moment-all-n/recurrent-handoff/Theorem.md) is a case where distinct prepared histories physically transfer their information between existing participants.

## 4. The 6 × 6 table, 56 words, and gravity

The [six-direction calculation](../house-29203/network/meaning/lattice/Read.md) interprets 6 × 6 as ordered directions of two steps on the cubic lattice. At length two there are 6 inverse, 6 straight and 24 bent paths. This interpretation is distinct from a symmetric curvature matrix on six bivectors. I did not find an original source identifying those two objects.

Under the [PAULI repetition hypothesis](../word-spectrum-01a288cc/README.md), fixed-setting conditionally independent answers give one product per signed-letter count. At length three there are 216 strings, 56 possible counts, 20 polynomial dimensions. The count is sharp as functions on the allowed domain. At length four it is 126. A separate [rule count](../house-29203/network/meaning/maxwords/Read.md) gives 128−72=56 productive equivariant operations under its own hypotheses.

Identify the six letters with ± unit steps purely as a combinatorial map. For any length n and endpoint d put k=(n−‖d‖₁)/2. The counts on axis i are

    cᵢ⁺ = max(dᵢ,0)+pᵢ        cᵢ⁻ = max(−dᵢ,0)+pᵢ        Σ pᵢ = k.

Thus each attainable endpoint has (k+1)(k+2)/2 count vectors by weak composition. At length three there are 38 outer endpoints with k=0 and six unit endpoints with k=1. Each unit endpoint merges three possible cancellation axes. At +x the multiplicities are 3,6,6. Two binary probes are unavoidable. Any two of the axis cancellation indicators suffice. [Walk.obl](Walk.obl) derives the presence of each sign and of a cancelled pair from the step indicators using other and change. The Python host supplies endpoint coordinate bits and the cases. [Core](WalkCore.out.json) finds all three optimal two-probe repairs. These probes depend on the path, not on the final position. For uniform ordered paths H(counts|endpoint)=(5/12)H(1/5,2/5,2/5), or 0.6341367062 bits.

There is an order-independent geometric witness obtained from the very steps already taken. Accumulate Q=Σ(3vvᵀ−I). The diagonal gives 3(cᵢ⁺+cᵢ⁻)−n. Together with d and n it reconstructs every count for every length. In fact n is required if the trace has been removed. A single cancelled pair adds twice a permutation of diag(2,−1,−1). The three possible contributions sum to zero and span a two-dimensional space. This is the same trace-free axial tensor shape as in the source's off-source harmonic lattice argument, by axial symmetry and zero trace. No step count here determines a Green function, coupling or gravitational field equation.

## 5. Signed composition creates its own later test

For a binary n × n linear map L, consider the signed matrix D(y,x)=(−1)^(y·Lx). Its first squared and column-normalized reading is uniform. Multiplication before squaring gives

    D²(y,x) = Σ_z (−1)^[z·(Lᵀy+Lx)] = 2ⁿ [Lᵀy=Lx].

If the coefficient of z is nonzero, translating by a coordinate with coefficient one pairs opposite summands. Otherwise all terms are one. Every second column is normalizable iff im L = im Lᵀ, since the ranks agree. Under that condition the second probability law is uniform on a coset of ker Lᵀ. Its support distinguishes exactly Lx. With rank r the number of such rows of future answers is 2ʳ. The relative signs D(y+eᵢ,x)D(y,x) already equal (−1)^((Lx)ᵢ). Take r independent rows to attain the minimum. The square itself needs no intermediate measurement. Access to relative signs would be an additional capability for an observer allowed only probabilities.

For a uniform input X the second output determines Lx while the first observed output is independent of it. In any classical simulation using the first observation and an auxiliary W to sample the exact second conditional law, disjoint supports imply H(LX | first,W)=0. Consequently H(W | first) ≥ r bits. Storing Lx attains equality for the two-time task. The original signed dynamics need not store an independently readable classical register. This is a bound for the specified classical simulation.

For the periodic defect L=I+shift the kernel is the global flip line and r=n−1. The two outputs are shift(x) and its complement. See [original all-chain theorem](../../obelisk-v7/core/ObeliskV6/Bridges/DefectShadowAll.lean#L361), [no divider](../../obelisk-v7/core/ObeliskV6/Bridges/DefectShadowAll.lean#L474). [Defect.obl](Defect.obl) verifies the relative binary signs and coverage on all 16 columns at n=4. The host computes D and D² from the source formula. [Core](DefectCore.out.json) finds four optimal triples. [Calculation](defect.log) verifies the periodic matrices for n=1 through 6. [General enumeration](extensions.log) checks every L for n=1 through 3. For rank zero the shadow stays uniform. For positive rank no fixed stochastic map can take identical first columns to the distinct second ones.

Noninvertibility is a separate issue. For the [shared port](../../obelisk-v7/core/ObeliskV6/Bridges/SharedPortShadow.lean#L75) the observed columns are (1,0) and (x,1−x). A divider from x₁<1 to x₂ has upper-right entry (x₂−x₁)/(1−x₁). At x₁=1225/17609, x₂=0 this is −1225/16384. Both observed tables are invertible. A nonnegative divider still fails. Conversely the positive mirror in the earlier work gives a divisible control. These are statements about a chosen observation of evolution.

## 6. Gravity from angles and the missing scalar

[Five velocities](../minimum-recovery/gravity/README.md) use unit timelike rest, three axis boosts (5/4,3eᵢ/4) and (2,1,1,1). With marked frames and parallel initial separations the angular accelerations give the trace-free part of K=R(·,u,·,u). The 6 × 6 symmetric bivector matrix has 21 coordinates with one Bianchi constraint. The five observer groups contribute 5,5,4,3,2 independent readings. Four velocities have rank at most 17 under the source assumptions. The five leave exactly the direction C=diag(−1,−1,−1,1,1,1) in order 01,02,03,23,31,12. Its tidal contribution is −I in every frame. The [recalculation](gravity.log) also verifies the mixed light and timelike rank 19 and a timelike trace completing rank 20. This is one real parameter, not a binary label.

### One way for a later angular history to supply the missing scalar

Use a parallel transported frame, a smooth symmetric tidal matrix K(t), and J″=−KJ with J(0)=I, J′(0)=0 before any caustic. Angular observations of the images of marked initial directions give JᵀJ up to scalar. For instance images of the axes give mutual angles, and the direction of the image of eᵢ+eⱼ resolves their relative lengths by the sine rule. Put F=dev log(JᵀJ), where dev removes one third of the trace times I. A positive common scale drops out. Set S=dev K and m=tr K/3. All unsuffixed derivatives below are at the launch.

    J = I − K t²/2 − K′ t³/6 + (K²−K″)t⁴/24 + O(t⁵)
    F″ = −2S
    F⁽⁴⁾ = −4 dev(K²) − 2S″
    F⁽⁴⁾ + 2S″ + 4 dev(S²) = −8m S.

The fourth-order log follows from log(I+U)=U−U²/2+… with U of order two. No commutativity of K with its derivatives is required. When S≠0, contract the last line with S in the Frobenius product and divide by −8‖S‖². This recovers m. In any one of the five frames with nonzero shear it fills the missing dimension of the original reconstruction. It requires angular time derivatives through order four and S″ from independently restarted parallel launches along the same central geodesic, or a supplied condition such as constant K. It does not require a sixth velocity or a volume detector. Data acquisition still costs new observations. Conditioning worsens as shear vanishes.

One unrestricted angular history in a single frame cannot generally supply S″. Replace J by fJ for positive smooth f with f(0)=1 and f′(0)=0. Angles are identical, while the tidal matrix becomes K−2(f′/f)J′J⁻¹−(f″/f)I, symmetric because JᵀJ′−J′ᵀJ stays zero. At zero the mean shifts by −f″(0). This countermodel concerns a Jacobi equation along one curve. Moreover constant isotropic tides hide the mean for every parallel launch. The visualization compares exact constant matrices diag(m+s,m−s,m) and diag(s,−s,0). For initial sum and difference rays the cosine accelerations coincide, whereas the fourth derivative is −8ms. [SymPy verification](gravity.py).

[Light memory](../gravity-recovery/README.md) supplies an inherited response after local luminosity returns to zero. [Recursive curvature](../../../ArkenOS/obelisk-v7-ship/palomar/.work/recursive-curvature/Recursive.lean#L82) asks when doing versus omitting a named action is recoverable. [Backreaction](../observatory-20261219/reconstruction/derivations/horizon/counterreading.md) retains the calibrated stationary plane-wave equation αRᵤᵤ=χp² and its cancellation cases. This angular reconstruction does not infer χ or force nonzero gravity. In [FormEntropy](../../obelisk-v7/ObeliskV6/Analysis/Information/FormEntropy.lean#L18) equality of strictly decreasing spectral entropies locates r=1−h. The equality alone cannot distinguish different directions of equal magnitude.

## 7. Implementation, cost and provenance

[32 exact entries](../substrate-29078/Words.md) and [20 complexity groups](../substrate-29078/Complexity.md). The four .obl programs use existing declarations, profiles, binary readings and judgments. Their data generators are explicit. The full mathematical expressions in sections 4–6 use host arithmetic and written derivation. They are not new language primitives. Perp tests equality of selected case readings. Orthogonality in a comparison form, Euclidean orthogonality and indistinguishable records require their own specified maps. Covers does not imply cheap synthesis. Force distinguishes freedom from infeasibility. Survival through reuse demands the next reading be a function of the retained record and request.

For explicit finite systems with n states, q actions and designated observations, refine the current partition by q successor classes and refusal until stable. Every strict refinement increases the class count, so at most n−1 strict rounds occur. Pairwise comparison in each round gives a polynomial bound O(qn³) after initial grouping. A distinguishing word comes from the first split. Binary rank and independent rows take O(n³) bit operations by elimination on n × n matrices. The walk accumulator takes O(n log n) bit operations at length n. Listing 6ⁿ histories or a 2ⁿ × 2ⁿ defect matrix is exponential. These explicit and structured results do not decide P versus NP or arbitrary minimum probe synthesis.

[Session index](session.tsv) has 79 user and 277 assistant messages from the rollout through the scan, including commentary, with abbreviated beginnings. [Selected excerpts](excerpts.json) are term matches from the source transcripts, not full transcripts. [Reader](../substrate-29078/Reader.html). I screened the whole available current rollout and read selected passages directly, including the earlier proof questions and the final two turns. Further targeted sources include PAULI lines 6164 and 6294, ONE BIT line 7726, CURVATURE LIGHT MEMORY line 49946 and the corresponding formal files. This study is not a word-for-word reading of every session or a recheck of every archived proof.

Run python3 -B on run.py, cube.py, defect.py, extensions.py, gravity.py and assemble.py in that order from this folder. They use existing sibling helpers, the local evaluator, the frozen Core binary and SymPy. Run source ../witness-29078/env.sh then lean -j1 -DwarningAsError=true Probe.lean. The six Lean theorems concern preservation, inversion and closure only. Run bash verify.sh and python3 -B controls.py for the browser checks.
