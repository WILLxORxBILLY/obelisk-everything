use crate::checker::CheckedEnv;
use crate::dictionary::SignedWordVal;
use crate::engine::{ExecutionReport, GateStep, LeanAlgCheck, LeanAlgExpr, LeanProofPayload, Val};
use serde_json::{json, Value};
use std::collections::{BTreeMap, BTreeSet};
use std::fmt::Write as _;

// ============================================================================
// 1. QUANTUM BACKEND (`--target quantum`: OpenQASM 3.0 + Stim + Pauli Decoder)
// ============================================================================

#[derive(Debug, Clone)]
pub struct QuantumCircuitSpec {
    pub tag: String,
    pub domain: usize,
    pub bank: Vec<u64>,
    pub targets: Vec<u64>,
    pub num_qubits: usize,
    pub stim_offset: usize,
    pub paid_ccx: usize,
    pub in_offset: usize,
    pub prod_offset: usize,
    pub aff_l: usize,
    pub aff_r: usize,
    pub out_offset: usize,
    pub qasm_block: String,
}

#[derive(Debug, Clone)]
struct WordQasmCheck {
    name: String,
    reg: String,
    width: usize,
    expected: SignedWordVal,
    qasm_block: String,
}

#[derive(Debug, Clone)]
pub struct QuantumArtifacts {
    pub qasm3: String,
    pub stim: String,
    pub summary: Value,
    pub verified_circuits: usize,
}

pub fn emit_quantum_artifacts(
    env: &CheckedEnv,
    report: &ExecutionReport,
) -> Result<QuantumArtifacts, String> {
    let mut qasm = String::new();
    let mut stim = String::new();
    let _ = writeln!(qasm, "OPENQASM 3.0;");
    let _ = writeln!(qasm, "include \"stdgates.inc\";");
    let _ = writeln!(
        qasm,
        "// Obelisk Sovereign Quantum Lowering — model {}",
        env.model_name
    );
    let _ = writeln!(
        stim,
        "# Obelisk Sovereign Stabilizer & Pauli-Frame Schedule — model {}",
        env.model_name
    );

    let mut clifford_gates = 0usize;
    let mut paid_ccx_gates = 0usize;
    let mut stim_base = 0usize;
    let mut pauli_frames: Vec<Value> = Vec::new();
    let mut circuit_specs: Vec<QuantumCircuitSpec> = Vec::new();
    let mut word_qasm_checks: Vec<WordQasmCheck> = Vec::new();

    // Pre-index evaluated SignedWords by identifier so `WordDual(inner)` can emit `H W_inner H^\dagger`
    let mut word_map: BTreeMap<String, SignedWordVal> = BTreeMap::new();
    for chk in &report.alg_checks {
        if let LeanAlgCheck::Word { name, expected, .. } = chk {
            word_map.insert(name.clone(), expected.clone());
        }
    }

    // 1. Active 2-end lines -> logical qubit rail pairs on disjoint Stim indices
    if !report.active_lines.is_empty() {
        let n_lines = report.active_lines.len();
        let qb = stim_base;
        stim_base += n_lines;
        let _ = writeln!(
            qasm,
            "\n// Active 2-end lines ({n_lines} logical differential modes)"
        );
        let _ = writeln!(qasm, "qubit[{n_lines}] line_q;");
        for (idx, (lname, lv)) in report.active_lines.iter().enumerate() {
            let _ = writeln!(
                qasm,
                "// line_q[{idx}] := {lname} across distinct boundary ends ({}, {})",
                lv.p, lv.q
            );
            let _ = writeln!(
                stim,
                "# LINE_QUBIT {} {lname} ends=({},{})",
                qb + idx,
                lv.p,
                lv.q
            );
        }
    }

    // 2. Free Clifford / Symplectic algebraic stages (`SignedWord`, `turn`, `braid`)
    let mut word_reg_idx = 0usize;
    for chk in &report.alg_checks {
        match chk {
            LeanAlgCheck::Word {
                name,
                width,
                expr,
                expected,
            } => {
                let reg = format!("wq_{word_reg_idx}");
                word_reg_idx += 1;
                let qb = stim_base;
                stim_base += *width;

                let mut wblk = String::new();
                let _ = writeln!(
                    wblk,
                    "// SignedWord '{name}' (width={width}, phase=i^{}, cost=0)",
                    expected.phase
                );
                let _ = writeln!(wblk, "qubit[{width}] {reg};");
                let _ = writeln!(
                    stim,
                    "# SIGNED_WORD {name} qubits={qb}..{} phase=i^{}",
                    qb + width.saturating_sub(1),
                    expected.phase
                );

                if let LeanAlgExpr::WordDual(inner) = expr {
                    let inner_w =
                        eval_word_alg_expr(inner, &word_map).unwrap_or_else(|| expected.dual());
                    let mut conj_phase = 0u8;
                    for c in 0..*width {
                        if inner_w.x[c] && inner_w.z[c] {
                            // `H (X Z) H = Z X = -X Z` contributes `i^2` natively
                            conj_phase = (conj_phase + 2) & 3;
                        }
                    }
                    let res_phase = (expected.phase + 4 - conj_phase) & 3;
                    emit_qasm_gphase(&mut wblk, res_phase);
                    for c in 0..*width {
                        let sq = qb + c;
                        // Conjugate `H W_inner H^\dagger = dual(W_inner)` with both opening and closing Hadamards
                        let _ = writeln!(wblk, "h {reg}[{c}];");
                        let _ = writeln!(stim, "H {sq}");
                        clifford_gates += 1;
                        emit_cell_paulis(
                            &mut wblk,
                            &mut stim,
                            &reg,
                            c,
                            sq,
                            inner_w.x[c],
                            inner_w.z[c],
                            &mut clifford_gates,
                        );
                        let _ = writeln!(wblk, "h {reg}[{c}];");
                        let _ = writeln!(stim, "H {sq}");
                        clifford_gates += 1;
                    }
                } else {
                    emit_qasm_gphase(&mut wblk, expected.phase & 3);
                    for c in 0..*width {
                        let sq = qb + c;
                        emit_cell_paulis(
                            &mut wblk,
                            &mut stim,
                            &reg,
                            c,
                            sq,
                            expected.x[c],
                            expected.z[c],
                            &mut clifford_gates,
                        );
                    }
                }

                let _ = write!(qasm, "\n{wblk}");
                word_qasm_checks.push(WordQasmCheck {
                    name: name.clone(),
                    reg,
                    width: *width,
                    expected: expected.clone(),
                    qasm_block: wblk,
                });
                pauli_frames.push(json!({
                    "word": name,
                    "phase_mod_4": expected.phase,
                    "sign_bit": expected.sign_bit(),
                }));
            }
            LeanAlgCheck::Tuple {
                name,
                expr: LeanAlgExpr::TupleBraid(base_tup, steps),
                ..
            } => {
                let mut live_coords = resolve_tuple_coords(env, report, base_tup);
                let n_slots = live_coords
                    .as_ref()
                    .map(|v| v.len())
                    .unwrap_or_else(|| steps.iter().copied().max().unwrap_or(0) + 2);
                let qb = stim_base;
                stim_base += n_slots;

                let _ = writeln!(
                    qasm,
                    "\n// {n_slots}-slot symplectic factor-passage braid '{name}' ({} steps, cost=0)",
                    steps.len()
                );
                let _ = writeln!(qasm, "qubit[{n_slots}] br_{name};");
                let _ = writeln!(
                    stim,
                    "# BRAID_BLOCK {name} qubits={qb}..{} steps={}",
                    qb + n_slots.saturating_sub(1),
                    steps.len()
                );
                for &s in steps {
                    let s1 = s + 1;
                    // Endogenous transvection gating: `R(a, x) = (x ⊕ B(a, x)a, a)` emits `cx` iff `B(a, x) == 1`
                    let fire_cx = match (&env.space, live_coords.as_mut()) {
                        (Some(sp), Some(coords)) if s1 < coords.len() => {
                            let a = coords[s];
                            let x = coords[s1];
                            let active = sp.b(a, x) == 1;
                            coords[s] = sp.turn(a, x);
                            coords[s1] = a;
                            active
                        }
                        _ => true,
                    };
                    if fire_cx {
                        let _ = writeln!(qasm, "cx br_{name}[{s}], br_{name}[{s1}];");
                        let _ = writeln!(stim, "CX {} {}", qb + s, qb + s1);
                        clifford_gates += 1;
                    }
                    let _ = writeln!(qasm, "swap br_{name}[{s}], br_{name}[{s1}];");
                    let _ = writeln!(stim, "SWAP {} {}", qb + s, qb + s1);
                    clifford_gates += 1;
                }
            }
            _ => {}
        }
    }

    // 3. Reversible vs. Bennett-embedded quotient diagnostics
    let mut reversible_quotients = 0usize;
    let mut bennett_embeddings = 0usize;
    for (vname, val) in &report.raw_vals {
        if let Val::Quotient(q) = val {
            let state_bits = ceil_log2(q.num_classes);
            if q.is_reversible {
                reversible_quotients += 1;
                let _ = writeln!(
                    qasm,
                    "\n// Bijective reversible quotient '{vname}' ({} classes -> {state_bits} coherent qubits, 0 garbage)",
                    q.num_classes
                );
            } else {
                bennett_embeddings += 1;
                let _ = writeln!(
                    qasm,
                    "\n// BENNETT_REVERSIBLE_EMBEDDING '{vname}': dissipative {}-class quotient requires history ancilla rail on coherent qubits",
                    q.num_classes
                );
            }
        }
    }

    // 4. Synthesized shared-crossing circuits (`BuildProved` / `EncodeProved`) with clean uncomputation
    for j in &report.judgments {
        if !j.satisfied {
            continue;
        }
        match &j.lean_payload {
            LeanProofPayload::BuildProved {
                domain,
                bank,
                targets,
                gates,
                target_exprs,
            } => {
                let spec = lower_gates_to_quantum(
                    &format!("j{}", j.index),
                    *domain,
                    bank,
                    targets,
                    gates,
                    target_exprs,
                    &mut stim,
                    &mut stim_base,
                    &mut clifford_gates,
                    &mut paid_ccx_gates,
                );
                let _ = writeln!(qasm, "\n{}", spec.qasm_block);
                circuit_specs.push(spec);
            }
            LeanProofPayload::EncodeProved {
                domain,
                bank,
                panel,
                target,
                gates,
                panel_exprs,
            } => {
                let mut panel_spec_opt: Option<QuantumCircuitSpec> = None;
                if !panel.is_empty() {
                    let spec = lower_gates_to_quantum(
                        &format!("j{}_panel", j.index),
                        *domain,
                        bank,
                        panel,
                        gates,
                        panel_exprs,
                        &mut stim,
                        &mut stim_base,
                        &mut clifford_gates,
                        &mut paid_ccx_gates,
                    );
                    let _ = writeln!(qasm, "\n{}", spec.qasm_block);
                    panel_spec_opt = Some(spec.clone());
                    circuit_specs.push(spec);
                }
                // Emit minimal Pauli-frame / measurement decoder table for `Covers(panel, target)`
                let mut synd_map: BTreeMap<u64, u64> = BTreeMap::new();
                for case_i in 0..*domain {
                    let mut code = 0u64;
                    for (pi, &pm) in panel.iter().enumerate() {
                        code |= ((pm >> case_i) & 1) << pi;
                    }
                    synd_map.insert(code, (*target >> case_i) & 1);
                }
                let _ = writeln!(
                    stim,
                    "# PAULI_FRAME_DECODER j{} panel_width={} table={:?}",
                    j.index,
                    panel.len(),
                    synd_map
                );
                if let Some(pspec) = panel_spec_opt {
                    if pspec.paid_ccx == 0 {
                        // Pure stabilizer Clifford panel: measure actual global output pins `stim_offset + out_offset + pi`
                        for (pi, (_, aff_const)) in panel_exprs.iter().enumerate() {
                            let out_pin = pspec.stim_offset + pspec.out_offset + pi;
                            let ref_bit = u8::from(*aff_const);
                            let _ = writeln!(stim, "M {out_pin}");
                            let _ = writeln!(stim, "# DETECTOR_REF {ref_bit}");
                            let _ = writeln!(stim, "DETECTOR rec[-1]");
                        }
                        if !panel.is_empty() {
                            let _ = writeln!(stim, "OBSERVABLE_INCLUDE(0) rec[-1]");
                        }
                    } else {
                        let _ = writeln!(
                            stim,
                            "# NON_STABILIZER_TOFFOLI_DECODER j{}: omitted Stim M/DETECTOR (paid_ccx={} > 0 lowered in OpenQASM 3.0)",
                            j.index, pspec.paid_ccx
                        );
                    }
                }
            }
            _ => {}
        }
    }

    // 5. Verify every emitted SignedWord QASM block implements its exact Pauli operator (catches one-sided Hadamards!)
    for wchk in &word_qasm_checks {
        verify_qasm3_word_block(wchk)?;
    }

    // 6. Round-trip simulate every emitted OpenQASM 3.0 shared crossing block across all `0..domain` basis cases
    for spec in &circuit_specs {
        verify_qasm3_block(spec)?;
    }

    // 7. Whole-file Aaronson-Gottesman Clifford stabilizer check across the entire `.stim` output!
    verify_stim_whole_file(&stim, stim_base)?;

    let verified_circuits = circuit_specs.len();
    let summary = json!({
        "target": "quantum",
        "format": ["OpenQASM 3.0", "Stim"],
        "clifford_gates": clifford_gates,
        "paid_toffoli_ccx_gates": paid_ccx_gates,
        "t_count_upper_bound": 7 * paid_ccx_gates,
        "stim_total_qubits": stim_base,
        "reversible_quotients": reversible_quotients,
        "bennett_embeddings": bennett_embeddings,
        "pauli_frames": pauli_frames,
        "roundtrip_simulated_circuits": verified_circuits,
    });

    Ok(QuantumArtifacts {
        qasm3: qasm,
        stim,
        summary,
        verified_circuits,
    })
}

