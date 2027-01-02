#!/usr/bin/env python3
"""make_results.py -- assemble results.json (claim id -> status, evidence role, pins) from the logs.
Run after check_pure.py, check_mixed.py, check_ideal.py, protocol_reading.py, pins.py:
    python3 make_results.py
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
C0 = "d92abba426b55635cc47e15e88d22c280556e9bf"
P = "4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-07-quadratic-bell-rigidity"
TEX, LEAN, PY = f"{C0}:{P}/main.tex", f"{C0}:{P}/lean/P9_QuadraticBellRigidity.lean", f"{C0}:{P}/scripts/verify_p9_two_way.py"
REG = "2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md"
AJEB_COPY = f"{C0}:3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p9-quadratic-bell/sources/arxiv_src/main.tex"
RIG = f"{C0}:4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Rigidity.md"
HAUG = "arXiv:2609.27128v1 (T. Haug, submitted 2026-09-22 22:39:55 UTC)"
AJEB = "arXiv:2609.27565v1 (G. Aguilar, S. Jerbi, J. Eisert, L. Bittel, submitted 2026-09-23 08:48:39 UTC)"


def load(name):
    return json.load(open(os.path.join(HERE, name)))


def tests(summary, key):
    return {t: f"{v[1]}/{v[0]}" for t, v in summary[key]["tests"].items()}


def main():
    pure = load("check_pure.json")
    mixed = load("check_mixed.json")
    ideal = open(os.path.join(HERE, "check_ideal.log")).read()
    prot = open(os.path.join(HERE, "protocol_reading.log")).read()
    pins = open(os.path.join(HERE, "pins.log")).read().strip().split("\n")[-1]
    D = pure["partD_summary"]
    A = pure["partA_witness"]
    counts = {k: v["states"] for k, v in D.items()}
    n4 = pure["partF_n4"]
    res = {
        "candidate": "Complete Characterization of Quadratic Bell Constraints for All n-Qubit Pure States via "
                     "Characteristic-2 Frobenius-Pigeonhole Rigidity (local manuscript dated 2026-12-19)",
        "pin_commit": C0,
        "checked": "2027-01-01 (UTC)",
        "laws": {
            "ID": "identical copies: b(q) = |<Phi_q|psi (x) psi>|^2 = 2^-n |psi^T P_q psi|^2 (Aguilar et al. Def. 3, "
                  "Eqs. 27 and 29; Haug Eq. B2)",
            "CJ": "conjugated copy: b(q) = |<Phi_q|psi (x) conj psi>|^2 = 2^-n <psi|P_q|psi>^2 (manuscript main.tex "
                  "line 26, literal)"},
        "pins_replayed": pins,
        "state_counts": counts | {"n4_ID": sum(1 for r in n4 if r["law"] == "ID"),
                                  "n4_CJ": sum(1 for r in n4 if r["law"] == "CJ")},
        "counterexamples_to_any_expected_test": len(pure["counterexamples"]),
        "claims": {
            "T1_all_pure_reduction (register C017; main.tex Theorem 1)": {
                "pins": [f"{TEX}:30-33", f"{REG}:58-59"],
                "status": {
                    "ID law, linear span of exact affine stabilizer equations and exact partial swaps in ALL Clifford frames":
                        "holds: exact checks with no counterexample; proof = Haug Thm 1 (stabilizer-free) + stabilizer "
                        "removal and restriction + our Lemma N1",
                    "ID law, products with affine factors + core partial swaps (Haug/Rigidity.md form)":
                        "holds: no counterexample in exact checks",
                    "ID law, linear span with core-only partial swaps": "fails for every state with a stabilizer "
                        "(least countermodel |00>, f = x1 + x0*x1 in our coordinates)",
                    "CJ law (manuscript's own definition), with CJ-frame (twisted) partial swaps":
                        "holds in the same two span forms (no counterexample), but exactness of a partial swap then means "
                        "pure AND real marginal in that frame, not purity",
                },
                "exact_checks": {k: tests(D, k) for k in D},
                "n4": [{k: r.get(k) for k in ("name", "law", "k", "dimK", "r_obs", "gen_lin", "gen_ideal", "core_idem")} for r in n4],
                "evidence_roles": {
                    "written_proof": "stabilizer-free part: Haug arXiv:2609.27128 Thm 1 with App. C (Lemma S2, Lemma S3 "
                                     "purity bound, Thm S4); stabilizer part: Haug Lemma S1 plus restriction argument "
                                     "(written in frontier-audit Rigidity.md line 19; re-derived here); linear-span form: "
                                     "our Lemma N1 (DOSSIER section 2.4). The manuscript gives no written proof of the reduction.",
                    "our_exact_check": "check_pure.py (n=1,2,3 families, n=4 samples), both laws",
                    "lean": "not formalized: the Lean file has no statement of Theorem 1 (reported by source, not rebuilt)",
                    "native_obl": "none"},
                "priority": f"stabilizer-free classification superseded by {HAUG} Theorem 1 (it predates the conjecture in "
                            f"{AJEB}, Discussion p. 10, by about 10 hours); the all-pure-states extension is a short "
                            "corollary of Haug Lemma S1 not stated as a theorem in the parts of Haug read; the linear-span "
                            "form (N1) was not found in either paper.",
            },
            "C2_boolean_collapse (register C018; main.tex Corollary 2)": {
                "pins": [f"{TEX}:35-38", f"{LEAN}:272-277", f"{LEAN}:367-373", f"{LEAN}:418-424", f"{REG}:60-61"],
                "status": {
                    "T^2 = T for every exact constraint on a stabilizer-free pure state": "holds (both laws)",
                    "pairwise commutation": "holds (follows from idempotence of sums; Lean idempotent_subspace_commutes)",
                    "Boolean algebra (closed under products, contains I)": "ID: holds, identity always present; "
                        "CJ: closed under products, identity absent unless the state is real in some frame. "
                        "Product closure is asserted but not proved in the manuscript; proved in Haug Thm S4.",
                },
                "evidence_roles": {
                    "written_proof": "Haug Lemma S2 (maximal-expectation argument) and Thm S4; the manuscript's "
                                     "Frobenius-pigeonhole route (Lean) is a different valid proof of idempotence, "
                                     "conditional on the supplied premises hmul, h_nostab, hspan",
                    "our_exact_check": "core_idem, boolean_commute, boolean_closed in check_pure.py",
                    "lean": "reported by source: frobenius_pigeonhole_rigidity, pure_state_forces_idempotent, "
                            "idempotent_subspace_commutes (finite F2 algebra only; quantum premises are hypotheses); "
                            "not rebuilt",
                    "native_obl": "none"},
                "priority": f"superseded by {HAUG} Lemma S2 and Theorem S4; the Frobenius-pigeonhole argument is an "
                            "alternative proof, not a new result.",
            },
            "P3a_c1_witness (main.tex Proposition 3, witness psi=(1,2,2,3i)/sqrt18)": {
                "pins": [f"{TEX}:42", f"{TEX}:26", f"{PY}:340-341", f"{LEAN}:530", f"{LEAN}:534-547"],
                "status": {"ID law": "holds: q^T M q = 1 on all 9 support labels (M=[15,14,4,8], script bit reading); "
                                     "f_M equals the partial swap of the plane {YI,XY,ZY} (manuscript names); unit purity; "
                                     "T^2=T; Arf(kappa|W)=1 gives c=1",
                           "CJ law (the manuscript's own definition)": "fails: II is in the support (all 16 labels are); "
                                     "the witness has no quadratic constraint at all under this law"},
                "details": {k: A[k] for k in ("supp_ID", "supp_CJ", "T_idempotent", "image_script_names", "purity_one",
                                              "f_equals_sW", "frame_word")},
                "evidence_roles": {"written_proof": "none in the manuscript beyond the statement",
                                   "our_exact_check": "check_pure.py Part A",
                                   "lean": "n2_rational_clifford_product_witness checks 4 integer identities only "
                                           "(norm 18, psi^T psi = 0, a sum of squares, 144 < 324); it does not check "
                                           "the constraint on the support nor the maximum over all 15 Paulis",
                                   "native_obl": "none"},
            },
            "P3b_rational_ideal_dimensions (main.tex Proposition 3)": {
                "pins": [f"{TEX}:42", f"{PY}:395-450"],
                "status": "holds: " + "; ".join(l.strip() for l in ideal.splitlines() if "=>" in l),
                "evidence_roles": {"written_proof": "none", "our_exact_check": "check_ideal.py (exact polynomial "
                                   "coefficients and integer Gram matrix; a different method from the script's random "
                                   "points)", "lean": "none", "native_obl": "none"},
                "priority": "not found in the two primary papers; peripheral to the classification",
            },
            "S_script_and_lean_scope (main.tex lines 47-53; script docstring)": {
                "pins": [f"{TEX}:53", f"{PY}:15-25", f"{LEAN}:3", f"{LEAN}:540"],
                "status": "fails as stated: the script does not verify the stabilizer reduction or the spanning of the "
                          "support (main.tex line 53 says it does); the docstring promises Higuchi-Sudbery, 2048-quadric "
                          "and product-state checks that the code does not contain; the Lean witness comment keeps an "
                          "unresolved note ('square = 36? Check exact signs').",
                "evidence_roles": {"written_proof": "n/a", "our_exact_check": "by reading the pinned text (not run)",
                                   "lean": "not rebuilt", "native_obl": "none"},
            },
            "N1_products_are_sums_of_partial_swaps (new, ours)": {
                "pins": [f"{RIG}:19", f"{TEX}:32"],
                "statement": "For any pure (or mixed) state, ID law, nonzero stabilizer label u and affine l, the product "
                             "e_u * l lies in the F2-span of e_u and exact partial-swap polynomials s_W of planes "
                             "W = span{u, w} with [u,w] = 1; indeed s_W = e_u * ([w,.] + kappa(w)).",
                "status": "proved (DOSSIER 2.4) and checked: gen_lin holds on every tested state",
                "evidence_roles": {"written_proof": "ours (DOSSIER 2.4)", "our_exact_check": "check_pure.py gen_lin; "
                                   "protocol_reading.py", "lean": "none", "native_obl": "none"},
                "priority": "not found in Haug or Aguilar et al. (scoped reading); elementary",
            },
            "N2_mixed_identical_copy_classification (new statement; proof sketch also in Rigidity.md line 33)": {
                "pins": [f"{TEX}:22", f"{RIG}:33", f"{AJEB_COPY}:433", f"{AJEB_COPY}:478"],
                "statement": "For any density matrix rho (ID law): K(rho) = span(exact affine equations, exact partial "
                             "swaps s_W with rho_W pure); after removing the Pauli stabilizers of range(rho) every exact "
                             "T_f is idempotent; the exact cuts form a Boolean ring whose top element is I iff rho is pure.",
                "status": "exact search: no violation; proof sketch in DOSSIER 2.5 (uses Haug Lemma S2)",
                "numbers": mixed["summary"],
                "violations": len(mixed["violations"]),
                "evidence_roles": {"written_proof": "sketch: ours, same route as frontier-audit Rigidity.md line 33 "
                                   "(not independent as an idea); relies on Haug Lemma S2", "our_exact_check": "check_mixed.py",
                                   "lean": "none", "native_obl": "none"},
                "priority": "primary sources: Aguilar et al. define b_rho for all states (Def. 3) and state the conjecture "
                            "without a purity restriction; Haug treats pure inputs only; the manuscript calls mixed open "
                            "(line 22). No public statement found (alphaXiv, OpenAlex citing works, Lune).",
            },
            "N3_c1_characterization (new statement)": {
                "pins": [f"{TEX}:42", f"{RIG}:34", f"{AJEB_COPY}:722"],
                "statement": "Stabilizer-free pure psi, ID law: an exact c=1 quadratic exists iff psi is a product across "
                             "W + W^perp with Arf(kappa|W) = 1; c = Arf(kappa|W) for every exact f. At n=2 this is "
                             "equivalent to psi^T psi = 0 (origin outside the support); at n=3 it is not.",
                "status": "checked (c_equals_arf; n=2: 10/10; n=3: 12 countermodels Z0..Z11 with origin outside the "
                          "support and no c=1 constraint)",
                "force_reading": [l.strip() for l in prot.splitlines() if l.strip().startswith("n = ")],
                "evidence_roles": {"written_proof": "ours (DOSSIER 2.6)", "our_exact_check": "check_pure.py, "
                                   "protocol_reading.py", "lean": "none", "native_obl": "none"},
                "priority": "the mechanism (affine shift from U_C^T U_C) is in Aguilar Lemma 6 and Haug Eqs. B4-B6; "
                            "the n=2 equivalence is a Clifford-frame form of the classical two-qubit concurrence fact",
            },
        },
        "earlier_verdicts_tested": {
            "Portfolio.md line 341": "confirmed on both counts: Haug's Theorem 1 covers the intended stabilizer-free "
                                     "classification and Boolean closure; main.tex line 26 defines the conjugated law, "
                                     "which contradicts Aguilar Eq. 29 and the manuscript's own witness and script",
            "Rigidity.md": "its dates, identifiers and statement summaries match the live v1 papers; its x1x2 remark is "
                           "true for spans of affine equations but the linear span becomes sufficient once partial swaps in "
                           "all frames are admitted (N1); its mixed corollary agrees with our search; its remark that an "
                           "origin overlap of zero does not certify the equation is right for n>=3 but at n=2 it does (N3)",
        },
        "protocol_reading_4_1": [l for l in prot.splitlines() if l.strip()],
    }
    with open(os.path.join(HERE, "results.json"), "w") as fh:
        json.dump(res, fh, indent=1, ensure_ascii=False)
    print("wrote results.json")


if __name__ == "__main__":
    main()
