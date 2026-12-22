from pathlib import Path
import csv

HERE = Path(__file__).resolve().parent
SEPT_ROOT = Path("/Volumes/Mini-Dump/CANONICLE-ARCHIVE-20261105/nested-incidentals/out/For-Mini-job-context/Canonicle Company/Obelisk Conjecture")
SEPT = SEPT_ROOT / "obelisk-proof-2026-09-20_072235"
PASS = Path("/Volumes/Canonicle-Eval-Backup/exports/.retained-20261014/obelisk-deep-pass-3-20261010")
REVIEW = Path("/Volumes/Canonicle-Eval-Backup/exports/obelisk-record-20261007T2248Z")
PHASE2 = REVIEW / "phase2-draft/BASELINE/oversight/research/obelisk/MANUSCRIPT.md"
COMP = Path("/Users/will/Documents/Archives/Obelisk/recovery-collection/recovered-indexed-sources/theory/CONNECTED-RESEARCH.md")
PACKET = Path("/Volumes/Canonicle-Eval-Backup/exports/migration-continuity-audit-20261014/obelisk-selected-threads.md")
rows = []

def add(title, statement, status, scope, source, line, companion=""):
    assert Path(source).is_file(), source
    assert not companion or Path(companion).is_file(), companion
    rows.append([f"ARC-{len(rows)+1:03}", title, statement, status, scope, str(source), line, str(companion)])