fn emit_qasm_gphase(qasm: &mut String, phase_mod_4: u8) {
    match phase_mod_4 & 3 {
        0 => {}
        1 => {
            let _ = writeln!(qasm, "gphase(pi/2);");
        }
        2 => {
            let _ = writeln!(qasm, "gphase(pi);");
        }
        _ => {
            let _ = writeln!(qasm, "gphase(3*pi/2);");
        }
    }
}

#[allow(clippy::too_many_arguments)]
fn emit_cell_paulis(
    qasm: &mut String,
    stim: &mut String,
    reg: &str,
    cell: usize,
    stim_q: usize,
    x_bit: bool,
    z_bit: bool,
    clifford_gates: &mut usize,
) {
    match (x_bit, z_bit) {
        (false, false) => {}
        (true, false) => {
            let _ = writeln!(qasm, "x {reg}[{cell}];");
            let _ = writeln!(stim, "X {stim_q}");
            *clifford_gates += 1;
        }
        (false, true) => {
            let _ = writeln!(qasm, "z {reg}[{cell}];");
            let _ = writeln!(stim, "Z {stim_q}");
            *clifford_gates += 1;
        }
        (true, true) => {
            // QASM circuit order `z; x;` applies `Z` first, then `X`, realizing operator `X Z = J`
            let _ = writeln!(qasm, "z {reg}[{cell}];");
            let _ = writeln!(qasm, "x {reg}[{cell}];");
            let _ = writeln!(stim, "Z {stim_q}");
            let _ = writeln!(stim, "X {stim_q}");
            *clifford_gates += 2;
        }
    }
}

fn eval_word_alg_expr(
    expr: &LeanAlgExpr,
    word_map: &BTreeMap<String, SignedWordVal>,
) -> Option<SignedWordVal> {
    match expr {
        LeanAlgExpr::WordRef(name) => word_map.get(name).cloned(),
        LeanAlgExpr::WordLit(chars, extra_phase) => {
            let s: String = chars.iter().collect();
            let mut w = SignedWordVal::parse_sites(&s).ok()?;
            w.phase = (w.phase + *extra_phase) % 4;
            Some(w)
        }
        LeanAlgExpr::WordMul(a, b) => {
            let wa = eval_word_alg_expr(a, word_map)?;
            let wb = eval_word_alg_expr(b, word_map)?;
            wa.mul(&wb).ok()
        }
        LeanAlgExpr::WordDual(a) => Some(eval_word_alg_expr(a, word_map)?.dual()),
        LeanAlgExpr::WordInv(a) => Some(eval_word_alg_expr(a, word_map)?.inverse()),
        _ => None,
    }
}

