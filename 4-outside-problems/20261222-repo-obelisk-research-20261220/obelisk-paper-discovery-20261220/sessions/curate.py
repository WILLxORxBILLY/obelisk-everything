import csv
import re
from pathlib import Path

root=Path('/Users/will')
base=Path(__file__).parent
repo=base.parents[1]
project=root/'.codex/.chatgpt-projects/g-p-6af8abed1278819187e3357ebe9eb70a/research'
codex=root/'.codex/sessions/2026/12'
exports=root/'ArkenOS/qntm-oblsk/.arkenos/codex-export'
ship=root/'ArkenOS/obelisk-v7-ship'
old=repo/'obelisk-results-20261220/register.csv'
rows=[]

def add(ident,title,statement,status,scope,src,line=1,companion=None):
    assert src.is_file(), src
    if companion and not companion.is_file():
        companion=None
    rows.append([f'CONV-{ident:02}',title,statement,status,scope,str(src),line,str(companion or '')])

def report(name):
    return project/name/'REPORT.md'

add(1,'Rotating polarity and the staircase theorem',
    'Exactly log₂N adaptive noiseless half-circle queries identify one of N=2ᵏ equally spaced persistent states. Fixed orientations need at least N/2. Rotating half-circle data also lose the positive even angular harmonics.',
    'Written research report with proofs',
    'Original title. Same generic angular mechanism underlies the v3 note and prior V2-minimum-viable-boundary-5. Theorem 7 rules out a cone-specific gain in a comparator with matched conditional observation kernels and resource costs.',
    report('rotating-polarity-staircase-2026-11-15'),301)
add(2,'Reflection, hidden dimension, and a writable echo',
    'The minimum hidden dimension to realize a real square response Q as a compression of one linear involution is rank(I−Q²). For a symmetric contraction the tolerance-ε version counts eigenvalues of I−Q² above ε. A configuration-returning control can write and read the defect.',
    'Written research report with proofs',
    'Original title and primary source for part of prior V3-106. An involution, admissible write control, repeated preparation and the applicable norm matter. The geometry admits a memoryless dissipative countermodel.',
    report('reflection-memory-2026-11-16'),68)
add(3,'A common mechanism for association and writable memory',
    'For reciprocal finite linear dynamics, the calibrated hidden stiffness correction BH⁻¹Bᵀ is the integral of the reduced memory kernel. A finite returning clamp yields strictly positive collocated readout exactly when Bᵀv is nonzero. Equal static corrections can obscure different temporal spectra.',
    'Written research report with proofs',
    'Original title and primary source for part of prior V3-106. Requires symmetric positive hidden dynamics and declared clamp access. The Gibbs covariance realization also needs its own preparation and calibration.',
    report('mediated-relations-2026-11-16'),64)
add(4,'Does the Obelisk cone imply a material-to-constitutive continuum?',
    'Exact constitutive sufficiency is retention of every response-changing distinction. Diffusion on homothetic sections supplies relaxation times proportional to (1−h)². Other models preserve full noiseless information below the apex or lose it near the apex under bounded gain and fixed noise.',
    'Written research report with conditional constructions',
    'Original title and primary source for prior V3-132. The countermodels separate geometry, intervention law and noise assumptions.',
    report('material-constitutive-2026-11-15'),6)
add(5,'Three-frame cancellation and exact recovery of directed contacts',
    'For the specified marked F/C contact rules, aligned cycle transforms of word and preparation give three seam changes whose XOR vanishes for arbitrary words. Eight fixed terminal measurements recover the 128 directed operations. Exhaustion of the 4,096 menus yielded 81 optimal panels.',
    'Paper candidate with reported formal arbitrary-word identity and exact enumeration',
    'Descriptive title. Keep the formal cancellation theorem separate from exhaustive minimum-panel evidence. The prior register contains related six-state observation geometries. This exact three-frame identity and menu count are distinct.',
    codex/'20/rollout-2026-12-20T01-45-11-01a29269-689e-7960-ba14-4b554efabdc8.jsonl',370)
