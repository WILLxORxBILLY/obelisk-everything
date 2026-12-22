# Obelisk × NIST | Recovering lost distinctions

18 December 2026 · Local self-audit · v7 a876894371a9f56a1a0670d20734fbb2b49933cf

Open [Tomography](Tomography.html) or [Transducers](Transducers.html) in a browser. Both contain all four scenes and embedded data. Drag to orbit. Use Step to move one operation or one grid row. Tables show rounded numbers. Exact inputs, masks and replay digests are in [raw](raw), [menu.json](menu.json) and [ledger.tsv](ledger.tsv).

## Claim and cost

Inputs are the published finite supports with multiplicities retained. All rows from one histogram share its setting. A CSV column is a configuration and the table identity is known. We compare finite decimal values exactly. Missing entries are outside the query domain. A collision is an unordered pair of different target values sharing one record. Counts below ignore repeated copies of an identical record and target. No tolerance, priors, unseen settings or future actions are assumed except the specified grid queries.

If a record admits m distinct targets, any successful side message must assign different symbols to witnesses for those targets. Otherwise the same decoder input demands different outputs. This proves the lower bound for arbitrary encoders, even if codes depend on the record. Sort the distinct targets within each record and transmit the zero-based rank. Decode by indexing that sorted list. Thus the exact worst-case alphabet is max m and fixed width is ceil(log2(max m)). This requires sender access to the target or a distinguishing source and a shared lookup table. It does not specify an available physical sensor. For a reusable response profile the target is the entire column including availability at each published grid setting. Distinctness was checked within each file.

## 01 · Detector counts

[Publisher tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) · hist0–3 are DD, DB, BD, BB references, hist4 is population, hist5–12 use the eight supplied phases. The 25,378 tutorial shots have 4,300 distinct (setting,A,B) triples. We supplied summation and classification. The tutorial's maximum-likelihood reconstruction was not run.

| Record → target | Ambiguous / attained | Conflicting pairs | Symbols | Bits |
|---|---:|---:|---:|---:|
| Setting, total → ordered counts | 613 / 772 | 18,232 | 25 | 5 |
| Setting, unordered counts → ordered counts | 1,206 / 3,094 | 1,206 | 2 | 1 |
| Setting, total → classified parity | 57 / 772 | 57 | 2 | 1 |
| Both counts → reference preparation, references only | 48 / 1,106 | 50 | 3 | 2 |

At hist3 total 65, 123 shots occupy 25 ordered pairs. The 14th pair (32,33) uses 01101. If only ordering is missing, send which arm was larger. The reference problem is different. At (0,0) the frequencies are 628 DD, 1 DB, 1 BD. No computation on the counts alone can recover those labels exactly. Two bits require external preparation information.

**Parity and sensor cost.** Fit one bright cut per arm by minimizing individual errors on the four references over integer cuts 1–49, breaking ties toward smaller cuts. A ≥ 6 and B ≥ 10 make 33 and 26 errors respectively in 14,328 shots. This is calibration on the same support. At hist0 total 9, (0,9) and (9,0) have opposite parity. A single computed XOR bit suffices. If the only permitted new sensor is a single fixed threshold on one arm, none works. Every nonconstant integer cut through the maximum observed value failed on at least one of 302 opposite-parity pairs. Two cuts attain exact recovery by XOR. For example hist1 total 10, (0,10) and (3,7) defeat the A cut at 6. The hist0 pair defeats the B cut at 10. The native two-cut check used the 319 distinct endpoints of all conflicts.

**Hilbert coordinates.** The first view uses a centered, scaled Euclidean count plane and an orthogonal rank axis. The sum projects onto the diagonal. The second uses diagonal empirical states diag(n00,n01,n10,n11)/N on C² ⊗ C², ordered dark before bright. Native quantum evaluated three event projectors for each setting. Twice each probability minus one gives ⟨ZI⟩, ⟨IZ⟩, ⟨ZZ⟩. These are coordinates in the real traceless diagonal space with inner product Tr(AB)/4 for 4ρ−I. The lines join sampled settings. Coherences and entanglement cannot be inferred from this encoding. For example, the coherent Bell superposition and its dephased mixture have the same computational diagonal. This example concerns a single basis only.

## 02 · Microwave network tables