fn resolve_profile_coord(
    env: &CheckedEnv,
    report: &ExecutionReport,
    expr: &LeanAlgExpr,
) -> Option<u64> {
    let sp = env.space.as_ref()?;
    match expr {
        LeanAlgExpr::ProfileAtom(i) => sp.rows.get(*i).copied(),
        LeanAlgExpr::ProfileRef(name) => match report.raw_vals.get(name)? {
            Val::Port { id, .. } => sp.rows.get(*id).copied(),
            Val::Profile { coord, .. } => Some(*coord),
            _ => None,
        },
        LeanAlgExpr::ProfileOther(a, b) => {
            Some(resolve_profile_coord(env, report, a)? ^ resolve_profile_coord(env, report, b)?)
        }
        LeanAlgExpr::ProfileTurn(a, x) => {
            let ca = resolve_profile_coord(env, report, a)?;
            let cx = resolve_profile_coord(env, report, x)?;
            Some(sp.turn(ca, cx))
        }
        LeanAlgExpr::ProfileProduce(a, x) => {
            let ca = resolve_profile_coord(env, report, a)?;
            let cx = resolve_profile_coord(env, report, x)?;
            Some(if sp.b(ca, cx) == 1 { ca ^ cx } else { 0 })
        }
        _ => None,
    }
}

fn resolve_tuple_coords(
    env: &CheckedEnv,
    report: &ExecutionReport,
    expr: &LeanAlgExpr,
) -> Option<Vec<u64>> {
    let sp = env.space.as_ref()?;
    match expr {
        LeanAlgExpr::TupleRef(name) => {
            let Val::List(slots) = report.raw_vals.get(name)? else {
                return None;
            };
            slots
                .iter()
                .map(|v| match v {
                    Val::Port { id, .. } => sp.rows.get(*id).copied(),
                    Val::Profile { coord, .. } => Some(*coord),
                    _ => None,
                })
                .collect()
        }
        LeanAlgExpr::TupleLit(elems) => elems
            .iter()
            .map(|e| resolve_profile_coord(env, report, e))
            .collect(),
        LeanAlgExpr::TupleBraid(inner, steps) => {
            let mut coords = resolve_tuple_coords(env, report, inner)?;
            for &s in steps {
                if s + 1 < coords.len() {
                    let a = coords[s];
                    let x = coords[s + 1];
                    coords[s] = sp.turn(a, x);
                    coords[s + 1] = a;
                }
            }
            Some(coords)
        }
        _ => None,
    }
}

#[allow(clippy::too_many_arguments)]
fn lower_gates_to_quantum(
    tag: &str,
    domain: usize,
    bank: &[u64],
    targets: &[u64],
    gates: &[GateStep],
    target_exprs: &[(Vec<usize>, bool)],
    stim: &mut String,
    stim_base: &mut usize,
    clifford_gates: &mut usize,
    paid_ccx_gates: &mut usize,
) -> QuantumCircuitSpec {
    let k = bank.len();
    let m = gates.len();
    let t = targets.len();
    let in_offset = 0usize;
    let prod_offset = k;
    let aff_l = k + m;
    let aff_r = k + m + 1;
    let out_offset = k + m + 2;
    let num_qubits = k + m + 2 + t;
    let qb = *stim_base;
    *stim_base += num_qubits;

    let mut blk = String::new();
    let _ = writeln!(
        blk,
        "// Shared reversible crossing block '{tag}' (inputs={k}, paid_ccx={m}, outputs={t})"
    );
    let _ = writeln!(blk, "qubit[{num_qubits}] q_{tag};");
    let _ = writeln!(blk, "bit[{t}] c_{tag};");

    let is_stabilizer = m == 0;
    if is_stabilizer {
        let _ = writeln!(
            stim,
            "\n# STABILIZER_CIRCUIT_BLOCK {tag} qubits={qb}..{} paid_ccx=0",
            qb + num_qubits.saturating_sub(1)
        );
    } else {
        let _ = writeln!(
            stim,
            "\n# NON_STABILIZER_TOFFOLI_BLOCK {tag} qubits={qb}..{} paid_ccx={m}",
            qb + num_qubits.saturating_sub(1)
        );
    }

    let wire_qubit = |w_idx: usize| -> usize {
        if w_idx < k {
            in_offset + w_idx
        } else {
            prod_offset + (w_idx - k)
        }
    };

    for (gi, g) in gates.iter().enumerate() {
        let dst = prod_offset + gi;
        // 1. Prepare affine `lhs` into `aff_l`
        if g.left_const {
            let _ = writeln!(blk, "x q_{tag}[{aff_l}];");
            *clifford_gates += 1;
        }
        for &w in &g.left_expr {
            let src = wire_qubit(w);
            let _ = writeln!(blk, "cx q_{tag}[{src}], q_{tag}[{aff_l}];");
            *clifford_gates += 1;
        }
        // 2. Prepare affine `rhs` into `aff_r`
        if g.right_const {
            let _ = writeln!(blk, "x q_{tag}[{aff_r}];");
            *clifford_gates += 1;
        }
        for &w in &g.right_expr {
            let src = wire_qubit(w);
            let _ = writeln!(blk, "cx q_{tag}[{src}], q_{tag}[{aff_r}];");
            *clifford_gates += 1;
        }
        // 3. Paid nonlinear crossing (`cost = 1`)
        let _ = writeln!(
            blk,
            "ccx q_{tag}[{aff_l}], q_{tag}[{aff_r}], q_{tag}[{dst}];"
        );
        *paid_ccx_gates += 1;
        // 4. Uncompute `aff_r` and `aff_l` back to `|0⟩` (zero coherent garbage!)
        for &w in g.right_expr.iter().rev() {
            let src = wire_qubit(w);
            let _ = writeln!(blk, "cx q_{tag}[{src}], q_{tag}[{aff_r}];");
            *clifford_gates += 1;
        }
        if g.right_const {
            let _ = writeln!(blk, "x q_{tag}[{aff_r}];");
            *clifford_gates += 1;
        }
        for &w in g.left_expr.iter().rev() {
            let src = wire_qubit(w);
            let _ = writeln!(blk, "cx q_{tag}[{src}], q_{tag}[{aff_l}];");
            *clifford_gates += 1;
        }
        if g.left_const {
            let _ = writeln!(blk, "x q_{tag}[{aff_l}];");
            *clifford_gates += 1;
        }
    }

    for (ti, (ws, c)) in target_exprs.iter().enumerate() {
        let out_q = out_offset + ti;
        if *c {
            let _ = writeln!(blk, "x q_{tag}[{out_q}];");
            if is_stabilizer {
                let _ = writeln!(stim, "X {}", qb + out_q);
            }
            *clifford_gates += 1;
        }
        for &w in ws {
            let src = wire_qubit(w);
            let _ = writeln!(blk, "cx q_{tag}[{src}], q_{tag}[{out_q}];");
            if is_stabilizer {
                let _ = writeln!(stim, "CX {} {}", qb + src, qb + out_q);
            }
            *clifford_gates += 1;
        }
        let _ = writeln!(blk, "c_{tag}[{ti}] = measure q_{tag}[{out_q}];");
    }

    QuantumCircuitSpec {
        tag: tag.into(),
        domain,
        bank: bank.to_vec(),
        targets: targets.to_vec(),
        num_qubits,
        stim_offset: qb,
        paid_ccx: m,
        in_offset,
        prod_offset,
        aff_l,
        aff_r,
        out_offset,
        qasm_block: blk,
    }
}