add("Obelisk conjecture", "The origin essay separates the guiding ideal, its set of allowed meanings, and the scaffold that measures realized progress. The proposed social mechanism links easier-first selection to rising residual cost, then reallocation and actual reopening to growth-to-decay. The argument identifies a possible mechanism and its assumptions.", "Archived origin essay", "September 20 plain-language RTF recovered under a displaced November company archive. Companion is the mathematical treatment.", SEPT_ROOT / "Obelisk conjecture.rtf", 1, SEPT / "PROOF.md")
add("The obelisk framework: representation, geometry, limits, and conditional dynamics", "An 11-theorem manuscript constructs a joint model with discrete nonrejection, semantic-resolution levels, rotating or inactive contacts and a strict three-dimensional scaffold. A positive gap supports both contraction and reopening. Its impossibility theorem realizes every positive C¹ path under an unconstrained time-forced scalar law.", "Archived proof manuscript", "September 20 written proofs, numerical witnesses and separately scoped Lean certificates. The coincidence of mechanisms is a conditional realization.", SEPT / "PROOF.md", 5, SEPT / "PROOF.html")
add("Metric-independent growth and last-mile work", "Every bounded strictly positive weighting judges the gap weakly smaller exactly when the residual region is contained almost everywhere. For required-work density proportional to s⁻ᵅ and shell Jacobian proportional to sᵝ, work to the ideal is finite exactly for α < β+1. Uniform positive upper and lower power bounds give the same arrival-time threshold.", "Potential paper from archived proofs", "Two related propositions in September 20 proof sections 4–5. A finite work threshold and finite-time nonattainment have separate assumptions.", SEPT / "PROOF.md", 128, SEPT / "PROOF.html")
add("A heterogeneous allocation theorem with a genuine gap reversal", "The explicit allocation and reopening law keeps the gap strictly positive at every finite time. In the positive equilibrium regime, an initially decreasing gap below its limiting equilibrium reverses exactly once when allocation falls strictly at each fixed gap. At a critical point q″ = −kq∂ₜS > 0. A scalar autonomous locally Lipschitz law cannot execute this reversal through an equilibrium.", "Potential paper with written proof", "Separate theorem note in the September archive. Four-type numerical example is supplementary.", SEPT / "PARENT_ALLOCATION_THEOREM.md", 72, SEPT / "PROOF.md")
add("Corrected lagged-allocation theorem", "With q′=d−cE, E′=κ(A₀+Bq−E), and the equilibrium anchor A₀+Bq* = d/c, the small prescribed perturbation has a finite negative-to-positive turn iff B>0. Dropping the anchor allows a turn even at B=0, at t=ln(7/5) in the displayed counterexample.", "Potential paper with written proof and counterexample", "The corrected theorem supersedes the unqualified comparison. Underdamped parameters can allow multiple turns.", SEPT / "CORRECTED_LAG_THEOREM.md", 5, SEPT / "PARENT_AUDIT_FINDINGS.md")
add("Classifying the trajectories the origin framework can express", "An explicitly unrestricted class permits q′(t)=c(t)q(t). Every positive C¹ path γ is realized by c=γ′/γ, and a homothetically expanded reference cone gives the corresponding scaffold. The result proves a prediction limit and isolates the need for additional dynamic assumptions.", "Potential paper from archived proof", "Theorem 11 in the origin proof. The class is a declared assumption and the result is a structural non-identifiability statement.", SEPT / "PROOF.md", 328, SEPT / "PROOF.html")
add("Three-layer Obelisk formalization, phase-two manuscript", "The manuscript retains operativity, epistemic activation and governing dynamics as distinct roles, with V=L2×L3 on the applicable domain. Its general finite theorem composes semantic compatibility, activation records, cone geometry, contacts and readouts under an exact representability hypothesis. Continuous geometry and time coexist with arbitrarily large finite populations and belief families.", "Archived draft manuscript", "Original Markdown in the October 7 review packet. The review ZIP also retains included source chapters. Early-model register rows cover related definitions.", PHASE2, 11, REVIEW / "OBELISK-PHASE2-REVIEW.zip")
add("Obelisk deep pass 3", "The October 10 synthesis gives a private capacity-based test for distinguishing genuine floor holds from slack holds, a payback condition for building a cheaper method, a countermodel where learning removes a positive floor, and an explicit conditional protocol for when an outer axiom switch can be considered.", "Rendered research synthesis", "Working research paper with conditional proofs, proposed rules and recorded red-team corrections.", PASS / "FINAL-SYNTHESIS.md", 15, PASS / "Obelisk-pass3-FINAL-SYNTHESIS.pdf")
add("Identifying floors under hidden capacity and controllable slack", "Without capacity, the observations admit both a floor hold and a slack hold. A capacity record can identify the modeled certificate under repair and cost assumptions. With waste allowed, the synthesis constructs indistinguishable states in which a complete trigger can be manipulated.", "Potential paper with conditional proofs", "October 10 paper, section 1A. Floor and trigger refer to a specified monitoring and effort model.", PASS / "FINAL-SYNTHESIS.md", 110, PASS / "Obelisk-pass3-FINAL-SYNTHESIS.pdf")
add("The temporary cost of escaping a certified floor", "Under the lag and pooled-effort assumptions, an inside build diverts repair and makes each build cut contain a dip, defeating myopic window-sign steering. Once visited-band repair beats reopening under the new method, the payback is finite. Under monotonicity and the stated accounting, a build with effort I raises the gap by at most I/c(b).", "Potential paper with conditional proofs", "October 10 paper, section 1B. The general window-average tolerance–time bound is still a conjecture in that source.", PASS / "FINAL-SYNTHESIS.md", 155, PASS / "Obelisk-pass3-FINAL-SYNTHESIS.pdf")
add("Learning, drift and the identifiability of floor motion", "In a factorized depth-and-experience cost model, a monotone route does not separate depth from experience. Revisiting a fixed level can identify a ratio of the experience factors under the stated invariance conditions. A learning witness has positive local holding progress but no positive floor of the fixed-cost kind.", "Potential paper with conditional proofs", "October 10 paper, sections 1C–1D. The protected no-learning result needs a time-invariant lower cost envelope.", PASS / "FINAL-SYNTHESIS.md", 225, PASS / "Obelisk-pass3-FINAL-SYNTHESIS.pdf")
add("Course objectives and strategic axiom switches", "A rise-type course score can reward a manufactured excursion returning to the floor, whereas endpoint scores are weakly immune in the given model. The source separates three meanings of revision by independent witnesses and proposes distinct checks on preselection, contradiction-caused stalls, and forgiveness of recorded contradictions.", "Potential paper with proofs and proposal", "October 10 paper, sections 1E–1G. The choice of scoring and switch rule remains open in the source.", PASS / "FINAL-SYNTHESIS.md", 248, PASS / "Obelisk-pass3-FINAL-SYNTHESIS.pdf")
add("Reconciliation open items, October 13", "The contemporary integration issue names the completed reconciliation packet and records its SHA-256. The surviving research companion retains the distinctions among geometry, work, dynamics and open intellectual correspondences. The exact OPEN-ITEMS.md member was not recovered in this search.", "Archive pointer with corroborating evidence", "Register C-017. Original path recorded as obelisk-reconciliation-20261013T203747Z. Exact October member remains unverified.", PACKET, 89, COMP)
add("Kant session: remaining correspondence questions", "The contemporary issue preserves the prior handoff path. The integrated companion retains Kant as a proposed affinity concerning representation, regulative ideals and limits of spatial representation. The narrow retained parallel is that A defines the space rather than being an expression within it. The specific remaining-scope document is still missing.", "Archive pointer with surviving derivative", "Register C-021. Original path recorded as obelisk-reconciliation-handoff-20261013T201000Z. Exact Markdown and JSON members remain unverified.", PACKET, 90, COMP)