phase=exports/'Pinned/PHASE/transcripts/rollout-2026-12-11T16-27-50-01a26738-42df-77d1-a7a3-7a5bf5beb57b.jsonl'
add(6,'Polynomial reservoir rank and exact limiting hopping laws',
    'At rank N^(m+o(1)), the stated coherent model realizes precisely the limiting W²/N densities e^(−x)q(x), with q≥0, degree at most m, and unit integral. It realizes every such density with an exact uniform signal marginal. The optimal mean hopping amplitude on this scale grows as √(2m).',
    'Paper candidate with written session argument',
    'Descriptive title. Consolidates Polynomial Realization, Polynomial Optimum and Square Root Crossover. The attainable gain concerns normalized hopping amplitude. A sharp physical memory coefficient requires more.',
    phase,5198)
add(7,'Mobile-particle ladder and an exterior-mass obstruction',
    'With a mobile particles the construction realizes the limiting density yᵃe^(−y)/a! in dimension binom(N/2+a,a). A separate rate-function inequality bounds cumulative low-degree exterior mass of arbitrary reservoir projections. The new obstruction narrows the exponential-rank feasible window.',
    'Paper candidate with written derivation and reported interval checks',
    'Descriptive title. The zero- and one-particle amplitude results are reported sharp on their stated rank scales. The higher entries are construction bounds, with improvement by the polynomial-optimum result.',
    phase,5031)
add(8,'Four completions of a partial squared-overlap record',
    'In the specified nondegenerate block-U(4) model, eight independent squared-overlap coordinates and a leading squared minor allow at most four pressure values. One exact complex example has four interval-separated pressures, so two auxiliary binary distinctions are necessary and sufficient for that record.',
    'Paper candidate with written proof and a reported exact-plus-interval witness',
    'Descriptive title. Prior S-0861 quotes the later completion parameterization. The earlier exact two-bit obstruction and its witness should be cited directly.',
    phase,12669,repo/'lowrank-three-reduction/cycle-phase/branches.svg')
add(9,'Nine signals for a shared spectral record',
    'A sphere of noncommuting reservoirs shares the complete parity spectra and leading projectors. Each orientation admits a feasible signal. Every fixed signal has an admissibility cap, eight caps cannot cover the sphere, and nine explicit signals do cover it.',
    'Written research proof and computational certificate reported',
    'Descriptive title. Prior S-0879. The insufficiency concerns a shared observation record and feasibility in the supplied family. It is not a physical coefficient violation.',
    phase,18404,repo/'lowrank-three-reduction/oriented-recovery/nine.md')
positivity=exports/'sealed/Synthesize_session_context_each_turn/transcripts/rollout-2026-12-18T12-03-34-01a28a52-d815-7833-9d40-0b5d77c96193.jsonl'
add(10,'Restricted detector ranks and positivity under composition',
    'For a trace-one Hermitian R in dimension d, nonnegative values on all rank-k projections allow λmin(R) as low as −(k−1)/(d−k), for 1≤k<d. In the stated joint model the corresponding rank-k tests on R⊗R force positivity for k≤2(d−1).',
    'Paper candidate with written proof',
    'Descriptive title. Prior S-0097. A second route uses a calibrated pure spectator and joint projections. Joint detector access is a separate hypothesis.',
    positivity,4337,repo/'derivations-01a28a52/Quantum.md')
governor=exports/'Pinned/governor/transcripts/rollout-2026-12-16T23-14-15-01a2826c-253b-7142-96a3-e4da8ab185fe.jsonl'
add(11,'Fixed tags for reversible recovery along chains and branches',
    'For a nonempty finite input set, the minimal fixed tag size is the ceiling of the log₂ of the largest fibre. A tag for the final composite works throughout a known chain. For a family of possible branches, the minimum is the ceiling of log₂ of the chromatic number of the union collision graph.',
    'Paper candidate with reported kernel-checked results',
    'Descriptive title. Emphasizes the shared-branch formula and unbounded gap between separate and simultaneous tag demands. Compare prior records on recovery and capacity, and separate novelty from the classical zero-error confusability formulation.',
    governor,24857,ship/'palomar/.work/dec18-synthesis/inside/controller/weave/Branches.inc')