/// Verifies by exact integer `2x2` matrix multiplication (zero floats!) that an emitted
/// OpenQASM 3.0 `SignedWord` block implements `i^phase X^x Z^z` exactly in `U(2^n)`—checking
/// both `(expected.x, expected.z)` per cell (rejecting unbalanced Hadamards) and `expected.phase`.
fn verify_qasm3_word_block(wchk: &WordQasmCheck) -> Result<(), String> {
    type Mat2 = [[i64; 2]; 2];
    let mul_mat2 = |g: Mat2, m: Mat2| -> Mat2 {
        [
            [
                g[0][0] * m[0][0] + g[0][1] * m[1][0],
                g[0][0] * m[0][1] + g[0][1] * m[1][1],
            ],
            [
                g[1][0] * m[0][0] + g[1][1] * m[1][0],
                g[1][0] * m[0][1] + g[1][1] * m[1][1],
            ],
        ]
    };
    let h_scaled: Mat2 = [[1, 1], [1, -1]];
    let x_mat: Mat2 = [[0, 1], [1, 0]];
    let z_mat: Mat2 = [[1, 0], [0, -1]];

    let mut mats: Vec<Mat2> = vec![[[1, 0], [0, 1]]; wchk.width];
    let mut h_cnt: Vec<usize> = vec![0; wchk.width];
    let mut gphase4: u8 = 0;

    let parse_cell = |tok: &str| -> Result<usize, String> {
        let lb = tok
            .find('[')
            .ok_or_else(|| format!("missing '[' in QASM word token '{tok}'"))?;
        let rb = tok
            .find(']')
            .ok_or_else(|| format!("missing ']' in QASM word token '{tok}'"))?;
        if &tok[..lb] != wchk.reg {
            return Err(format!(
                "unexpected register in SignedWord '{}': '{tok}'",
                wchk.name
            ));
        }
        let c = tok[lb + 1..rb]
            .parse::<usize>()
            .map_err(|e| format!("bad cell index in '{tok}': {e}"))?;
        if c >= wchk.width {
            return Err(format!(
                "cell index {c} out of range 0..{} in '{}'",
                wchk.width, wchk.name
            ));
        }
        Ok(c)
    };

    for raw in wchk.qasm_block.lines() {
        let line = raw.trim();
        if line.is_empty() || line.starts_with("//") || line.starts_with("qubit[") {
            continue;
        }
        let clean = line.trim_end_matches(';').trim();
        match clean {
            "gphase(pi/2)" => {
                gphase4 = (gphase4 + 1) & 3;
                continue;
            }
            "gphase(pi)" => {
                gphase4 = (gphase4 + 2) & 3;
                continue;
            }
            "gphase(3*pi/2)" => {
                gphase4 = (gphase4 + 3) & 3;
                continue;
            }
            _ => {}
        }
        let parts: Vec<&str> = clean.split_whitespace().collect();
        match parts.as_slice() {
            ["h", tok] => {
                let c = parse_cell(tok)?;
                mats[c] = mul_mat2(h_scaled, mats[c]);
                h_cnt[c] += 1;
            }
            ["x", tok] => {
                let c = parse_cell(tok)?;
                mats[c] = mul_mat2(x_mat, mats[c]);
            }
            ["z", tok] => {
                let c = parse_cell(tok)?;
                mats[c] = mul_mat2(z_mat, mats[c]);
            }
            other => {
                return Err(format!(
                    "unexpected gate in SignedWord QASM '{}': {:?}",
                    wchk.name, other
                ))
            }
        }
    }

    let mut total_phase = gphase4;
    for c in 0..wchk.width {
        if h_cnt[c] % 2 != 0 {
            return Err(format!(
                "SignedWord '{}' QASM cell {c} has unbalanced Hadamard count {}",
                wchk.name, h_cnt[c]
            ));
        }
        let scale = 1i64 << (h_cnt[c] / 2);
        let mut u: Mat2 = [[0, 0], [0, 0]];
        for r in 0..2 {
            for col in 0..2 {
                if mats[c][r][col] % scale != 0 {
                    return Err(format!(
                        "SignedWord '{}' QASM cell {c} is non-Pauli after Hadamard normalization",
                        wchk.name
                    ));
                }
                u[r][col] = mats[c][r][col] / scale;
            }
        }
        let target_u: Mat2 = match (wchk.expected.x[c], wchk.expected.z[c]) {
            (false, false) => [[1, 0], [0, 1]],
            (true, false) => [[0, 1], [1, 0]],
            (false, true) => [[1, 0], [0, -1]],
            (true, true) => [[0, -1], [1, 0]],
        };
        let neg_target: Mat2 = [
            [-target_u[0][0], -target_u[0][1]],
            [-target_u[1][0], -target_u[1][1]],
        ];
        if u == target_u {
            // `+1` cell factor
        } else if u == neg_target {
            total_phase = (total_phase + 2) & 3;
        } else {
            return Err(format!(
                "SignedWord '{}' QASM cell {c} matrix {:?} does not match expected Pauli (x={}, z={})",
                wchk.name, u, wchk.expected.x[c], wchk.expected.z[c]
            ));
        }
    }

    if total_phase != (wchk.expected.phase & 3) {
        return Err(format!(
            "SignedWord '{}' QASM global phase mismatch in U(2^n): got i^{total_phase}, expected i^{}",
            wchk.name, wchk.expected.phase
        ));
    }
    Ok(())
}

/// Parses and simulates the emitted OpenQASM 3.0 block across all `0..domain` basis cases,
/// checking exact output bits, untouched inputs, and `|0⟩` uncomputation of scratch qubits.
pub fn verify_qasm3_block(spec: &QuantumCircuitSpec) -> Result<(), String> {
    enum QOp {
        X(usize),
        Cx(usize, usize),
        Ccx(usize, usize, usize),
    }
    let parse_idx = |tok: &str| -> Result<usize, String> {
        let lb = tok
            .find('[')
            .ok_or_else(|| format!("missing '[' in QASM token '{tok}'"))?;
        let rb = tok
            .find(']')
            .ok_or_else(|| format!("missing ']' in QASM token '{tok}'"))?;
        tok[lb + 1..rb]
            .parse::<usize>()
            .map_err(|e| format!("bad qubit index in '{tok}': {e}"))
    };

    let mut ops = Vec::new();
    for raw in spec.qasm_block.lines() {
        let line = raw.trim();
        if line.is_empty()
            || line.starts_with("//")
            || line.starts_with("qubit[")
            || line.starts_with("bit[")
            || line.contains("= measure ")
        {
            continue;
        }
        let clean = line.trim_end_matches(';');
        let parts: Vec<&str> = clean
            .split(|c: char| c.is_whitespace() || c == ',')
            .filter(|s| !s.is_empty())
            .collect();
        match parts.as_slice() {
            ["x", q] => ops.push(QOp::X(parse_idx(q)?)),
            ["cx", c, t] => ops.push(QOp::Cx(parse_idx(c)?, parse_idx(t)?)),
            ["ccx", c1, c2, t] => ops.push(QOp::Ccx(parse_idx(c1)?, parse_idx(c2)?, parse_idx(t)?)),
            other => {
                return Err(format!(
                    "unexpected OpenQASM instruction in '{}': {:?}",
                    spec.tag, other
                ))
            }
        }
    }

    for case_i in 0..spec.domain {
        let mut q = vec![false; spec.num_qubits];
        for (wi, &m) in spec.bank.iter().enumerate() {
            q[spec.in_offset + wi] = ((m >> case_i) & 1) == 1;
        }
        for op in &ops {
            match *op {
                QOp::X(t) => q[t] = !q[t],
                QOp::Cx(c, t) => {
                    if q[c] {
                        q[t] = !q[t];
                    }
                }
                QOp::Ccx(c1, c2, t) => {
                    if q[c1] && q[c2] {
                        q[t] = !q[t];
                    }
                }
            }
        }
        if q[spec.aff_l] || q[spec.aff_r] {
            return Err(format!(
                "OpenQASM uncomputation failure in '{}' at case {case_i}: scratch qubits not restored to |0>",
                spec.tag
            ));
        }
        for (wi, &m) in spec.bank.iter().enumerate() {
            let expected_in = ((m >> case_i) & 1) == 1;
            if q[spec.in_offset + wi] != expected_in {
                return Err(format!(
                    "OpenQASM input corruption in '{}' at case {case_i}, wire {wi}",
                    spec.tag
                ));
            }
        }
        for (ti, &tm) in spec.targets.iter().enumerate() {
            let expected_out = ((tm >> case_i) & 1) == 1;
            if q[spec.out_offset + ti] != expected_out {
                return Err(format!(
                    "OpenQASM output mismatch in '{}' at case {case_i}, target {ti}",
                    spec.tag
                ));
            }
        }
    }
    let _ = spec.prod_offset;
    Ok(())
}