[NIST v1.0.0](https://data.nist.gov/od/id/mds2-2844) · [field definitions](raw/2844_README.txt). Numerical model outputs. No laboratory intervention. Of 5,700 entries, 5,509 are finite. The first two tables report logarithmic negativity, the third reports normalized thermal occupation, and the last two report thermal occupation.

| File | Finite | Ambiguous x / attained | Distinct y pairs | Max y count | Bits | Ambiguous (x,y) → profile |
|---|---:|---:|---:|---:|---:|---:|
| En_vs_Et_asymmetric |283|90 / 98|324|4|2|0|
| En_vs_Et_realistic_device |426|98 / 98|737|5|3|0|
| N_vs_Ea_opt |1600|200 / 200|4970|8|3|90|
| Nth_vs_Da_opt_Db_big |1600|200 / 200|5600|8|3|0|
| Nth_vs_Da_opt_Db_small |1600|200 / 200|5600|8|3|0|

For a fixed x, hiding the configuration loses the output. Reversing the question is much more selective. With x and y known, only extrinsic and intrinsic microwave swapping in N_vs_Ea_opt agree, on data rows 11–100 inclusive. All 90 equalities are negative. At x = 0.05120100502512563156 both yield −0.8975989899497487379. At x = 1 they yield 0.04999950000000000228 and 0.9999989999999999712. Thus one side bit or one additional comparison at x = 1 against 0.5 separates every tie. No extra information works only on the other four files. Replacing negative thresholds by zero as a separate control gives 100 ambiguous records with three candidates each, requiring two bits. This control represents equality of all strict tests T > q for q ≥ 0 at a given x.

**Restricted query game.** Start with any of eight hidden columns in N_vs_Ea_opt and no output. A probe chooses a published transmissivity x and nonnegative q and returns 1 when T(x) > q. Equality returns 0 by definition. Witness probes use interior gaps. At each x, only 0 and the sorted positive breakpoints need checking because each answer vector is constant until the next breakpoint. Across all 200 x there are 17 masks including the all-zero mask. Mask bit j corresponds to CSV response column j+1, counting from zero for j and excluding x.

Three binary answers are necessary for eight columns. A fixed three-question code would exhaust the cube and every question would have to split four against four. Only masks 29 and 153 are balanced. Four fixed questions attain identification with masks 31, 17, 137, 221. The chosen thresholds have minimum absolute clearance 0.004545995867731030005 at fixed x. The adaptive tree starts at 29, asks 159 after no and 9 after yes, then 221 or 31 under 159 and 17 or 1 under 9, in no/yes order. The eight leaves are distinct. See [menu](menu.json) for zero-based grid indices and exact thresholds. This proves 4 fixed versus 3 adaptive under the specified comparator. A single exact real response at x = 1 also distinguishes all eight. The binary bound depends on the sensor.

**Hilbert coordinates.** The response view embeds grid position, categorical lane and asinh(50 y) in real Euclidean space with axis scaling. Lane distance has no physical interpretation. Gaps remain empty. The decision view uses the three signed answer coordinates of the adaptive transcript in ℝ³. For the fixed four-bit code the fourth coordinate is projected along the first axis with a smaller weight. The transcript table retains all four bits. Neither view reconstructs a microwave wavefunction.

## Verification and limits

- Native binary-sign 1.0.0, 549,248 bytes, SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e. Each receipt stores request with expected digest, result and checked replay. Integer IDs preserve equality within a block. Whole fibres stay together. Each row stores record, target, rank, multiplicity. Equal encoded requests may share a digest. Whole-file hashes bind row maps separately.
- Native finite checks supplied rank bits and apply decodes all compressed rows. Native quantum checks the three rational event probabilities in each setting. Native finite also verifies the two cuts, fixed mask witness and adaptive transcript bits. Python constructs the adaptive policy and checks its branches. The unrestricted alphabet proof and balanced-split argument are written deductions. [Fraction audit](audit.py) independently re-enumerates the fixed menu and walks the policy using rational arithmetic. This is self-review.
- [Probe.lean](Probe.lean) checks the general injection argument, subtraction decoder and singleton conflict continuation criterion using the shared cache. [Axioms](lean.log). These lemmas do not certify file parsing or the finite enumeration. The closed tomography fixture [passed](fixture.log), including n=1. This study assumes the supplied outcome basis and does not derive a preferred physical dimension.
- Reproduce from this directory with python3 run.py, python3 extend.py, python3 audit.py, python3 make.py and bash check.sh in sequence. The two native packages and v7 cache remain external. Input hashes are in SHA256SUMS. Snapshots use the tutorial directory above and https://data.nist.gov/od/ds/mds2-2844/ with the listed filenames. The models are offline HTML and need no installation.