add(12,'Six readings recover four real contrasts up to sign',
    'The fixed panel F determines v up to global sign, so its exactly recoverable targets are all even functions. A weighted discrepancy S has the sharp bounds 3‖v−w‖²‖v+w‖²≤S≤6‖v−w‖²‖v+w‖².',
    'Formal proof artifact and quantitative result reported',
    'Source trace for prior D18. The quadratic reading on repeatable preparations is essential. The accompanying finite counterexample rules out fewer exchange depths in its declared panel.',
    governor,38195,ship/'palomar/.work/whole-corpus/SixReadings.lean')
cursor=root/'.cursor/projects/Users-will-Developer-obelisk-v3/agent-transcripts/50c5fe92-394e-4745-b39f-357ec2b1073d/50c5fe92-394e-4745-b39f-357ec2b1073d.jsonl'
add(13,'Hydrodynamic predictive closure under non-invertible observation',
    'Recovered work reports generic heterogeneous-rate obstructions to exact Markov lumping, an Ornstein–Uhlenbeck approximation on bounded-rate paths under specified initial ensembles, and distinct predictive dimensions for single-time, weak trajectory and total-variation trajectory targets.',
    'Reported conditional results and an unwritten bridge conjecture',
    'Descriptive title. The proposed cone theorem would connect conservative dynamics and a noninvertible observation to the existence and cost of an approximately autonomous predictive state. That theorem was an assignment and remains open in the cited audit.',
    cursor,25)
add(14,'Impedance reflection on a 45° triangular domain',
    'A recovered thread posed uniform decay for a two-dimensional triangular wave model with impedance reflection. A different model using absorbing vertical boundaries admits a separated stationary tail under the stated Dirichlet data.',
    'Open paper candidate with a distinct conditional comparison',
    'Descriptive title. No recovered uniform decay proof, and no established map from the wave evolution to the canonical Obelisk gap G. The source excludes two proposed cross-field shortcuts as unsupported.',
    cursor,25)
letta=root/'.letta/transcripts/agent-9a270238-d8aa-4514-93e1-ee47dec5815e/conv-bcf6ac90-71aa-448c-9f77-495197cc4c5a/transcript.jsonl'
add(15,'Non-Vanishing of the n = 2 Tripartite Genuine Rényi Multi-Entropy for Pure Fermionic Gaussian States',
    'The manuscript gives nonzero three-party genuine multi-entropy for fermionic Gaussian states, with a leading single-particle Slater W witness. It distinguishes the constrained min-party-size-one GM₂ result from a separate witness and the GM₃ sign result.',
    'Written manuscript and rendered PDF, with reported formal modules',
    'Exact PDF title and alternate copy of prior M12. The prior register also includes a referee report. Consult the primary PDF for parity, Rényi order and partition hypotheses. The prior audit and Letta both report checks, which this discovery pass did not rerun.',
    letta,220,root/'Downloads/fermionic-multi-entropy-nonvanishing.pdf')
add(16,'One framework for fibre factorization and commutator-radical index',
    'The candidate connects recurring observation obstructions through exact constancy on fibres and, in finite settings with the stated alternating commutation form, an index governed by dim V−dim rad(B).',
    'Synthesis candidate with formal ingredients reported',
    'Descriptive title. The Letta publication assessment lists the common mechanisms; a domain-by-domain theorem mapping is required before calling the combined framework proved.',
    letta,302,root/'Downloads/Obelisk-Full-Picture-19Dec.md')

full=root/'Downloads/Obelisk-Full-Picture-19Dec.md'
local=repo/'local-paper-packages-2026-12-19'
add(17,'Complete Resolution of the Conditional Sibson α-Mutual Information Chain-Rule Problem',
    'All nine divergence-minimization candidates have unbounded chain-rule violation ratios at every finite positive α≠1. At α=∞ two displayed variants hold universally and five others have a sharp binary-|X| dichotomy.',
    'Written TeX manuscript with reported formal checks',
    'Exact title from the primary TeX source. Prior M14 covers the finite-order result. The publication plan lists this manuscript and the distinct A2 variational-equality result separately and reports a possible combined submission.',
    local/'paper-05-sibson-chain-rule/main.tex',14,full)
