# Obelisk — the expanded research library

**The previous inventory substantially understated how much has already been written.** It identified 18 packaged manuscripts. The deeper search has now identified **159 written research works and substantial editions**, alongside additional manuscripts on unpublished branches, recovered proofs, independent research notes, proposed papers and unresolved conjectures.

I ran the three requested GPT-6.2 Sol subagents at maximum reasoning depth, independently covering manuscripts, conversation histories and archives. I conducted the cross-repository search, additional discovery, mathematical checks and reconciliation.

## Open the complete collection

### [Search the entire Obelisk research library](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/index.html)

The searchable reader contains **269 individually catalogued entries and 43,114 additional searchable evidence records**.

| Collection | Entries |
|---|---:|
| [Written manuscripts and substantial editions](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/manuscripts/report.md) | 159 |
| [Additional GitHub manuscript editions](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/branch-papers.json) | 13 |
| Additional mathematical results and paper candidates | 37 |
| [Recovered conversation research](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/sessions/report.md) | 29 |
| [Historical and archival research](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/archives/report.md) | 31 |
| **Total catalogued entries** | **269** |

Every entry includes its mathematical statement or abstract, evidence status, scope, and source location.

- **[Read all 269 entries consecutively](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/Catalogue.md)**
- **[Downloadable master CSV](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/Papers.csv)**
- **[Mathematical findings and reconciled revisions](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/Reconciliation.md)**
- [Source locations and SHA-256 checksums](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/Locations.csv)
- [Complete search coverage and remaining gaps](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/Coverage.md)

The 269 entries include overlapping research, distinct editions, collections and their constituent papers. Their inclusion acknowledges the work without artificially inflating the number of independent discoveries.

---

# The most consequential discoveries

## 1. The six-mode fermionic magic problem has a subsequent global proof

This materially changes the previous assessment.

The earlier research dossier described the twelve-Majorana result as proved only on a restricted five-term family. I found a subsequent December 19 manuscript supplying the missing global reduction.

**[Six modes: global fermionic magic optimum and the equality orbit](/Users/will/Downloads/Obelisk-Von-19Dec/N12-global.md)**

For normalized pure states of six complex fermionic modes with either fixed parity, the manuscript establishes

\[
\boxed{\min \nu_2=\frac{23}{128}}
\]

and consequently

\[
\boxed{\max M_2=\ln\frac{128}{23}}.
\]

It also identifies a single optimizing Spin(12) orbit within each parity, up to global phase.

I independently reconstructed and checked the finite polynomial calculation.

| Independent verification | Result |
|---|---|
| Laurent polynomial terms | 78 |
| Rational Gram certificate blocks | 8 |
| Positive leading principal minors | 60/60 |
| Polynomial coefficient identity | Exact match |
| Balanced cat optimizer | \(23/128\) |
| Four-word code optimizer | \(23/128\) |

[Independent checker](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/six_modes.py) · [Verification receipt](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/six-mode-check.txt)

The normal-form argument and equality classification remain written mathematical proofs. I independently verified the certificate arithmetic.

**This deserves elevation in the publication portfolio.**

## 2. An additional quantum information paper was sitting beside it

**[When a discarded subsystem stops being free purification](/Users/will/Downloads/Obelisk-Von-19Dec/Side-channels.md)**

The manuscript derives the proposed exact channel law

\[
\boxed{R(N\otimes F)=
\max\{0,R(N)-\log_2m\}}
\]

for the specified projective measure-and-prepare side channels.

The interesting result is that the relevant purification resource is controlled by the smallest sector dimension among the **extreme points of the side-output convex hull**.

Interior output sectors can have smaller dimensions without determining the asymptotic cost.

This is a separately identifiable research paper with a written derivation.

## 3. Two additional observability cases already exist outside the frozen repository

The frozen record established the unconditional finite cases through \(n=10\).

I found the subsequent standalone certificates for both additional sizes.

| Size | Evidence |
|---|---|
| \(n=11\) | [KrylovPBHCertEleven.lean](/Users/will/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/KrylovPBHCertEleven.lean) |
| \(n=12\) | [KrylovPBHCertTwelve.lean](/Users/will/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/KrylovPBHCertTwelve.lean) |

