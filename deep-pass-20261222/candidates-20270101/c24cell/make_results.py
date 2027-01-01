"""Writes results.json: claim id -> statement, our verdict, priority status, evidence roles, pins.
Reads the JSON side outputs of c1..c6 so the numbers stay tied to the checks. Run: python3 make_results.py"""
import json, os
here = os.path.dirname(os.path.abspath(__file__))
def load(n):
    p = os.path.join(here, n)
    return json.load(open(p)) if os.path.exists(p) else {}
c1, c2, c3, c4 = load("c1_geometry.json"), load("c2_thresholds.json"), load("c3_min_cardinality.json"), load("c4_outcome_determinism.json")
PIN = "d92abba426b55635cc47e15e88d22c280556e9bf:4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-01-24cell-contextuality/"
TEX = PIN + "main.tex"
LEAN = PIN + "lean/TwentyFourCellContextuality.lean"
LEAN_BY_SOURCE = ("Reported, not rebuilt here: the packaged Lean file (sha256 721ae30c...) compiled in a later session with only "
                  "[propext, Classical.choice, Quot.sound] for all 14 named theorems (d92abba:4-outside-problems/20261222-repo-obelisk-research-20261220/"
                  "frontier-second-pass-20261220/work/lean/M10b/TwentyFourCellContextuality.log:1-22); the default-memory run failed "
                  "(.../work/lean/M10/TwentyFourCellContextuality.log:1); an earlier version had sorryAx in universal_at_half_min_states "
                  "(3-studies/outside-problems/em-audit-2026-12-18/audit_em_p1.md:23,43). Models are over Q with finite K.")
OCT = ("the-omega-institute/trureturing, D5/S3/QuantumContext/HanceTwentyFourCellThreshold.lean at commit 8fb81fccf2887daa3f5aea28369130002676660e, "
       "theorem `result` (lines 70-71): for real lam in [0,1], a preparation-noncontextual model on an arbitrary measurable ontic space exists iff lam <= 1/2; "
       "git author date Sat 10 Oct 2026 15:28:53 +0800 (07:28:53 UTC); preregistration issue #14971 opened Oct 10, 2026. File sha256 b3d65bf1...")