/// Whole-file Aaronson–Gottesman Clifford stabilizer simulator over the emitted `.stim` text:
/// verifies valid disjoint global qubit indices, deterministic stabilizer measurements `M`,
/// valid `rec[-k]` pointers, and deterministic noiseless detection-event parity `0` on every `DETECTOR`.
pub fn verify_stim_whole_file(stim_text: &str, total_qubits: usize) -> Result<(), String> {
    let n = total_qubits.max(1);
    // Stabilizer generators `i = 0..n` for initial state `|0...0>`: `i`-th generator is `+Z_i`
    // Representation: `(-1)^{sign[i]} i^{x[i]·z[i]} X^{x[i]} Z^{z[i]}` (`Y = i X Z`).
    let mut sx = vec![vec![false; n]; n];
    let mut sz = vec![vec![false; n]; n];
    let mut ssign = vec![false; n];
    for (i, row) in sz.iter_mut().enumerate() {
        row[i] = true;
    }

    let check_q = |tok: &str| -> Result<usize, String> {
        let q = tok
            .parse::<usize>()
            .map_err(|e| format!("bad Stim qubit '{tok}': {e}"))?;
        if q >= n {
            return Err(format!(
                "Stim qubit {q} out of allocated global bounds 0..{n}"
            ));
        }
        Ok(q)
    };

    let mut meas_records: Vec<bool> = Vec::new();
    let mut pending_detector_ref: Option<bool> = None;

    for (line_no, raw) in stim_text.lines().enumerate() {
        let line = raw.trim();
        if line.is_empty() {
            continue;
        }
        if let Some(rest) = line.strip_prefix("# DETECTOR_REF ") {
            let expected = match rest.trim() {
                "0" => false,
                "1" => true,
                other => {
                    return Err(format!(
                        "invalid # DETECTOR_REF bit '{other}' at line {}",
                        line_no + 1
                    ))
                }
            };
            pending_detector_ref = Some(expected);
            continue;
        }
        if line.starts_with('#') {
            continue;
        }
        let parts: Vec<&str> = line.split_whitespace().collect();
        let head = parts[0];
        match head {
            "H" => {
                if parts.len() != 2 {
                    return Err(format!("Stim H arity error at line {}", line_no + 1));
                }
                let q = check_q(parts[1])?;
                for i in 0..n {
                    ssign[i] ^= sx[i][q] & sz[i][q];
                    std::mem::swap(&mut sx[i][q], &mut sz[i][q]);
                }
            }
            "X" => {
                if parts.len() != 2 {
                    return Err(format!("Stim X arity error at line {}", line_no + 1));
                }
                let q = check_q(parts[1])?;
                for i in 0..n {
                    ssign[i] ^= sz[i][q];
                }
            }
            "Z" => {
                if parts.len() != 2 {
                    return Err(format!("Stim Z arity error at line {}", line_no + 1));
                }
                let q = check_q(parts[1])?;
                for i in 0..n {
                    ssign[i] ^= sx[i][q];
                }
            }
            "CX" => {
                if parts.len() != 3 {
                    return Err(format!("Stim CX arity error at line {}", line_no + 1));
                }
                let c = check_q(parts[1])?;
                let t = check_q(parts[2])?;
                if c == t {
                    return Err(format!("Stim CX self-target {c} at line {}", line_no + 1));
                }
                for i in 0..n {
                    ssign[i] ^= sx[i][c] & sz[i][t] & (sx[i][t] ^ sz[i][c] ^ true);
                    sx[i][t] ^= sx[i][c];
                    sz[i][c] ^= sz[i][t];
                }
            }
            "SWAP" => {
                if parts.len() != 3 {
                    return Err(format!("Stim SWAP arity error at line {}", line_no + 1));
                }
                let a = check_q(parts[1])?;
                let b = check_q(parts[2])?;
                for i in 0..n {
                    sx[i].swap(a, b);
                    sz[i].swap(a, b);
                }
            }
            "M" => {
                for &q_tok in &parts[1..] {
                    let q = check_q(q_tok)?;
                    // Measurement `Z_q` is deterministic iff `Z_q` commutes with every stabilizer generator (`sx[i][q] == false`)
                    for (i, sx_row) in sx.iter().enumerate() {
                        if sx_row[q] {
                            return Err(format!(
                                "Stim M {q} at line {} is non-deterministic (anti-commutes with stabilizer generator {i})",
                                line_no + 1
                            ));
                        }
                    }
                    let det_bit = solve_deterministic_z_eigenvalue(&sx, &sz, &ssign, n, q)?;
                    meas_records.push(det_bit);
                }
            }
            "DETECTOR" => {
                if parts.len() < 2 {
                    return Err(format!("empty Stim DETECTOR at line {}", line_no + 1));
                }
                let mut sample_parity = false;
                for &rtok in &parts[1..] {
                    let bit = lookup_stim_rec(rtok, &meas_records, line_no + 1)?;
                    sample_parity ^= bit;
                }
                let expected_ref = pending_detector_ref.take().unwrap_or(false);
                if sample_parity != expected_ref {
                    return Err(format!(
                        "Stim DETECTOR noiseless reference mismatch at line {}: simulated {}, expected {}",
                        line_no + 1,
                        u8::from(sample_parity),
                        u8::from(expected_ref)
                    ));
                }
            }
            _ if head.starts_with("OBSERVABLE_INCLUDE(") => {
                for &rtok in &parts[1..] {
                    let _ = lookup_stim_rec(rtok, &meas_records, line_no + 1)?;
                }
            }
            other => {
                return Err(format!(
                    "unsupported Stim instruction '{other}' at line {}",
                    line_no + 1
                ))
            }
        }
    }
    if pending_detector_ref.is_some() {
        return Err("dangling # DETECTOR_REF without following DETECTOR".into());
    }
    Ok(())
}

fn lookup_stim_rec(tok: &str, recs: &[bool], line_no: usize) -> Result<bool, String> {
    let inner = tok
        .strip_prefix("rec[-")
        .and_then(|s| s.strip_suffix(']'))
        .ok_or_else(|| format!("invalid Stim record token '{tok}' at line {line_no}"))?;
    let k = inner
        .parse::<usize>()
        .map_err(|e| format!("bad Stim rec offset '{tok}' at line {line_no}: {e}"))?;
    if k == 0 || k > recs.len() {
        return Err(format!(
            "Stim record '{tok}' out of range (have {} measurements) at line {line_no}",
            recs.len()
        ));
    }
    Ok(recs[recs.len() - k])
}

/// Solves for the deterministic eigenvalue `0` (`+1`) or `1` (`-1`) of `Z_q` from the `n` commuting
/// stabilizer generators over `GF(2)` (tracking exact Pauli group multiplication phases).
fn solve_deterministic_z_eigenvalue(
    sx: &[Vec<bool>],
    sz: &[Vec<bool>],
    ssign: &[bool],
    n: usize,
    target_q: usize,
) -> Result<bool, String> {
    // Eliminate X components first, then Z components (`2n`-bit symplectic row vector + generator combination mask)
    #[derive(Clone)]
    struct Row {
        x: Vec<bool>,
        z: Vec<bool>,
        phase4: u8, // `0`=+1, `1`=+i, `2`=-1, `3`=-i in `i^{phase4} \prod_j X_j^{x_j} Z_j^{z_j}`
    }
    let mul_rows = |a: &Row, b: &Row| -> Row {
        // `(i^{pa} X^{xa} Z^{za}) (i^{pb} X^{xb} Z^{zb}) = i^{pa + pb + 2(za · xb)} X^{xa ⊕ xb} Z^{za ⊕ zb}`
        let mut dot = 0u8;
        let mut nx = vec![false; n];
        let mut nz = vec![false; n];
        for k in 0..n {
            if a.z[k] && b.x[k] {
                dot = (dot + 2) & 3;
            }
            nx[k] = a.x[k] ^ b.x[k];
            nz[k] = a.z[k] ^ b.z[k];
        }
        Row {
            x: nx,
            z: nz,
            phase4: (a.phase4 + b.phase4 + dot) & 3,
        }
    };

    let mut basis: Vec<(usize, Row)> = Vec::with_capacity(n);
    for i in 0..n {
        // Convert `(-1)^{ssign[i]} i^{x·z} X^x Z^z` into `i^{phase4} X^x Z^z`
        let y_cnt = (0..n).filter(|&k| sx[i][k] && sz[i][k]).count() as u8;
        let p4 = ((if ssign[i] { 2u8 } else { 0u8 }) + (y_cnt & 3)) & 3;
        let mut cur = Row {
            x: sx[i].clone(),
            z: sz[i].clone(),
            phase4: p4,
        };
        for (piv, brow) in &basis {
            let bit = if *piv < n {
                cur.x[*piv]
            } else {
                cur.z[*piv - n]
            };
            if bit {
                cur = mul_rows(&cur, brow);
            }
        }
        let first_one = (0..n)
            .find(|&k| cur.x[k])
            .or_else(|| (0..n).find(|&k| cur.z[k]).map(|k| n + k));
        if let Some(piv) = first_one {
            basis.push((piv, cur));
            basis.sort_by_key(|(p, _)| *p);
        }
    }

    // Reduce target `+Z_{target_q}` against the echelon basis
    let mut tgt = Row {
        x: vec![false; n],
        z: {
            let mut v = vec![false; n];
            v[target_q] = true;
            v
        },
        phase4: 0,
    };
    for (piv, brow) in &basis {
        let bit = if *piv < n {
            tgt.x[*piv]
        } else {
            tgt.z[*piv - n]
        };
        if bit {
            tgt = mul_rows(&tgt, brow);
        }
    }
    if tgt.x.iter().any(|&b| b) || tgt.z.iter().any(|&b| b) {
        return Err(format!(
            "Stim M {target_q}: Z_{target_q} not in stabilizer span"
        ));
    }
    match tgt.phase4 {
        0 => Ok(false), // `+Z_q` in stabilizer -> deterministic `0`
        2 => Ok(true),  // `-Z_q` in stabilizer -> deterministic `1`
        other => Err(format!(
            "internal stabilizer phase anomaly {other} on M {target_q}"
        )),
    }
}