add(18,'Closed-Form Image of Ind × DHR for Finite-Group Symmetric Dualities',
    'The written result characterizes the joint index and induced braided symmetry by a bilateral projective-representation factorization. For finite abelian G with the specified faithful self-dual onsite action, it gives an explicit image test using the magnetic fixed graph and character support.',
    'Written finding draft with partial formalization and submission conversion pending',
    'Exact heading from POST.md. The cross-session status reports a three-site verification for the bilateral argument, distinct from the at-most-two realization assertion in the abelian theorem. Exact theorem-to-module correspondence remains a proof-review task.',
    root/'open-probs/closed-form-image-ind-dhr-g-dualities/POST.md',1,full)
add(19,'A strict quantum resolvability versus capacity separation',
    'For a partial-trace channel with input dimensions d and k and output dimension d, the draft gives Q=log₂d and R=[log₂(d/k)]₊. This supplies a concrete counterexample to the cited universal Q≤R conjecture.',
    'Written finding draft with computational support and reported compilation blocker',
    'Descriptive title. The prior open-problem extract already locates the draft. The later publication audit reports that the reproducer passes and the relevant Lean file has approximately 100 API-drift errors. Do not transfer the simple channel witness status to the draft’s global extensions.',
    root/'open-probs/equality-resolvability-rate-and-quantum-capacity/POST.md',6,full)
add(20,'Finite-size tightness of the universal fermionic stabilizer Rényi-2 entropy bound',
    'For pure fixed-parity states, the displayed universal bound is tight only at N=2 Majoranas and strictly untight for even N≥4. The draft gives exact global optima through N=10, with an N=12 certificate only on the five-term Spin(12) slice.',
    'Written finding draft with formal regimes and open unrestricted extension',
    'Descriptive title. Independent source for prior T164. The exact rational N=12,14,16 constructions and numerical agreement do not certify unrestricted optimality. The publication assessment identifies the missing global reduction at N=12.',
    repo/'em-p5-fermionic-mre-bound/FINDING_DRAFT.md',9,full)
add(21,'Dynamic observability across all Cone3D sizes',
    'Temporal observations have zero blind space unconditionally for n=2 through 10 in the cited formal family. At arbitrary n the theorem requires SheetsDisjoint n.',
    'Paper candidate with formal finite range and open all-size condition',
    'Descriptive title. Prior C102 and B09 are predecessors or special cases. The later audit names the outstanding general disjoint-sheet theorem. Keep the unconditional range and conditional theorem distinct.',
    full,133,root/'Developer/obelisk-v7/ObeliskV6/Analysis/KrylovPBH.lean')
add(22,'Obelisk v6 — physical composition and Clifford retention',
    'A reference qubit detects the failure of naive physical forgetting. Exact forgetting keeps any nuclear-norm-at-most-one linear contrast transfer. Graded retention is a finite optimization over nonnegative Walsh densities, and the nearest physical channel is at half-diamond distance equal to the negative Walsh mass.',
    'Written paper proof packet with finite exact checks reported',
    'Exact title from the written packet. Recovered inside the December 11 export at earlier-session/prior-threads/nested-research/obelisk-clifford-composition-theorems.md and matched to the readable Downloads copy. Arbitrary-reference quantum composition is an added hypothesis.',
    root/'Downloads/obelisk-clifford-composition-theorems.md',1,root/'Downloads/OBELISK_COMPLETE_SESSION_2026-12-11 (2).zip')
add(23,'Sharp even-Clifford hypercontractivity, Schatten contractions, and quantum Harper inequalities',
    'The Gemini title proposal connects proven even-Clifford contractions, low-mode entropy cases and certified projection inequalities. The current written projections are best handled as a separate completed component of the broader constant-one program.',
    'Publication title recovered from conversation, with an existing manuscript component',
    'Original proposed title in Gemini trajectory steps.idx=3135. Prior M03 uses the current manuscript wording. The source supplies publication history, while the unrestricted log-free stationary trace inequality remains open in the December 19 scope report.',
    root/'.gemini/antigravity/conversations/a65eb859-5c74-404d-b267-f29538b8ef87.db',1,ship/'papers/even-clifford-harper/even-clifford-harper.tex')
add(24,'Linear-Size Binary Linear Constraint Systems with Exponential Pauli-vs.-Unitary Dimension Separation',
    'The proposed title identifies the asymptotic thrust of the manuscript. A family separates signed Pauli and unitary minimum dimensions, with powers 128ᵏ versus 64ᵏ in the cited register.',
    'Publication title recovered from conversation, with an existing manuscript',
    'Original proposed title in Gemini trajectory steps.idx=3135. Compare prior M01. This alternate title should merge with the written work, not become another paper.',
    root/'.gemini/antigravity/conversations/a65eb859-5c74-404d-b267-f29538b8ef87.db',1,ship/'papers/binary-lcs-dimension-gap/binary-lcs-dimension-gap.tex')