SPEKKENS09 = "Spekkens, Buzacott, Keehn, Toner, Pryde, PRL 102, 010401 (2009), doi:10.1103/PhysRevLett.102.010401: prep-NC n-bit POM ceiling (1+1/n)/2"
HANCE = "Hance, arXiv:2609.10078v1 (9 Sep 2026), source main.tex sha256 c731f614..."
claims = {
 "C001.a": {"statement": "Preparation-NC threshold of the full 24-cell is lam* = 1/2 (< 2/3).",
   "pins": [TEX + ":44-47", LEAN + ":918 (prep_noncontextual_le_half)", LEAN + ":1196 (prep_noncontextual_iff)"],
   "our_verdict": "HOLDS. Own written proof (affine reduction + support of P°) and symmetry-reduced exact LP optimum 1/2; HiGHS float optimum " + str(c2.get("lam_star_prep_float")),
   "priority": "SUPERSEDED (October 2026 public proof) and KNOWN KIND for the upper bound since 2009",
   "priority_refs": [OCT, SPEKKENS09 + " applied to Hance's own (4,1) encoding, " + HANCE + " line 310"],
   "evidence": {"written_proof": "none in main.tex (statements only); own proof in DOSSIER 2.2", "exact_script": "c2_thresholds.py", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C001.b": {"statement": "Universal (simplex-embedding) threshold is also 1/2.",
   "pins": [TEX + ":44-47", LEAN + ":1204 (universal_noncontextual_iff)", LEAN + ":1408 (selby_cone_lp_iff)"],
   "our_verdict": "HOLDS. Group-averaged universal LP: 5 pair orbits, optimum 1/2 only on the diagonal orbit; HiGHS " + str(c2.get("lam_star_universal_float")),
   "priority": "KNOWN KIND: one-line corollary of the October file (its 24-state model has responses linear in the question, verified universal in c2); not stated there",
   "priority_refs": [OCT, "Selby, Wolfe, Schmid, Sainz, Rossi, PRL 132, 050202 (2024) (LP framework)", "Schmid, Selby, Wolfe, Kunjwal, Spekkens, PRX Quantum 2, 010331 (2021)"],
   "evidence": {"written_proof": "own, DOSSIER 2.3", "exact_script": "c2_thresholds.py", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C001.c": {"statement": "Equal-weight two-state preparation equivalences span all 19 dims of ker(Omega_24).",
   "pins": [TEX + ":48"], "our_verdict": "HOLDS: " + str(c1.get("n_pair_relations")) + " relations, rank " + str(c1.get("rank_pair_relations")) + "; antipodal ones alone span only 11",
   "priority": "NEW AS FAR AS CHECKED (elementary)", "priority_refs": [],
   "evidence": {"written_proof": "none", "exact_script": "c1_geometry_equivalences.py", "lean": "used inside pairwise_prep_noncontextual_le_half (" + LEAN + ":853)", "native_obl": "none"}},
 "C001.d": {"statement": "12-axis discrimination S_24 = (1+lam)/2 obeys S_24 <= 3/4 in every prep-NC model.",
   "pins": [TEX + ":48"], "our_verdict": "HOLDS (own derivation, DOSSIER 2.2)",
   "priority": "KNOWN KIND (same antipodal-discrimination form as Hance Eq. (2) and Mazurek et al. 2016); this instance new as far as checked",
   "priority_refs": [HANCE + " lines 176-182", "Mazurek et al., Nat. Commun. 7, 11780 (2016)"],
   "evidence": {"written_proof": "own", "exact_script": "c1 (support values), c2", "lean": "sum_abs_axis12_le_six, " + LEAN + ":714", "native_obl": "none"}},
 "C002.a": {"statement": "Explicit 8-state dual 16-cell model is universally NC for every 0 <= lam <= 1/2.",
   "pins": [TEX + ":49", LEAN + ":1140 (universal_noncontextual_of_le_half)"],
   "our_verdict": "HOLDS for 0 < lam <= 1/2. At lam = 0 it holds only with equivalences read from the hyperbit geometry (as in Lean); with operational equivalences at zero visibility its responses are measurement contextual (a one-state model works instead)",
   "priority": "NEW AS FAR AS CHECKED (strict compression of the October 24-state model; both are nonnegative frame quasi-probability constructions, cf. Spekkens PRL 101, 020401 (2008))",
   "priority_refs": [OCT],
   "evidence": {"written_proof": "own, DOSSIER 2.3", "exact_script": "c2_thresholds.py", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C002.b": {"statement": "Every universally NC model at lam = 1/2 has |Lambda| >= 8.",
   "pins": [TEX + ":49", LEAN + ":1770 (universal_at_half_min_states)"],
   "our_verdict": "HOLDS. Own proof (trace tightness + plane balancing); exhaustive exact search over all orbit types of <= 8 supports. Minimum models: " + str(len(c3.get("universal_min_classes", []))) + " symmetry classes, " + str(c3.get("universal_min_supports_total")) + " supports, one class not centrally symmetric (so the minimum model is not unique)",
   "priority": "NEW AS FAR AS CHECKED", "priority_refs": [],
   "evidence": {"written_proof": "own, DOSSIER 2.4", "exact_script": "c3_min_cardinality.py", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C002.c": {"statement": "Under measurement NC alone the noiseless subtheory is noncontextual.",
   "pins": [TEX + ":56", LEAN + ":1292 (meas_noncontextual_at_one)"],
   "our_verdict": "HOLDS, but it is automatic for every prepare-measure fragment",
   "priority": "KNOWN: Spekkens, PRA 71, 052108 (2005), Sec. VIII.B (measurement NC alone is always achievable, Beltrametti-Bugajski construction)",
   "priority_refs": ["Spekkens, PRA 71, 052108 (2005), Sec. VIII.B, doi:10.1103/PhysRevA.71.052108"],
   "evidence": {"written_proof": "Spekkens 2005; own remark DOSSIER 2.5", "exact_script": "c1 (midpoint geometry), c2", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C002.d": {"statement": "Every measurement-NC model at lam = 1 has |Lambda| >= 8.",
   "pins": [TEX + ":56", LEAN + ":2061 (meas_nc_at_one_min_states)"],
   "our_verdict": "HOLDS. Own facet-incidence proof; exhaustive: no 7 polar vertices cover, exactly " + str(c3.get("meas_min_covers_total")) + " minimum point sets (the three dual 16-cells, one symmetry class), mu forced",
   "priority": "NEW AS FAR AS CHECKED", "priority_refs": [],
   "evidence": {"written_proof": "own, DOSSIER 2.5", "exact_script": "c3_min_cardinality.py", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C002.e": {"statement": "Sharp outcome determinism + measurement NC is impossible; six two-effect equivalences obstruct it via 2(x_8 + x_3 - x_11) = 1.",
   "pins": [TEX + ":57", LEAN + ":1027 (no_outcome_det_meas_noncontextual)",
            "d92abba:4-outside-problems/20261222-repo-obelisk-research-20261220/sources/supplement/open-probs/24-cell-contextuality-threshold-and-measurement-contextuality/POST.md:23-24, 110-117"],
   "our_verdict": "HOLDS. Only 4 of the six are used; the minimum is " + str(c4.get("min_obstructing_relations")) + " two-effect equivalences (exhaustive). The earlier draft's 'strictly irreducible, removal restores 40 each' is FALSE: removal counts " + str(c4.get("six_removal_counts")),
   "priority": "KNOWN KIND (elementary; GPT analogue of a parity/KS argument; Spekkens 2005 framework)", "priority_refs": ["Spekkens, PRA 71, 052108 (2005)"],
   "evidence": {"written_proof": "own, DOSSIER 2.6; draft POST.md proof", "exact_script": "c4_outcome_determinism.py", "lean": LEAN_BY_SOURCE, "native_obl": "none"}},
 "C003.a": {"statement": "Frame hierarchy {1, 3/4, 2/3, 1/2}: two frames OD-noncontextual at lam = 1; one frame's states vs the other two frames' questions: prep threshold 3/4.",
   "pins": [TEX + ":63"],
   "our_verdict": "HOLDS. Extra (not in main.tex): the same one-frame fragment has universal threshold 1/2, so there preparation and universal thresholds differ",
   "priority": "MIXED: 2/3 is Hance's (Eq. (2), with Mazurek et al.); two-frame model is KNOWN KIND (Hance Thm 12 frame Wigner function); 3/4 NEW AS FAR AS CHECKED",
   "priority_refs": [HANCE + " lines 176-182 and Theorem 12"],
   "evidence": {"written_proof": "own, DOSSIER 2.7", "exact_script": "c5_frame_hierarchy.py", "lean": "none", "native_obl": "none"}},
 "C003.b": {"statement": "rho_v(lam) = (I + lam v.e)/4 is the unique equivalence-preserving two-qubit lift.",
   "pins": [TEX + ":63", TEX + ":22"],
   "our_verdict": "FALSE AS STATED for every fixed lam < 1 (exact countermodel rho_v + eps ZI, eps <= (1-lam)/4). TRUE at lam = 1 (own proof: compressions have trace zero, commutant is scalar; no rank-2 premise needed)",
   "priority": "Repaired form NEW AS FAR AS CHECKED (small); embedding itself is Hance Prop. 7",
   "priority_refs": [HANCE + " Prop. 7 and Eq. (3)"],
   "evidence": {"written_proof": "own, DOSSIER 2.8", "exact_script": "c6_two_qubit.py", "lean": "none", "native_obl": "none"}},
 "C003.c": {"statement": "The 60-state stabilizer polytope projects onto conv(A).",
   "pins": [TEX + ":63"], "our_verdict": "HOLDS (60 states generated; projections 0 or +-e_i)",
   "priority": "KNOWN KIND (a stabilizer group contains at most one of four anticommuting Paulis)", "priority_refs": [],
   "evidence": {"written_proof": "own one-line", "exact_script": "c6_two_qubit.py", "lean": "none", "native_obl": "none"}},
 "C003.d": {"statement": "Robustness of magic R(rho_v(lam)) = max(1, 2 lam) on B u C.",
   "pins": [TEX + ":63", TEX + ":22"], "our_verdict": "HOLDS (66 exact LPs with verified duals; analytic witness Y = s.e; frame A gives 1)",
   "priority": "NEW AS FAR AS CHECKED (simple application of Howard-Campbell)", "priority_refs": ["Howard, Campbell, PRL 118, 090501 (2017)"],
   "evidence": {"written_proof": "own, DOSSIER 2.8", "exact_script": "c6_two_qubit.py", "lean": "none", "native_obl": "none"}},
 "C003.e": {"statement": "(4,1) POM with the 16 tesseract states and {XX,YX,ZX,IY} has p = (2+lam)/4 > 5/8 iff lam > 1/2.",
   "pins": [TEX + ":63"], "our_verdict": "HOLDS (exact parity obliviousness; classical ceiling 5/8 recomputed by exact LP)",
   "priority": "KNOWN KIND: direct specialization of Spekkens et al. 2009; encoding is Hance App. A's optimal (n,1) RAC; at lam = 1 equals Chailloux et al. optimum 3/4",
   "priority_refs": [SPEKKENS09, "Chailloux, Kerenidis, Kundu, Sikora, NJP 18, 045003 (2016)", HANCE + " line 310"],
   "evidence": {"written_proof": "direct computation", "exact_script": "c6_two_qubit.py", "lean": "none", "native_obl": "none"}},
}
side = {
 "bibliography": ["refs.bib schmid2021characterization cites PRX 11, 011009 (2021), which is Barbier et al., ecology (OpenAlex W3118764526); intended: Schmid, Selby, Wolfe, Kunjwal, Spekkens, PRX Quantum 2, 010331 (2021) or Schmid, Selby, Pusey, Spekkens, Quantum 8, 1283 (2024)",
                  "refs.bib selby2024linear: correct is PRL 132, 050202 (2024), 'Linear Program for Testing Nonclassicality and an Open-Source Implementation', Selby, Wolfe, Schmid, Sainz, Rossi",
                  "main.tex:36 says the LP questions are left open 'after Theorem 4'; in arXiv v1 they follow Theorem 6 and Eq. (2) (source main.tex:182)"],
 "register_pin": "Register C001-C003 cite Hance v1 'lines 123 and 190'; in the v1 source (sha256 c731f614...) the LP questions are at main.tex:182 and the resource question at main.tex:284",
 "deterministic_prep_model": "An outcome-deterministic preparation-noncontextual model exists at lam = 1/2 (" + str(c2.get("deterministic_model_size")) + " ontic states, one W(F4) orbit of (response string, polar vertex) pairs)",
 "earlier_verdicts_tested": {"Portfolio.md:138,343": "CONFIRMED from the primary file (October threshold proof exists; 8-state model is a strict compression)",
                             "frontier-audit Bell.md:24-26": "CONFIRMED (universal corollary, zero-visibility caveat, lift non-uniqueness, PRL page); ADDED: schmid2021 bib error, lift uniqueness at lam = 1, non-unique minimal models, 3-relation minimum"},
}
out = {"candidate": "Exact Contextuality Thresholds, Minimal Ontic Models, and Two-Qubit Operational Resources for the 24-Cell Hyperbit Subtheory (Dec 19, 2026)",
       "source_pin_prefix": PIN, "register": {"commit": "2a6cc702743860bab1e08c3130c63f59349935b9", "file": "new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md", "lines": "8-13", "entries": ["C001", "C002", "C003"]},
       "claims": claims, "side_findings": side}
json.dump(out, open(os.path.join(here, "results.json"), "w"), indent=1, ensure_ascii=False)
print("wrote results.json with", len(claims), "claims")