Both source hashes match their manifests. The accompanying [verification record](/Users/will/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/LANDING.md) reports successful standalone compilation.

The recovered evidence therefore extends the documented finite range through **\(n=12\)**. The general theorem remains conditional.

I also recovered the proposed averaged-faces counterexample at \(n=3\). Its smallest singular value is reported around \(1.2\times10^{-299}\). Exact algebraic rank loss remains unfinished, so I have preserved its numerical status.

## 4. There is an expanded journal manuscript collection on a nondefault GitHub branch

I found the [journal rewrite pull request](https://github.com/WILLxORxBILLY/obelisk-v7-ship/pull/1), which was open when inspected.

Its [manuscript tree](https://github.com/WILLxORxBILLY/obelisk-v7-ship/tree/df21893be803d4764f451caca28ea35aa1da62d9/papers) contains **eleven article sources, a conference edition and a companion mathematical note**.

Two formerly combined preprints have been separated into four independent articles.

| Article | Principal result |
|---|---|
| The \(2d+1\) Confinement Horizon of the Alternating Hexagon | Sharp horizon attained in every site dimension \(d\geq1\). |
| Carrier-Algebra Undercut and Fusion-Index Locking | Exact memory reduction from one bit to \(h_2(1/4)\), alongside a contrasting index-locked task. |
| Operator Value, Vector Value, and the Doubled Cube | Vector value remains at least \(1/\sqrt{29}\) while the operator bound vanishes with dimension. |
| A Stabilizer Ceiling for Publicly Recorded Qubits | An exact stabilizer ceiling beaten by an explicit nonflat instrument under identical public statistics. |

The publication inventory needs to preserve these separately.

## 5. Seventeen complete papers were embedded in a larger collection

The recovered **Exchange and reconstruction** collection contains seventeen standalone research papers, catalogued individually as MS022–MS038.

They cover charge, binary comparison structure, recovery, exchange, measurement, copying, composition, interaction order and subdivision.

I also located the independent archived sources for all seventeen.

[Alternate TeX source locations and hashes](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/archives/exchange-alternate-sources.csv)

## 6. The original September and October research survives

The external archive search recovered the historical development considerably further back than the recent quantum manuscripts.

Among the recovered works are:

- The September 20 **Obelisk conjecture**.
- Its accompanying **eleven-theorem mathematical manuscript**.
- The September–October three-layer manuscript.
- The September 23 reproof and October 7 phase-two manuscript.
- The October 10 synthesis concerning changing feasibility floors.
- The October 19 shadow and density gap results.
- The late-October admissible-cell geometry and motion results.
- The measurement and identifiability research involving shared errors, calibration and target selection.

Twenty-eight original Seagate research objects were recovered and verified against their recorded byte counts and SHA-256 hashes.

[Read the recovered research files](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/archives/recovered-seagate) · [Recovery manifest](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/archives/seagate-recoveries.csv)

---

# Additional paper candidates deserving independent recognition

These are particularly important because several exist primarily as studies, proofs or session-derived research documents.

| Research result | Principal contribution |
|---|---|
| Acquisition from empty windows | Exact worst-case setting counts of \(n(n+3)/2\) with loops and \(n(n+1)/2\) without loops. |
| Recovery with one control direction missing | At dimension \(n-1\), exact recovery precisely when the missing normal has full support, under the specified model. |
| Critical differences of finite posets | Differences of ideals are exactly order-convex subsets. Every binary difference occurs iff there is no three-element chain. |
| Entropy of future permissions | A closed-form Shannon entropy identity for independently generated downward closures. |
| Signed rewrite ambiguity | A family of \(2^r\) signed actions sharing an unsigned endpoint and firing parity. |
| Eleven-site recovery | A 123-cut obstruction certificate and a sixteen-coset necessary condition. |
| Affine versus nonlinear completion | Exact optimum separation of 128 versus 64 under four mandatory rows. |
| Protected shared anchors | Moving a recoverable anchor under \(t\) substitutions requires at least \(2t+1\) observable differences. |
| Indispensable handoffs | Perfect transmission and indispensable links can coexist with zero mixed response. |
| The Paley direction bit | Five vertices under the original law and seventeen under full automorphism covariance. |
| The boundary theorem | Every grouping succeeds exactly when all prefix checksums are distinct. |
| Operational reconstruction | A binary operational ball derived under explicit spectral and reciprocity assumptions. |
| Adaptive identification | Three adaptive versus four fixed settings for distinguishing 56 oriented turns. |
| Operational closure | Finite stabilization and an exact equivalence criterion for all allowed future observation sequences. |
| Conic redundancy | A redundant target admitting a certificate involving at most two retained normals. |
| The internal observer | Complete nonzero joint records classified as signed spanning stars, giving \(1+n2^{n-1}\) records including zero. |
| Entropy-binding portfolios | Exact conditions under which context-dependent binding improves on every fixed choice. |
| Rotating polarity and the staircase theorem | \(\log_2N\) adaptive half-circle questions versus at least \(N/2\) fixed orientations. |
| Three-frame cancellation | An arbitrary-word cancellation identity with eight terminal readings and 81 optimal measurement panels. |
| Shadow versus density | Unbounded gap ratios in both directions at fixed bandwidth. |
| Full-pair ceiling | A sharp universal additive constant of two in the stated measurement bound. |
| Unknown-pattern acquisition | A paired-history protocol locating a single support with at most \(k\lceil\log_2N\rceil\) ideal group questions. |

Every one of these has a source-linked entry in the [master catalogue](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/Catalogue.md).

---

# How deep the search went

| Search surface | Coverage |
|---|---:|
| Eligible document paths in completed computer-wide pass | 293,354 |
| Directories traversed in that pass | 255,190 |
| TeX source paths independently screened | 3,890 |
| Targeted PDFs examined | 332 |
| Research-related local path matches | 181,568 |
| Distinct indexed research text hashes | 14,140 |
| Automatically extracted named claims and headings | 10,475 |
| Study locations | 983 |
| Codex streams screened | 1,711 |
| Compressed Codex segments included | 468 |
| Claude Code streams screened | 1,641 |
| Archive-container decisions | 4,354 |
| Mini-Dump manifest file records | 1,858,382 |
| Archive member entries screened | Approximately 1.88 million |
| Local Git object path records | 47,591 |
| GitHub repository trees | 19 |
| GitHub branch references | 450 |
| Selected branch records examined | 217 |
| GitHub issues and pull requests indexed | 136 |
| Additional GitLab repository | Obelisk v3 |
| Formal declarations extracted | 4,347 |

These counts overlap. They describe the breadth of the search.

The wider evidence register is available separately for unrestricted inspection.

- [14,140 indexed research texts](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/works.csv)
- [10,475 named mathematical claims and headings](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/named.csv)
- [983 study locations](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/study-folders.csv)
- [4,347 formal declarations](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/formal-declarations.csv)
- [Remote repository research leads](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/leads.csv)
- [Previous 10,225-entry research register](/Users/will/Developer/obelisk-v6-wt/obelisk-results-20261220/index.html)

# What I cannot honestly certify

I cannot certify that literally no potential paper remains undiscovered.

Two historical references remain specifically unresolved.

- **C-017** — the October 13 reconciliation packet's original `OPEN-ITEMS.md`.
- **C-021** — the corresponding earlier handoff's `REMAINING-SCOPE.md` and `REMAINING-SCOPE.json`.

Both are acknowledged in the catalogue with their surviving corroborating evidence.

There were also deferred large archive streams, inaccessible or incomplete Git histories, corrupt containers, bounded conversation screening, and binary documents without general OCR. I documented these gaps individually. I have not performed a literature-wide novelty audit or independently verified every mathematical proof.

**All 159 manuscript primary hashes have been checked, all 424 local catalogue references have been verified, and all 269 catalogue permalinks have passed the reader tests.** The frozen repositories remain untouched.

My assessment is that the most important change here is the scale and diversity of the existing research portfolio. Obelisk already contains substantial independent bodies of work in quantum information, fermionic analysis, finite geometry, operational reconstruction, measurement theory, dynamical observability, mathematical foundations and the original theory of progress.

The collection now gives those bodies of work individual recognition, including the papers that were previously buried inside larger studies.

**[Open the expanded Obelisk research library](/Users/will/Developer/obelisk-v6-wt/obelisk-paper-discovery-20261220/index.html)**