// ============================================================================
// 2. SPATIAL LATTICE BACKEND (`--target lattice`: Bristol Fashion + QDI `.prs`)
// ============================================================================

#[derive(Debug, Clone)]
pub struct LatticeCircuitSpec {
    pub tag: String,
    pub domain: usize,
    pub bank: Vec<u64>,
    pub targets: Vec<u64>,
    pub paid_and_gates: usize,
    pub uses_const0: bool,
    pub bristol_block: String,
    pub prs_block: String,
    pub prs_out_wires: Vec<usize>,
}

#[derive(Debug, Clone)]
pub struct LatticeArtifacts {
    pub bristol: String,
    pub prs: String,
    pub summary: Value,
    pub verified_circuits: usize,
}

pub fn emit_lattice_artifacts(
    env: &CheckedEnv,
    report: &ExecutionReport,
) -> Result<LatticeArtifacts, String> {
    let mut bristol_all = String::new();
    let mut prs_all = String::new();
    let _ = writeln!(
        prs_all,
        "// Obelisk Clockless QDI Dual-Rail Production Rule Set (.prs) — model {}",
        env.model_name
    );
    let _ = writeln!(
        prs_all,
        "// Ontology: (0,0)=spacer (no state), (1,0)=true differential, (0,1)=false differential; (1,1)=forbidden"
    );

    // 1. Active 2-end lines -> dual-rail boundary channels
    for (lname, lv) in &report.active_lines {
        let p_lbl = env
            .ports
            .get(lv.p)
            .cloned()
            .unwrap_or_else(|| format!("p{}", lv.p));
        let q_lbl = env
            .ports
            .get(lv.q)
            .cloned()
            .unwrap_or_else(|| format!("p{}", lv.q));
        let _ = writeln!(
            prs_all,
            "// 2-end differential channel {lname}.{{t,f}} spanning ports ({p_lbl} != {q_lbl})"
        );
    }

    // 2. Dissipative `compile` Nerode quotient state-width reductions
    let mut quotient_luts: Vec<Value> = Vec::new();
    for (vname, val) in &report.raw_vals {
        if let Val::Quotient(q) = val {
            let rail_pairs = ceil_log2(q.num_classes);
            let _ = writeln!(
                prs_all,
                "// Dissipative lattice quotient '{vname}': {} classes -> {rail_pairs} dual-rail state pair(s), transitions={:?}",
                q.num_classes, q.transitions
            );
            quotient_luts.push(json!({
                "name": vname,
                "classes": q.num_classes,
                "dual_rail_pairs": rail_pairs,
                "is_reversible": q.is_reversible,
            }));
        }
    }

    // 3. Lower every synthesized `BuildProved` / `EncodeProved` shared crossing DAG
    let mut specs: Vec<LatticeCircuitSpec> = Vec::new();
    let mut total_paid_and = 0usize;
    let mut total_free_xor = 0usize;

    for j in &report.judgments {
        if !j.satisfied {
            continue;
        }
        match &j.lean_payload {
            LeanProofPayload::BuildProved {
                domain,
                bank,
                targets,
                gates,
                target_exprs,
            } => {
                let (spec, xors) = lower_gates_to_lattice(
                    &format!("j{}", j.index),
                    *domain,
                    bank,
                    targets,
                    gates,
                    target_exprs,
                );
                total_paid_and += spec.paid_and_gates;
                total_free_xor += xors;
                specs.push(spec);
            }
            LeanProofPayload::EncodeProved {
                domain,
                bank,
                panel,
                target: _,
                gates,
                panel_exprs,
            } if !panel.is_empty() => {
                let (spec, xors) = lower_gates_to_lattice(
                    &format!("j{}_panel", j.index),
                    *domain,
                    bank,
                    panel,
                    gates,
                    panel_exprs,
                );
                total_paid_and += spec.paid_and_gates;
                total_free_xor += xors;
                specs.push(spec);
            }
            _ => {}
        }
    }

    for (idx, sp) in specs.iter().enumerate() {
        verify_bristol_block(sp)?;
        verify_prs_block(sp)?;
        if idx > 0 {
            let _ = writeln!(bristol_all, "\n# --- NEXT_CIRCUIT_BLOCK {} ---", sp.tag);
        }
        bristol_all.push_str(&sp.bristol_block);
        let _ = writeln!(
            prs_all,
            "\n// --- QDI DUAL-RAIL BLOCK {} (outputs: {:?}) ---",
            sp.tag,
            sp.prs_out_wires
                .iter()
                .map(|w| format!("{}_w{w}", sp.tag))
                .collect::<Vec<_>>()
        );
        prs_all.push_str(&sp.prs_block);
    }

    // 4. Whole-file QDI `.prs` check: zero duplicate drivers across concatenated blocks + full spacer->token->spacer convergence!
    verify_prs_whole_file(&prs_all, &specs)?;

    if bristol_all.is_empty() {
        let _ = writeln!(bristol_all, "0 2\n1 1\n1 1\n");
    }

    let verified_circuits = specs.len();
    let summary = json!({
        "target": "lattice",
        "format": ["Bristol Fashion (XOR/AND/INV)", "Clockless QDI Dual-Rail (.prs)"],
        "total_paid_and_muller_c_gates": total_paid_and,
        "total_free_xor_gates": total_free_xor,
        "quotient_luts": quotient_luts,
        "roundtrip_simulated_circuits": verified_circuits,
    });

    Ok(LatticeArtifacts {
        bristol: bristol_all,
        prs: prs_all,
        summary,
        verified_circuits,
    })
}

#[derive(Clone)]
enum LatGate {
    Const0(usize),
    Inv(usize, usize),
    Xor(usize, usize, usize),
    And(usize, usize, usize),
}

