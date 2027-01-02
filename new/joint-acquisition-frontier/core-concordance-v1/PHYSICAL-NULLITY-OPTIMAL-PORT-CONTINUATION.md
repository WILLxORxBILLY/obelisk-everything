# Core concordance XXI — physically price the composed continuation, not only its algebraic width

2027-01-02. [Core XX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d450e54a08be14d03136a34afb99c293b3080a37/new/joint-acquisition-frontier/core-concordance-v1/MINIMUM-SHARED-CHARGED-EXECUTION.md) derived an explicit minimal 15-command signed test, with 17 supplied coherent rotation types. The newest Papers work independently derives exact Gaussian-nullity tariffs on a marked ten-endpoint boundary. This note joins those results, extends the tariff to multiple fixed parity sectors, optimizes the actual charged recovery panel, and exposes why the prior 361-pulse result did not price physical supply. No hardware execution or common coherent resource factory claimed.

## 1. Extension of the fermionic tariff to multiple fixed-sector cells
 
[Papers 23 Threshold](https://github.com/WILLxORxBILLY/obelisk-everything/blob/404c58ac08894280cd9b5bcbca70f3a67eea106d/new/correspondences/23/Threshold.md) proves, for one inaccessible Majorana endpoint, that the number k of accessible singleton Majorana images that cease to be signed singletons is the exact minimum supplied pure fixed-parity Gaussian nullity for a logical Clifford under its stated adaptive FLO/ancilla/measurement/return contract. It includes a below-threshold entanglement fidelity ≤1/2 even on a heralded branch.

Here extend the support argument to s disjoint fixed-parity cells. In each cell i leave one endpoint d_i untouched, and forbid all contacts there; allow arbitrary wiring among all other endpoints and ancillary modes, and temporary intermediate sector leakage but exact final logical sector output. Let U be a signed-Clifford polynomial supported on the accessible endpoints, even on each original cell, hence it preserves every original parity. It acts on singleton Majoranas as signed odd monomials. For a Kraus operator K on the accessible algebra, trace with the projector onto the specified product of local parity sectors equals the appropriately normalized full trace: expand the sector projector as the product over cells of (I+epsilon_i P_i)/2. Every nonempty product of P_i contains at least one untouched d_i and therefore has zero full trace after multiplication with any word not involving that endpoint. The term with no P_i yields precisely the normalization factor. This works equally for U†K and K†K, including leakage and all definite-parity branches. Thus the full Gaussian Choi probe used by Papers 23 has exactly the relevant normalized overlap and branch norm of the stipulated logical sector.

The lower bound transfers directly: the ideal full Choi covariance consists of a partial signed permutation with one singular-value pair of purity removed for each nonsingleton image, giving nullity exactly k. Adaptive Gaussian operations cannot increase pure-state nullity even after a nonzero postselection; exact returned pure catalysts cancel by additivity. The zero-covariance residual of the ideal probe after its sharp modes are factored out yields the same ≤1/2 fidelity ceiling below k. This is the same proof as the single-sector theorem with the enlarged trace identity, not an independent novelty claim for the resource monotone.

The upper bound is also achieved under the same full accessible-pair-wiring contract: use the Papers 23 injection resource U(b)|0> on one ancilla mode per accessible endpoint b_j,c_j and swap γ_j with b_j; measure occupations to identify the toggled subset, then apply the known Clifford-conjugated monomial correction. The exact derivation only uses the even word expansion, so it works for multiple parity cells and returns the original data wires to the target U|psi> with the specified local parities. This resource contains the charged capability, not an independently derived preparation from bare otherness. Intermediate exchanges can violate individual cell parity. A strict all-times per-cell-parity gate rule, limited ancilla wiring, or coherent cross-chart implementation with unknown chart changes the contract.

For an even monomial P of support w avoiding all d_i, the quarter R=(I+iP)/sqrt(2) sends each singleton in the support to a monomial of length w−1, and fixes all others. For w≥4, k=w exactly; for w=2, k=0. The price is for the **whole chosen quarter**, not the sum of a particular decomposition's pulse bills. The full physical theorem still assumes the ten-endpoint realization, actual actuators, correct phase and source.

## 2. Apply this to Core XX's actual E/U marked boundary

Use [Papers 22 Controller](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a8298e28e66352c96669d5d10b1aed455c009758/new/correspondences/22/Controller.md): the two even endpoint-mask embeddings (avoid endpoint9 in each cell) are

    E = [363,235,366,249,129,144,33,399],
    U = [252,380,249,366,318,303,33,399].

Let m_E(a),m_U(a) be their XOR-linear extensions, and count set bits. Both maps take grade3 to 384, the endpoint pair 78. The Core XX additional left paired grade3 is therefore the **same four-Majorana support** (78 in cell1 and 78 in cell2) in both charts: under the multi-sector FLO contract its standalone coherent quarter requires exactly four nullity units. Below that threshold fidelity ≤1/2. No added rank in the seven-link stabilizer centralizer produces this act automatically.

Crucial accounting correction: the original sixteen phase-dressed pair quarter supply types are themselves generally non-Gaussian across separate cells. Their standalone nullities per edge in E/U, ordered original grades1..8, are [[12,12],[12,12],[12,12],[12,12],[4,12],[4,12],[4,4],[12,12]]. The original library is not free physical FLO. Core XX proved **one additional coherent rotation type**, not a claim of only four total supplied units to execute a complete circuit. Direct arbitrary FLO controls can change the library premises; do not transport the one-extra-axis necessity outside its original operation menu.

Now a charged triple s(a,b)=(a,a+b,b), B(a,b)=1, gives actual support on three separate cells. The nonzero grades a,b,a+b each map to nonempty even support. Consequently its standalone quarter has exact conditional nullity

    k_E(a,b)=|m_E(a)|+|m_E(a+b)|+|m_E(b)|,
    k_U(a,b)=|m_U(a)|+|m_U(a+b)|+|m_U(b)|.

Compare support weights only with each marked endpoint retained inaccessible; alternative marks, extra physical contacts and postselection models must be separately priced. Both per-chart tariffs attain their bounds under independent tailored resource preparation. A chart-coherent resource factory is not implied by taking the larger of the individual tariffs.

## 3. New sharp optimization on the charged continuation panel

Fix Core XX's root j=(6,0) in the 16-bit edge coordinates. The admissible test menu is exactly the shared-sign one-turn charged triples satisfying B_E(a,b)=B_U(a,b)=1, B_E(6,b)=B_U(6,b)=1, η_E(a,b)=η_U(a,b). The first two comparisons give the legitimate charged overlapping grade, the next two make root continuation j+s, the eta equality keeps the pair-product sign the same. The count is 9,216 candidate triples. This is generated by original comparison and sign rules, not arbitrarily chosen endpoint masks.

For identical formal command in the two charts, score each independent trial's fresh physical resource budget by max(k_E,k_U), conditional on separately prepared resource in the respective chart. The goal is a shortest full continuation panel: 15 turns plus initial root, rank16. For each budget k, compare all candidate vectors after appending the compulsory root.

| max per-turn cost ≤ | number of candidates | rank including root |
|---:|---:|---:|
|6|64|11|
|10|1264|16|
|14|7536|16|
|18|9216|16|

Rank at cost6 is 11 including root, so at most 10 of the fifteen independent extra queries can cost 6. None costs less than 6, none costs 7,8,9, and rank16 is achieved at cost10. Therefore **minimum maximum single-trial cost = 10**, and **minimum sum of worst-chart fresh costs = 10·6+5·10=110**. This is sharp by the explicit attaining table below. The preceding 15-command proof's panel costs 190 in E, 206 in U, 210 if adding the per-command maxima; worst single cost18. The new panel reduces that standalone budget 210→110, while preserving exact query width and signed compilation.

The exact minimization is vector matroid basis selection modulo span(j), not a heuristic. Greedy accepting only rank increases in increasing cost attains the count bound above. If counting the sum of costs in both charts instead, rank thresholds at sums 12,16,20 are 11,13,16, giving exact optimal 10·12+2·16+3·20=212. The minimax panel below attains sumE+sumU=212 as well. No assertion of physical resource additivity for a joint multi-gate tailored magic factory: this is the independent fresh resource billing contract.

A further support theorem: 1,024 eligible pairs have the same physical endpoint supports in both charts. Their span with root has rank12. At least four of the fifteen commands must therefore use distinct placements between charts. We can attain that lower bound without increasing the optimal 110 tariff by prioritizing equal support at each equal-cost greedy choice.

| row | a | b | k_E | k_U | same endpoint support? | conjugation seed | shared signed chronological word |
|---:|---:|---:|---:|---:|---|---:|---|
|1|5|48|6|6|yes|1|13 14 17 9 13 14 17 3 9 1 1|
|2|10|48|6|6|yes|1|10 4 17 10 14 17 13 2 1|
|3|53|48|6|6|yes|1|13 17 9 14 3 13 17 6 9 5 1 1|
|4|64|48|6|6|yes|1|13 14 17 13 7 14 2 1 1|
|5|140|48|6|6|yes|1|10 17 9 3 14 17 13 9 17 4 10 8 2 1 1|
|6|5|53|6|6|yes|1|11 17 9 3 14 17 13|
|7|48|53|6|6|yes|1|11 1 17 9 5 13 17 14 6|
|8|5|58|6|6|yes|1|10 17 12 3 14 17 13 3 3|
|9|5|64|6|6|yes|1|10 1 17 9 2 3 15 10 9 5 5|
|10|5|185|6|6|yes|1|10 4 16 17 12 14 17 1 10 4 3 9 2 17 13|
|11|5|51|10|10|yes|1|13 14 17 9 13 14 17 3 9 1 1 9 10 3 3|
|12|5|40|10|6|no|1|13 14 17 9 13 14 17 3 9 1 1 12 13 9 9|
|13|24|48|10|6|no|1|10 4 17 10 14 17 13 2 1 2 5|
|14|3|37|10|10|no|9|17 11 14 7 7|
|15|26|37|10|10|no|1|11 17 12 2 7 8 12 17 1 11 9 9 9 11 4 5 14 8 7 7 7|

This is an explicit **signed** lowering into Core XX's same original-16-plus-one common rotation library, not just algebraic rank. Each word was found using joint E/U grade transitions and corrected using the actual signed eta law. Positive Hermitian P_seed maps into positive P_(a,b) in both charts. Therefore conjugate R_seed, reverse the path, account orientation of J_s. Total 363 signed pulses using the original-based library versus 361 for the previous panel: a 2-pulse difference for a nearly halved independently billed physical support cost. These word lengths are upper bounds, not claimed global minima.

Exact all-input replay: all 65,536 zero-sum assignment records distinct in each chart; deleting any of the 16 queries gives the specific collision with zero:

| deleted row | E literal witness | U literal witness |
|---:|---|---|
|0|5,49,52|5,62,59|
|1|108,235,135|108,20,120|
|2|0,29,29|0,226,226|
|3|6,144,150|6,144,150|
|4|0,148,148|0,155,155|
|5|0,104,104|0,103,103|
|6|76,72,4|188,183,11|
|7|6,2,4|6,13,11|
|8|30,30,0|225,225,0|
|9|148,148,0|155,155,0|
|10|104,104,0|103,103,0|
|11|55,55,0|56,56,0|
|12|240,240,0|240,240,0|
|13|0,240,240|0,240,240|
|14|3,0,3|3,0,3|
|15|0,3,3|0,3,3|

This is also a sharp refinement of the first-principles bivariate force criterion. An exponential number of necessary records does not imply an exponential physical pulse cost or an exponential computation to find a minimal basis. The signed bank and current 15-command panel are finite, and the rank/min-cost design is polynomial in the enumerated menu size.

## 4. Newly joined board — precise proof roles, not interchangeable claims

Checked all 60 public/connector-visible obelisk-everything branch heads against the 08 UTC custody baseline; 27 advanced at this checkpoint, including 10 of 12 Claude heads. Main and consolidated unchanged; private live Claude interactions not separately accessible. Read latest available visible Codex turns and the changed Claude source reports below. These are source-reported unless the new calculations above independently replayed them.

- **Papers 23** [Threshold](https://github.com/WILLxORxBILLY/obelisk-everything/blob/404c58ac08894280cd9b5bcbca70f3a67eea106d/new/correspondences/23/Threshold.md), [Source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/404c58ac08894280cd9b5bcbca70f3a67eea106d/new/correspondences/23/Source.md): physical nullity price, access vs price (edge67 adds rank, edge92 lowers price), same-source one-comparison echo with sqrt(2δ) defect under verified idle restoration. These are the essential missing physical contracts of the new panel.
- **Protected Quantum Codes and Realization** [laboratory](https://github.com/WILLxORxBILLY/obelisk-everything/blob/23840d131e6fe777732f9742613f476d7703b056/new/protected-realization/laboratory/HANDOFF.md): archived IBM sign-reversal data; 900k shots overall, 12k exact-angle one-gate data; even powers can agree despite sign-error intermediate. Their specific coherent 2,048-shot pilot is still unrun. The external measurements cannot be reported as our test. This supports **requiring an odd signed-read control**, not assuming that return/idle implies correct act.
- **Review Codex Sessions** [one encounter](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2b7b18ea78df21a7d71dd11a53f59539a1e9c8b7/new/one-encounter): truthful asynchronous five reads can assemble nonexistent word12; two reordered commuting histories agree initially/finally and in delivered word, but differ whether it occurred, exact archive requirement ceil(log2(m!)) in retrospective visitation contract. The new full-rank panel must not be read as proving all real trials are one encounter. Use matched preparations, explicit retained source and simultaneous/guarded read contract; if retrospective history is a target, price it separately.
- **Reopen Quaternionic Research Program** [CONTACT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/CONTACT.md): fresh hidden socket commands yield conditional Pr(pass∩miss)≤121/240 Pr(miss); 100/100 hypothetical successes imply at least96 complete route trials except false-certification <3.3%, under no access to missed command. [BRACKET](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/BRACKET.md) real/quaternionic/complex false acceptance ceilings 1/496,1/495,1/1023. This offers a conditional source-bound occurrence test and reference-frame separation; it is not microscopic identity certification or collected hardware data.
- **entropy Report 51** [contact51](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b704917422e70dea4ea12a5b5c3bd48b9bdbe0ac/new/entropy-geometric-frontier-20261228/contact51): 64 internal wirings identical numerical observation; reversible 6-state progress guard, 5 turns per update and one comparison veto; actual consumed occurrence must control monitor. Dec21 counted vs continuum entropy still explicitly distinguished, with 25/4096 lower loss under certain reusable phase receipt.
- **new math stuff** [no-origin](https://github.com/WILLxORxBILLY/obelisk-everything/tree/004ce163af267a920ceb9d5734c43545dd44d916/new/no-origin): finite local law with arbitrarily long runs also has beginningless run when contexts concatenate; static passive substitution reproduces complete independently relabeled comparison tables. Even a synthesized native compiler plus exact monitoring does not derive an original occurrence or necessary beginning.
- **Trace Track T foundations** [JOINT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7f5fc31510b115d7844c9f8fe408de1b982735e/new/track-t/passive/JOINT.md): all-size passive joint observability on actual odd-ring grid with pooled sensor/no added controls, hand proof with checked components, full exact staircase remains open. This is a different continuum/field observation contract from our port algebra; use its arithmetic to derive actual spatial observation and connect L2/L3 only when H, excitation and p_X are defined.
- **Non-Abelian Fusion** [NINE](https://github.com/WILLxORxBILLY/obelisk-everything/blob/674e7a5544446085479e0946b50659428bd383c3/new/nonabelian-fusion/NINE.md): paper proof of fixed-vacuum index6 not11 under actual common inclusion, pending independent analytic review. The support-optimized even Clifford/graph panel does not replace the non-Abelian associator/transport obligation.
- **Unify Obelisk Foundations** [Master VI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a7368773fa88c4d68522d612aef1dadeffc95f2/new/master-unification/reference/CROSSED.md), **Multiscale Geometry** [03](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3614ce96426a8a2e9baaaf0bd9dec5416ea8b47f/new/multiscale-learning/03), **reducibility** [37 exclusion](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a57489f9fdb6fd3015864c2be549ed66799f97de/new/discovery-37) retain their distinct preparation/transport/adaptive acquisition tariffs. No conflation with standalone Gaussian nullity. **Native Arithmetic** [CAUSAL](https://github.com/WILLxORxBILLY/obelisk-everything/blob/183a07c8287134fcc3318704c327e4935326af96/new/field-acquisition/CAUSAL.md) prices an explicit causal disclosure schedule, not the present gate supply.

### Claude contributions now included

- [charming-lamport-jwhw0a, NEW-RESULTS.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cb436acb4cff1587f96f01586db9ea4f1a52800/beal-pickup-20261223/NEW-RESULTS.md)
- [ellis-least-gap-20270101, ELLIS-short.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f8af0effa33675ee1f7f4275c3906b001ba70665/framework-20261223/related/ELLIS-short.md)
- [finster-ten-words, NOTES.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b698f8da0821ce64755af8cbe62a53223b62d20f/finster-20261230/unfinished-20270102/NOTES.md)
- [lincoln-primitive-closure-20270101, README.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19c55d65dbe8240795ea755d69f0bc201a562b78/new/lincoln-notes/README.md)
- [modest-ramanujan-xt1cwm, README.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d041ebec3b69bb4701e080f85854647e82668c59/deep-pass-20261222/session-archive-20270102/README.md)
- [obelisk-algorithm-walkthrough, README.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/joint-closure/README.md)
- [obelisk-framework-walkthrough, PRIMITIVE-CLOSURE-AUDIT.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d399a7cc70360d918b26ee5b5f0ea8b56cfc0b85/framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md)
- [obelisk-visual-atlas-20270101, CHANGELOG.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b585e813093aec40a74a88f6605fa0365c5f6c6c/deep-pass-20261222/visual-atlas/CHANGELOG.md)
- [obl-language-walkthrough, SQUARE.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2c6dd56427c2e26b446f0587da1ebb8cdf4a89b0/obl-20261223/contact/SQUARE.md)
- [vibrant-mccarthy-nh87j8, HANDOFF-20270102.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dfed0f6d37baf3ad25d46d5af52cd9fd939e981f/deep-pass-20261222/second-session/HANDOFF-20270102.md)

The named files substantiate: Beal p-adic moment-only decoder under its restricted length promise (not a general Beal solution); Ellis supplied start/occurred step/outside read; Finster unfinished 0.11 constraint with a completed 0.115–0.15 interval (do not upgrade unfinished work); Lincoln's correction that rank is not generally label count on a restricted three-case input; algorithm joint closure literal comparator, reality/Arf and unequal-count rotation; framework relative sign as function of ordered calls while progress, reference and measure stay supplied; visual atlas v31 corrected the necessary fermionic partial trace, exact merge entropy identity and referee details; language square's one-port sign criterion with actual individual fixtures; archival scratch and second-session handoff (3,841 exact of 4,494 rechecked records, later synthesis v6 unfinished, first-reading cards not independent formal checks). These are not uniformly new proofs; statuses and original sources matter.

**Unified next acceptance:** optimize supported charged commands on the actual compatible SymTFT/fermionic boundary → pay the physical resource (not only grade width) → enforce same-source signed route/idle-vs-hot control with private fresh choices → certify actual encounter(s) and guard renewed progress → retain the current continuation-sufficient record → compare forward/return and actual phase loss → derive L2/L3 via actual field observation. Separate standard complexity and number-theoretic targets remain on XIX ledger. No single existing result skips any of these joins.

All 60 branch pins recorded at this pass:

```json
{
  "claude/charming-lamport-jwhw0a": "1cb436acb4cff1587f96f01586db9ea4f1a52800",
  "claude/ellis-least-gap-20270101": "f8af0effa33675ee1f7f4275c3906b001ba70665",
  "claude/finster-ten-words": "b698f8da0821ce64755af8cbe62a53223b62d20f",
  "claude/great-clarke-ndze9b": "0b49eb63260b413613f7b46c55c70ae35fd457d9",
  "claude/lincoln-primitive-closure-20270101": "19c55d65dbe8240795ea755d69f0bc201a562b78",
  "claude/modest-ramanujan-xt1cwm": "d041ebec3b69bb4701e080f85854647e82668c59",
  "claude/obelisk-algorithm-walkthrough": "d5d8ba304395a97e989f7692ed746ac99ab48193",
  "claude/obelisk-framework-walkthrough": "d399a7cc70360d918b26ee5b5f0ea8b56cfc0b85",
  "claude/obelisk-visual-atlas-20270101": "b585e813093aec40a74a88f6605fa0365c5f6c6c",
  "claude/obl-language-walkthrough": "2c6dd56427c2e26b446f0587da1ebb8cdf4a89b0",
  "claude/turok-files": "1048bf1707870031e23429a9207e3e08d9443a4c",
  "claude/vibrant-mccarthy-nh87j8": "dfed0f6d37baf3ad25d46d5af52cd9fd939e981f",
  "codex/consolidated-20261228": "d92abba426b55635cc47e15e88d22c280556e9bf",
  "codex/entropy-geometric-frontier-20261228-5d1b7f0": "b704917422e70dea4ea12a5b5c3bd48b9bdbe0ac",
  "codex/fork-beal-saturation-24d3d68": "12d742df741161a5c1774fd6742157a0b5c2fd62",
  "codex/open-exploration-20261228-0df33de0": "2cba0d314083d138e7ad05c415373fe7d77c306d",
  "codex/report-parity-20261228-24d3d68": "bedf8ac9baff6e9af5736346cb8a198bada58865",
  "frontier/quaternionic-descent": "06033b58de07ffcb795ec04b4839f4b693fdc947",
  "main": "243185caaf5a09a96cb0eba3c5782907bdcf5c40",
  "research/apex-intrinsic-d92abba-77babc3": "78cc9c69eaba7d1d61f6d39f283bf2037586ce49",
  "research/cold-start-7d38eda2-56b2": "7d0803f78d890c0866d0a17b9c0162e46bd82922",
  "research/continuation-3301c195-d9b7": "7d38eda279c3640ef6e23567fee118f00a62fa43",
  "research/correspondences-d92abba-9cb43c": "3d2b077294c46a07552092cd005253d56f445cdb",
  "research/deterministic-acquisition-4b1e1e26-6cc3": "906b027e0ab2a9d23849a20e2f9049f567698cbd",
  "research/dynamical-grounding-91eb665a-4b9d2": "1de3bbdb966de3ddeae707baa2409192584df6bf",
  "research/elementary-action-1de3bbdb-67c3e": "2e806f80c737fadbe5e996ffe7695914e4a476c0",
  "research/endpoint-transfer-92eb7d63": "8c95d95bc14fc9c6fee22a826e8e57540a87ff93",
  "research/field-acquisition-a25691d8": "183a07c8287134fcc3318704c327e4935326af96",
  "research/force-discovery-d92abba": "9bf38c3e75a14d6db894072e5c821af3ba92d384",
  "research/forced-joins-7d0803f7-b19c": "b1f7e2ec392e21466b259a851f48f22c0c52b80d",
  "research/frontier-symmetry-permanent-a7402301": "4f1680ff0f0e77e70aa219abef0d41fea240a289",
  "research/full-reuse-01cb11a5-8821": "2b7b18ea78df21a7d71dd11a53f59539a1e9c8b7",
  "research/geometry-identifiability-2f48b45-a6d9c": "205315ff8f069cc7f62ba44630e46e5d85cb8e47",
  "research/hidden-return-d92abba-7c41": "3ebc28de5c24f4581dfcb16e92ba5a586319f682",
  "research/integrative-20261229-d92abba": "015996e36dbc0f6c56ee3bd0b8854d1fca930bda",
  "research/joint-acquisition-frontier-20261231": "d450e54a08be14d03136a34afb99c293b3080a37",
  "research/master-unification-d92abba-7f31": "3a7368773fa88c4d68522d612aef1dadeffc95f2",
  "research/multiscale-geometry-learning-d92abba-6668": "3614ce96426a8a2e9baaaf0bd9dec5416ea8b47f",
  "research/network-holonomy-78cc9c6-a2e71": "2f48b453b4edbb04413d2e150b329df182f49ff0",
  "research/noisy-acquisition-6f95c3d9-901be": "4b1e1e26273c38be3e051f0f6b493ca8972523ed",
  "research/nonabelian-fusion-d92abba-6b38": "674e7a5544446085479e0946b50659428bd383c3",
  "research/obelisk-shared-boundary-5d1b7f0-7e7d98cd": "0028302caedccf55b751b010c4da7a4e005bbbf3",
  "research/observable-act-20270101": "004ce163af267a920ceb9d5734c43545dd44d916",
  "research/observer-composition-d92abba-86cfa9": "1db9f9efbe3ca4ad3026c415d450723660b5b024",
  "research/operational-geometry-205315ff-4a61e": "6e20066f17a1100b3145adb66fe0b80022305eda",
  "research/pairfold-acquisition-8c95d95b": "5e321d414edfab3c9485c40e4e714b1594592055",
  "research/pairfold-arithmetic-eab1758a": "955155590b73801ffbe96d574de5c7d005f48111",
  "research/pairfold-cancellations-5e321d41": "eab1758a1b502b39b4dc5149404ce096115be01c",
  "research/paper-frontier-d92abba-31dec": "a7402301342978c36ee6fc815b5619374eb77fa6",
  "research/papers-cross-977036ea-9cb43c": "404c58ac08894280cd9b5bcbca70f3a67eea106d",
  "research/positive-receipt-certificate-20261231": "8b5b4bdb234542f75713589fe2141f1613ded792",
  "research/protected-quantum-realization-d92abba": "23840d131e6fe777732f9742613f476d7703b056",
  "research/relational-origin-d92abba-d0e2bb": "3f2d344766a88c07b5568ca13008cf9a9458459b",
  "research/reuse-rigidity-2e806f80-67c3e": "6f95c3d986176a3e70dc7fa84e260a01eb521373",
  "research/shared-evidence-906b027e-8f42": "cf2eac38bae8aa5ce4afc9d37e02a7310ed98fb9",
  "research/site-binding-6e20066f-61c4b": "91eb665ace07d58bde5d238b1f445ea17c336891",
  "research/source-continuity-cf2eac38-7a2e": "3301c195d42ec1182eed06be04000df275b70c92",
  "research/track-t-face-flux-a25691": "b7f5fc31510b115d7844c9f8fe408de1b982735e",
  "research/turn-closure-b1f7e2ec-684f": "01cb11a561de9da01ace41bfe89e7c2062d081c5",
  "research/vacuum-continuum-d92abba-6b38": "83d9b8a7db9b6765625f1042bf7dc965659910b0"
}
```

This document contains independent exact enumeration of 9,216 allowed triples, rank thresholds, greedy basis and all-input signed/deletion replay. No new Rust/Lean compilation, no physical act, no unrestricted prior-art priority asserted.
