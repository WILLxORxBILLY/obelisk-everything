use obelisk_fundamental::{
    ast::DictWord,
    codegen::{emit_lattice_artifacts, emit_quantum_artifacts},
    compile_and_check, compile_and_run,
    dictionary::DICT_ENTRIES,
    lean_cert::{emit_lean_certificate, verify_lean_certificate_file},
    report_to_receipt,
};
use std::path::PathBuf;

fn study_root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .parent()
        .unwrap()
        .to_path_buf()
}

fn read_example(name: &str) -> String {
    let p = study_root().join("examples").join(name);
    std::fs::read_to_string(&p).unwrap_or_else(|e| panic!("failed reading {}: {e}", p.display()))
}

#[test]
fn parser_ast_matches_32_word_dictionary_bijectively() {
    assert_eq!(DictWord::ALL.len(), 32);
    assert_eq!(DICT_ENTRIES.len(), 32);
    for (dw, entry) in DictWord::ALL.iter().zip(DICT_ENTRIES.iter()) {
        assert_eq!(dw.as_str(), entry.token);
        assert_eq!(DictWord::from_token(entry.token), Some(*dw));
        assert_eq!(dw.intrinsic_change_cost(), entry.paid_change_cost);
    }
}

#[test]
fn ex01_otherness_and_charges_end_to_end() {
    let src = read_example("01_otherness_and_charges.obl");
    let (_, env, rep) = compile_and_run(&src).expect("ex01 should run");
    assert!(rep.all_satisfied);
    assert_eq!(rep.space_summary["rank"], 2);
    assert_eq!(rep.space_summary["generated_profiles"], 4);

    // Active 2-end line derives fusion-boundary hyperedges on {a, b}
    assert_eq!(rep.derived_hyperedges["a"], serde_json::json!(["span_ab"]));
    assert_eq!(rep.derived_hyperedges["b"], serde_json::json!(["span_ab"]));

    // Generated profiles 00 and 11 have zero single-port representatives in {a, b}
    assert_eq!(
        rep.values["q_neutral"]["item_representatives"],
        serde_json::json!([])
    );
    assert_eq!(
        rep.values["q_both"]["item_representatives"],
        serde_json::json!([])
    );
    assert_eq!(
        rep.values["q_a"]["item_representatives"],
        serde_json::json!(["a"])
    );
    assert_eq!(
        rep.values["q_b"]["item_representatives"],
        serde_json::json!(["b"])
    );
    assert_eq!(rep.values["q_prod"]["coord"], rep.values["q_both"]["coord"]);
    assert_eq!(rep.values["q_prod_self"]["coord"], 0);

    // Alternating pairing & order sensitivity
    assert_eq!(rep.values["pair_ab"], 1);
    assert_eq!(rep.values["pair_a_ab"], 1);
    assert_eq!(rep.values["pair_b_ab"], 1);
    assert_eq!(rep.values["pair_self"], 0);
    assert_ne!(
        rep.values["order_ab"]["answers"],
        rep.values["order_ba"]["answers"]
    );

    // Byte-identical SHA-256 receipt replay
    let r1 = report_to_receipt(&src, &rep, None);
    let (_, _, rep2) = compile_and_run(&src).unwrap();
    let r2 = report_to_receipt(&src, &rep2, None);
    assert_eq!(r1["sha256"], r2["sha256"]);

    // Lean 4.36.0 kernel certification evaluates algebraic turnProfile / produceProfile / pairD directly
    let cert_src = emit_lean_certificate(&env, &rep);
    assert!(cert_src.contains("import ForceDictionary"));
    assert!(cert_src.contains("import StandardComplexity"));
    assert!(cert_src.contains("ObeliskDictionary.turnProfile"));
    assert!(cert_src.contains("ObeliskDictionary.produceProfile"));
    let cert_path = std::env::temp_dir().join("test_ex01.cert.lean");
    std::fs::write(&cert_path, cert_src).unwrap();
    let lv = verify_lean_certificate_file(&cert_path).expect("Lean kernel must accept ex01");
    assert_eq!(lv.theorems_checked, 18);
}