fn lower_gates_to_lattice(
    tag: &str,
    domain: usize,
    bank: &[u64],
    targets: &[u64],
    gates: &[GateStep],
    target_exprs: &[(Vec<usize>, bool)],
) -> (LatticeCircuitSpec, usize) {
    let n_in = bank.len().max(1);
    let n_out = targets.len();
    let mut next_wire = n_in;
    let mut alloc = || -> usize {
        let w = next_wire;
        next_wire += 1;
        w
    };

    let mut core_gates: Vec<LatGate> = Vec::new();
    let mut base_wires: Vec<usize> = (0..bank.len()).collect();
    if bank.is_empty() {
        base_wires.push(0);
    }
    let mut const0_wire_opt: Option<usize> = None;
    let get_const0_wire = |c0_opt: &mut Option<usize>,
                           alloc_fn: &mut dyn FnMut() -> usize,
                           lg: &mut Vec<LatGate>|
     -> usize {
        if let Some(z) = *c0_opt {
            z
        } else {
            let z = alloc_fn();
            lg.push(LatGate::Const0(z));
            *c0_opt = Some(z);
            z
        }
    };

    let build_affine = |ws: &[usize],
                        c: bool,
                        bw: &[usize],
                        c0_opt: &mut Option<usize>,
                        alloc_fn: &mut dyn FnMut() -> usize,
                        lg: &mut Vec<LatGate>|
     -> usize {
        if ws.is_empty() {
            let z = get_const0_wire(c0_opt, alloc_fn, lg);
            if !c {
                return z;
            }
            let one = alloc_fn();
            lg.push(LatGate::Inv(z, one));
            return one;
        }
        let mut cur = bw[ws[0]];
        for &w_idx in &ws[1..] {
            let nxt = alloc_fn();
            lg.push(LatGate::Xor(cur, bw[w_idx], nxt));
            cur = nxt;
        }
        if c {
            let inv_w = alloc_fn();
            lg.push(LatGate::Inv(cur, inv_w));
            cur = inv_w;
        }
        cur
    };

    for g in gates {
        let lw = build_affine(
            &g.left_expr,
            g.left_const,
            &base_wires,
            &mut const0_wire_opt,
            &mut alloc,
            &mut core_gates,
        );
        let rw = build_affine(
            &g.right_expr,
            g.right_const,
            &base_wires,
            &mut const0_wire_opt,
            &mut alloc,
            &mut core_gates,
        );
        let prod_w = alloc();
        core_gates.push(LatGate::And(lw, rw, prod_w));
        base_wires.push(prod_w);
    }

    let mut raw_outs = Vec::with_capacity(n_out);
    for (ws, c) in target_exprs {
        let ow = build_affine(
            ws,
            *c,
            &base_wires,
            &mut const0_wire_opt,
            &mut alloc,
            &mut core_gates,
        );
        raw_outs.push(ow);
    }

    let uses_const0 = const0_wire_opt.is_some();
    let paid_and = core_gates
        .iter()
        .filter(|g| matches!(g, LatGate::And(_, _, _)))
        .count();
    let free_xor = core_gates
        .iter()
        .filter(|g| matches!(g, LatGate::Xor(_, _, _)))
        .count();

    // 1. Emit QDI `.prs` directly from `core_gates` with `{tag}_w{i}` namespacing (zero dummy `Xor(0,0,z)` output copies!)
    let mut prs = String::new();
    for g in &core_gates {
        match *g {
            LatGate::Const0(out) => {
                // Dedicated boundary constant-0 dual-rail source `{tag}_const0` (`t=0, f=1` on token, `(0,0)` on spacer)
                let _ = writeln!(prs, "{tag}_const0.t -> {tag}_w{out}.t+");
                let _ = writeln!(prs, "~{tag}_const0.t -> {tag}_w{out}.t-");
                let _ = writeln!(prs, "{tag}_const0.f -> {tag}_w{out}.f+");
                let _ = writeln!(prs, "~{tag}_const0.f -> {tag}_w{out}.f-");
            }
            LatGate::Inv(a, out) => {
                let _ = writeln!(prs, "{tag}_w{a}.f -> {tag}_w{out}.t+");
                let _ = writeln!(prs, "~{tag}_w{a}.f -> {tag}_w{out}.t-");
                let _ = writeln!(prs, "{tag}_w{a}.t -> {tag}_w{out}.f+");
                let _ = writeln!(prs, "~{tag}_w{a}.t -> {tag}_w{out}.f-");
            }
            LatGate::Xor(a, b, out) => {
                let _ = writeln!(
                    prs,
                    "({tag}_w{a}.t & {tag}_w{b}.f) | ({tag}_w{a}.f & {tag}_w{b}.t) -> {tag}_w{out}.t+"
                );
                let _ = writeln!(
                    prs,
                    "~{tag}_w{a}.t & ~{tag}_w{a}.f & ~{tag}_w{b}.t & ~{tag}_w{b}.f -> {tag}_w{out}.t-"
                );
                let _ = writeln!(
                    prs,
                    "({tag}_w{a}.t & {tag}_w{b}.t) | ({tag}_w{a}.f & {tag}_w{b}.f) -> {tag}_w{out}.f+"
                );
                let _ = writeln!(
                    prs,
                    "~{tag}_w{a}.t & ~{tag}_w{a}.f & ~{tag}_w{b}.t & ~{tag}_w{b}.f -> {tag}_w{out}.f-"
                );
            }
            LatGate::And(a, b, out) => {
                let _ = writeln!(prs, "{tag}_w{a}.t & {tag}_w{b}.t -> {tag}_w{out}.t+");
                let _ = writeln!(prs, "~{tag}_w{a}.t & ~{tag}_w{b}.t -> {tag}_w{out}.t-");
                let _ = writeln!(
                    prs,
                    "({tag}_w{a}.f & {tag}_w{b}.t) | ({tag}_w{a}.f & {tag}_w{b}.f) | ({tag}_w{a}.t & {tag}_w{b}.f) -> {tag}_w{out}.f+"
                );
                let _ = writeln!(
                    prs,
                    "~{tag}_w{a}.t & ~{tag}_w{a}.f & ~{tag}_w{b}.t & ~{tag}_w{b}.f -> {tag}_w{out}.f-"
                );
            }
        }
    }

    // 2. Bristol Fashion requires outputs contiguously at `num_wires - n_out .. num_wires`:
    // append the contiguous output buffer strictly to `bristol_gates` (never to `.prs`!).
    let mut bristol_gates = core_gates;
    let mut bristol_c0 = const0_wire_opt;
    let z_wire = get_const0_wire(&mut bristol_c0, &mut alloc, &mut bristol_gates);
    for &ow in &raw_outs {
        let fout = alloc();
        bristol_gates.push(LatGate::Xor(ow, z_wire, fout));
    }

    let num_wires = next_wire;
    let num_gates = bristol_gates.len();
    let mut bristol = String::new();
    let _ = writeln!(bristol, "{num_gates} {num_wires}");
    let _ = writeln!(bristol, "1 {n_in}");
    let _ = writeln!(bristol, "1 {n_out}\n");
    for g in &bristol_gates {
        match *g {
            LatGate::Const0(out) => {
                let _ = writeln!(bristol, "2 1 0 0 {out} XOR");
            }
            LatGate::Inv(a, out) => {
                let _ = writeln!(bristol, "1 1 {a} {out} INV");
            }
            LatGate::Xor(a, b, out) => {
                let _ = writeln!(bristol, "2 1 {a} {b} {out} XOR");
            }
            LatGate::And(a, b, out) => {
                let _ = writeln!(bristol, "2 1 {a} {b} {out} AND");
            }
        }
    }

    (
        LatticeCircuitSpec {
            tag: tag.into(),
            domain,
            bank: bank.to_vec(),
            targets: targets.to_vec(),
            paid_and_gates: paid_and,
            uses_const0,
            bristol_block: bristol,
            prs_block: prs,
            prs_out_wires: raw_outs,
        },
        free_xor,
    )
}

/// Parses and simulates an emitted Bristol Fashion netlist text across all `0..domain` cases.
pub fn verify_bristol_block(spec: &LatticeCircuitSpec) -> Result<(), String> {
    let mut lines = spec
        .bristol_block
        .lines()
        .map(str::trim)
        .filter(|l| !l.is_empty());
    let hdr = lines
        .next()
        .ok_or_else(|| format!("empty Bristol block '{}'", spec.tag))?;
    let hparts: Vec<usize> = hdr
        .split_whitespace()
        .map(|s| s.parse::<usize>().map_err(|e| e.to_string()))
        .collect::<Result<_, _>>()?;
    let (num_gates, num_wires) = (hparts[0], hparts[1]);
    let _in_hdr = lines.next().ok_or("missing Bristol input header")?;
    let _out_hdr = lines.next().ok_or("missing Bristol output header")?;

    let mut ops = Vec::with_capacity(num_gates);
    let mut and_count = 0usize;
    for gl in lines {
        let p: Vec<&str> = gl.split_whitespace().collect();
        match p.as_slice() {
            ["1", "1", a, out, "INV"] => {
                ops.push(LatGate::Inv(
                    a.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                    out.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                ));
            }
            ["2", "1", a, b, out, "XOR"] => {
                ops.push(LatGate::Xor(
                    a.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                    b.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                    out.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                ));
            }
            ["2", "1", a, b, out, "AND"] => {
                and_count += 1;
                ops.push(LatGate::And(
                    a.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                    b.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                    out.parse()
                        .map_err(|e: std::num::ParseIntError| e.to_string())?,
                ));
            }
            other => {
                return Err(format!(
                    "malformed Bristol gate in '{}': {:?}",
                    spec.tag, other
                ))
            }
        }
    }
    if ops.len() != num_gates {
        return Err(format!(
            "Bristol gate count mismatch in '{}': header {num_gates} vs {}",
            spec.tag,
            ops.len()
        ));
    }
    if and_count != spec.paid_and_gates {
        return Err(format!(
            "Bristol paid AND gate count mismatch in '{}': {and_count} vs {}",
            spec.tag, spec.paid_and_gates
        ));
    }

    for case_i in 0..spec.domain {
        let mut w = vec![false; num_wires];
        for (wi, &m) in spec.bank.iter().enumerate() {
            w[wi] = ((m >> case_i) & 1) == 1;
        }
        for op in &ops {
            match *op {
                LatGate::Const0(out) => w[out] = false,
                LatGate::Inv(a, out) => w[out] = !w[a],
                LatGate::Xor(a, b, out) => w[out] = w[a] ^ w[b],
                LatGate::And(a, b, out) => w[out] = w[a] & w[b],
            }
        }
        for (ti, &tm) in spec.targets.iter().enumerate() {
            let out_w = num_wires - spec.targets.len() + ti;
            let exp = ((tm >> case_i) & 1) == 1;
            if w[out_w] != exp {
                return Err(format!(
                    "Bristol evaluation mismatch in '{}' at case {case_i}, output {ti}",
                    spec.tag
                ));
            }
        }
    }
    Ok(())
}

