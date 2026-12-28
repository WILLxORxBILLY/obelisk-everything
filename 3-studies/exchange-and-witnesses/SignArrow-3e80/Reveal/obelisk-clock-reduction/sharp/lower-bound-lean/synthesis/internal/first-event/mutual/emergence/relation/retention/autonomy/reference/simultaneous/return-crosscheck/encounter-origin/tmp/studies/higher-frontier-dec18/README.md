# What survives closing a boundary?

**Obelisk frontier survey | 11–18 December 2026 | Chicago**

[Proof and exact minima](Proof.md) · [Rotate the three-strand experiment](index.html) · [Fisher geometry and SymTFT](Geometry.md) · [Hidden C76 lines](Hidden.md) · [Verification](#coverage-and-verification)

**The strongest missed connection is between the topology of an allowed continuation and the information geometry it induces.** Closing an unfinished braid as a knot, closing it as two linked components, and keeping the sign of the knot answer expose different parts of the same input. This gives a direct way to generate the questions that the December 11 distance calculation took as inputs.

For example, with three strands, take the identity and two successive crossings of the first pair. Both are pure braids. Append any suffix making a knot. Both Jones intensities at i are 1. Append just a crossing of the second pair instead. The two-component links have intensities 2 and 0. Append 12, writing each generator by its number, and keep the signed value. The answers for 12 and 1112 are +1 and −1. The second closure is a stabilized trefoil. The signed calculation is in [the independent smoothing output](bracket.log).

## Results of this study

| Experiment | Collision | Exact repair or limit |
|---|---|---|
| n strands, known permutation, intensity | All knots give 1 | $n-1$ two-component closures recover every future intensity. Every binary cut parity occurs. |
| Same input, signed Jones value | The central pair $b,b\sigma_1^4$ agrees on every future intensity | One signed knot answer repairs that pair given the intensity profile. From scratch, n knot signs are necessary and sufficient in the knot menu. |
| Three strands, unknown permutation | One observation gives 4 intensity classes or 7 signed classes | Fixed closures empty, 1, 2, 12 attain the minimum four in both cases. Adaptive minima are four for 24 intensity states and three for 48 signed states. |
| Only pure suffixes, intensity | Cyclic order and individual signs inside a cycle disappear | The partition into cycles and one defect per cycle survive. Three strands give 11 classes. Adding families indexed by transpositions requires every pair under that pricing rule. |
| Two toric codes on a graph of junctions | Every vertex has six bosonic choices. A cycle may still forbid all of them. | One parity per independent cycle is necessary and sufficient for feasibility with linear probes. Counting feasible assignments also needs to distinguish trivial from order-two holonomy. |
| C76 line drawn afresh without a label | Any one outcome is possible under either model | Uniform sampling gives 9 observations for ≤5% worst-case error. Source uncertainty of 1/4 in total variation makes the two laws coincide in the worst case. |

The braid statements use the writhe-normalized, all-sector Jones closure at a fourth root. “Intensity” means squared modulus. The state counts describe exact classical records for all future responses. They are neither a hardware dimension bound nor an identification of braids up to isotopy. The n-strand deduction uses the standard Clifford representation with the trace derived explicitly. The paper trail includes [Franko, Rowell and Wang, `2](https://arxiv.org/pdf/math/0503435) on the braid image and [Nikkuni v4, Lemma 2.1](https://arxiv.org/pdf/1602.02584v4#page=4) on proper links. The claims here about observation menus, recovery costs and their geometry are deductions. I have not established publication priority.

## Where the last week changes the physics question

### 1. Fusion boundaries and higher gluing

The [C76 census](../c76-fusion-2cat/README.md) already checks 18 proper subgroups and 119 decorated choices per twist. The order-eight cases separate. Four quaternion graphs lose a simple object, 12 to 11, with a surviving endomorphism group changing from dihedral to quaternion. Three abelian order-eight groups change the invertible object law from $C_2^2$ to $C_4$. Eleven smaller cases retain the tested diagonal tables. This says nothing decisive about equivalence at the next level of coherence. The [object product formula of Lin, Wang and Zheng](https://arxiv.org/abs/2611.40806v1) has a narrower remit than the subsequent endomorphism calculation.

The [later closed projector](../c76-fusion-2cat/obelisk-gauging-reduction/closed-boundary/README.md) supersedes a tempting claim of complete scalar blindness. After scalar rephasing the swap can look identical. The dimension of the natural maps from the identity into the square of an exchange line is still 1 versus 0. [I replayed both controls](replay/gauge/closed/verify.txt). The precise missing resource is identifying the support or specifying an ensemble. [Hidden.md](Hidden.md) solves the independent noisy-source version. A fixed arbitrary line remains a counterexample.

The December 17 preprint by [Lily Reisch, part IV, main theorem and discussion of the circle](https://arxiv.org/html/2612.28058v1) is the closest external development. It starts from a spherical (pre)fusion 2-category and extends a four-dimensional theory to one-manifolds. It describes topological and combinatorial constructions, with gluing along boundaries of surfaces. The paper points to part V for the identification with the Drinfeld center. For Obelisk the consequence is a specific test. Cut the same closed projector diagram in two ways, hold the circle labels and duality maps fixed, and compare the resulting contractions. An agreement of object tables cannot furnish the needed spherical or coherence data. This is where a **knotted surface in four dimensions** enters the program. A three-dimensional braid closure alone does not provide it.

### 2. SymTFT and junction obstructions

[GraphGauge](../../obelisk-v7/core/ObeliskV6/Bridges/GraphGauge.lean) already characterizes binary edge gauge classes by closed walks. [MirrorBoundaryCount](../../obelisk-v7/core/ObeliskV6/Bridges/MirrorBoundaryCount.lean) distinguishes fourteen minimal boundaries in a specified twisted dihedral model. The new connection is to ask whether a loop of actual transports fixes any member of the allowed list. Knowing an orbit of gauges and knowing the number of local boundaries do not answer that question separately.

[Gorantla and Hsin, December 14, eq. (9), Theorem 3.1, Proposition 4.1 and `4.3](https://arxiv.org/pdf/2612.23322) distinguish an internal action fixing a leaf from a crystalline action moving it. Their example leads to the six-plane test above. [The finite calculation](Geometry.md) exhibits the two different obstructions explicitly. A common subgroup can have no fixed choice under one step but two under two steps. For the actual C76 study the analogous input would be the transport action on decorated boundary objects and the allowed isomorphisms at each junction. Merely permuting the 119 labels would omit potential automorphism phases. The 119, fourteen and six counts concern different models.

### 3. Wilson lines, linked loops and a genuine negative control

[WilsonLift](../../obelisk-v7/core/ObeliskV6/Bridges/WilsonLift.lean) already distinguishes which branch marking lifts to a closed charge. The [gauging reduction](../c76-fusion-2cat/obelisk-gauging-reduction/README.md) goes further. All 160 commuting double-slant classes vanish. The fully charged compactified Hopf data can still separate the twists. On three lines with *spin* fixed to +1 the Borromean trace changes from +8 to −8. Fixing the ordinary character coordinate instead gives +8 on both sides. These results were [reproduced from the crossing actions](replay/gauge/braids.json). Thus the matching convention is an experimental input. Taking a squared modulus also destroys the first distinction. This is exactly the kind of loss isolated by the new braid calculation, although the two representations are different.

A compactified base holonomy plus three braid strands has different labels and dimension bookkeeping from the [Wang–Levin three-loop process](https://arxiv.org/abs/1403.7437). Likewise [Kulkarni, Mignard and Schauenburg](https://arxiv.org/abs/1806.03158) separate a particular family of twisted doubles with the Borromean tensor together with twists. Their result makes a precise rival for a claim about modular data alone. It does not prove completeness on C76.

A separate development concerns dynamics. [Hadad, December 15, introduction and Fig. 4](https://arxiv.org/pdf/2612.25118) studies thermal Wilson-loop correlations, with different approximation orders for small and finite loops in Yang–Mills. A late growth rate loses information retained by the sequence of Lanczos coefficients. The useful comparison for Obelisk is to retain the entire sequence of responses under a declared evolution. A graph Wilson character alone supplies no thermal Hamiltonian, scale or clock. The [local square-scale counterexample](../../obelisk-v7/OPEN.md#L3841) remains decisive.

### 4. Knots, braids, fusion channels and hidden history

The [local Crossing results](../../obelisk-v7/OPEN.md#L620) distinguish the classical, deformed and Ising levels. The guarded [IsingBraidImage](../../obelisk-v7/core/ObeliskV6/Bridges/IsingBraidImage.lean) establishes a group of 24 rotations for supplied perpendicular quarter turns. [The all-size pairing results](../../obelisk-v7/OPEN.md#L4304) also address the radical and charge sectors. The [five-state transfer and six-strand Fibonacci analysis](../../obelisk-v7/research/codex-thread-outputs/01a2673d/overlap/TransferAndBraids.md) is a separate line. In particular a Fibonacci fusion matrix appearing in differences of stochastic tables does not supply the braided representation. The [categorical overlap analysis](../../obelisk-v7/research/categorical-overlap/overlap.md) requires an inclusion on a common represented space. That assumption should survive every change of braid or charge convention.

[Guicardi, Guo and Ji, December 14, revised December 17](https://arxiv.org/abs/2612.21266v2) develop recoupling at generic q for link complements. Their [final discussion](https://arxiv.org/pdf/2612.21266v2#page=33) leaves higher-genus gluing questions. The finite proof here depends on the fourth root. Generic weights need their own trace, domains and equivalence relation. The clean comparison is to test the same continuation kernel at another level, allowing infinite rank or an infinite set of states as possible outcomes.

### 5. Information geometry and loss of coherence

The [December 11 Fisher argument](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/otherness-geometry/Fisher.md) reconstructs mask strengths from a distance table once the sampling design is fixed. The new link construction realizes the masks. The all-cut intensity experiment gives a simplex. Signed chain knots give a cross-polytope. Its minimal identifying subset gives a cube. At three strands the latter two have eight points each with different distances. The unrestricted intensity and signed response matrices have ranks 10 and 4, even as exact state count grows from 24 to 48. This separates statistical distance, linear dimension and discrete memory in one calculation.

The [selected-port replay](replay/certs/port_loops.json) gives a quarter turn conditional on a branch of probability 1/8. Discarding all branch labels gives dephasing. The physical question is therefore which coherence survives the instrument. Compare [Schäfer-Nameki et al. on purification and mixed-state SymTFT](https://arxiv.org/abs/2507.05350v1) and [Kobayashi, Prem and Yu on strong higher-form symmetry in mixed states](https://arxiv.org/abs/2610.03864v2). On a different footing, [Jiang and Yan, December 15, Table II and section on bare-state relaxation](https://arxiv.org/pdf/2612.25307) show how transport predictions involving the quantum metric depend on the relaxation model. None of these papers identifies the Fisher metric here with Berry curvature, the quantum metric tensor, or spacetime curvature.

## The experiment I would prioritize

**Test the sign with the reference removed.** Fix the same space of admissible preparations across the two twists. Give the observer only operations that can be implemented on that space. On the braid side a pair differing by the central minus sign induces the same conjugation channel on every density matrix, even with an idle ancilla. Hence a protocol built solely from those channels cannot recover that sign. A calibrated controlled implementation changes the problem. In a coherent two-path comparison the relative minus sign flips the interference result. The controlled lift is extra input. This distinction is closely related to the [existing zero-twist control](../../obelisk-v7/research/v7/topological-twist/README.md).

The harder next question is whether a closed, reference-independent network on the *same* physical boundary can supply the comparison, as the selected exchange projector already does in the finite model. Require equality under all allowed local basis changes, equality between two independent cuts, and a collision for the proposed cheaper menu. A hidden identical identity-sector input still defeats any guarantee that quantifies over all preparations. This is a concrete constraint on a physical realization of the program.

## Coverage and verification

The fixed screening window was 11 December 02:07 through 18 December 02:07 CST, end exclusive. [Screening script](screen.py), [counts](screening.log) and [segment index](screen.tsv) include local live and archived Codex rollout files, zstd files, and Obelisk Claude project transcripts. Of 1,749 files considered, 373 Codex and 14 Claude segments contributed 14,366 user or assistant text messages after filtering. No compressed or archived file contributed qualifying messages in this window. The 371-row Codex state database check had five unmatched rows including this survey and four with only settings changes. A separate history projection gave 364 distinct threads with assistant messages. These stores overlap and have different retention. Counts are a screen, not a completeness proof. The current session is excluded from the text survey.

| Search family | Codex segments with a match | Claude segments with a match |
|---|---:|---:|
| Recovery, continuation or reuse terms in the script | 194 | 6 |
| Coherence or cocycle | 63 | 12 |
| Fusion | 45 | 13 |
| C76 or quaternion | 45 | 12 |
| Braid or Yang–Baxter | 26 | 10 |
| SymTFT | 6 | 6 |
| Knot, Jones polynomial or trefoil | 6 | 4 |
| Selected information geometry terms | 5 | 0 |
| Named higher link and Markov trace terms | 1 | 0 |
| Wilson followed by line, loop or operator | 0 | 0 |

Hits include quoted material and unrelated uses of “knot”. A zero is a vocabulary gap in message text. The Wilson modules above show why it cannot be treated as absence of work. Selected source sessions included [braids and geometry](codex://threads/01a2673d-bbc7-7640-b742-a53d189e8783), [restored fields](codex://threads/01a266ca-f048-7343-bc42-1cba1c37cadf) and [fusion](codex://threads/01a28349-bcad-7323-95e9-08a5d21f38ef). [v6](queries/obelisk-v6.git) and [v7](queries/obelisk-v7.git) all-ref logs gave 250 and 189 entries, 326 distinct hashes combined. These are local refs, including merged and unmerged history. I inspected selected studies and worktree artifacts, not every proof or uncommitted file. The v5 checkout was absent and its remaining PR worktree had a broken Git pointer. No live remote, private cloud chat or exhaustive literature audit is claimed.

alphaXiv returned 17 weekly candidates. I followed the relevant preprints into primary texts, plus earlier controls. SciSpace search failed twice. nDot returned zero results for SymTFT and Wilson loop, and Esbiko's 40 simulations lacked the needed braid or junction model. The tagged math glossary was limited to terminology. Mathbox's literature checks guided source and assumption distinctions. No project ledger was created. The external papers are preprints and comparison sources. The new deductions stand on the specified algebra and observations.

**Reproduce locally.** Run `bash replay.sh` and `python3 -B hidden.py` here. [Full replay log](full.log). The first command repeats the Lean probes, fixed and adaptive searches, bracket, native receipts, local compiler and copied controls. It writes only study outputs. [Native checks](checks.log) bind the [24-state input](checked.request), [signed knot test](spin-checked.request) and [junction test](leaves-checked.request). The 549,248-byte binary SHA-256 is `257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e`. The [local list](queries/local.json) has 84 entries. The native restricted probe minima and exhaustive all-suffix searches are distinct checks. [Guarded controls](Control.log), [junction controls](JunctionControl.log) and [study theorem axioms](Probe.log) used Lean 4.36.0 with no Lake builds. The precise theorem scope is in [Proof.md](Proof.md). No new axiom or native decision was used. All work is local to this side study.