#[test]
fn ex02_three_slot_quaternion_and_words_end_to_end() {
    let src = read_example("02_three_slot_quaternion_sign.obl");
    let (_, env, rep) = compile_and_run(&src).expect("ex02 should run");
    assert!(rep.all_satisfied);

    assert_eq!(rep.values["sign_on_id"], 0);
    assert_eq!(rep.values["sign_on_p2"], 1);
    assert_eq!(rep.values["w_j"]["phase"], 0);
    assert_eq!(rep.values["w_minus_j"]["phase"], 2);
    assert_eq!(rep.values["w_j2"]["phase"], 2);
    assert_eq!(rep.values["w_dual"]["phase"], 2);
    assert_eq!(rep.values["w_unit"]["phase"], 0);
    assert_eq!(rep.values["j2_sign"], 1);

    // Lean certificate reduces 3-slot braidWord and SignedWord terms directly in Lean's kernel
    let cert_src = emit_lean_certificate(&env, &rep);
    assert!(cert_src.contains("ObeliskDictionary.braidWord modelD alg_reg_id [0, 1, 1, 0, 1, 1]"));
    assert!(cert_src.contains("ObeliskDictionary.SignedWord.mul"));
    assert!(cert_src.contains("ObeliskDictionary.SignedWord.dual"));
    assert!(
        cert_src.contains("[(if alg_sign_on_id then 1 else 0), (if alg_sign_on_p2 then 1 else 0)]")
    );
    let cert_path = std::env::temp_dir().join("test_ex02.cert.lean");
    std::fs::write(&cert_path, cert_src).unwrap();
    let lv = verify_lean_certificate_file(&cert_path).expect("Lean kernel must accept ex02");
    assert_eq!(lv.theorems_checked, 14);

    // Quantum backend lowers 3-slot braid and SignedWords with cost=0, exact U(2^n) gphase, balanced H conjugation, and B(a,x)==1 gated cx
    let qa = emit_quantum_artifacts(&env, &rep).expect("quantum emit ex02");
    assert!(qa.qasm3.contains("OPENQASM 3.0;"));
    assert!(qa.qasm3.contains("gphase(pi);"));
    assert_eq!(qa.qasm3.matches("h wq_3[0];").count(), 2);
    assert_eq!(qa.qasm3.matches("swap br_reg_p2[").count(), 6);
    assert_eq!(qa.qasm3.matches("cx br_reg_p2[").count(), 5);
    assert_eq!(qa.summary["paid_toffoli_ccx_gates"], 0);
    assert_eq!(qa.summary["pauli_frames"].as_array().unwrap().len(), 5);
}

#[test]
fn ex03_shared_port_witnessing_borel_escape_and_star() {
    let src = read_example("03_participation_and_wiring.obl");
    let (_, env, rep) = compile_and_run(&src).expect("ex03 should run");
    assert!(rep.all_satisfied);

    assert_eq!(rep.values["w_star"]["on_shared_port"], 1);
    assert_eq!(rep.values["w_star"]["sq"], 0);
    assert_eq!(rep.values["w_tri"]["on_shared_port"], 0);
    assert!(rep.values["w_tri"]["sq"].as_i64().unwrap() > 0);

    assert_eq!(rep.values["g_left"]["distinct_roles"], 3);
    assert_eq!(rep.values["g_right"]["distinct_roles"], 3);
    assert_eq!(
        rep.values["g_left"]["adjacency"],
        rep.values["g_right"]["adjacency"]
    );
    assert_eq!(rep.values["w_enacted"]["x"], "11");
    assert_eq!(rep.values["w_enacted"]["z"], "11");
    assert_eq!(rep.values["w_enacted"]["phase"], 0);
    assert_eq!(rep.values["enacted_sign"], 0);

    let cert_src = emit_lean_certificate(&env, &rep);
    assert!(cert_src.contains("alg_w_enacted_verified"));
    let cert_path = std::env::temp_dir().join("test_ex03.cert.lean");
    std::fs::write(&cert_path, cert_src).unwrap();
    let lv = verify_lean_certificate_file(&cert_path).expect("Lean kernel must accept ex03");
    assert_eq!(lv.theorems_checked, 12);
}