struct PrsRule {
    guard_conjuncts: Vec<Vec<(String, bool)>>,
    target: String,
    drive_high: bool,
}

fn parse_prs_rules(prs_text: &str) -> Result<Vec<PrsRule>, String> {
    let mut rules = Vec::new();
    let mut seen_up: BTreeSet<String> = BTreeSet::new();
    let mut seen_dn: BTreeSet<String> = BTreeSet::new();

    for raw in prs_text.lines() {
        let line = raw.trim();
        if line.is_empty() || line.starts_with("//") {
            continue;
        }
        let (lhs, rhs) = line
            .split_once("->")
            .ok_or_else(|| format!("malformed PRS rule '{line}'"))?;
        let rhs = rhs.trim();
        let (target, drive_high) = if let Some(t) = rhs.strip_suffix('+') {
            let name = t.trim().to_string();
            if !seen_up.insert(name.clone()) {
                return Err(format!(
                    "QDI .prs multi-driver short: duplicate pull-up rule on rail '{name}'"
                ));
            }
            (name, true)
        } else if let Some(t) = rhs.strip_suffix('-') {
            let name = t.trim().to_string();
            if !seen_dn.insert(name.clone()) {
                return Err(format!(
                    "QDI .prs multi-driver short: duplicate pull-down rule on rail '{name}'"
                ));
            }
            (name, false)
        } else {
            return Err(format!("PRS target missing +/- in '{line}'"));
        };
        let mut disj = Vec::new();
        for term in lhs.split('|') {
            let clean = term.trim().trim_start_matches('(').trim_end_matches(')');
            let mut conj = Vec::new();
            let mut pos_lits: BTreeSet<String> = BTreeSet::new();
            for lit in clean.split('&') {
                let l = lit.trim();
                if let Some(neg) = l.strip_prefix('~') {
                    conj.push((neg.trim().to_string(), false));
                } else {
                    pos_lits.insert(l.to_string());
                    conj.push((l.to_string(), true));
                }
            }
            // Reject dead dual-rail tautology guards (`x.t & x.f`) statically!
            for pl in &pos_lits {
                if let Some(stem) = pl.strip_suffix(".t") {
                    if pos_lits.contains(&format!("{stem}.f")) {
                        return Err(format!(
                            "QDI .prs forbidden dual-rail tautology guard '{stem}.t & {stem}.f' in '{line}'"
                        ));
                    }
                }
            }
            disj.push(conj);
        }
        rules.push(PrsRule {
            guard_conjuncts: disj,
            target,
            drive_high,
        });
    }
    Ok(rules)
}

fn settle_prs(rules: &[PrsRule], state: &mut BTreeMap<String, bool>) -> Result<(), String> {
    let eval_guard = |r: &PrsRule, st: &BTreeMap<String, bool>| -> bool {
        r.guard_conjuncts.iter().any(|conj| {
            conj.iter().all(|(name, pos)| {
                let val = *st.get(name).unwrap_or(&false);
                if *pos {
                    val
                } else {
                    !val
                }
            })
        })
    };

    for _ in 0..512 {
        let mut changed = false;
        for r in rules {
            let up_fires = r.drive_high && eval_guard(r, state);
            let dn_fires = !r.drive_high && eval_guard(r, state);
            if up_fires || dn_fires {
                let cur = *state.get(&r.target).unwrap_or(&false);
                if cur != r.drive_high {
                    state.insert(r.target.clone(), r.drive_high);
                    changed = true;
                }
            }
        }
        if !changed {
            return Ok(());
        }
    }
    Err("QDI .prs simulation failed to converge (oscillation or driver fight)".into())
}

/// Simulates an individual `.prs` block across all `0..domain` cases.
pub fn verify_prs_block(spec: &LatticeCircuitSpec) -> Result<(), String> {
    verify_prs_whole_file(&spec.prs_block, std::slice::from_ref(spec))
}

/// Simulates the ENTIRE concatenated `.prs` file across all blocks simultaneously from
/// spacer `(0, 0)` -> differential token `(1, 0)/(0, 1)` -> return-to-zero spacer `(0, 0)`.
pub fn verify_prs_whole_file(prs_text: &str, specs: &[LatticeCircuitSpec]) -> Result<(), String> {
    let rules = parse_prs_rules(prs_text)?;
    if specs.is_empty() {
        return Ok(());
    }
    let max_domain = specs.iter().map(|s| s.domain).max().unwrap_or(0);
    if max_domain == 0 {
        return Ok(());
    }

    for step_i in 0..max_domain {
        let mut state: BTreeMap<String, bool> = BTreeMap::new();
        // 1. Token phase: drive all block inputs simultaneously
        for sp in specs {
            let case_i = step_i % sp.domain;
            let tag = &sp.tag;
            if sp.uses_const0 {
                state.insert(format!("{tag}_const0.t"), false);
                state.insert(format!("{tag}_const0.f"), true);
            }
            if sp.bank.is_empty() {
                state.insert(format!("{tag}_w0.t"), false);
                state.insert(format!("{tag}_w0.f"), true);
            } else {
                for (wi, &m) in sp.bank.iter().enumerate() {
                    let bit = ((m >> case_i) & 1) == 1;
                    state.insert(format!("{tag}_w{wi}.t"), bit);
                    state.insert(format!("{tag}_w{wi}.f"), !bit);
                }
            }
        }
        settle_prs(&rules, &mut state)?;

        // Check zero `(1, 1)` short on ANY rail in the global state map
        for (rail, &v) in &state {
            if v {
                if let Some(stem) = rail.strip_suffix(".t") {
                    if *state.get(&format!("{stem}.f")).unwrap_or(&false) {
                        return Err(format!(
                            "QDI dual-rail short (1,1) on rail '{stem}' at step {step_i}"
                        ));
                    }
                }
            }
        }

        // Check all block outputs match exact target truth tables
        for sp in specs {
            let case_i = step_i % sp.domain;
            let tag = &sp.tag;
            for (ti, &tm) in sp.targets.iter().enumerate() {
                let ow = sp.prs_out_wires[ti];
                let rt = *state.get(&format!("{tag}_w{ow}.t")).unwrap_or(&false);
                let rf = *state.get(&format!("{tag}_w{ow}.f")).unwrap_or(&false);
                if !rt && !rf {
                    return Err(format!(
                        "QDI output {tag}_w{ow} stuck in spacer (0,0) at case {case_i}"
                    ));
                }
                let exp = ((tm >> case_i) & 1) == 1;
                if rt != exp || rf == exp {
                    return Err(format!(
                        "QDI .prs output mismatch on {tag}_w{ow} at case {case_i}, target {ti}"
                    ));
                }
            }
        }

        // 2. Return-to-zero spacer phase: clear all inputs across all blocks to `(0, 0)`
        for sp in specs {
            let tag = &sp.tag;
            if sp.uses_const0 {
                state.insert(format!("{tag}_const0.t"), false);
                state.insert(format!("{tag}_const0.f"), false);
            }
            let n_in = sp.bank.len().max(1);
            for wi in 0..n_in {
                state.insert(format!("{tag}_w{wi}.t"), false);
                state.insert(format!("{tag}_w{wi}.f"), false);
            }
        }
        settle_prs(&rules, &mut state)?;
        for (rail, &val) in &state {
            if val {
                return Err(format!(
                    "QDI whole-file return-to-zero spacer failure: rail '{rail}' remained high"
                ));
            }
        }
    }
    Ok(())
}

fn ceil_log2(n: usize) -> usize {
    if n <= 1 {
        1
    } else {
        (usize::BITS - (n - 1).leading_zeros()) as usize
    }
}