recoveries = {}
with (HERE / "seagate-recoveries.csv").open() as f:
    for record in csv.DictReader(f):
        recoveries[int(record["catalog_line"])] = record

def recovered(number, title, statement, status, line, details=""):
    record = recoveries[number]
    source = record["verified_recovery"]
    scope = "Original " + record["original_path"] + ". " + details
    add(title, statement, status, scope.strip(), source, line, record["object"])

recovered(125736, "Unbounded separation of shadow and density gaps",
          "For every n≥2 and ratio target T, the cone-pinned Gaussian comparison admits distinct-ray configurations whose n shadow deletion fractions are all 1/n while g_shadow/g_density exceeds T. The reverse bound also fails at fixed bandwidth. The note gives a singleton gap formula, a deletion certificate, and a small-bandwidth asymptotic.",
          "Archived research synthesis with written proof result", 88,
          "The hard-max shadow and the radialized Gaussian density are the two declared models. No source match for this heading appeared in the earlier register.")
recovered(116410, "Obelisk: two-channel synthesis",
          "A fixed reference cone, present configuration, dynamical state and record are separately typed. Height-scaled departure pins the base, while a hard-max envelope can hide interior motion. The source connects envelope readout, disruption residuals and a predictive state proposal without identifying current position with state.",
          "Archived working synthesis", 16,
          "Related state and probability material appears in the earlier register. This is the recovered full October 19 development and change ledger.")
recovered(117681, "When a move can never raise the drawn volume",
          "For each tent, sector and sweep drawing, a move with targets in the slab never raises volume on any finite configuration iff each target lies in the moved cell's own region or the cone. An explicit two-cell configuration refutes straight-down monotonicity for the tent. The tighter cell-domain version is documented in a companion run.",
          "Potential paper with recorded Lean proofs and counterexamples", 33,
          "Related editions are catalog objects 120200 and 120706. Proof executions are historical receipts.")
recovered(120706, "Admissible-cell version of the never-raises equivalence",
          "The revised proof restricts starting configurations and covering neighbours to exterior cells below the apex. Canonical straight-down and straight-pull targets also remain cells. The observed failure of lowering a tent remains after this domain restriction.",
          "Archived strengthened version with recorded Lean proofs", 11,
          "Follow-up to ARC-017. General move targets are required to lie in the slab, while the specific tested moves preserve the cell domain.")
recovered(119155, "Hereditary cell regions and the cost of covered cells",
          "For each of the three named drawings, a cell contained within one other cell's drawn region adds no volume of its own because that containment extends to its whole region. Covering by an individual cell and essentiality in an arbitrary configuration are separately stated.",
          "Potential paper with recorded Lean proofs", 22,
          "Original report distinguishes general heredity lemmas, new aliases, registration and the assumed slab where applicable.")
recovered(119805, "Open angular wedges give exact gap additivity",
          "An exterior cell's drawn region outside the reference cone lies in an open azimuthal wedge with half-width arccos(1/R), where R is distance from axis divided by cone radius at the cell height. Disjoint wedges imply that cell regions overlap only inside the cone. Finite groups separated in this sense have exactly additive gaps.",
          "Potential paper with recorded Lean proofs", 18,
          "The result covers tent, sector and sweep. Within-group numerical integration is a separate operation.")
recovered(120619, "Azimuthal attraction of two cell regions",
          "Rotating one cell away from another at fixed height and radius cannot reduce their union volume for each tent, sector and sweep. The gradient's azimuthal component therefore points toward its neighbour or is zero where defined. A coverage example exhibits zero pull with overlapping regions.",
          "Potential paper with recorded Lean proofs", 20,
          "The general geometric result and numerical gradient interpretation have different hypotheses.")
recovered(120177, "Neighbour-sensitive displacement beyond a fixed angular cutoff",
          "Over one simulated motion window, changing the neighbour at 90° altered the predicted position by at least 0.022 at one tested quarter-step grid point, above the 0.01 measurement bar. Exact noninteraction is certified by separated wedges, with sufficient cutoff varying across the grid, rather than a single 30° rule.",
          "Potential computational study", 18,
          "The listed maxima are lower bounds on global effects over computed grid points. Scope is the declared motion law.")