add(25,'The 6–8–10 theorem for charge assignment',
    'For the specified hidden-charge experiment the exact requirements are six direct binary comparisons, eight adaptive boundary-membership questions, and ten fixed ones. A ten-edge panel works and all 14,307,150 nine-question menus were reported checked.',
    'Paper candidate with written session derivation and reported exhaustive check',
    'The session wording names the result. Prior S-0804. The thread-history projection confirms the inherited thread/ordinal mapping; the preserved answer is the primary source.',
    codex/'11/rollout-2026-12-11T19-27-28-01a267c5-5c63-7a83-9d43-d949105ef3ca_01a267dc-b8f1-7331-9085-714505a48737.jsonl',1620)
add(26,'Minimal contact concurrency and recoverable phase',
    'For the uniform interaction law, the reported three-contact bound is sharp. On the 48-state orbit 40 transitions require one concurrent contact, seven require two, and one requires three. With an unknown observation stride, only 12 phase classes support an autonomous one-original-round update.',
    'Paper candidate with a written bound and finite orbit certificates reported',
    'Descriptive consolidation. Prior S-0121 and S-0265 plus PDF-427. The preserved continuation projection reproduces both claims at ordinals 22062 and 22773 of thread 01a26830-0c95-7083-b295-4e96d401fdb0. The clock figure is orbit-specific.',
    codex/'18/rollout-2026-12-18T07-26-24-01a28955-1662-7052-a4b8-aa49c0e193e9.jsonl',359,repo/'participation-trace/uniform/ORDER.md')

boundary=codex/'19/rollout-2026-12-19T18-05-30-01a290c4-8dfb-7323-91fb-165483184dee.jsonl'
add(27,'Independent reassembly selects a quaternionic boundary refinement',
    'Among the eight examined boundary refinements Q₈×C₂ needs four boundary bits for independently reusable pieces, while alternatives need at least six. Under directional access to the matching accumulated record, all eight recover the four-bit cost.',
    'Paper candidate with reported exhaustive classifications and reversible construction',
    'Descriptive title. The corrected independence hypothesis matters. The earlier answer in the same transcript at line 158 exhibits a dihedral counterexample to forcing Q₈ from global mutual reconstruction alone, represented in prior S-3400.',
    boundary,356)
claude=root/'.claude/projects/-Users-will-Developer-obelisk-v5'
add(28,'The cell-to-endpoint singlet correspondence and the ρ-gated swap obstruction',
    'A cell pairing maps to a product of endpoint singlets, and exchanging the lower endpoints implements the unrestricted setpoint swap. In the cited ten-pairing instance, a signed relation maps to zero under the unrestricted swap and to a nonzero state when the ρ-gate selects just two terms.',
    'Paper candidate with a reported formal correspondence and finite negative witness',
    'Descriptive title. Correspondence of preparations and unrestricted permutations does not give equivariance for the gated dynamics. The transcript reports an independently reproduced counterexample, with the model-level interpretation open.',
    claude/'bb8a6520-fda9-43b9-94a5-ad12c0e9aa99.jsonl',6134)
add(29,'Finite-grid folding, positive-time leakage, and the aperture comparison',
    'The v5 audit distinguishes Lean-checked finite-grid folding, a written positive-time leakage argument, and an aperture result. The diagonally cut cylinder with the same ring weights is the conical model’s host, so matching its trace gives no independent rival.',
    'Mixed formal and written study with a historical scope correction',
    'Descriptive title. Prior D27 concerns the folding theorem. Claude’s correction changes the interpretation of a related trace comparison. The talk of open branches in the source is a historical snapshot.',
    claude/'16d06d95-b5e2-468e-817f-a7876942045b.jsonl',521)

with (base/'findings.csv').open('w',encoding='utf-8',newline='') as dest:
    w=csv.writer(dest)
    w.writerow(['id','title','statement','status','scope','source','line','companion'])
    w.writerows(rows)
