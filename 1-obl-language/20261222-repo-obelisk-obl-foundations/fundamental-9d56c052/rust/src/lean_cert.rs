use crate::checker::CheckedEnv;
use crate::dictionary::{ForceVal, FormulaVal, IntPort, SignedWordVal};
use crate::engine::{
    DtmSpec, ExecutionReport, GateStep, LeanAlgCheck, LeanAlgExpr, LeanCaseDomain, LeanEndoStep,
    LeanProofPayload, LeanReadExpr,
};
use std::fmt::Write as _;
use std::path::Path;
use std::process::Command;

fn safe_ident(s: &str) -> String {
    s.chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '_' })
        .collect()
}

pub fn emit_lean_certificate(env: &CheckedEnv, report: &ExecutionReport) -> String {
    let mut out = String::new();
    let safe_model = safe_ident(&env.model_name);
    let _ = writeln!(out, "import ForceDictionary");
    let _ = writeln!(out, "import StandardComplexity");
    let _ = writeln!(out, "set_option autoImplicit false");
    let _ = writeln!(out, "namespace Cert_{safe_model}");
    let _ = writeln!(out, "open ObeliskFundamental\n");

    let mut theorem_names: Vec<String> = Vec::new();
    let d_n = env.d_rows.as_ref().map(|d| d.len()).unwrap_or(0);

    if let Some(d_rows) = &env.d_rows {
        let n = d_rows.len();
        if n > 0 {
            let mat_elems: Vec<String> = d_rows
                .iter()
                .map(|&r| {
                    let row_bits: Vec<&str> = (0..n)
                        .map(|j| if (r >> j) & 1 == 1 { "true" } else { "false" })
                        .collect();
                    format!("[{}]", row_bits.join(", "))
                })
                .collect();
            let _ = writeln!(
                out,
                "def modelDTable : List (List Bool) := [{}]",
                mat_elems.join(", ")
            );
            let _ = writeln!(
                out,
                "def modelD (i j : Fin {n}) : Bool := (modelDTable.getD i.1 []).getD j.1 false"
            );
            let _ = writeln!(
                out,
                "theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl\n"
            );
            theorem_names.push("modelD_valid".into());
        }
    }

    // Emit actual Lean algebraic terms for `other`, `turn`, `produce`, `braid`, `compare`, `word`, `enact`
    for chk in &report.alg_checks {
        match chk {
            LeanAlgCheck::Profile {
                name,
                expr,
                expected_answers,
            } if d_n > 0 => {
                let sname = safe_ident(name);
                let expr_lean = fmt_alg_expr(expr, d_n, 1);
                let _ = writeln!(out, "def alg_{sname} : Fin {d_n} → Bool := {expr_lean}");
                let exp_list = fmt_bool_list(expected_answers);
                let tname = format!("alg_{sname}_verified");
                let _ = writeln!(
                    out,
                    "theorem {tname} : List.ofFn (ObeliskDictionary.profileAt modelD alg_{sname}) = {exp_list} := by decide\n"
                );
                theorem_names.push(tname);
            }
            LeanAlgCheck::Tuple {
                name,
                expr,
                expected_head_answers,
            } if d_n > 0 => {
                let sname = safe_ident(name);
                let expr_lean = fmt_alg_expr(expr, d_n, 1);
                let _ = writeln!(
                    out,
                    "def alg_{sname} : List (Fin {d_n} → Bool) := {expr_lean}"
                );
                let exp_list = fmt_bool_list(expected_head_answers);
                let tname = format!("alg_{sname}_verified");
                let _ = writeln!(
                    out,
                    "theorem {tname} : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_{sname})) = {exp_list} := by decide\n"
                );
                theorem_names.push(tname);
            }
            LeanAlgCheck::Bit {
                name,
                expr,
                expected,
            } => {
                let sname = safe_ident(name);
                let expr_lean = fmt_alg_expr(expr, d_n, 1);
                let _ = writeln!(out, "def alg_{sname} : Bool := {expr_lean}");
                let exp_str = if *expected { "true" } else { "false" };
                let tname = format!("alg_{sname}_verified");
                let _ = writeln!(
                    out,
                    "theorem {tname} : alg_{sname} = {exp_str} := by decide\n"
                );
                theorem_names.push(tname);
            }
            LeanAlgCheck::Word {
                name,
                width,
                expr,
                expected,
            } => {
                let sname = safe_ident(name);
                let expr_lean = fmt_alg_expr(expr, d_n, *width);
                let _ = writeln!(
                    out,
                    "def alg_{sname} : ObeliskDictionary.SignedWord {width} := {expr_lean}"
                );
                let exp_word = fmt_expected_word(*width, expected);
                let tname = format!("alg_{sname}_verified");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ObeliskDictionary.SignedWord.eqWord alg_{sname} {exp_word} = true := by decide\n"
                );
                theorem_names.push(tname);
            }
            _ => {}
        }
    }

    // Emit declared active `case` domains so Lean 4.36.0 reduces endogenous readings & transforms natively
    for (cname, cdom) in &report.case_decls {
        let sc = safe_ident(cname);
        match cdom {
            LeanCaseDomain::Profiles(algs) if d_n > 0 => {
                let elems: Vec<String> = algs.iter().map(|e| fmt_alg_expr(e, d_n, 1)).collect();
                let _ = writeln!(
                    out,
                    "def case_{sc} : List (Fin {d_n} → Bool) := [{}]\n",
                    elems.join(", ")
                );
            }
            LeanCaseDomain::Tuples(algs) if d_n > 0 => {
                let elems: Vec<String> = algs.iter().map(|e| fmt_alg_expr(e, d_n, 1)).collect();
                let _ = writeln!(
                    out,
                    "def case_{sc} : List (List (Fin {d_n} → Bool)) := [{}]\n",
                    elems.join(", ")
                );
            }
            LeanCaseDomain::Lines(pairs) => {
                let elems: Vec<String> = pairs
                    .iter()
                    .map(|&(p, q)| format!("⟨{p}, {q}, by decide⟩"))
                    .collect();
                let _ = writeln!(
                    out,
                    "def case_{sc} : List ObeliskDictionary.LineVal := [{}]\n",
                    elems.join(", ")
                );
            }
            LeanCaseDomain::Words(w, algs) => {
                let elems: Vec<String> = algs.iter().map(|e| fmt_alg_expr(e, d_n, *w)).collect();
                let _ = writeln!(
                    out,
                    "def case_{sc} : List (ObeliskDictionary.SignedWord {w}) := [{}]\n",
                    elems.join(", ")
                );
            }
            _ => {}
        }
    }

    // Emit endogenous `compare` readings, `other`/`change` combinations, & `compile` Nerode quotients
    for (rname, rexpr) in &report.read_decls {
        let sr = safe_ident(rname);
        let rlean = fmt_read_expr(rexpr, d_n);
        let _ = writeln!(out, "def read_{sr} : List Nat := {rlean}\n");
    }

    for j in &report.judgments {
        if !j.satisfied {
            continue;
        }
        let idx = j.index;
        match &j.lean_payload {
            LeanProofPayload::CoversProved {
                domain,
                r,
                r_expr,
                q,
                q_expr,
            } if *domain > 0 => {
                emit_read_or_nat_fn(&mut out, &format!("r_{idx}"), *domain, r, r_expr, d_n);
                emit_read_or_nat_fn(&mut out, &format!("q_{idx}"), *domain, q, q_expr, d_n);
                let tname = format!("j_{idx}_covers_proved");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ObeliskUnified.Covers r_{idx} q_{idx} := (fibre_iff r_{idx} q_{idx}).mp (checkFibre_sound rfl)\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::CoversRefuted {
                domain,
                r,
                r_expr,
                q,
                q_expr,
                left,
                right,
            } if *domain > 0 => {
                emit_read_or_nat_fn(&mut out, &format!("r_{idx}"), *domain, r, r_expr, d_n);
                emit_read_or_nat_fn(&mut out, &format!("q_{idx}"), *domain, q, q_expr, d_n);
                let tname = format!("j_{idx}_covers_refuted");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ¬ ObeliskUnified.Covers r_{idx} q_{idx} := fun h =>"
                );
                let _ = writeln!(
                    out,
                    "  collision_refutes (x := (⟨{left}, by decide⟩ : Fin {domain})) (y := (⟨{right}, by decide⟩ : Fin {domain})) rfl (by decide) ((fibre_iff r_{idx} q_{idx}).mpr h)\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::ForceChecked {
                domain,
                w_vec,
                w_expr,
                fibre,
                q_vec,
                q_expr,
                outcome,
            } if *domain > 0 => {
                emit_read_or_nat_fn(&mut out, &format!("fw_{idx}"), *domain, w_vec, w_expr, d_n);
                emit_read_or_bool_fn(&mut out, &format!("fq_{idx}"), *domain, q_vec, q_expr, d_n);
                let expected = format_force_val(*outcome);
                let tname = format!("j_{idx}_force_checked");
                if matches!(outcome, ForceVal::Infeasible) {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ObeliskDictionary.evalForce fw_{idx} {fibre} fq_{idx} = {expected} ∧ (∀ i : Fin {domain}, fw_{idx} i ≠ {fibre}) :="
                    );
                    let _ = writeln!(
                        out,
                        "  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_{idx} {fibre} fq_{idx}).mp (by decide)⟩\n"
                    );
                } else {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ObeliskDictionary.evalForce fw_{idx} {fibre} fq_{idx} = {expected} := by decide\n"
                    );
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::SwitchChecked {
                n_vars,
                clauses,
                outcome,
            } => {
                let fmt_lit = |lit: i32| -> String {
                    let var = (lit.unsigned_abs() as usize) - 1;
                    let neg = if lit < 0 { "true" } else { "false" };
                    format!("({var}, {neg})")
                };
                let cl_strs: Vec<String> = clauses
                    .iter()
                    .map(|c| {
                        format!(
                            "({}, ({}, {}))",
                            fmt_lit(c[0]),
                            fmt_lit(c[1]),
                            fmt_lit(c[2])
                        )
                    })
                    .collect();
                let _ = writeln!(
                    out,
                    "def sw_clauses_{idx} : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool)) := [{}]",
                    cl_strs.join(", ")
                );
                let expected = format_force_val(*outcome);
                let tname = format!("j_{idx}_switch_checked");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ObeliskDictionary.evalSwitch {n_vars} sw_clauses_{idx} = {expected} := by decide\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::PerpChecked {
                domain,
                packed_reads,
                reads_expr,
                twin_pair,
            } if *domain > 0 => {
                emit_read_or_nat_fn(
                    &mut out,
                    &format!("pr_{idx}"),
                    *domain,
                    packed_reads,
                    reads_expr,
                    d_n,
                );
                let _ = writeln!(out, "def pid_{idx} (i : Fin {domain}) : Nat := i.1");
                let tname = format!("j_{idx}_perp_checked");
                match twin_pair {
                    None => {
                        let _ = writeln!(
                            out,
                            "theorem {tname} : ObeliskUnified.Covers pr_{idx} pid_{idx} := (fibre_iff pr_{idx} pid_{idx}).mp (checkFibre_sound rfl)\n"
                        );
                    }
                    Some((u, v)) => {
                        let _ = writeln!(
                            out,
                            "theorem {tname} : ¬ ObeliskUnified.Covers pr_{idx} pid_{idx} := fun h =>"
                        );
                        let _ = writeln!(
                            out,
                            "  collision_refutes (x := (⟨{u}, by decide⟩ : Fin {domain})) (y := (⟨{v}, by decide⟩ : Fin {domain})) rfl (by decide) ((fibre_iff pr_{idx} pid_{idx}).mpr h)\n"
                        );
                    }
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::CancelChecked {
                domain,
                bank_masks,
                subset,
                in_dual,
            } if *domain > 0 => {
                for (bi, &m) in bank_masks.iter().enumerate() {
                    emit_bool_mask_fn(&mut out, &format!("cq_{idx}_{bi}"), *domain, m);
                }
                let sub_elems: Vec<String> = subset
                    .iter()
                    .map(|&i| format!("(⟨{i}, by decide⟩ : Fin {domain})"))
                    .collect();
                let _ = writeln!(
                    out,
                    "def csub_{idx} : List (Fin {domain}) := [{}]",
                    sub_elems.join(", ")
                );
                let tname = format!("j_{idx}_cancel_checked");
                let mut clauses: Vec<String> = vec![format!(
                    "(2 ≤ csub_{idx}.length ∧ csub_{idx}.length % 2 = 0)"
                )];
                for bi in 0..bank_masks.len() {
                    clauses.push(format!("cancels csub_{idx} cq_{idx}_{bi} = false"));
                }
                let prop = clauses.join(" ∧ ");
                if *in_dual {
                    let _ = writeln!(out, "theorem {tname} : {prop} := by decide\n");
                } else {
                    let _ = writeln!(out, "theorem {tname} : ¬ ({prop}) := by decide\n");
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::DeriveProved {
                domain,
                k_reads,
                reads_mat,
                col_exprs,
                target,
                target_expr,
                formula,
            } if *domain > 0 => {
                emit_reads_mat(&mut out, idx, *domain, *k_reads, reads_mat, col_exprs, d_n);
                emit_read_or_bool_fn(
                    &mut out,
                    &format!("dtgt_{idx}"),
                    *domain,
                    target,
                    target_expr,
                    d_n,
                );
                let f_lean = format_formula_lean(formula, *k_reads);
                let _ = writeln!(
                    out,
                    "def dform_{idx} : ObeliskDictionary.Formula {k_reads} := {f_lean}"
                );
                let tname = format!("j_{idx}_derive_proved");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ∀ x : Fin {domain}, dform_{idx}.eval (dreads_{idx} x) = dtgt_{idx} x := by decide\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::DeriveRefuted {
                domain,
                k_reads,
                reads_mat,
                col_exprs,
                target,
                target_expr,
                left,
                right,
            } if *domain > 0 => {
                emit_reads_mat(&mut out, idx, *domain, *k_reads, reads_mat, col_exprs, d_n);
                emit_read_or_bool_fn(
                    &mut out,
                    &format!("dtgt_{idx}"),
                    *domain,
                    target,
                    target_expr,
                    d_n,
                );
                let tname = format!("j_{idx}_derive_refuted");
                let _ = writeln!(
                    out,
                    "theorem {tname} : (∀ r : Fin {k_reads}, dreads_{idx} ⟨{left}, by decide⟩ r = dreads_{idx} ⟨{right}, by decide⟩ r) ∧ dtgt_{idx} ⟨{left}, by decide⟩ ≠ dtgt_{idx} ⟨{right}, by decide⟩ := by decide\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::WitnessChecked {
                c_ports,
                a_ports,
                b_ports,
                sq,
                on_shared_port,
                ..
            } => {
                let fmt_exc = |p: (IntPort, IntPort)| -> String {
                    format!(
                        "⟨⟨({} : Int), ({} : Int)⟩, ⟨({} : Int), ({} : Int)⟩⟩",
                        p.0.u, p.0.v, p.1.u, p.1.v
                    )
                };
                let _ = writeln!(
                    out,
                    "def excC_{idx} : Obelisk.ExteriorField.Excitation Int := {}",
                    fmt_exc(*c_ports)
                );
                let _ = writeln!(
                    out,
                    "def excA_{idx} : Obelisk.ExteriorField.Excitation Int := {}",
                    fmt_exc(*a_ports)
                );
                let _ = writeln!(
                    out,
                    "def excB_{idx} : Obelisk.ExteriorField.Excitation Int := {}",
                    fmt_exc(*b_ports)
                );
                let tname = format!("j_{idx}_witness_checked");
                if *on_shared_port {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_{idx}) (Obelisk.Games.comm (Obelisk.Games.el excA_{idx}) (Obelisk.Games.el excB_{idx}))) = 0 := by decide\n"
                    );
                } else {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_{idx}) (Obelisk.Games.comm (Obelisk.Games.el excA_{idx}) (Obelisk.Games.el excB_{idx}))) = ({sq} : Int) ∧ (0 : Int) < ({sq} : Int) := by decide\n"
                    );
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::ComposeChecked {
                p_id,
                q1_id,
                q2_id,
                r_id,
                coords,
                valid,
            } => {
                let tname = format!("j_{idx}_compose_checked");
                if *valid {
                    if let Some((pc, qc, rc)) = coords {
                        let _ = writeln!(
                            out,
                            "def cp_{idx} : Obelisk.ExteriorField.Port Int := ⟨{}, {}⟩",
                            pc.u, pc.v
                        );
                        let _ = writeln!(
                            out,
                            "def cq_{idx} : Obelisk.ExteriorField.Port Int := ⟨{}, {}⟩",
                            qc.u, qc.v
                        );
                        let _ = writeln!(
                            out,
                            "def cr_{idx} : Obelisk.ExteriorField.Port Int := ⟨{}, {}⟩",
                            rc.u, rc.v
                        );
                        let _ = writeln!(
                            out,
                            "theorem {tname} : (ObeliskDictionary.mkLine {p_id} {r_id}).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_{idx} cr_{idx} * (Obelisk.ExteriorField.form ⟨cp_{idx}, cq_{idx}⟩ w * Obelisk.ExteriorField.form ⟨cq_{idx}, cr_{idx}⟩ w) = Obelisk.SharedPorts.cross ⟨cp_{idx}, cq_{idx}⟩ ⟨cq_{idx}, cr_{idx}⟩ w * Obelisk.ExteriorField.form ⟨cp_{idx}, cr_{idx}⟩ w) :="
                        );
                        let _ = writeln!(
                            out,
                            "  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_{idx} cq_{idx} cr_{idx}⟩\n"
                        );
                    } else {
                        let _ = writeln!(
                            out,
                            "theorem {tname} : (ObeliskDictionary.mkLine {p_id} {r_id}).isSome = true := by decide\n"
                        );
                    }
                } else if q1_id != q2_id {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ({q1_id} : Nat) ≠ {q2_id} := by decide\n"
                    );
                } else {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : (ObeliskDictionary.mkLine {p_id} {r_id}).isSome = false := by decide\n"
                    );
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::CompileChecked {
                domain,
                class_of,
                cls_expr,
                view,
                view_expr,
                transitions,
                endo_steps,
                expected_classes,
                actual_classes,
                matched,
            } if *domain > 0 => {
                let tname = format!("j_{idx}_compile_checked");
                if *matched {
                    emit_read_or_nat_fn(
                        &mut out,
                        &format!("ccls_{idx}"),
                        *domain,
                        class_of,
                        cls_expr,
                        d_n,
                    );
                    emit_read_or_nat_fn(
                        &mut out,
                        &format!("cview_{idx}"),
                        *domain,
                        view,
                        view_expr,
                        d_n,
                    );
                    if transitions.is_empty() {
                        let _ = writeln!(
                            out,
                            "theorem {tname} : ObeliskDictionary.countDistinctNat ccls_{idx}_list = {expected_classes} ∧ ObeliskUnified.Covers ccls_{idx} cview_{idx} := ⟨by decide, (fibre_iff ccls_{idx} cview_{idx}).mp (checkFibre_sound rfl)⟩\n"
                        );
                    } else {
                        let actions = transitions.len();
                        let mut dom_tr = vec![vec![0usize; actions]; *domain];
                        for s in 0..*domain {
                            let c = class_of[s] as usize;
                            for a in 0..actions {
                                let tgt_c = transitions[a][c];
                                let rep = class_of
                                    .iter()
                                    .position(|&x| x as usize == tgt_c)
                                    .unwrap_or(0);
                                dom_tr[s][a] = rep;
                            }
                        }
                        let en = vec![vec![true; actions]; *domain];
                        let labs: Vec<usize> = (0..actions).collect();
                        emit_machine(
                            &mut out,
                            &format!("cm_{idx}"),
                            *domain,
                            actions,
                            &dom_tr,
                            &en,
                            class_of,
                            cls_expr,
                            endo_steps,
                            &labs,
                            d_n,
                        );
                        let _ = writeln!(
                            out,
                            "theorem {tname} : ObeliskDictionary.countDistinctNat ccls_{idx}_list = {expected_classes} ∧ ObeliskUnified.Covers ccls_{idx} cview_{idx} ∧ Reusable mach_cm_{idx} rec_cm_{idx} lab_cm_{idx} :="
                        );
                        let _ = writeln!(
                            out,
                            "  ⟨by decide, ⟨(fibre_iff ccls_{idx} cview_{idx}).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩\n"
                        );
                    }
                } else if cls_expr.is_some() {
                    emit_read_or_nat_fn(
                        &mut out,
                        &format!("ccls_{idx}"),
                        *domain,
                        class_of,
                        cls_expr,
                        d_n,
                    );
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ObeliskDictionary.countDistinctNat ccls_{idx}_list ≠ {expected_classes} := by decide\n"
                    );
                } else {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : ({actual_classes} : Nat) ≠ {expected_classes} := by decide\n"
                    );
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::ReuseProved {
                states,
                actions,
                transitions,
                enabled,
                r,
                r_expr,
                endo_steps,
                labels,
            } if *states > 0 && *actions > 0 => {
                let tag = format!("{idx}");
                emit_machine(
                    &mut out,
                    &tag,
                    *states,
                    *actions,
                    transitions,
                    enabled,
                    r,
                    r_expr,
                    endo_steps,
                    labels,
                    d_n,
                );
                let tname = format!("j_{idx}_reuse_proved");
                let _ = writeln!(
                    out,
                    "theorem {tname} : Reusable mach_{idx} rec_{idx} lab_{idx} := checkReusable_sound rfl\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::ReuseRefuted {
                states,
                actions,
                transitions,
                enabled,
                r,
                r_expr,
                endo_steps,
                labels,
                s,
                t,
                a,
                b,
            } if *states > 0 && *actions > 0 => {
                let tag = format!("{idx}");
                emit_machine(
                    &mut out,
                    &tag,
                    *states,
                    *actions,
                    transitions,
                    enabled,
                    r,
                    r_expr,
                    endo_steps,
                    labels,
                    d_n,
                );
                let tname = format!("j_{idx}_reuse_refuted");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ¬ Reusable mach_{idx} rec_{idx} lab_{idx} :="
                );
                let _ = writeln!(
                    out,
                    "  reusable_not_of_witness ⟨{s}, by decide⟩ ⟨{t}, by decide⟩ ⟨{a}, by decide⟩ ⟨{b}, by decide⟩ rfl rfl rfl\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::ReversibleProved {
                domain,
                actions,
                w_vec,
                w_expr,
                view_vec,
                view_expr,
                transforms,
                endo_steps,
            } if *domain > 0 && *actions > 0 => {
                emit_reversible_defs(
                    &mut out, idx, *domain, *actions, w_vec, w_expr, view_vec, view_expr,
                    transforms, endo_steps, d_n,
                );
                let tname = format!("j_{idx}_reversible_proved");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ObeliskUnified.Covers rw_{idx} (ObeliskUnified.futureView rstep_{idx} rview_{idx}) ∧ (∀ act x y, ObeliskUnified.Covers rw_{idx} (fun h => rw_{idx} (rstep_{idx} h act)) ∧ (rw_{idx} (rstep_{idx} x act) = rw_{idx} (rstep_{idx} y act) → rw_{idx} x = rw_{idx} y)) :="
                );
                let _ = writeln!(
                    out,
                    "  (ObeliskUnified.zero_record_reversible_iff rstep_{idx} rview_{idx} rw_{idx}).mpr (by unfold ObeliskUnified.Covers; decide)\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::ReversibleRefuted {
                domain,
                actions,
                w_vec,
                w_expr,
                view_vec,
                view_expr,
                transforms,
                endo_steps,
                collision: _,
            } if *domain > 0 && *actions > 0 => {
                emit_reversible_defs(
                    &mut out, idx, *domain, *actions, w_vec, w_expr, view_vec, view_expr,
                    transforms, endo_steps, d_n,
                );
                let tname = format!("j_{idx}_reversible_refuted");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ¬ (ObeliskUnified.Covers rw_{idx} rview_{idx} ∧ ∀ act x y, rw_{idx} x = rw_{idx} y ↔ rw_{idx} (rstep_{idx} x act) = rw_{idx} (rstep_{idx} y act)) := by"
                );
                let _ = writeln!(out, "  unfold ObeliskUnified.Covers; decide\n");
                theorem_names.push(tname);
            }
            LeanProofPayload::BuildProved {
                domain,
                bank,
                targets,
                gates,
                target_exprs,
            } if *domain > 0 => {
                emit_build_proved(
                    &mut out,
                    idx,
                    *domain,
                    bank,
                    targets,
                    gates,
                    target_exprs,
                    &mut theorem_names,
                );
            }
            LeanProofPayload::BuildRefutedZero {
                domain,
                bank,
                failing_target,
                cancel_subset,
            } if *domain > 0 => {
                emit_build_refuted_zero(
                    &mut out,
                    idx,
                    *domain,
                    bank,
                    *failing_target,
                    cancel_subset,
                    &mut theorem_names,
                );
            }
            LeanProofPayload::BuildRefutedOne {
                domain,
                bank,
                targets,
            } if *domain > 0 => {
                emit_one_gate_obstruction(
                    &mut out,
                    idx,
                    *domain,
                    bank,
                    targets,
                    &mut theorem_names,
                    "build1_refuted",
                );
            }
            LeanProofPayload::EncodeProved {
                domain,
                bank,
                panel,
                target,
                gates,
                panel_exprs,
            } if *domain > 0 => {
                emit_build_proved(
                    &mut out,
                    idx,
                    *domain,
                    bank,
                    panel,
                    gates,
                    panel_exprs,
                    &mut theorem_names,
                );
                let mut packed_panel = vec![0u64; *domain];
                for i in 0..*domain {
                    let mut code = 0u64;
                    for (pi, &pm) in panel.iter().enumerate() {
                        code |= ((pm >> i) & 1) << pi;
                    }
                    packed_panel[i] = code;
                }
                let tgt_vec: Vec<u64> = (0..*domain).map(|i| (target >> i) & 1).collect();
                emit_nat_fn(&mut out, &format!("epanel_{idx}"), *domain, &packed_panel);
                emit_nat_fn(&mut out, &format!("etgt_{idx}"), *domain, &tgt_vec);
                let tname = format!("j_{idx}_encode_covers");
                let _ = writeln!(
                    out,
                    "theorem {tname} : ObeliskUnified.Covers epanel_{idx} etgt_{idx} := (fibre_iff epanel_{idx} etgt_{idx}).mp (checkFibre_sound rfl)\n"
                );
                theorem_names.push(tname);
            }
            LeanProofPayload::EncodeRefutedOneOne {
                domain,
                bank,
                target,
            } if *domain > 0 => {
                emit_one_gate_obstruction(
                    &mut out,
                    idx,
                    *domain,
                    bank,
                    &[*target],
                    &mut theorem_names,
                    "encode_w1_b1_refuted",
                );
            }
            LeanProofPayload::DecideChecked {
                dtm,
                tests,
                all_pass,
                failing_idx,
            } => {
                let tname = format!("j_{idx}_decide_checked");
                if *all_pass && dtm.is_canonical_parity_dtm() {
                    let mut conjuncts = vec![
                        "ObeliskStandardComplexity.parityDTM.decidesInTime (ObeliskStandardComplexity.polyBound 2 1) ObeliskStandardComplexity.evenOnes".to_string(),
                        "ObeliskStandardComplexity.evenOnes ∈ ObeliskStandardComplexity.ClassP".to_string(),
                    ];
                    for (bits, exp) in tests {
                        let b_str = fmt_bool_list(bits);
                        let exp_str = if *exp { "true" } else { "false" };
                        conjuncts.push(format!(
                            "ObeliskStandardComplexity.evenOnes {b_str} = {exp_str}"
                        ));
                    }
                    let _ = writeln!(out, "theorem {tname} : {} :=", conjuncts.join(" ∧ "));
                    let mut proofs = vec![
                        "ObeliskStandardComplexity.parityDTM_decides_evenOnes".to_string(),
                        "ObeliskStandardComplexity.evenOnes_in_ClassP".to_string(),
                    ];
                    for _ in tests {
                        proofs.push("by decide".to_string());
                    }
                    // Nest right-associated pairs `⟨p0, ⟨p1, ...⟩⟩`
                    let mut rhs = proofs.pop().unwrap();
                    while let Some(prev) = proofs.pop() {
                        rhs = format!("⟨{prev}, {rhs}⟩");
                    }
                    let _ = writeln!(out, "  {rhs}\n");
                } else {
                    emit_dtm(&mut out, &format!("dtm_{idx}"), dtm);
                    if *all_pass {
                        let mut conjuncts = Vec::with_capacity(tests.len());
                        for (bits, exp) in tests {
                            let b_str = fmt_bool_list(bits);
                            let exp_str = if *exp { "true" } else { "false" };
                            let steps =
                                crate::engine::poly_bound(dtm.bound_c, dtm.bound_k, bits.len());
                            conjuncts.push(format!(
                                "(dtm_{idx}.isHalted {b_str} [] (dtm_{idx}.runSteps {b_str} [] {steps}) = true ∧ dtm_{idx}.acceptsAt {b_str} [] {steps} = {exp_str})"
                            ));
                        }
                        let prop = if conjuncts.is_empty() {
                            "True".into()
                        } else {
                            conjuncts.join(" ∧ ")
                        };
                        let _ = writeln!(out, "theorem {tname} : {prop} := by decide\n");
                    } else if let Some(fi) = failing_idx {
                        let (bits, exp) = &tests[*fi];
                        let b_str = fmt_bool_list(bits);
                        let exp_str = if *exp { "true" } else { "false" };
                        let steps = crate::engine::poly_bound(dtm.bound_c, dtm.bound_k, bits.len());
                        let _ = writeln!(
                            out,
                            "theorem {tname} : dtm_{idx}.acceptsAt {b_str} [] {steps} ≠ {exp_str} := by decide\n"
                        );
                    }
                }
                theorem_names.push(tname);
            }
            LeanProofPayload::PerpInfChecked {
                is_nonuniform_barrier,
                dtm,
                pairs,
                threshold,
                eventual_blind,
            } => {
                let tname = format!("j_{idx}_perp_inf_checked");
                if *is_nonuniform_barrier {
                    let _ = writeln!(
                        out,
                        "theorem {tname} : (¬ ∃ panel : Nat → List ↥ObeliskStandardComplexity.NonuniformZeroGate, Asymptotic.Exhausts panel) ∧ (¬ ∃ panel : Nat → List ↥ObeliskStandardComplexity.ClassPpoly, Asymptotic.Exhausts panel) :="
                    );
                    let _ = writeln!(
                        out,
                        "  ⟨ObeliskStandardComplexity.nonuniform_zero_gate_not_exhaustible, ObeliskStandardComplexity.ClassPpoly_not_exhaustible⟩\n"
                    );
                    theorem_names.push(tname);
                } else if let Some(d_spec) = dtm {
                    if *eventual_blind && d_spec.is_canonical_parity_dtm() {
                        // Universal `∀ n ≥ threshold` asymptotic orthogonality (`∃ N, ∀ n ≥ N`) over ALL `ℕ`!
                        let pair_strs: Vec<String> = pairs
                            .iter()
                            .map(|(x, y)| format!("({}, {})", fmt_bool_list(x), fmt_bool_list(y)))
                            .collect();
                        let _ = writeln!(
                            out,
                            "def pref_{idx} : List (ObeliskStandardComplexity.BitString × ObeliskStandardComplexity.BitString) := [{}]",
                            pair_strs.join(", ")
                        );
                        let _ = writeln!(
                            out,
                            "theorem {tname} : Asymptotic.orth ObeliskStandardComplexity.evenOnes (ObeliskStandardComplexity.padEvenPairs pref_{idx}) ∧ (Asymptotic.double ObeliskStandardComplexity.ClassP = ObeliskStandardComplexity.ClassP) :="
                        );
                        let _ = writeln!(
                            out,
                            "  ⟨ObeliskStandardComplexity.evenOnes_orth_padEvenPairs pref_{idx} {threshold} (by decide), ObeliskStandardComplexity.ClassP_eq_double_annihilator⟩\n"
                        );
                    } else {
                        emit_dtm(&mut out, &format!("pdtm_{idx}"), d_spec);
                        let mut checks = Vec::new();
                        for (n, (x_n, y_n)) in pairs.iter().enumerate() {
                            if n < *threshold {
                                continue;
                            }
                            let sx = crate::engine::poly_bound(
                                d_spec.bound_c,
                                d_spec.bound_k,
                                x_n.len(),
                            );
                            let sy = crate::engine::poly_bound(
                                d_spec.bound_c,
                                d_spec.bound_k,
                                y_n.len(),
                            );
                            let xs = fmt_bool_list(x_n);
                            let ys = fmt_bool_list(y_n);
                            checks.push(format!(
                                "pdtm_{idx}.acceptsAt {xs} [] {sx} = pdtm_{idx}.acceptsAt {ys} [] {sy}"
                            ));
                        }
                        let stage_prop = if checks.is_empty() {
                            "True".into()
                        } else {
                            checks.join(" ∧ ")
                        };
                        if *eventual_blind {
                            let _ = writeln!(
                                out,
                                "theorem {tname} : ({stage_prop}) ∧ (Asymptotic.double ObeliskStandardComplexity.ClassP = ObeliskStandardComplexity.ClassP) :="
                            );
                            let _ = writeln!(
                                out,
                                "  ⟨by decide, ObeliskStandardComplexity.ClassP_eq_double_annihilator⟩\n"
                            );
                        } else {
                            let _ =
                                writeln!(out, "theorem {tname} : ¬ ({stage_prop}) := by decide\n");
                        }
                    }
                    theorem_names.push(tname);
                }
            }
            _ => {}
        }
    }

    if theorem_names.is_empty() {
        let _ = writeln!(out, "theorem inhabited_cert : True := trivial");
        theorem_names.push("inhabited_cert".into());
    }

    for name in &theorem_names {
        let _ = writeln!(out, "#print axioms {name}");
    }
    let _ = writeln!(out, "end Cert_{safe_model}");
    out
}

fn fmt_alg_as_profile(e: &LeanAlgExpr, d_n: usize, w: usize) -> String {
    match e {
        LeanAlgExpr::TupleLit(_) | LeanAlgExpr::TupleRef(_) | LeanAlgExpr::TupleBraid(_, _) => {
            format!(
                "(ObeliskDictionary.headProfile {})",
                fmt_alg_expr(e, d_n, w)
            )
        }
        _ => fmt_alg_expr(e, d_n, w),
    }
}

fn fmt_alg_expr(e: &LeanAlgExpr, d_n: usize, word_width: usize) -> String {
    match e {
        LeanAlgExpr::ProfileAtom(i) => {
            format!("(ObeliskDictionary.atomProfile (⟨{i}, by decide⟩ : Fin {d_n}))")
        }
        LeanAlgExpr::ProfileRef(name)
        | LeanAlgExpr::TupleRef(name)
        | LeanAlgExpr::BitRef(name)
        | LeanAlgExpr::WordRef(name) => format!("alg_{}", safe_ident(name)),
        LeanAlgExpr::ProfileOther(a, b) => format!(
            "(ObeliskDictionary.otherProfile {} {})",
            fmt_alg_expr(a, d_n, word_width),
            fmt_alg_expr(b, d_n, word_width)
        ),
        LeanAlgExpr::ProfileTurn(a, b) => format!(
            "(ObeliskDictionary.turnProfile modelD {} {})",
            fmt_alg_expr(a, d_n, word_width),
            fmt_alg_expr(b, d_n, word_width)
        ),
        LeanAlgExpr::ProfileProduce(a, b) => format!(
            "(ObeliskDictionary.produceProfile modelD {} {})",
            fmt_alg_expr(a, d_n, word_width),
            fmt_alg_expr(b, d_n, word_width)
        ),
        LeanAlgExpr::TupleLit(items) => {
            let parts: Vec<String> = items
                .iter()
                .map(|it| fmt_alg_expr(it, d_n, word_width))
                .collect();
            format!("[{}]", parts.join(", "))
        }
        LeanAlgExpr::TupleBraid(base, steps) => {
            let st: Vec<String> = steps.iter().map(|s| s.to_string()).collect();
            format!(
                "(ObeliskDictionary.braidWord modelD {} [{}])",
                fmt_alg_expr(base, d_n, word_width),
                st.join(", ")
            )
        }
        LeanAlgExpr::BitConst(b) => if *b { "true" } else { "false" }.into(),
        LeanAlgExpr::BitCompare(a, b) => format!(
            "(ObeliskDictionary.pairD modelD {} {})",
            fmt_alg_as_profile(a, d_n, word_width),
            fmt_alg_as_profile(b, d_n, word_width)
        ),
        LeanAlgExpr::BitWordSign(w) => format!(
            "(ObeliskDictionary.SignedWord.signBit {})",
            fmt_alg_expr(w, d_n, word_width)
        ),
        LeanAlgExpr::WordLit(toks, extra_phase) => {
            let w = toks.len();
            let tok_list: Vec<String> = toks
                .iter()
                .map(|ch| format!("ObeliskDictionary.WordToken.{ch}"))
                .collect();
            let base = format!(
                "(ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin {w}) => ([{}] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))",
                tok_list.join(", ")
            );
            if *extra_phase == 0 {
                base
            } else {
                format!(
                    "(ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨{extra_phase}, by decide⟩⟩ : ObeliskDictionary.SignedWord {w}) {base})"
                )
            }
        }
        LeanAlgExpr::WordMul(a, b) => format!(
            "(ObeliskDictionary.SignedWord.mul {} {})",
            fmt_alg_expr(a, d_n, word_width),
            fmt_alg_expr(b, d_n, word_width)
        ),
        LeanAlgExpr::WordDual(w) => format!(
            "(ObeliskDictionary.SignedWord.dual {})",
            fmt_alg_expr(w, d_n, word_width)
        ),
        LeanAlgExpr::WordInv(w) => format!(
            "(ObeliskDictionary.SignedWord.inv {})",
            fmt_alg_expr(w, d_n, word_width)
        ),
    }
}

fn fmt_expected_word(width: usize, w: &SignedWordVal) -> String {
    let xs = fmt_bool_list(&w.x);
    let zs = fmt_bool_list(&w.z);
    let p = w.phase;
    format!(
        "(⟨fun (i : Fin {width}) => ({xs} : List Bool).getD i.1 false, fun (i : Fin {width}) => ({zs} : List Bool).getD i.1 false, ⟨{p}, by decide⟩⟩ : ObeliskDictionary.SignedWord {width})"
    )
}

fn fmt_endo_step_idx(step: &LeanEndoStep, s_nat: &str, d_n: usize) -> String {
    match step {
        LeanEndoStep::TurnProfile { case_name, actor } => {
            let sc = safe_ident(case_name);
            let act = fmt_alg_expr(actor, d_n, 1);
            format!(
                "(ObeliskDictionary.findProfileIdx modelD case_{sc} (ObeliskDictionary.turnProfile modelD {act} (case_{sc}.getD {s_nat} (fun (_ : Fin {d_n}) => false))))"
            )
        }
        LeanEndoStep::ProduceProfile { case_name, actor } => {
            let sc = safe_ident(case_name);
            let act = fmt_alg_expr(actor, d_n, 1);
            format!(
                "(ObeliskDictionary.findProfileIdx modelD case_{sc} (ObeliskDictionary.produceProfile modelD {act} (case_{sc}.getD {s_nat} (fun (_ : Fin {d_n}) => false))))"
            )
        }
        LeanEndoStep::BraidTuple { case_name, steps } => {
            let sc = safe_ident(case_name);
            let st: Vec<String> = steps.iter().map(|x| x.to_string()).collect();
            format!(
                "(ObeliskDictionary.findTupleIdx modelD case_{sc} (ObeliskDictionary.braidWord modelD (case_{sc}.getD {s_nat} []) [{}]))",
                st.join(", ")
            )
        }
        LeanEndoStep::ComposeLine {
            case_name,
            rhs_p,
            rhs_q,
        } => {
            let sc = safe_ident(case_name);
            format!(
                "(ObeliskDictionary.composeLineIdx case_{sc} {s_nat} (⟨{rhs_p}, {rhs_q}, by decide⟩ : ObeliskDictionary.LineVal)).1"
            )
        }
        LeanEndoStep::EnactWordDual { case_name, width } => {
            let sc = safe_ident(case_name);
            format!(
                "(ObeliskDictionary.findWordIdx case_{sc} (ObeliskDictionary.SignedWord.dual (case_{sc}.getD {s_nat} (ObeliskDictionary.SignedWord.one {width}))))"
            )
        }
        LeanEndoStep::EnactWordInv { case_name, width } => {
            let sc = safe_ident(case_name);
            format!(
                "(ObeliskDictionary.findWordIdx case_{sc} (ObeliskDictionary.SignedWord.inv (case_{sc}.getD {s_nat} (ObeliskDictionary.SignedWord.one {width}))))"
            )
        }
        LeanEndoStep::EnactWordMul {
            case_name,
            width,
            rhs,
        } => {
            let sc = safe_ident(case_name);
            let rhs_lean = fmt_alg_expr(rhs, d_n, *width);
            format!(
                "(ObeliskDictionary.findWordIdx case_{sc} (ObeliskDictionary.SignedWord.mul (case_{sc}.getD {s_nat} (ObeliskDictionary.SignedWord.one {width})) {rhs_lean}))"
            )
        }
    }
}

fn fmt_endo_step_enabled(step: &LeanEndoStep, s_nat: &str) -> String {
    match step {
        LeanEndoStep::ComposeLine {
            case_name,
            rhs_p,
            rhs_q,
        } => {
            let sc = safe_ident(case_name);
            format!(
                "(ObeliskDictionary.composeLineIdx case_{sc} {s_nat} (⟨{rhs_p}, {rhs_q}, by decide⟩ : ObeliskDictionary.LineVal)).2"
            )
        }
        _ => "true".into(),
    }
}

fn fmt_read_expr(e: &LeanReadExpr, d_n: usize) -> String {
    match e {
        LeanReadExpr::Ref(name) => format!("read_{}", safe_ident(name)),
        LeanReadExpr::BitList(bit_names) => {
            let exprs: Vec<String> = bit_names
                .iter()
                .map(|bn| format!("(if alg_{} then 1 else 0)", safe_ident(bn)))
                .collect();
            format!("[{}]", exprs.join(", "))
        }
        LeanReadExpr::ProfileProbe(p) => format!(
            "(ObeliskDictionary.profileToNatList modelD {})",
            fmt_alg_expr(p, d_n, 1)
        ),
        LeanReadExpr::CompareProfiles { probe, case_name } => format!(
            "(ObeliskDictionary.compareProfileCases modelD {} case_{})",
            fmt_alg_expr(probe, d_n, 1),
            safe_ident(case_name)
        ),
        LeanReadExpr::CompareLinePort { port_id, case_name } => format!(
            "(ObeliskDictionary.compareLinePortCases {port_id} case_{})",
            safe_ident(case_name)
        ),
        LeanReadExpr::Other(a, b) => format!(
            "(ObeliskDictionary.otherNatLists {} {})",
            fmt_read_expr(a, d_n),
            fmt_read_expr(b, d_n)
        ),
        LeanReadExpr::Change(a, b) => format!(
            "(ObeliskDictionary.changeNatLists {} {})",
            fmt_read_expr(a, d_n),
            fmt_read_expr(b, d_n)
        ),
        LeanReadExpr::PackJoint { cols, domain } => {
            let cs: Vec<String> = cols.iter().map(|c| fmt_read_expr(c, d_n)).collect();
            format!(
                "(ObeliskDictionary.packJointReadings [{}] {domain})",
                cs.join(", ")
            )
        }
        LeanReadExpr::CompileQuotient {
            domain,
            view,
            steps,
        } => {
            let st_fns: Vec<String> = steps
                .iter()
                .map(|st| format!("(fun (s : Nat) => {})", fmt_endo_step_idx(st, "s", d_n)))
                .collect();
            format!(
                "(ObeliskDictionary.compileNerodeClasses {domain} {} [{}])",
                fmt_read_expr(view, d_n),
                st_fns.join(", ")
            )
        }
    }
}

fn emit_read_or_nat_fn(
    out: &mut String,
    name: &str,
    domain: usize,
    vals: &[u64],
    rexpr: &Option<LeanReadExpr>,
    d_n: usize,
) {
    if let Some(re) = rexpr {
        let rlean = fmt_read_expr(re, d_n);
        let _ = writeln!(out, "def {name}_list : List Nat := {rlean}");
        let _ = writeln!(
            out,
            "def {name} (i : Fin {domain}) : Nat := {name}_list.getD i.1 0"
        );
    } else {
        emit_nat_fn(out, name, domain, vals);
    }
}

fn emit_read_or_bool_fn(
    out: &mut String,
    name: &str,
    domain: usize,
    vals: &[bool],
    rexpr: &Option<LeanReadExpr>,
    d_n: usize,
) {
    if let Some(re) = rexpr {
        let rlean = fmt_read_expr(re, d_n);
        let _ = writeln!(out, "def {name}_nat_list : List Nat := {rlean}");
        let _ = writeln!(
            out,
            "def {name} (i : Fin {domain}) : Bool := ({name}_nat_list.getD i.1 0) != 0"
        );
    } else {
        emit_bool_slice_fn(out, name, domain, vals);
    }
}

fn format_force_val(fv: ForceVal) -> String {
    match fv {
        ForceVal::Infeasible => "ObeliskDictionary.ForceVal.infeasible".into(),
        ForceVal::ForcedFalse { least_false } => {
            format!("(ObeliskDictionary.ForceVal.forcedFalse {least_false})")
        }
        ForceVal::ForcedTrue { least_true } => {
            format!("(ObeliskDictionary.ForceVal.forcedTrue {least_true})")
        }
        ForceVal::Free {
            least_false,
            least_true,
        } => format!("(ObeliskDictionary.ForceVal.free {least_false} {least_true})"),
    }
}

fn format_formula_lean(f: &FormulaVal, k_reads: usize) -> String {
    match f {
        FormulaVal::Bit(b) => format!(
            "(ObeliskDictionary.Formula.bit {})",
            if *b { "true" } else { "false" }
        ),
        FormulaVal::Read(i) => {
            format!("(ObeliskDictionary.Formula.read (⟨{i}, by decide⟩ : Fin {k_reads}))")
        }
        FormulaVal::Other(a, b) => format!(
            "(ObeliskDictionary.Formula.other {} {})",
            format_formula_lean(a, k_reads),
            format_formula_lean(b, k_reads)
        ),
        FormulaVal::Change(a, b) => format!(
            "(ObeliskDictionary.Formula.change {} {})",
            format_formula_lean(a, k_reads),
            format_formula_lean(b, k_reads)
        ),
    }
}

fn fmt_bool_list(bits: &[bool]) -> String {
    let items: Vec<&str> = bits
        .iter()
        .map(|&b| if b { "true" } else { "false" })
        .collect();
    format!("[{}]", items.join(", "))
}

fn emit_nat_fn(out: &mut String, name: &str, domain: usize, vals: &[u64]) {
    let items: Vec<String> = vals.iter().map(|v| v.to_string()).collect();
    let _ = writeln!(out, "def {name}_list : List Nat := [{}]", items.join(", "));
    let _ = writeln!(
        out,
        "def {name} (i : Fin {domain}) : Nat := {name}_list.getD i.1 0"
    );
}

fn emit_bool_slice_fn(out: &mut String, name: &str, domain: usize, vals: &[bool]) {
    let items: Vec<&str> = vals
        .iter()
        .map(|&b| if b { "true" } else { "false" })
        .collect();
    let _ = writeln!(out, "def {name}_list : List Bool := [{}]", items.join(", "));
    let _ = writeln!(
        out,
        "def {name} (i : Fin {domain}) : Bool := {name}_list.getD i.1 false"
    );
}

fn emit_bool_mask_fn(out: &mut String, name: &str, domain: usize, mask: u64) {
    let items: Vec<&str> = (0..domain)
        .map(|i| {
            if (mask >> i) & 1 == 1 {
                "true"
            } else {
                "false"
            }
        })
        .collect();
    let _ = writeln!(out, "def {name}_list : List Bool := [{}]", items.join(", "));
    let _ = writeln!(
        out,
        "def {name} (i : Fin {domain}) : Bool := {name}_list.getD i.1 false"
    );
}

fn emit_reads_mat(
    out: &mut String,
    idx: usize,
    domain: usize,
    k_reads: usize,
    reads_mat: &[Vec<bool>],
    col_exprs: &Option<Vec<LeanReadExpr>>,
    d_n: usize,
) {
    if let Some(cols) = col_exprs {
        if cols.len() == k_reads {
            let cs: Vec<String> = cols.iter().map(|c| fmt_read_expr(c, d_n)).collect();
            let _ = writeln!(
                out,
                "def dreads_cols_{idx} : List (List Nat) := [{}]",
                cs.join(", ")
            );
            let _ = writeln!(
                out,
                "def dreads_{idx} (x : Fin {domain}) (r : Fin {k_reads}) : Bool := ((dreads_cols_{idx}.getD r.1 []).getD x.1 0) != 0"
            );
            return;
        }
    }
    let rows: Vec<String> = reads_mat.iter().map(|r| fmt_bool_list(r)).collect();
    let _ = writeln!(
        out,
        "def dreads_mat_{idx} : List (List Bool) := [{}]",
        rows.join(", ")
    );
    let _ = writeln!(
        out,
        "def dreads_{idx} (x : Fin {domain}) (r : Fin {k_reads}) : Bool := (dreads_mat_{idx}.getD x.1 []).getD r.1 false"
    );
}

#[allow(clippy::too_many_arguments)]
fn emit_machine(
    out: &mut String,
    tag: &str,
    states: usize,
    actions: usize,
    transitions: &[Vec<usize>],
    enabled: &[Vec<bool>],
    r: &[u64],
    r_expr: &Option<LeanReadExpr>,
    endo_steps: &Option<Vec<LeanEndoStep>>,
    labels: &[usize],
    d_n: usize,
) {
    if let Some(steps) = endo_steps {
        if steps.len() == actions {
            let en_fns: Vec<String> = steps
                .iter()
                .map(|st| match st {
                    LeanEndoStep::ComposeLine { .. } => {
                        format!("(fun (s : Nat) => {})", fmt_endo_step_enabled(st, "s"))
                    }
                    _ => "(fun (_ : Nat) => true)".into(),
                })
                .collect();
            let st_fns: Vec<String> = steps
                .iter()
                .map(|st| format!("(fun (s : Nat) => {})", fmt_endo_step_idx(st, "s", d_n)))
                .collect();
            let _ = writeln!(
                out,
                "def en_fns_{tag} : List (Nat → Bool) := [{}]",
                en_fns.join(", ")
            );
            let _ = writeln!(
                out,
                "def tr_fns_{tag} : List (Nat → Nat) := [{}]",
                st_fns.join(", ")
            );
            let _ = writeln!(
                out,
                "def mach_{tag} : Machine (Fin {states}) (Fin {actions}) where"
            );
            let _ = writeln!(
                out,
                "  enabled s a := (en_fns_{tag}.getD a.1 (fun _ => false)) s.1"
            );
            let _ = writeln!(
                out,
                "  step s a := ⟨((tr_fns_{tag}.getD a.1 (fun x => x)) s.1) % {states}, Nat.mod_lt _ (by decide)⟩"
            );
            emit_read_or_nat_fn(out, &format!("rec_{tag}"), states, r, r_expr, d_n);
            let lab_u64: Vec<u64> = labels.iter().map(|&x| x as u64).collect();
            emit_nat_fn(out, &format!("lab_{tag}"), actions, &lab_u64);
            return;
        }
    }
    let tr_rows: Vec<String> = transitions
        .iter()
        .map(|row| {
            let cells: Vec<String> = row.iter().map(|v| v.to_string()).collect();
            format!("[{}]", cells.join(", "))
        })
        .collect();
    let en_rows: Vec<String> = enabled
        .iter()
        .map(|row| {
            let cells: Vec<&str> = row
                .iter()
                .map(|&b| if b { "true" } else { "false" })
                .collect();
            format!("[{}]", cells.join(", "))
        })
        .collect();
    let _ = writeln!(
        out,
        "def tr_{tag} : List (List Nat) := [{}]",
        tr_rows.join(", ")
    );
    let _ = writeln!(
        out,
        "def en_{tag} : List (List Bool) := [{}]",
        en_rows.join(", ")
    );
    let _ = writeln!(
        out,
        "def mach_{tag} : Machine (Fin {states}) (Fin {actions}) where"
    );
    let _ = writeln!(
        out,
        "  enabled s a := (en_{tag}.getD s.1 []).getD a.1 false"
    );
    let _ = writeln!(
        out,
        "  step s a := ⟨((tr_{tag}.getD s.1 []).getD a.1 0) % {states}, Nat.mod_lt _ (by decide)⟩"
    );
    emit_read_or_nat_fn(out, &format!("rec_{tag}"), states, r, r_expr, d_n);
    let lab_u64: Vec<u64> = labels.iter().map(|&x| x as u64).collect();
    emit_nat_fn(out, &format!("lab_{tag}"), actions, &lab_u64);
}

#[allow(clippy::too_many_arguments)]
fn emit_reversible_defs(
    out: &mut String,
    idx: usize,
    domain: usize,
    actions: usize,
    w_vec: &[u64],
    w_expr: &Option<LeanReadExpr>,
    view_vec: &[u64],
    view_expr: &Option<LeanReadExpr>,
    transforms: &[Vec<usize>],
    endo_steps: &Option<Vec<LeanEndoStep>>,
    d_n: usize,
) {
    emit_read_or_nat_fn(out, &format!("rw_{idx}"), domain, w_vec, w_expr, d_n);
    emit_read_or_nat_fn(
        out,
        &format!("rview_{idx}"),
        domain,
        view_vec,
        view_expr,
        d_n,
    );
    if let Some(steps) = endo_steps {
        if steps.len() == actions {
            let st_fns: Vec<String> = steps
                .iter()
                .map(|st| format!("(fun (s : Nat) => {})", fmt_endo_step_idx(st, "s", d_n)))
                .collect();
            let _ = writeln!(
                out,
                "def rtr_fns_{idx} : List (Nat → Nat) := [{}]",
                st_fns.join(", ")
            );
            let _ = writeln!(
                out,
                "def rstep_{idx} (s : Fin {domain}) (a : Fin {actions}) : Fin {domain} := ⟨((rtr_fns_{idx}.getD a.1 (fun x => x)) s.1) % {domain}, Nat.mod_lt _ (by decide)⟩"
            );
            return;
        }
    }
    let tr_rows: Vec<String> = transforms
        .iter()
        .map(|row| {
            let cells: Vec<String> = row.iter().map(|v| v.to_string()).collect();
            format!("[{}]", cells.join(", "))
        })
        .collect();
    let _ = writeln!(
        out,
        "def rtr_{idx} : List (List Nat) := [{}]",
        tr_rows.join(", ")
    );
    let _ = writeln!(
        out,
        "def rstep_{idx} (s : Fin {domain}) (a : Fin {actions}) : Fin {domain} := ⟨((rtr_{idx}.getD a.1 []).getD s.1 0) % {domain}, Nat.mod_lt _ (by decide)⟩"
    );
}

#[allow(clippy::too_many_arguments)]
fn emit_build_proved(
    out: &mut String,
    idx: usize,
    domain: usize,
    bank: &[u64],
    targets: &[u64],
    gates: &[GateStep],
    target_exprs: &[(Vec<usize>, bool)],
    theorem_names: &mut Vec<String>,
) {
    for (wi, &m) in bank.iter().enumerate() {
        emit_bool_mask_fn(out, &format!("w_{idx}_{wi}"), domain, m);
    }
    let format_aff = |wires: &[usize], c: bool| -> String {
        let mut expr = if c {
            "true".to_string()
        } else {
            "false".to_string()
        };
        for &w in wires {
            expr = format!("(xor {expr} (w_{idx}_{w} x))");
        }
        expr
    };
    for (gi, g) in gates.iter().enumerate() {
        let slot = bank.len() + gi;
        let lhs = format_aff(&g.left_expr, g.left_const);
        let rhs = format_aff(&g.right_expr, g.right_const);
        let _ = writeln!(
            out,
            "def w_{idx}_{slot} (x : Fin {domain}) : Bool := {lhs} && {rhs}"
        );
    }
    for (ti, (&tmask, (ws, c))) in targets.iter().zip(target_exprs).enumerate() {
        emit_bool_mask_fn(out, &format!("tgt_{idx}_{ti}"), domain, tmask);
        let expr = format_aff(ws, *c);
        let _ = writeln!(
            out,
            "def out_{idx}_{ti} (x : Fin {domain}) : Bool := {expr}"
        );
        let tname = format!("j_{idx}_build_target_{ti}");
        let _ = writeln!(
            out,
            "theorem {tname} : out_{idx}_{ti} = tgt_{idx}_{ti} := checkBoolEq_sound rfl\n"
        );
        theorem_names.push(tname);
    }
}

fn emit_build_refuted_zero(
    out: &mut String,
    idx: usize,
    domain: usize,
    bank: &[u64],
    failing_target: u64,
    cancel_subset: &[usize],
    theorem_names: &mut Vec<String>,
) {
    for (wi, &m) in bank.iter().enumerate() {
        emit_bool_mask_fn(out, &format!("bw_{idx}_{wi}"), domain, m);
    }
    emit_bool_mask_fn(out, &format!("ftgt_{idx}"), domain, failing_target);
    let _ = writeln!(
        out,
        "inductive Bank_{idx} : (Fin {domain} → Bool) → Prop where"
    );
    for wi in 0..bank.len() {
        let _ = writeln!(out, "  | w{wi} : Bank_{idx} bw_{idx}_{wi}");
    }
    let subset_elems: Vec<String> = cancel_subset
        .iter()
        .map(|&i| format!("(⟨{i}, by decide⟩ : Fin {domain})"))
        .collect();
    let _ = writeln!(
        out,
        "def cancelS_{idx} : List (Fin {domain}) := [{}]",
        subset_elems.join(", ")
    );
    let tname = format!("j_{idx}_build0_refuted");
    let _ = writeln!(
        out,
        "theorem {tname} : ¬ InAffine Bank_{idx} ftgt_{idx} := by"
    );
    let _ = writeln!(
        out,
        "  apply cancellation_refutes_free_build cancelS_{idx} rfl"
    );
    if bank.is_empty() {
        let _ = writeln!(out, "  · intro v hv; nomatch hv");
    } else {
        let _ = writeln!(out, "  · intro v hv; cases hv <;> rfl");
    }
    let _ = writeln!(out, "  · rfl\n");
    theorem_names.push(tname);
}

fn emit_one_gate_obstruction(
    out: &mut String,
    idx: usize,
    domain: usize,
    bank: &[u64],
    targets: &[u64],
    theorem_names: &mut Vec<String>,
    suffix: &str,
) {
    let all_ones = if domain == 64 {
        u64::MAX
    } else {
        (1u64 << domain) - 1
    };
    let mut gens = vec![all_ones];
    gens.extend(bank.iter().map(|&m| m & all_ones));
    let g_len = gens.len();
    let span_count = 1usize << g_len;
    let gen_strs: Vec<String> = gens.iter().map(|g| g.to_string()).collect();
    let tgt_strs: Vec<String> = targets.iter().map(|t| (t & all_ones).to_string()).collect();

    let _ = writeln!(
        out,
        "def og_gens_{idx} : List Nat := [{}]",
        gen_strs.join(", ")
    );
    let _ = writeln!(
        out,
        "def og_aff_{idx} (c : Nat) : Nat := (List.range {g_len}).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_{idx}.getD i 0) else acc) 0"
    );
    let _ = writeln!(
        out,
        "def og_in_ext_{idx} (g t : Nat) : Bool := (List.range {span_count}).any (fun c => let base := og_aff_{idx} c; base == t || (base ^^^ g) == t)"
    );
    let _ = writeln!(
        out,
        "def og_one_gate_feasible_{idx} : Bool := (List.range {span_count}).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_{idx} a) &&& (og_aff_{idx} b); ([{}] : List Nat).all (fun t => og_in_ext_{idx} g t)))",
        tgt_strs.join(", ")
    );
    let tname = format!("j_{idx}_{suffix}");
    let _ = writeln!(
        out,
        "theorem {tname} : og_one_gate_feasible_{idx} = false := by decide\n"
    );
    theorem_names.push(tname);
}

fn emit_dtm(out: &mut String, name: &str, dtm: &DtmSpec) {
    let ns = dtm.num_states - 1;
    let ws = dtm.work_syms.saturating_sub(1);
    let nt = dtm.num_tapes;
    let acc_strs: Vec<&str> = dtm
        .accept_states
        .iter()
        .map(|&b| if b { "true" } else { "false" })
        .collect();
    let _ = writeln!(
        out,
        "def {name}_acc : List Bool := [{}]",
        acc_strs.join(", ")
    );
    let fmt_insym = |code: u8| -> &'static str {
        match code {
            0 => "ObeliskStandardComplexity.InSym.startMarker",
            1 => "ObeliskStandardComplexity.InSym.zero",
            2 => "ObeliskStandardComplexity.InSym.one",
            _ => "ObeliskStandardComplexity.InSym.blank",
        }
    };
    let fmt_move = |code: u8| -> &'static str {
        match code {
            0 => "ObeliskStandardComplexity.Move.left",
            1 => "ObeliskStandardComplexity.Move.stay",
            _ => "ObeliskStandardComplexity.Move.right",
        }
    };

    let _ = writeln!(out, "def {name} : ObeliskStandardComplexity.DTM where");
    let _ = writeln!(out, "  numStates := {ns}");
    let _ = writeln!(out, "  workSyms := {ws}");
    let _ = writeln!(out, "  numTapes := {nt}");
    let _ = writeln!(out, "  isAccept q := {name}_acc.getD q.1 false");
    let _ = writeln!(out, "  trans q inS _ wRead :=");
    if dtm.rules.is_empty() {
        let _ = writeln!(out, "    let _ := (q, inS, wRead); none");
    } else {
        for (ri, r) in dtm.rules.iter().enumerate() {
            let kw = if ri == 0 { "if" } else { "else if" };
            let cond = if nt == 0 {
                format!("q.1 == {} && inS == {}", r.state, fmt_insym(r.in_sym))
            } else {
                format!(
                    "q.1 == {} && inS == {} && (wRead ⟨0, by decide⟩).1 == {}",
                    r.state,
                    fmt_insym(r.in_sym),
                    r.work_sym
                )
            };
            let _ = writeln!(out, "    {kw} {cond} then");
            let _ = writeln!(
                out,
                "      some (⟨{}, by decide⟩, {}, {}, fun _ => (⟨{}, by decide⟩, {}))",
                r.next_state,
                fmt_move(r.in_move),
                fmt_move(r.cert_move),
                r.work_write.min(ws),
                fmt_move(r.work_move)
            );
        }
        let _ = writeln!(out, "    else none");
    }
}

#[derive(Debug)]
pub struct LeanVerifyResult {
    pub theorems_checked: usize,
    pub stdout: String,
}

pub fn verify_lean_certificate_file(cert_path: &Path) -> Result<LeanVerifyResult, String> {
    let src = std::fs::read_to_string(cert_path)
        .map_err(|e| format!("failed reading {}: {e}", cert_path.display()))?;
    for forbidden in ["sorry", "admit", "native_decide", "\naxiom "] {
        if src.contains(forbidden) {
            return Err(format!(
                "prohibited token '{forbidden}' in Lean certificate"
            ));
        }
    }
    let output = Command::new("lean")
        .args(["-j1", "-DwarningAsError=true"])
        .arg(cert_path)
        .output()
        .map_err(|e| format!("failed spawning lean: {e}"))?;

    let stdout = String::from_utf8_lossy(&output.stdout).to_string();
    let stderr = String::from_utf8_lossy(&output.stderr).to_string();
    if !output.status.success() {
        return Err(format!(
            "Lean kernel rejected certificate {}:\n{}\n{}",
            cert_path.display(),
            stdout,
            stderr
        ));
    }

    let allowed = ["propext", "Classical.choice", "Quot.sound"];
    let mut theorems_checked = 0usize;
    for line in stdout.lines() {
        if let Some(rest) = line.split("depends on axioms: [").nth(1) {
            let list = rest.trim_end_matches(']');
            for ax in list.split(", ") {
                if !ax.is_empty() && !allowed.contains(&ax) {
                    return Err(format!("disallowed axiom '{ax}' in line: {line}"));
                }
            }
            theorems_checked += 1;
        } else if line.contains("does not depend on any axioms") {
            theorems_checked += 1;
        }
    }
    if theorems_checked == 0 {
        return Err("Lean certificate produced zero axiom reports".into());
    }
    Ok(LeanVerifyResult {
        theorems_checked,
        stdout,
    })
}