recovered(118978, "Blur bias of measured gaps and signed motion",
          "Additive positional jitter increased the estimated tent gap at every one of 72 grid placements in the declared simulation. For a single window, blur 0.05 flipped 5.1% of tent signs, 9.3% of sector signs and 0.7% of sweep signs. An unclipped convexity argument explains a related tent bias under its own hypotheses.",
          "Potential computational study with analytical comparison", 15,
          "Clipping and rounding are modeled separately. A sector positive-bias estimate near the boundary can be within simulation error.")
recovered(119074, "Repeated blurred readings and model selection",
          "On the fixed-start task, repeating an estimator that treats each blurred start independently can preserve its bias. Pooling starts before prediction reduced the 100-look error from about 34–35% to 16–17% at blur 0.1. At blur 0.03 the predicted monotone improvement failed and the measured gain was smaller.",
          "Potential empirical-methods paper from synthetic evidence", 14,
          "The estimator comparison uses fixed synthetic motion families and a common start. Mixed population pooling is studied separately.")
recovered(119585, "Pooling motion evidence across writers with individual eligibility",
          "A batch-level check accepted configurations with one true mover and 19 drifters and could name the wrong drawing. A per-writer gate rejected every tested batch with at most two movers out of 20. In the clean default synthetic population, four readings and ten writers passed the rule at blur 0.01. No eligible design passed at blur 0.03 under the governing checks.",
          "Potential empirical-methods paper from preregistered simulation and review controls", 19,
          "Batch-level gating was the frozen primary choice. Individual gating was adopted following the review controls and is identified as such in the source.")
recovered(119029, "Contamination by independently settling writers",
          "For forty clean synthetic writers every named group was correct. When the tent was the true drawing and a quarter of twenty writers independently settled along its path, error rose to 15%, all favouring the sweep. Three quarters raised it to 72%. Path-only scoring remained on the tent in this matched variant.",
          "Potential simulation paper on misspecification", 21,
          "The outcome depends on the contamination mechanism, the timing read and the declared motion checks.")
recovered(119134, "Six dated looks versus four for detecting self-selected targets",
          "On the same synthetic writers, six date-stamped reads detected 93.5% of straight settlers along the sector's path versus 46.6% for four reads. With half contamination in groups of 40, the six-read procedure separated all nine tested main contaminant types. Additional gentle settlers remained hard to detect.",
          "Potential preregistered simulation paper", 25,
          "Four-read and six-read margins were calibrated on separate honest writers. This is a follow-up to the recovered own-target and settler pilots.")
recovered(119528, "Anchors correct shared measurement squeeze under matched reader response",
          "An affine map back to known anchor positions removes a shared affine squeeze when anchors and scored passages receive the same response. In one simulated design two dual-use end anchors with three reads each brought residual squeeze within 2.5% in 95% of trials. If anchor and scored-passage responses differ, calibration can preserve or introduce a large error.",
          "Potential calibration paper with closed forms and synthetic estimates", 22,
          "The call budget is specific to the tested anchor configuration, and includes analytical extrapolation in other cases.")
recovered(118400, "Asymmetric tolerance to shared calibration errors",
          "At forty synthetic writers, adverse distance squeeze of 7% gave roughly 14% errors around the middle versus 2% when pulled toward the surface. A 10% middle-centred squeeze gave roughly 72–78% tent classification error across group sizes. Pooling more writers therefore leaves some common distortions intact.",
          "Potential synthetic measurement paper", 26,
          "The 80-writer test used only 25 groups per truth. The source gives the sampling uncertainty and alternative path/timing readouts.")
recovered(120588, "Pairwise ranking as noisy coordinate measurement",
          "The reported 200-passage simulation's sharp reader reached placement error about 0.013 of the cone height with 128 ordered comparisons per passage and 0.019 with 32. No tested design reached 0.01. Two-anchor pinning had a floor around 0.045 under the declared anchor noise.",
          "Potential synthetic measurement paper", 25,
          "The strongest estimates assume an unbiased, evenly spread simulated calibration reader.")
recovered(130280, "September 23 three-layer reproof manuscript edition",
          "The older manuscript edition contains the same general finite compatibility-and-contact realization program under a declared representability condition. This exact predecessor carries the author's historical correction that the cone is an imaginary reference and withdraws the proposed requirement tying interior-state dynamics to L3.",
          "Archived earlier manuscript edition", 11,
          "Distinct recovered edition. October 7 phase-two packet remains another source for the program.")

with (HERE / "findings.csv").open("w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)
    writer.writerow(["id", "title", "statement", "status", "scope", "source", "line", "companion"])
    writer.writerows(rows)
print(len(rows))