#[test]
fn ex04_unified_substrate_quotients_and_force_derive() {
    let src = read_example("04_operational_memory_and_permissions.obl");
    let (_, env, rep) = compile_and_run(&src).expect("ex04 should run");
    assert!(rep.all_satisfied);
    assert_eq!(rep.judgments.len(), 13);

    assert_eq!(rep.values["q_turn_a"]["num_classes"], 3);
    assert_eq!(rep.values["q_turn_a"]["is_reversible"], true);
    assert_eq!(rep.values["q_prod_a"]["num_classes"], 4);
    assert_eq!(rep.values["q_prod_a"]["is_reversible"], false);

    assert_eq!(
        rep.judgments[4].evidence["reason"],
        serde_json::json!("backward_collision")
    );
    assert_eq!(
        rep.judgments[6].evidence["reason"],
        serde_json::json!("permission_mismatch")
    );

    let cert_src = emit_lean_certificate(&env, &rep);
    assert!(cert_src.contains("ObeliskDictionary.compileNerodeClasses"));
    assert!(cert_src.contains("ObeliskDictionary.countDistinctNat"));
    assert!(cert_src.contains("ObeliskDictionary.composeLineIdx"));
    assert!(cert_src.contains("ObeliskDictionary.findProfileIdx"));
    assert!(cert_src.contains("ObeliskDictionary.compareProfileCases"));
    assert!(cert_src.contains("ObeliskDictionary.compareLinePortCases"));
    assert!(!cert_src.contains("def tr_2 "));
    assert!(!cert_src.contains("def tr_6 "));
    assert!(!cert_src.contains("def rtr_4 "));
    assert!(!cert_src.contains("def rtr_5 "));
    let cert_path = std::env::temp_dir().join("test_ex04.cert.lean");
    std::fs::write(&cert_path, cert_src).unwrap();
    let lv = verify_lean_certificate_file(&cert_path).expect("Lean kernel must accept ex04");
    assert_eq!(lv.theorems_checked, 16);

    let qa = emit_quantum_artifacts(&env, &rep).expect("quantum emit ex04");
    assert_eq!(qa.summary["reversible_quotients"], 1);
    assert_eq!(qa.summary["bennett_embeddings"], 1);
    let la = emit_lattice_artifacts(&env, &rep).expect("lattice emit ex04");
    assert_eq!(la.summary["quotient_luts"].as_array().unwrap().len(), 2);
}

#[test]
fn ex05_cancellation_cost_switch_and_standard_complexity_plus_hardware_codegen() {
    let src = read_example("05_shared_cost_and_cancellation.obl");
    let (_, env, rep) = compile_and_run(&src).expect("ex05 should run");
    assert!(rep.all_satisfied);
    assert_eq!(rep.judgments.len(), 16);

    assert_eq!(
        rep.judgments[2].evidence["cancellation_subset"],
        serde_json::json!([0, 1, 2, 3])
    );
    assert_eq!(
        rep.judgments[6].evidence["reason"],
        serde_json::json!("shared_budget_insufficient")
    );

    // Lean certificate proves universal parityDTM ClassP membership and universal Asymptotic.orth
    let cert_src = emit_lean_certificate(&env, &rep);
    assert!(cert_src.contains("ObeliskStandardComplexity.parityDTM_decides_evenOnes"));
    assert!(cert_src.contains("ObeliskStandardComplexity.evenOnes_in_ClassP"));
    assert!(cert_src.contains("Asymptotic.orth ObeliskStandardComplexity.evenOnes"));
    assert!(cert_src.contains("ObeliskStandardComplexity.evenOnes_orth_padEvenPairs"));
    let cert_path = std::env::temp_dir().join("test_ex05.cert.lean");
    std::fs::write(&cert_path, cert_src).unwrap();
    let lv = verify_lean_certificate_file(&cert_path).expect("Lean kernel must accept ex05");
    assert_eq!(lv.theorems_checked, 21);

    // Quantum codegen: 6 synthesized build/encode circuits round-trip across all 2^n basis inputs with exact 7 ccx gates & disjoint Stim indices
    let qa = emit_quantum_artifacts(&env, &rep).expect("quantum emit ex05");
    assert_eq!(qa.verified_circuits, 6);
    assert_eq!(qa.summary["roundtrip_simulated_circuits"], 6);
    assert_eq!(qa.summary["paid_toffoli_ccx_gates"], 7);
    assert!(qa.qasm3.contains("ccx "));
    assert!(qa.stim.contains("# DETECTOR_REF 1"));
    assert!(qa.stim.contains("# NON_STABILIZER_TOFFOLI_BLOCK"));
    assert!(!qa.stim.contains("\nM 0\n"));

    // Lattice codegen: 6 Bristol Fashion + clockless QDI dual-rail .prs blocks round-trip spacer->token->spacer with exact 7 AND/Muller-C gates
    let la = emit_lattice_artifacts(&env, &rep).expect("lattice emit ex05");
    assert_eq!(la.verified_circuits, 6);
    assert_eq!(la.summary["roundtrip_simulated_circuits"], 6);
    assert_eq!(la.summary["total_paid_and_muller_c_gates"], 7);
    assert!(la.bristol.contains(" AND\n"));
    assert!(la.prs.contains("QDI DUAL-RAIL BLOCK"));
    assert!(la.prs.contains("j3_w0"));
    assert!(!la.prs.contains("w0.t & w0.f"));
}

#[test]
fn static_checker_enforces_sovereign_32_word_invariants() {
    // 1. Rejects retired legacy v8 tokens (state, action, allow, keep, wire, let, probe, seq, par)
    for tok in [
        "state", "action", "allow", "keep", "wire", "let", "probe", "seq", "par",
    ] {
        let src = format!("model Legacy {{ port [a, b] }}\n{tok} x = 0\n");
        let err = compile_and_check(&src).unwrap_err();
        assert!(
            err.contains("retired"),
            "expected retired-token rejection for '{tok}', got: {err}"
        );
    }

    // 2. Rejects untyped map/record literals `{ ... }` anywhere in `.obl` expressions
    let smuggled_map = r#"
        model NoMaps {
          port [a, b]
        }
        inspect = { step = [0, 1], enabled = [1, 1] }
    "#;
    assert!(compile_and_check(smuggled_map)
        .unwrap_err()
        .contains("untyped map/record literals"));

    // 3. Rejects raw integer transition arrays passed to `compile` / `reuse` / `reversible`
    let smuggled_array = r#"
        model NoBatchArrays {
          port [a, b]
          compare([[a, b]])
        }
        q0 = other(a, a)
        q_ab = other(a, b)
        case dom = [q0, a, b, q_ab]
        read r_a = compare(a, dom)
        bad_q = compile(dom, r_a, [[2, 0, 2, 2]])
    "#;
    assert!(compile_and_check(smuggled_array)
        .unwrap_err()
        .contains("raw integer transition arrays are forbidden"));

    // 4. Rejects passive integer IDs as a `case` domain
    let passive_cases = r#"
        model NoPassiveIds {
          port [a, b]
        }
        case bad_dom = [0, 1, 2, 3]
    "#;
    assert!(compile_and_check(passive_cases)
        .unwrap_err()
        .contains("not passive integer IDs"));

    // 5. Rejects 1-end idle collapse line(a, a) (NoIdleState)
    let idle_line = r#"
        model IdleCollapse {
          port [a, b]
        }
        line bad = line(a, a)
    "#;
    assert!(compile_and_check(idle_line)
        .unwrap_err()
        .contains("NoIdleState"));

    // 6. Rejects coincident algebraic direction ports [1, 2] and [2, 4] (bracket == 0)
    let coincident_dirs = r#"
        model CoincidentDirs {
          port [p = [1, 2], q = [2, 4]]
        }
        line bad = line(p, q)
    "#;
    assert!(compile_and_check(coincident_dirs)
        .unwrap_err()
        .contains("NoIdleState"));

    // 7. Rejects non-silent diagonal in compare D
    let bad_diag = r#"
        model BadDiag {
          port [a, b]
          compare = [[1, 0], [0, 0]]
        }
    "#;
    assert!(compile_and_check(bad_diag)
        .unwrap_err()
        .contains("invalid comparison table D"));

    // 8. Rejects asymmetric compare D
    let bad_sym = r#"
        model BadSym {
          port [a, b]
          compare = [[0, 1], [0, 0]]
        }
    "#;
    assert!(compile_and_check(bad_sym)
        .unwrap_err()
        .contains("invalid comparison table D"));

    // 9. Rejects implicit cast from generated Profile to boundary Port in line(...) or graph turn(...)
    let bad_cast = r#"
        model BadCast {
          port [A, B, C]
          compare([[A, C], [B, C]])
        }
        gen_q = other(A, B)
        bad_turn = turn(C, gen_q, compare)
    "#;
    assert!(compile_and_check(bad_cast)
        .unwrap_err()
        .contains("cannot implicitly cast Profile to Port"));
}
