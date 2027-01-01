use crate::ast::*;
use crate::checker::CheckedEnv;
use crate::dictionary::{
    affine_span, cancellation_dual, compile_reversible_quotient, derive_formula, eval_covers,
    eval_force, eval_panel_cost_jw, eval_shared_build, eval_switch, CoversVal, ForceVal,
    FormulaVal, IntPort, IntTL, LineVal, QuotientSynthesis, SignedWordVal,
};
use obelisk_core::otherness::Space;
use serde_json::{json, Value};
use std::collections::{BTreeMap, BTreeSet};
use std::fmt;

#[derive(Debug, Clone)]
pub struct EvalError {
    pub message: String,
}

impl fmt::Display for EvalError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "evaluation error: {}", self.message)
    }
}

impl std::error::Error for EvalError {}

/// Endogenous multi-end operator transformation (replaces raw integer transition arrays).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum EndoTransform {
    Turn { actor_coord: u64, label: usize },
    Produce { actor_coord: u64, label: usize },
    Braid { steps: Vec<usize>, label: usize },
    ComposeRight { rhs: LineVal, label: usize },
    EnactDual { label: usize },
    EnactInv { label: usize },
    EnactMul { rhs: SignedWordVal, label: usize },
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Val {
    Bit(u64),
    Int(i64),
    Str(String),
    Port {
        id: usize,
        name: String,
        coords: Option<IntPort>,
    },
    Line {
        line: LineVal,
        p_name: String,
        q_name: String,
        coords: Option<(IntPort, IntPort)>,
        tl: Option<IntTL>,
    },
    Profile {
        coord: u64,
        full_row: u64,
        representatives: Vec<String>,
    },
    Graph {
        rows: Vec<u64>,
    },
    Transform(EndoTransform),
    CaseDomain(Vec<Val>),
    Word(SignedWordVal),
    Formula(FormulaVal),
    Reading(Vec<u64>),
    Quotient(QuotientSynthesis),
    Witness {
        omega: i128,
        sq: i128,
        on_shared_port: bool,
    },
    Force(ForceVal),
    List(Vec<Val>),
}

#[derive(Debug, Clone)]
pub struct GateStep {
    pub left_mask: u64,
    pub left_expr: Vec<usize>,
    pub left_const: bool,
    pub right_mask: u64,
    pub right_expr: Vec<usize>,
    pub right_const: bool,
    pub out_mask: u64,
}

#[derive(Debug, Clone)]
pub struct DtmRule {
    pub state: usize,
    pub in_sym: u8,
    pub cert_sym: u8,
    pub work_sym: usize,
    pub next_state: usize,
    pub in_move: u8,
    pub cert_move: u8,
    pub work_write: usize,
    pub work_move: u8,
}

#[derive(Debug, Clone)]
pub struct DtmSpec {
    pub num_states: usize,
    pub work_syms: usize,
    pub num_tapes: usize,
    pub accept_states: Vec<bool>,
    pub rules: Vec<DtmRule>,
    pub bound_c: usize,
    pub bound_k: usize,
}

impl DtmSpec {
    /// Checks whether this DTM is literally the canonical 3-state linear-time `evenOnes` parity machine.
    pub fn is_canonical_parity_dtm(&self) -> bool {
        if self.num_states != 3
            || self.num_tapes != 0
            || self.accept_states != vec![false, true, false]
            || self.bound_c != 2
            || self.bound_k != 1
            || self.rules.len() != 5
        {
            return false;
        }
        let expected = [
            (0usize, 0u8, 1usize, 2u8),
            (1, 1, 1, 2),
            (1, 2, 2, 2),
            (2, 1, 2, 2),
            (2, 2, 1, 2),
        ];
        self.rules
            .iter()
            .zip(expected.iter())
            .all(|(r, &(q, ins, qn, mv))| {
                r.state == q && r.in_sym == ins && r.next_state == qn && r.in_move == mv
            })
    }
}

/// Symbolic algebraic AST provenance emitted directly into `.cert.lean` so Lean 4.36.0
/// evaluates `braid`, `turn`, `produce`, `compare`, and `SignedWord` itself (closing the snapshot gap).
#[derive(Debug, Clone)]
pub enum LeanAlgExpr {
    ProfileAtom(usize),
    ProfileRef(String),
    ProfileOther(Box<LeanAlgExpr>, Box<LeanAlgExpr>),
    ProfileTurn(Box<LeanAlgExpr>, Box<LeanAlgExpr>),
    ProfileProduce(Box<LeanAlgExpr>, Box<LeanAlgExpr>),
    TupleLit(Vec<LeanAlgExpr>),
    TupleRef(String),
    TupleBraid(Box<LeanAlgExpr>, Vec<usize>),
    BitConst(bool),
    BitRef(String),
    BitCompare(Box<LeanAlgExpr>, Box<LeanAlgExpr>),
    BitWordSign(Box<LeanAlgExpr>),
    WordLit(Vec<char>, u8), // (site tokens in {I,X,Z,J,Y}, extra phase 0..3)
    WordRef(String),
    WordMul(Box<LeanAlgExpr>, Box<LeanAlgExpr>),
    WordDual(Box<LeanAlgExpr>),
    WordInv(Box<LeanAlgExpr>),
}

#[derive(Debug, Clone)]
pub enum LeanAlgCheck {
    Profile {
        name: String,
        expr: LeanAlgExpr,
        expected_answers: Vec<bool>,
    },
    Tuple {
        name: String,
        expr: LeanAlgExpr,
        expected_head_answers: Vec<bool>,
    },
    Bit {
        name: String,
        expr: LeanAlgExpr,
        expected: bool,
    },
    Word {
        name: String,
        width: usize,
        expr: LeanAlgExpr,
        expected: SignedWordVal,
    },
}

#[derive(Debug, Clone)]
pub enum LeanCaseDomain {
    Profiles(Vec<LeanAlgExpr>),
    Tuples(Vec<LeanAlgExpr>),
    Lines(Vec<(usize, usize)>),
    Words(usize, Vec<LeanAlgExpr>),
}

#[derive(Debug, Clone)]
pub enum LeanEndoStep {
    TurnProfile {
        case_name: String,
        actor: LeanAlgExpr,
    },
    ProduceProfile {
        case_name: String,
        actor: LeanAlgExpr,
    },
    BraidTuple {
        case_name: String,
        steps: Vec<usize>,
    },
    ComposeLine {
        case_name: String,
        rhs_p: usize,
        rhs_q: usize,
    },
    EnactWordDual {
        case_name: String,
        width: usize,
    },
    EnactWordInv {
        case_name: String,
        width: usize,
    },
    EnactWordMul {
        case_name: String,
        width: usize,
        rhs: LeanAlgExpr,
    },
}

#[derive(Debug, Clone)]
pub enum LeanReadExpr {
    Ref(String),
    BitList(Vec<String>),
    ProfileProbe(LeanAlgExpr),
    CompareProfiles {
        probe: LeanAlgExpr,
        case_name: String,
    },
    CompareLinePort {
        port_id: usize,
        case_name: String,
    },
    Other(Box<LeanReadExpr>, Box<LeanReadExpr>),
    Change(Box<LeanReadExpr>, Box<LeanReadExpr>),
    PackJoint {
        cols: Vec<LeanReadExpr>,
        domain: usize,
    },
    CompileQuotient {
        domain: usize,
        view: Box<LeanReadExpr>,
        steps: Vec<LeanEndoStep>,
    },
}

#[derive(Debug, Clone)]
pub enum LeanProofPayload {
    CoversProved {
        domain: usize,
        r: Vec<u64>,
        r_expr: Option<LeanReadExpr>,
        q: Vec<u64>,
        q_expr: Option<LeanReadExpr>,
    },
    CoversRefuted {
        domain: usize,
        r: Vec<u64>,
        r_expr: Option<LeanReadExpr>,
        q: Vec<u64>,
        q_expr: Option<LeanReadExpr>,
        left: usize,
        right: usize,
    },
    ForceChecked {
        domain: usize,
        w_vec: Vec<u64>,
        w_expr: Option<LeanReadExpr>,
        fibre: u64,
        q_vec: Vec<bool>,
        q_expr: Option<LeanReadExpr>,
        outcome: ForceVal,
    },
    SwitchChecked {
        n_vars: usize,
        clauses: Vec<[i32; 3]>,
        outcome: ForceVal,
    },
    PerpChecked {
        domain: usize,
        packed_reads: Vec<u64>,
        reads_expr: Option<LeanReadExpr>,
        twin_pair: Option<(usize, usize)>,
    },
    CancelChecked {
        domain: usize,
        bank_masks: Vec<u64>,
        subset: Vec<usize>,
        in_dual: bool,
    },
    DeriveProved {
        domain: usize,
        k_reads: usize,
        reads_mat: Vec<Vec<bool>>,
        col_exprs: Option<Vec<LeanReadExpr>>,
        target: Vec<bool>,
        target_expr: Option<LeanReadExpr>,
        formula: FormulaVal,
    },
    DeriveRefuted {
        domain: usize,
        k_reads: usize,
        reads_mat: Vec<Vec<bool>>,
        col_exprs: Option<Vec<LeanReadExpr>>,
        target: Vec<bool>,
        target_expr: Option<LeanReadExpr>,
        left: usize,
        right: usize,
    },
    WitnessChecked {
        c_ports: (IntPort, IntPort),
        a_ports: (IntPort, IntPort),
        b_ports: (IntPort, IntPort),
        omega: i128,
        sq: i128,
        on_shared_port: bool,
    },
    ComposeChecked {
        p_id: usize,
        q1_id: usize,
        q2_id: usize,
        r_id: usize,
        coords: Option<(IntPort, IntPort, IntPort)>,
        valid: bool,
    },
    CompileChecked {
        domain: usize,
        class_of: Vec<u64>,
        cls_expr: Option<LeanReadExpr>,
        view: Vec<u64>,
        view_expr: Option<LeanReadExpr>,
        transitions: Vec<Vec<usize>>,
        endo_steps: Option<Vec<LeanEndoStep>>,
        expected_classes: usize,
        actual_classes: usize,
        matched: bool,
    },
    ReuseProved {
        states: usize,
        actions: usize,
        transitions: Vec<Vec<usize>>,
        enabled: Vec<Vec<bool>>,
        r: Vec<u64>,
        r_expr: Option<LeanReadExpr>,
        endo_steps: Option<Vec<LeanEndoStep>>,
        labels: Vec<usize>,
    },
    ReuseRefuted {
        states: usize,
        actions: usize,
        transitions: Vec<Vec<usize>>,
        enabled: Vec<Vec<bool>>,
        r: Vec<u64>,
        r_expr: Option<LeanReadExpr>,
        endo_steps: Option<Vec<LeanEndoStep>>,
        labels: Vec<usize>,
        s: usize,
        t: usize,
        a: usize,
        b: usize,
    },
    ReversibleProved {
        domain: usize,
        actions: usize,
        w_vec: Vec<u64>,
        w_expr: Option<LeanReadExpr>,
        view_vec: Vec<u64>,
        view_expr: Option<LeanReadExpr>,
        transforms: Vec<Vec<usize>>,
        endo_steps: Option<Vec<LeanEndoStep>>,
    },
    ReversibleRefuted {
        domain: usize,
        actions: usize,
        w_vec: Vec<u64>,
        w_expr: Option<LeanReadExpr>,
        view_vec: Vec<u64>,
        view_expr: Option<LeanReadExpr>,
        transforms: Vec<Vec<usize>>,
        endo_steps: Option<Vec<LeanEndoStep>>,
        collision: (usize, usize, usize),
    },
    BuildProved {
        domain: usize,
        bank: Vec<u64>,
        targets: Vec<u64>,
        gates: Vec<GateStep>,
        target_exprs: Vec<(Vec<usize>, bool)>,
    },
    BuildRefutedZero {
        domain: usize,
        bank: Vec<u64>,
        failing_target: u64,
        cancel_subset: Vec<usize>,
    },
    BuildRefutedOne {
        domain: usize,
        bank: Vec<u64>,
        targets: Vec<u64>,
    },
    EncodeProved {
        domain: usize,
        bank: Vec<u64>,
        panel: Vec<u64>,
        target: u64,
        gates: Vec<GateStep>,
        panel_exprs: Vec<(Vec<usize>, bool)>,
    },
    EncodeRefutedOneOne {
        domain: usize,
        bank: Vec<u64>,
        target: u64,
    },
    DecideChecked {
        dtm: DtmSpec,
        tests: Vec<(Vec<bool>, bool)>,
        all_pass: bool,
        failing_idx: Option<usize>,
    },
    PerpInfChecked {
        is_nonuniform_barrier: bool,
        dtm: Option<DtmSpec>,
        pairs: Vec<(Vec<bool>, Vec<bool>)>,
        threshold: usize,
        eventual_blind: bool,
    },
}

#[derive(Debug, Clone)]
pub struct JudgmentOutcome {
    pub index: usize,
    pub mode: JudgmentMode,
    pub head: DictWord,
    pub goal_summary: String,
    pub verdict: Verdict,
    pub satisfied: bool,
    pub evidence: Value,
    pub lean_payload: LeanProofPayload,
}

#[derive(Debug)]
pub struct ExecutionReport {
    pub model_name: String,
    pub space_summary: Value,
    pub occurrence_summary: Value,
    pub derived_hyperedges: Value,
    pub values: BTreeMap<String, Value>,
    pub raw_vals: BTreeMap<String, Val>,
    pub active_lines: Vec<(String, LineVal)>,
    pub alg_checks: Vec<LeanAlgCheck>,
    pub case_decls: Vec<(String, LeanCaseDomain)>,
    pub read_decls: Vec<(String, LeanReadExpr)>,
    pub judgments: Vec<JudgmentOutcome>,
    pub all_satisfied: bool,
}

pub struct Runtime<'a> {
    pub env: &'a CheckedEnv,
    pub vals: BTreeMap<String, Val>,
    pub active_lines: Vec<(String, LineVal)>,
    pub alg_syms: BTreeMap<String, LeanAlgExpr>,
    pub case_syms: BTreeMap<String, (usize, LeanCaseDomain)>,
    pub read_syms: BTreeMap<String, (usize, LeanReadExpr)>,
    pub next_anon_port: usize,
    pub next_transform_label: usize,
}

impl<'a> Runtime<'a> {
    pub fn new(env: &'a CheckedEnv) -> Self {
        let mut vals = BTreeMap::new();
        let mut alg_syms = BTreeMap::new();
        for (idx, name) in env.ports.iter().enumerate() {
            let coords = env.port_coords.get(name).map(|&(u, v)| IntPort {
                u: u as i128,
                v: v as i128,
            });
            vals.insert(
                name.clone(),
                Val::Port {
                    id: idx,
                    name: name.clone(),
                    coords,
                },
            );
            if idx < env.d_port_count && env.d_rows.is_some() {
                alg_syms.insert(name.clone(), LeanAlgExpr::ProfileAtom(idx));
            }
        }
        if let Some(d_rows) = &env.d_rows {
            vals.insert(
                "compare".into(),
                Val::Graph {
                    rows: d_rows.clone(),
                },
            );
        }
        Self {
            env,
            vals,
            active_lines: Vec::new(),
            alg_syms,
            case_syms: BTreeMap::new(),
            read_syms: BTreeMap::new(),
            next_anon_port: env.ports.len() + 1000,
            next_transform_label: 0,
        }
    }

    fn alloc_label(&mut self) -> usize {
        let l = self.next_transform_label;
        self.next_transform_label += 1;
        l
    }

    fn space(&self) -> Result<(&Space, &[u64]), EvalError> {
        match (&self.env.space, &self.env.d_rows) {
            (Some(s), Some(d)) => Ok((s, d.as_slice())),
            _ => Err(EvalError {
                message: "operation requires 'compare' in model".into(),
            }),
        }
    }

    fn make_profile(&self, coord: u64) -> Result<Val, EvalError> {
        let (sp, _) = self.space()?;
        let full_row = sp.profile(coord);
        let mut reps = Vec::new();
        for (idx, &r) in sp.rows.iter().enumerate() {
            if r == coord {
                if let Some(name) = self.env.ports.get(idx) {
                    reps.push(name.clone());
                }
            }
        }
        Ok(Val::Profile {
            coord,
            full_row,
            representatives: reps,
        })
    }

    fn to_coord(&self, v: &Val) -> Result<u64, EvalError> {
        let (sp, _) = self.space()?;
        match v {
            Val::Port { id, .. } => sp.rows.get(*id).copied().ok_or_else(|| EvalError {
                message: format!("port index {id} out of range of compare table D"),
            }),
            Val::Profile { coord, .. } => Ok(*coord),
            Val::List(slots) if !slots.is_empty() => self.to_coord(&slots[0]),
            other => Err(EvalError {
                message: format!("expected Port or Profile, got {:?}", other),
            }),
        }
    }

    fn to_u64_vec(&self, v: &Val) -> Result<Vec<u64>, EvalError> {
        match v {
            Val::Reading(r) => Ok(r.clone()),
            Val::Quotient(q) => Ok(q.class_of.iter().map(|&c| c as u64).collect()),
            Val::Port { id, .. } => {
                let (_, d) = self.space()?;
                let n = d.len();
                let row = d[*id];
                Ok((0..n).map(|j| (row >> j) & 1).collect())
            }
            Val::Profile { full_row, .. } => {
                let (_, d) = self.space()?;
                let n = d.len();
                Ok((0..n).map(|j| (*full_row >> j) & 1).collect())
            }
            Val::List(items) => {
                if items.is_empty() {
                    return Ok(vec![]);
                }
                if items.iter().all(|x| matches!(x, Val::Bit(_) | Val::Int(_))) {
                    let mut out = Vec::with_capacity(items.len());
                    for x in items {
                        match x {
                            Val::Bit(b) => out.push(*b),
                            Val::Int(i) if *i >= 0 => out.push(*i as u64),
                            _ => {
                                return Err(EvalError {
                                    message: "reading entries must be non-negative integers".into(),
                                })
                            }
                        }
                    }
                    Ok(out)
                } else {
                    let cols: Vec<Vec<u64>> = items
                        .iter()
                        .map(|item| self.to_u64_vec(item))
                        .collect::<Result<_, _>>()?;
                    let len = cols[0].len();
                    if cols.iter().any(|c| c.len() != len) {
                        return Err(EvalError {
                            message: "joint reading columns have mismatched case lengths".into(),
                        });
                    }
                    let mut seen: BTreeMap<Vec<u64>, u64> = BTreeMap::new();
                    let mut packed = Vec::with_capacity(len);
                    for i in 0..len {
                        let tuple: Vec<u64> = cols.iter().map(|c| c[i]).collect();
                        let next_id = seen.len() as u64;
                        let code = *seen.entry(tuple).or_insert(next_id);
                        packed.push(code);
                    }
                    Ok(packed)
                }
            }
            other => Err(EvalError {
                message: format!("cannot interpret {:?} as a case reading vector", other),
            }),
        }
    }

    fn to_bool_vec(&self, v: &Val) -> Result<Vec<bool>, EvalError> {
        let u = self.to_u64_vec(v)?;
        let mut out = Vec::with_capacity(u.len());
        for x in u {
            match x {
                0 => out.push(false),
                1 => out.push(true),
                other => {
                    return Err(EvalError {
                        message: format!("expected Boolean 0/1 reading, found {other}"),
                    })
                }
            }
        }
        Ok(out)
    }

    fn to_truth_mask(&self, v: &Val) -> Result<(usize, u64), EvalError> {
        let bvec = self.to_bool_vec(v)?;
        if bvec.is_empty() || bvec.len() > 64 {
            return Err(EvalError {
                message: format!("truth mask requires 1..=64 cases, got {}", bvec.len()),
            });
        }
        let mut mask = 0u64;
        for (i, &b) in bvec.iter().enumerate() {
            if b {
                mask |= 1u64 << i;
            }
        }
        Ok((bvec.len(), mask))
    }

    fn to_reads_matrix(&self, v: &Val) -> Result<(usize, usize, Vec<Vec<bool>>), EvalError> {
        let Val::List(cols) = v else {
            let single = self.to_bool_vec(v)?;
            let n = single.len();
            let rows = single.into_iter().map(|b| vec![b]).collect();
            return Ok((n, 1, rows));
        };
        if cols.is_empty() {
            let n = self.env.case_count.unwrap_or(1);
            return Ok((n, 0, vec![vec![]; n]));
        }
        let parsed_cols: Vec<Vec<bool>> = cols
            .iter()
            .map(|c| self.to_bool_vec(c))
            .collect::<Result<_, _>>()?;
        let n = parsed_cols[0].len();
        if parsed_cols.iter().any(|c| c.len() != n) {
            return Err(EvalError {
                message: "all read columns in derive/perp/cancel must have identical case count"
                    .into(),
            });
        }
        let k = parsed_cols.len();
        let mut rows = vec![vec![false; k]; n];
        for (r_idx, col) in parsed_cols.iter().enumerate() {
            for (case_idx, &b) in col.iter().enumerate() {
                rows[case_idx][r_idx] = b;
            }
        }
        Ok((n, k, rows))
    }

    /// Evaluates endogenous `EndoTransform`s across an active `CaseDomain` `X = [x_0, ..., x_{N-1}]`.
    #[allow(clippy::type_complexity)]
    fn realize_endogenous_transforms(
        &self,
        domain_val: &Val,
        transforms_val: &Val,
    ) -> Result<(Vec<Vec<usize>>, Vec<Vec<bool>>, Vec<usize>), EvalError> {
        let Val::CaseDomain(cases) = domain_val else {
            return Err(EvalError {
                message: "expected a declared 'case' domain of active Obelisk configurations"
                    .into(),
            });
        };
        let Val::List(t_list) = transforms_val else {
            return Err(EvalError {
                message: "transforms must be a list of endogenous operators [...]".into(),
            });
        };
        if t_list.is_empty() {
            return Err(EvalError {
                message: "transforms list cannot be empty".into(),
            });
        }
        let n = cases.len();
        let m = t_list.len();
        let mut tr_by_state = vec![vec![0usize; m]; n];
        let mut en_by_state = vec![vec![true; m]; n];
        let mut labels = Vec::with_capacity(m);

        for (a_idx, tv) in t_list.iter().enumerate() {
            let Val::Transform(endo) = tv else {
                return Err(EvalError {
                    message: "raw integer transition tables are forbidden; transforms must be endogenous dictionary operators (turn(p), produce(p), braid(steps), compose(line), enact(...))".into(),
                });
            };
            let _ = match endo {
                EndoTransform::Turn { label, .. }
                | EndoTransform::Produce { label, .. }
                | EndoTransform::Braid { label, .. }
                | EndoTransform::ComposeRight { label, .. }
                | EndoTransform::EnactDual { label }
                | EndoTransform::EnactInv { label }
                | EndoTransform::EnactMul { label, .. } => *label,
            };
            labels.push(a_idx);

            for (s_idx, item) in cases.iter().enumerate() {
                match endo {
                    EndoTransform::Turn { actor_coord, .. } => {
                        let (sp, _) = self.space()?;
                        let x_c = self.to_coord(item)?;
                        let next_c = sp.turn(*actor_coord, x_c);
                        let tgt = self.find_coord_in_domain(cases, next_c)?;
                        tr_by_state[s_idx][a_idx] = tgt;
                        en_by_state[s_idx][a_idx] = true;
                    }
                    EndoTransform::Produce { actor_coord, .. } => {
                        let (sp, _) = self.space()?;
                        let x_c = self.to_coord(item)?;
                        let next_c = if sp.b(*actor_coord, x_c) == 1 {
                            *actor_coord ^ x_c
                        } else {
                            0
                        };
                        let tgt = self.find_coord_in_domain(cases, next_c)?;
                        tr_by_state[s_idx][a_idx] = tgt;
                        en_by_state[s_idx][a_idx] = true;
                    }
                    EndoTransform::Braid { steps, .. } => {
                        let (sp, _) = self.space()?;
                        let Val::List(slots) = item else {
                            return Err(EvalError {
                                message: "braid(steps) transform requires multi-slot tuple cases"
                                    .into(),
                            });
                        };
                        let mut coords: Vec<u64> = slots
                            .iter()
                            .map(|s| self.to_coord(s))
                            .collect::<Result<_, _>>()?;
                        for &st in steps {
                            if st + 1 >= coords.len() {
                                return Err(EvalError {
                                    message: "braid slot index out of range".into(),
                                });
                            }
                            let a = coords[st];
                            let x = coords[st + 1];
                            coords[st] = sp.turn(a, x);
                            coords[st + 1] = a;
                        }
                        let tgt = self.find_tuple_in_domain(cases, &coords)?;
                        tr_by_state[s_idx][a_idx] = tgt;
                        en_by_state[s_idx][a_idx] = true;
                    }
                    EndoTransform::ComposeRight { rhs, .. } => {
                        let Val::Line { line, .. } = item else {
                            return Err(EvalError {
                                message: "compose(E_qr) transform requires a Line case domain"
                                    .into(),
                            });
                        };
                        match line.compose(*rhs) {
                            Ok(composed) => {
                                let tgt = cases
                                    .iter()
                                    .position(|c| {
                                        matches!(c, Val::Line { line: l, .. } if *l == composed)
                                    })
                                    .ok_or_else(|| EvalError {
                                        message: format!(
                                            "CaseDomain not closed under enabled compose -> ({}, {})",
                                            composed.p, composed.q
                                        ),
                                    })?;
                                tr_by_state[s_idx][a_idx] = tgt;
                                en_by_state[s_idx][a_idx] = true;
                            }
                            Err(_) => {
                                // Endogenous refusal (`PortMismatch` or `NoIdleState` 1-end Borel collapse)
                                tr_by_state[s_idx][a_idx] = s_idx;
                                en_by_state[s_idx][a_idx] = false;
                            }
                        }
                    }
                    EndoTransform::EnactDual { .. } => {
                        let Val::Word(w) = item else {
                            return Err(EvalError {
                                message: "enact('dual') transform requires a Word case domain"
                                    .into(),
                            });
                        };
                        let nw = w.dual();
                        let tgt = cases
                            .iter()
                            .position(|c| matches!(c, Val::Word(cw) if *cw == nw))
                            .ok_or_else(|| EvalError {
                                message: "Word CaseDomain not closed under dual".into(),
                            })?;
                        tr_by_state[s_idx][a_idx] = tgt;
                        en_by_state[s_idx][a_idx] = true;
                    }
                    EndoTransform::EnactInv { .. } => {
                        let Val::Word(w) = item else {
                            return Err(EvalError {
                                message: "enact('inv') transform requires a Word case domain"
                                    .into(),
                            });
                        };
                        let nw = w.inverse();
                        let tgt = cases
                            .iter()
                            .position(|c| matches!(c, Val::Word(cw) if *cw == nw))
                            .ok_or_else(|| EvalError {
                                message: "Word CaseDomain not closed under inv".into(),
                            })?;
                        tr_by_state[s_idx][a_idx] = tgt;
                        en_by_state[s_idx][a_idx] = true;
                    }
                    EndoTransform::EnactMul { rhs, .. } => {
                        let Val::Word(w) = item else {
                            return Err(EvalError {
                                message: "enact(word) transform requires a Word case domain".into(),
                            });
                        };
                        let nw = w.mul(rhs).map_err(|message| EvalError { message })?;
                        let tgt = cases
                            .iter()
                            .position(|c| matches!(c, Val::Word(cw) if *cw == nw))
                            .ok_or_else(|| EvalError {
                                message: "Word CaseDomain not closed under multiplication".into(),
                            })?;
                        tr_by_state[s_idx][a_idx] = tgt;
                        en_by_state[s_idx][a_idx] = true;
                    }
                }
            }
        }

        Ok((tr_by_state, en_by_state, labels))
    }

    fn find_coord_in_domain(&self, cases: &[Val], target_coord: u64) -> Result<usize, EvalError> {
        for (idx, c) in cases.iter().enumerate() {
            if self.to_coord(c)? == target_coord {
                return Ok(idx);
            }
        }
        Err(EvalError {
            message: format!("CaseDomain does not contain generated profile coord {target_coord}"),
        })
    }

    fn find_tuple_in_domain(&self, cases: &[Val], target: &[u64]) -> Result<usize, EvalError> {
        for (idx, c) in cases.iter().enumerate() {
            if let Val::List(slots) = c {
                let cs: Vec<u64> = slots
                    .iter()
                    .map(|s| self.to_coord(s))
                    .collect::<Result<_, _>>()?;
                if cs == target {
                    return Ok(idx);
                }
            }
        }
        Err(EvalError {
            message: "CaseDomain is not closed under braid passage".into(),
        })
    }

    /// Build symbolic Lean algebraic provenance for AST expressions over `D` and `SignedWord`.
    fn build_alg_expr(&self, term: &Term) -> Option<LeanAlgExpr> {
        match &term.node {
            TermNode::Name(s) => {
                if let Some(existing) = self.alg_syms.get(s) {
                    match existing {
                        LeanAlgExpr::ProfileAtom(i) => Some(LeanAlgExpr::ProfileAtom(*i)),
                        LeanAlgExpr::ProfileRef(_)
                        | LeanAlgExpr::ProfileOther(_, _)
                        | LeanAlgExpr::ProfileTurn(_, _)
                        | LeanAlgExpr::ProfileProduce(_, _) => {
                            Some(LeanAlgExpr::ProfileRef(s.clone()))
                        }
                        LeanAlgExpr::TupleLit(_)
                        | LeanAlgExpr::TupleRef(_)
                        | LeanAlgExpr::TupleBraid(_, _) => Some(LeanAlgExpr::TupleRef(s.clone())),
                        LeanAlgExpr::BitConst(_)
                        | LeanAlgExpr::BitRef(_)
                        | LeanAlgExpr::BitCompare(_, _)
                        | LeanAlgExpr::BitWordSign(_) => Some(LeanAlgExpr::BitRef(s.clone())),
                        LeanAlgExpr::WordLit(_, _)
                        | LeanAlgExpr::WordRef(_)
                        | LeanAlgExpr::WordMul(_, _)
                        | LeanAlgExpr::WordDual(_)
                        | LeanAlgExpr::WordInv(_) => Some(LeanAlgExpr::WordRef(s.clone())),
                    }
                } else {
                    None
                }
            }
            TermNode::Lit(Literal::Int(0)) => Some(LeanAlgExpr::BitConst(false)),
            TermNode::Lit(Literal::Int(1)) => Some(LeanAlgExpr::BitConst(true)),
            TermNode::Lit(Literal::List(items)) if !items.is_empty() => {
                let elems: Option<Vec<LeanAlgExpr>> =
                    items.iter().map(|it| self.build_alg_expr(it)).collect();
                let elems = elems?;
                if elems.iter().all(|e| {
                    matches!(
                        e,
                        LeanAlgExpr::ProfileAtom(_)
                            | LeanAlgExpr::ProfileRef(_)
                            | LeanAlgExpr::ProfileOther(_, _)
                            | LeanAlgExpr::ProfileTurn(_, _)
                            | LeanAlgExpr::ProfileProduce(_, _)
                    )
                }) {
                    Some(LeanAlgExpr::TupleLit(elems))
                } else {
                    None
                }
            }
            TermNode::Call(dw, args) => match dw {
                DictWord::Other if args.len() == 2 => {
                    let a = self.build_alg_expr(&args[0])?;
                    let b = self.build_alg_expr(&args[1])?;
                    if is_alg_profile(&a) && is_alg_profile(&b) {
                        Some(LeanAlgExpr::ProfileOther(Box::new(a), Box::new(b)))
                    } else {
                        None
                    }
                }
                DictWord::Turn if args.len() == 2 => {
                    let a = self.build_alg_expr(&args[0])?;
                    let b = self.build_alg_expr(&args[1])?;
                    if is_alg_profile(&a) && is_alg_profile(&b) {
                        Some(LeanAlgExpr::ProfileTurn(Box::new(a), Box::new(b)))
                    } else {
                        None
                    }
                }
                DictWord::Produce if args.len() == 2 => {
                    let a = self.build_alg_expr(&args[0])?;
                    let b = self.build_alg_expr(&args[1])?;
                    if is_alg_profile(&a) && is_alg_profile(&b) {
                        Some(LeanAlgExpr::ProfileProduce(Box::new(a), Box::new(b)))
                    } else {
                        None
                    }
                }
                DictWord::Braid if args.len() == 2 => {
                    let tup = self.build_alg_expr(&args[0])?;
                    if !is_alg_tuple(&tup) {
                        return None;
                    }
                    let steps = extract_static_nat_list(&args[1])?;
                    Some(LeanAlgExpr::TupleBraid(Box::new(tup), steps))
                }
                DictWord::Compare if args.len() == 2 => {
                    let a = self.build_alg_expr(&args[0])?;
                    let b = self.build_alg_expr(&args[1])?;
                    if (is_alg_profile(&a) || is_alg_tuple(&a))
                        && (is_alg_profile(&b) || is_alg_tuple(&b))
                    {
                        Some(LeanAlgExpr::BitCompare(Box::new(a), Box::new(b)))
                    } else {
                        None
                    }
                }
                DictWord::Word if !args.is_empty() => {
                    let mut acc: Option<LeanAlgExpr> = None;
                    for arg in args {
                        let part = match &arg.node {
                            TermNode::Lit(Literal::Str(s)) => parse_word_alg_lit(s)?,
                            _ => {
                                let sub = self.build_alg_expr(arg)?;
                                if !is_alg_word(&sub) {
                                    return None;
                                }
                                sub
                            }
                        };
                        acc = Some(match acc {
                            None => part,
                            Some(prev) => LeanAlgExpr::WordMul(Box::new(prev), Box::new(part)),
                        });
                    }
                    acc
                }
                DictWord::Enact if args.len() == 2 => {
                    let w = self.build_alg_expr(&args[0])?;
                    if !is_alg_word(&w) {
                        return None;
                    }
                    if let TermNode::Lit(Literal::Str(mode)) = &args[1].node {
                        return match mode.as_str() {
                            "dual" => Some(LeanAlgExpr::WordDual(Box::new(w))),
                            "inv" => Some(LeanAlgExpr::WordInv(Box::new(w))),
                            "sign" => Some(LeanAlgExpr::BitWordSign(Box::new(w))),
                            _ => None,
                        };
                    }
                    let rhs = self.build_alg_expr(&args[1])?;
                    if is_alg_word(&rhs) {
                        Some(LeanAlgExpr::WordMul(Box::new(w), Box::new(rhs)))
                    } else {
                        None
                    }
                }
                DictWord::Enact if args.len() == 3 => {
                    let l = self.build_alg_expr(&args[0])?;
                    let mid = self.build_alg_expr(&args[1])?;
                    let r = self.build_alg_expr(&args[2])?;
                    if is_alg_word(&l) && is_alg_word(&mid) && is_alg_word(&r) {
                        let lw = LeanAlgExpr::WordMul(Box::new(l), Box::new(mid));
                        Some(LeanAlgExpr::WordMul(Box::new(lw), Box::new(r)))
                    } else {
                        None
                    }
                }
                _ => None,
            },
            _ => None,
        }
    }

    pub fn eval_term(&mut self, term: &Term) -> Result<Val, EvalError> {
        match &term.node {
            TermNode::Name(name) => self.vals.get(name).cloned().ok_or_else(|| EvalError {
                message: format!("undefined symbol '{name}'"),
            }),
            TermNode::Lit(lit) => match lit {
                Literal::Int(i) => {
                    if *i == 0 || *i == 1 {
                        Ok(Val::Bit(*i as u64))
                    } else {
                        Ok(Val::Int(*i))
                    }
                }
                Literal::Str(s) => Ok(Val::Str(s.clone())),
                Literal::List(items) => {
                    let mut out = Vec::with_capacity(items.len());
                    for e in items {
                        out.push(self.eval_term(e)?);
                    }
                    Ok(Val::List(out))
                }
            },
            TermNode::Call(dw, args) => self.eval_call(*dw, args),
        }
    }

    pub fn val_as_i64(v: &Val) -> Result<i64, EvalError> {
        match v {
            Val::Bit(b) => Ok(*b as i64),
            Val::Int(i) => Ok(*i),
            other => Err(EvalError {
                message: format!("expected integer, got {:?}", other),
            }),
        }
    }

    pub fn val_as_usize(v: &Val) -> Result<usize, EvalError> {
        let i = Self::val_as_i64(v)?;
        if i < 0 {
            return Err(EvalError {
                message: format!("expected non-negative integer, got {i}"),
            });
        }
        Ok(i as usize)
    }

    fn eval_call(&mut self, dw: DictWord, args: &[Term]) -> Result<Val, EvalError> {
        let mut ev = Vec::with_capacity(args.len());
        for a in args {
            ev.push(self.eval_term(a)?);
        }

        match dw {
            DictWord::Port => {
                let u = Self::val_as_i64(&ev[0])?;
                let v = Self::val_as_i64(&ev[1])?;
                if u == 0 && v == 0 {
                    return Err(EvalError {
                        message: "NoIdleState: zero port direction [0, 0]".into(),
                    });
                }
                let id = self.next_anon_port;
                self.next_anon_port += 1;
                Ok(Val::Port {
                    id,
                    name: format!("port_{id}"),
                    coords: Some(IntPort {
                        u: u as i128,
                        v: v as i128,
                    }),
                })
            }
            DictWord::Line => {
                let (
                    Val::Port {
                        id: p_id,
                        name: p_name,
                        coords: p_c,
                    },
                    Val::Port {
                        id: q_id,
                        name: q_name,
                        coords: q_c,
                    },
                ) = (&ev[0], &ev[1])
                else {
                    return Err(EvalError {
                        message: "line(p, q) expects two Port values".into(),
                    });
                };
                let line = LineVal::new(*p_id, *q_id).map_err(|message| EvalError { message })?;
                let (coords, tl) = match (p_c, q_c) {
                    (Some(pc), Some(qc)) => {
                        let op =
                            IntTL::from_ports(*pc, *qc).map_err(|message| EvalError { message })?;
                        (Some((*pc, *qc)), Some(op))
                    }
                    _ => (None, None),
                };
                Ok(Val::Line {
                    line,
                    p_name: p_name.clone(),
                    q_name: q_name.clone(),
                    coords,
                    tl,
                })
            }
            DictWord::Word => {
                let mut factors = Vec::with_capacity(ev.len());
                for item in &ev {
                    match item {
                        Val::Str(s) => factors.push(
                            SignedWordVal::parse_sites(s)
                                .map_err(|message| EvalError { message })?,
                        ),
                        Val::Word(w) => factors.push(w.clone()),
                        other => {
                            return Err(EvalError {
                                message: format!(
                                    "word(...) expects string or Word, got {:?}",
                                    other
                                ),
                            })
                        }
                    }
                }
                let mut acc = SignedWordVal::identity(factors[0].x.len());
                for f in &factors {
                    acc = acc.mul(f).map_err(|message| EvalError { message })?;
                }
                Ok(Val::Word(acc))
            }
            DictWord::Bit => {
                let b = Self::val_as_i64(&ev[0])?;
                match b {
                    0 | 1 => Ok(Val::Bit(b as u64)),
                    _ => Err(EvalError {
                        message: format!("bit(b) expects 0 or 1, got {b}"),
                    }),
                }
            }
            DictWord::Read => {
                if ev.len() == 1 {
                    let idx = Self::val_as_usize(&ev[0])?;
                    Ok(Val::Formula(FormulaVal::Read(idx)))
                } else {
                    let idx = Self::val_as_usize(&ev[1])?;
                    let Val::List(cols) = &ev[0] else {
                        return Err(EvalError {
                            message: "read(panel, idx) expects a list of readings".into(),
                        });
                    };
                    cols.get(idx).cloned().ok_or_else(|| EvalError {
                        message: format!("read index {idx} out of bounds"),
                    })
                }
            }
            DictWord::Compare => {
                // Endogenous reading projection across a CaseDomain!
                if let Val::CaseDomain(cases) = &ev[1] {
                    match &ev[0] {
                        Val::Port { id: pid, .. } => {
                            // If cases are Lines, returns 1 iff `pid` is an endpoint of the Line!
                            if cases.iter().all(|c| matches!(c, Val::Line { .. })) {
                                let out: Vec<u64> = cases
                                    .iter()
                                    .map(|c| match c {
                                        Val::Line { line, .. } => {
                                            u64::from(line.p == *pid || line.q == *pid)
                                        }
                                        _ => 0,
                                    })
                                    .collect();
                                return Ok(Val::Reading(out));
                            }
                            let (sp, _) = self.space()?;
                            let c0 = self.to_coord(&ev[0])?;
                            let out = cases
                                .iter()
                                .map(|c| Ok(sp.b(c0, self.to_coord(c)?)))
                                .collect::<Result<Vec<u64>, EvalError>>()?;
                            return Ok(Val::Reading(out));
                        }
                        Val::Profile { coord: c0, .. } => {
                            let (sp, _) = self.space()?;
                            let out = cases
                                .iter()
                                .map(|c| Ok(sp.b(*c0, self.to_coord(c)?)))
                                .collect::<Result<Vec<u64>, EvalError>>()?;
                            return Ok(Val::Reading(out));
                        }
                        other => {
                            return Err(EvalError {
                                message: format!(
                                    "compare(probe, case_domain) expects Port or Profile probe, got {:?}",
                                    other
                                ),
                            });
                        }
                    }
                }
                let (sp, _) = self.space()?;
                let c0 = self.to_coord(&ev[0])?;
                let c1 = self.to_coord(&ev[1])?;
                Ok(Val::Bit(sp.b(c0, c1)))
            }
            DictWord::Other => {
                if matches!(ev[0], Val::Port { .. } | Val::Profile { .. })
                    && matches!(ev[1], Val::Port { .. } | Val::Profile { .. })
                {
                    let c0 = self.to_coord(&ev[0])?;
                    let c1 = self.to_coord(&ev[1])?;
                    self.make_profile(c0 ^ c1)
                } else if let (Val::Bit(b0), Val::Bit(b1)) = (&ev[0], &ev[1]) {
                    Ok(Val::Bit(b0 ^ b1))
                } else if matches!(ev[0], Val::Formula(_)) || matches!(ev[1], Val::Formula(_)) {
                    let f0 = to_formula(&ev[0])?;
                    let f1 = to_formula(&ev[1])?;
                    Ok(Val::Formula(FormulaVal::Other(Box::new(f0), Box::new(f1))))
                } else {
                    let v0 = self.to_bool_vec(&ev[0])?;
                    let v1 = self.to_bool_vec(&ev[1])?;
                    if v0.len() != v1.len() {
                        return Err(EvalError {
                            message: "other(r1, r2) case length mismatch".into(),
                        });
                    }
                    Ok(Val::Reading(
                        v0.into_iter()
                            .zip(v1)
                            .map(|(a, b)| u64::from(a ^ b))
                            .collect(),
                    ))
                }
            }
            DictWord::Change => {
                if let (Val::Bit(b0), Val::Bit(b1)) = (&ev[0], &ev[1]) {
                    Ok(Val::Bit(b0 & b1))
                } else if matches!(ev[0], Val::Formula(_)) || matches!(ev[1], Val::Formula(_)) {
                    let f0 = to_formula(&ev[0])?;
                    let f1 = to_formula(&ev[1])?;
                    Ok(Val::Formula(FormulaVal::Change(Box::new(f0), Box::new(f1))))
                } else {
                    let v0 = self.to_bool_vec(&ev[0])?;
                    let v1 = self.to_bool_vec(&ev[1])?;
                    if v0.len() != v1.len() {
                        return Err(EvalError {
                            message: "change(r1, r2) case length mismatch".into(),
                        });
                    }
                    Ok(Val::Reading(
                        v0.into_iter()
                            .zip(v1)
                            .map(|(a, b)| u64::from(a & b))
                            .collect(),
                    ))
                }
            }
            DictWord::Branch => {
                if let (Val::Bit(c), Val::Bit(y), Val::Bit(n)) = (&ev[0], &ev[1], &ev[2]) {
                    Ok(Val::Bit(n ^ (c & (y ^ n))))
                } else if matches!(ev[1], Val::Formula(_)) || matches!(ev[2], Val::Formula(_)) {
                    let r_idx = match &ev[0] {
                        Val::Formula(FormulaVal::Read(i)) => *i,
                        other => Self::val_as_usize(other)?,
                    };
                    let fy = to_formula(&ev[1])?;
                    let fn_ = to_formula(&ev[2])?;
                    Ok(Val::Formula(FormulaVal::norm_branch(r_idx, fy, fn_)))
                } else {
                    let vc = self.to_bool_vec(&ev[0])?;
                    let vy = self.to_bool_vec(&ev[1])?;
                    let vn = self.to_bool_vec(&ev[2])?;
                    if vc.len() != vy.len() || vc.len() != vn.len() {
                        return Err(EvalError {
                            message: "branch(c, y, n) case length mismatch".into(),
                        });
                    }
                    let out = (0..vc.len())
                        .map(|i| u64::from(vn[i] ^ (vc[i] & (vy[i] ^ vn[i]))))
                        .collect();
                    Ok(Val::Reading(out))
                }
            }
            DictWord::Turn => {
                if ev.len() == 1 {
                    let actor_coord = self.to_coord(&ev[0])?;
                    let label = self.alloc_label();
                    return Ok(Val::Transform(EndoTransform::Turn { actor_coord, label }));
                }
                if ev.len() == 2 {
                    let (sp, _) = self.space()?;
                    let actor = self.to_coord(&ev[0])?;
                    let target = self.to_coord(&ev[1])?;
                    self.make_profile(sp.turn(actor, target))
                } else {
                    let (Val::Port { id: actor, .. }, Val::Port { id: recip, .. }) =
                        (&ev[0], &ev[1])
                    else {
                        return Err(EvalError {
                            message:
                                "turn(actor, recipient, graph) requires original boundary Ports"
                                    .into(),
                        });
                    };
                    let Val::Graph { mut rows } = ev[2].clone() else {
                        return Err(EvalError {
                            message: "turn(actor, recipient, graph) expects Graph at arg 3".into(),
                        });
                    };
                    let n = rows.len();
                    if ((rows[*actor] >> *recip) & 1) == 1 {
                        for k in 0..n {
                            if k != *actor && k != *recip && ((rows[*actor] >> k) & 1) == 1 {
                                rows[*recip] ^= 1u64 << k;
                                rows[k] ^= 1u64 << *recip;
                            }
                        }
                    }
                    Ok(Val::Graph { rows })
                }
            }
            DictWord::Braid => {
                if ev.len() == 1 {
                    let steps: Vec<usize> = match &ev[0] {
                        Val::List(list) => list
                            .iter()
                            .map(Self::val_as_usize)
                            .collect::<Result<_, _>>()?,
                        single => vec![Self::val_as_usize(single)?],
                    };
                    let label = self.alloc_label();
                    return Ok(Val::Transform(EndoTransform::Braid { steps, label }));
                }
                let (sp, _) = self.space()?;
                if let Val::List(slots_in) = &ev[0] {
                    let mut coords: Vec<u64> = slots_in
                        .iter()
                        .map(|s| self.to_coord(s))
                        .collect::<Result<_, _>>()?;
                    let steps: Vec<usize> = match &ev[1] {
                        Val::List(list) => list
                            .iter()
                            .map(Self::val_as_usize)
                            .collect::<Result<_, _>>()?,
                        single => vec![Self::val_as_usize(single)?],
                    };
                    for s in steps {
                        if s + 1 >= coords.len() {
                            return Err(EvalError {
                                message: format!(
                                    "braid slot index {s} out of bounds for {}-slot tuple",
                                    coords.len()
                                ),
                            });
                        }
                        let a = coords[s];
                        let x = coords[s + 1];
                        let ta_x = sp.turn(a, x);
                        coords[s] = ta_x;
                        coords[s + 1] = a;
                    }
                    let profs: Vec<Val> = coords
                        .into_iter()
                        .map(|c| self.make_profile(c))
                        .collect::<Result<_, _>>()?;
                    Ok(Val::List(profs))
                } else {
                    let a = self.to_coord(&ev[0])?;
                    let x = self.to_coord(&ev[1])?;
                    let ta_x = sp.turn(a, x);
                    Ok(Val::List(vec![
                        self.make_profile(ta_x)?,
                        self.make_profile(a)?,
                    ]))
                }
            }
            DictWord::Produce => {
                if ev.len() == 1 {
                    let actor_coord = self.to_coord(&ev[0])?;
                    let label = self.alloc_label();
                    return Ok(Val::Transform(EndoTransform::Produce {
                        actor_coord,
                        label,
                    }));
                }
                let (sp, _) = self.space()?;
                let x = self.to_coord(&ev[0])?;
                let y = self.to_coord(&ev[1])?;
                let out = if sp.b(x, y) == 1 { x ^ y } else { 0 };
                self.make_profile(out)
            }
            DictWord::Witness => {
                let (c_tl, a_tl, b_tl) = (
                    extract_int_tl(&ev[0])?,
                    extract_int_tl(&ev[1])?,
                    extract_int_tl(&ev[2])?,
                );
                let (omega, sq, on_shared_port) = IntTL::witness_junction(c_tl, a_tl, b_tl);
                Ok(Val::Witness {
                    omega,
                    sq,
                    on_shared_port,
                })
            }
            DictWord::Compose => {
                if ev.len() == 1 {
                    let Val::Line { line, .. } = &ev[0] else {
                        return Err(EvalError {
                            message: "compose(E_qr) transform expects a 2-end Line".into(),
                        });
                    };
                    let label = self.alloc_label();
                    return Ok(Val::Transform(EndoTransform::ComposeRight {
                        rhs: *line,
                        label,
                    }));
                }
                let (
                    Val::Line {
                        line: l1,
                        p_name,
                        coords: c1,
                        ..
                    },
                    Val::Line {
                        line: l2,
                        q_name: r_name,
                        coords: c2,
                        ..
                    },
                ) = (&ev[0], &ev[1])
                else {
                    return Err(EvalError {
                        message: "compose expects two Line values".into(),
                    });
                };
                let composed = l1.compose(*l2).map_err(|message| EvalError { message })?;
                let (coords, tl) = match (c1, c2) {
                    (Some((p_c, _)), Some((_, r_c))) => {
                        let op = IntTL::from_ports(*p_c, *r_c)
                            .map_err(|message| EvalError { message })?;
                        (Some((*p_c, *r_c)), Some(op))
                    }
                    _ => (None, None),
                };
                Ok(Val::Line {
                    line: composed,
                    p_name: p_name.clone(),
                    q_name: r_name.clone(),
                    coords,
                    tl,
                })
            }
            DictWord::Compile => {
                let (tr_by_state, en_by_state, _) =
                    self.realize_endogenous_transforms(&ev[0], &ev[2])?;
                if en_by_state.iter().any(|row| row.iter().any(|&b| !b)) {
                    return Err(EvalError {
                        message: "compile(domain, view, transforms) requires total enabled transforms; test partial/refusal transforms via reuse(...)".into(),
                    });
                }
                let view = self.to_u64_vec(&ev[1])?;
                if view.len() != tr_by_state.len() {
                    return Err(EvalError {
                        message: "compile view length does not match CaseDomain size".into(),
                    });
                }
                let n = view.len();
                let m = tr_by_state[0].len();
                let mut tr_by_act = vec![vec![0usize; n]; m];
                for s in 0..n {
                    for a in 0..m {
                        tr_by_act[a][s] = tr_by_state[s][a];
                    }
                }
                let q = compile_reversible_quotient(&view, &tr_by_act);
                Ok(Val::Quotient(q))
            }
            DictWord::Enact => {
                if ev.len() == 1 {
                    let label = self.alloc_label();
                    return match &ev[0] {
                        Val::Str(s) if s == "dual" => {
                            Ok(Val::Transform(EndoTransform::EnactDual { label }))
                        }
                        Val::Str(s) if s == "inv" => {
                            Ok(Val::Transform(EndoTransform::EnactInv { label }))
                        }
                        Val::Word(w) => Ok(Val::Transform(EndoTransform::EnactMul {
                            rhs: w.clone(),
                            label,
                        })),
                        other => Err(EvalError {
                            message: format!(
                                "curried enact(...) expects 'dual', 'inv', or SignedWord, got {:?}",
                                other
                            ),
                        }),
                    };
                }
                let Val::Word(w) = &ev[0] else {
                    return Err(EvalError {
                        message: "enact(...) expects SignedWord operands".into(),
                    });
                };
                if ev.len() == 2 {
                    match &ev[1] {
                        Val::Str(mode) if mode == "dual" => Ok(Val::Word(w.dual())),
                        Val::Str(mode) if mode == "inv" => Ok(Val::Word(w.inverse())),
                        Val::Str(mode) if mode == "sign" => Ok(Val::Bit(u64::from(w.sign_bit()))),
                        Val::Word(rhs) => {
                            let prod = w.mul(rhs).map_err(|message| EvalError { message })?;
                            Ok(Val::Word(prod))
                        }
                        other => Err(EvalError {
                            message: format!(
                                "enact(word, ...) expects 'dual', 'inv', 'sign', or Word, got {:?}",
                                other
                            ),
                        }),
                    }
                } else {
                    let (Val::Word(mid), Val::Word(rhs)) = (&ev[1], &ev[2]) else {
                        return Err(EvalError {
                            message: "enact(L, W, R) expects three SignedWords".into(),
                        });
                    };
                    let lw = w.mul(mid).map_err(|message| EvalError { message })?;
                    let lwr = lw.mul(rhs).map_err(|message| EvalError { message })?;
                    Ok(Val::Word(lwr))
                }
            }
            DictWord::Covers => {
                let r = self.to_u64_vec(&ev[0])?;
                let q = self.to_u64_vec(&ev[1])?;
                let holds = matches!(eval_covers(&r, &q), CoversVal::Determined { .. });
                Ok(Val::Bit(u64::from(holds)))
            }
            DictWord::Force => {
                let w_vec = self.to_u64_vec(&ev[0])?;
                let fibre = Self::val_as_usize(&ev[1])? as u64;
                let q_vec = self.to_bool_vec(&ev[2])?;
                Ok(Val::Force(eval_force(&w_vec, &fibre, &q_vec)))
            }
            DictWord::Switch => {
                let n_vars = Self::val_as_usize(&ev[0])?;
                let clauses = extract_clauses(&ev[1], n_vars)?;
                Ok(Val::Force(eval_switch(n_vars, &clauses)))
            }
            DictWord::Perp => {
                let (n, _, rows) = self.to_reads_matrix(&ev[0])?;
                let mut pairs = Vec::new();
                for i in 0..n {
                    for j in (i + 1)..n {
                        if rows[i] == rows[j] {
                            pairs.push(Val::List(vec![Val::Int(i as i64), Val::Int(j as i64)]));
                        }
                    }
                }
                Ok(Val::List(pairs))
            }
            DictWord::Cancel => {
                let (n, masks) = self.extract_mask_bank(&ev[0])?;
                let dual = cancellation_dual(n, &masks);
                Ok(Val::List(
                    dual.into_iter().map(|m| Val::Int(m as i64)).collect(),
                ))
            }
            DictWord::Derive => {
                let (_, _, rows) = self.to_reads_matrix(&ev[0])?;
                let target = self.to_bool_vec(&ev[1])?;
                match derive_formula(&rows, &target) {
                    Ok(f) => Ok(Val::Formula(f)),
                    Err((i, j)) => Err(EvalError {
                        message: format!("derive failed with twin collision ({i}, {j})"),
                    }),
                }
            }
            DictWord::Reuse
            | DictWord::Reversible
            | DictWord::Build
            | DictWord::Encode
            | DictWord::Decide
            | DictWord::PerpInf => {
                let (_, verdict, _, _) = self.eval_judgment_inner(dw, &ev, &[])?;
                Ok(Val::Bit(u64::from(verdict == Verdict::Proved)))
            }
            DictWord::Model | DictWord::Case | DictWord::Prove | DictWord::Refute => {
                Err(EvalError {
                    message: format!("'{}' is not an expression operator", dw.as_str()),
                })
            }
        }
    }

    fn extract_mask_bank(&self, v: &Val) -> Result<(usize, Vec<u64>), EvalError> {
        let Val::List(items) = v else {
            let (n, m) = self.to_truth_mask(v)?;
            return Ok((n, vec![m]));
        };
        if items.is_empty() {
            let n = self.env.case_count.unwrap_or(1);
            return Ok((n, vec![]));
        }
        let mut n_opt = None;
        let mut out = Vec::with_capacity(items.len());
        for it in items {
            let (n, m) = self.to_truth_mask(it)?;
            if let Some(prev) = n_opt {
                if prev != n {
                    return Err(EvalError {
                        message: "truth-mask bank vectors have mismatched case counts".into(),
                    });
                }
            } else {
                n_opt = Some(n);
            }
            out.push(m);
        }
        Ok((n_opt.unwrap_or(1), out))
    }

    fn build_case_domain(&self, term: &Term, evaluated: &[Val]) -> Option<LeanCaseDomain> {
        let TermNode::Lit(Literal::List(items)) = &term.node else {
            return None;
        };
        if items.is_empty() || items.len() != evaluated.len() {
            return None;
        }
        if evaluated.iter().all(|v| matches!(v, Val::Line { .. })) {
            let lines: Vec<(usize, usize)> = evaluated
                .iter()
                .filter_map(|v| match v {
                    Val::Line { line, .. } => Some((line.p, line.q)),
                    _ => None,
                })
                .collect();
            return Some(LeanCaseDomain::Lines(lines));
        }
        let algs: Option<Vec<LeanAlgExpr>> =
            items.iter().map(|it| self.build_alg_expr(it)).collect();
        let algs = algs?;
        if algs.iter().all(is_alg_profile) && self.env.d_rows.is_some() {
            return Some(LeanCaseDomain::Profiles(algs));
        }
        if algs.iter().all(is_alg_tuple) && self.env.d_rows.is_some() {
            return Some(LeanCaseDomain::Tuples(algs));
        }
        if algs.iter().all(is_alg_word) {
            if let Some(Val::Word(w0)) = evaluated.first() {
                return Some(LeanCaseDomain::Words(w0.x.len(), algs));
            }
        }
        None
    }

    fn resolve_endo_steps(
        &self,
        domain_term: &Term,
        transforms_term: &Term,
    ) -> Option<(String, usize, Vec<LeanEndoStep>)> {
        let TermNode::Name(cname) = &domain_term.node else {
            return None;
        };
        let (dom_len, ckind) = self.case_syms.get(cname)?;
        let TermNode::Lit(Literal::List(t_terms)) = &transforms_term.node else {
            return None;
        };
        if t_terms.is_empty() {
            return None;
        }
        let mut steps = Vec::with_capacity(t_terms.len());
        for tt in t_terms {
            let TermNode::Call(dw, args) = &tt.node else {
                return None;
            };
            if args.len() != 1 {
                return None;
            }
            match (dw, ckind) {
                (DictWord::Turn, LeanCaseDomain::Profiles(_)) => {
                    let actor = self.build_alg_expr(&args[0])?;
                    if !is_alg_profile(&actor) {
                        return None;
                    }
                    steps.push(LeanEndoStep::TurnProfile {
                        case_name: cname.clone(),
                        actor,
                    });
                }
                (DictWord::Produce, LeanCaseDomain::Profiles(_)) => {
                    let actor = self.build_alg_expr(&args[0])?;
                    if !is_alg_profile(&actor) {
                        return None;
                    }
                    steps.push(LeanEndoStep::ProduceProfile {
                        case_name: cname.clone(),
                        actor,
                    });
                }
                (DictWord::Braid, LeanCaseDomain::Tuples(_)) => {
                    let bsteps = extract_static_nat_list(&args[0])?;
                    steps.push(LeanEndoStep::BraidTuple {
                        case_name: cname.clone(),
                        steps: bsteps,
                    });
                }
                (DictWord::Compose, LeanCaseDomain::Lines(_)) => {
                    let TermNode::Name(lname) = &args[0].node else {
                        return None;
                    };
                    let Some(Val::Line { line, .. }) = self.vals.get(lname) else {
                        return None;
                    };
                    steps.push(LeanEndoStep::ComposeLine {
                        case_name: cname.clone(),
                        rhs_p: line.p,
                        rhs_q: line.q,
                    });
                }
                (DictWord::Enact, LeanCaseDomain::Words(width, _)) => match &args[0].node {
                    TermNode::Lit(Literal::Str(s)) if s == "dual" => {
                        steps.push(LeanEndoStep::EnactWordDual {
                            case_name: cname.clone(),
                            width: *width,
                        });
                    }
                    TermNode::Lit(Literal::Str(s)) if s == "inv" => {
                        steps.push(LeanEndoStep::EnactWordInv {
                            case_name: cname.clone(),
                            width: *width,
                        });
                    }
                    _ => {
                        let rhs = self.build_alg_expr(&args[0])?;
                        if !is_alg_word(&rhs) {
                            return None;
                        }
                        steps.push(LeanEndoStep::EnactWordMul {
                            case_name: cname.clone(),
                            width: *width,
                            rhs,
                        });
                    }
                },
                _ => return None,
            }
        }
        Some((cname.clone(), *dom_len, steps))
    }

    fn resolve_read_expr(&self, term: &Term) -> Option<(usize, LeanReadExpr)> {
        match &term.node {
            TermNode::Name(name) => {
                if let Some((len, rexpr)) = self.read_syms.get(name) {
                    return Some((*len, rexpr.clone()));
                }
                if let Some(alg) = self.alg_syms.get(name) {
                    if is_alg_profile(alg) {
                        let d_n = self.env.d_rows.as_ref()?.len();
                        let pexpr = match alg {
                            LeanAlgExpr::ProfileAtom(i) => LeanAlgExpr::ProfileAtom(*i),
                            _ => LeanAlgExpr::ProfileRef(name.clone()),
                        };
                        return Some((d_n, LeanReadExpr::ProfileProbe(pexpr)));
                    }
                }
                None
            }
            TermNode::Lit(Literal::List(items)) if !items.is_empty() => {
                let bit_names: Option<Vec<String>> = items
                    .iter()
                    .map(|it| match &it.node {
                        TermNode::Name(bname) => match self.alg_syms.get(bname) {
                            Some(
                                LeanAlgExpr::BitConst(_)
                                | LeanAlgExpr::BitRef(_)
                                | LeanAlgExpr::BitCompare(_, _)
                                | LeanAlgExpr::BitWordSign(_),
                            ) => Some(bname.clone()),
                            _ => None,
                        },
                        _ => None,
                    })
                    .collect();
                if let Some(bnames) = bit_names {
                    return Some((bnames.len(), LeanReadExpr::BitList(bnames)));
                }
                let resolved: Option<Vec<(usize, LeanReadExpr)>> =
                    items.iter().map(|it| self.resolve_read_expr(it)).collect();
                let resolved = resolved?;
                let domain = resolved[0].0;
                if domain == 0 || resolved.iter().any(|(l, _)| *l != domain) {
                    return None;
                }
                let cols = resolved.into_iter().map(|(_, e)| e).collect();
                Some((domain, LeanReadExpr::PackJoint { cols, domain }))
            }
            TermNode::Call(dw, args) => match dw {
                DictWord::Compare if args.len() == 2 => {
                    let TermNode::Name(cname) = &args[1].node else {
                        return None;
                    };
                    let (dom_len, ckind) = self.case_syms.get(cname)?;
                    match ckind {
                        LeanCaseDomain::Profiles(_) => {
                            let probe = self.build_alg_expr(&args[0])?;
                            if !is_alg_profile(&probe) {
                                return None;
                            }
                            Some((
                                *dom_len,
                                LeanReadExpr::CompareProfiles {
                                    probe,
                                    case_name: cname.clone(),
                                },
                            ))
                        }
                        LeanCaseDomain::Lines(_) => {
                            let TermNode::Name(pname) = &args[0].node else {
                                return None;
                            };
                            let Some(Val::Port { id, .. }) = self.vals.get(pname) else {
                                return None;
                            };
                            Some((
                                *dom_len,
                                LeanReadExpr::CompareLinePort {
                                    port_id: *id,
                                    case_name: cname.clone(),
                                },
                            ))
                        }
                        _ => None,
                    }
                }
                DictWord::Other if args.len() == 2 && self.build_alg_expr(term).is_none() => {
                    let (la, ra) = self.resolve_read_expr(&args[0])?;
                    let (lb, rb) = self.resolve_read_expr(&args[1])?;
                    if la != lb || la == 0 {
                        return None;
                    }
                    Some((la, LeanReadExpr::Other(Box::new(ra), Box::new(rb))))
                }
                DictWord::Change if args.len() == 2 && self.build_alg_expr(term).is_none() => {
                    let (la, ra) = self.resolve_read_expr(&args[0])?;
                    let (lb, rb) = self.resolve_read_expr(&args[1])?;
                    if la != lb || la == 0 {
                        return None;
                    }
                    Some((la, LeanReadExpr::Change(Box::new(ra), Box::new(rb))))
                }
                DictWord::Compile if args.len() >= 3 => {
                    let (_, dom_len, steps) = self.resolve_endo_steps(&args[0], &args[2])?;
                    let (vlen, view) = self.resolve_read_expr(&args[1])?;
                    if vlen != dom_len {
                        return None;
                    }
                    Some((
                        dom_len,
                        LeanReadExpr::CompileQuotient {
                            domain: dom_len,
                            view: Box::new(view),
                            steps,
                        },
                    ))
                }
                _ => None,
            },
            _ => None,
        }
    }

    fn resolve_read_cols(&self, term: &Term, expected_domain: usize) -> Option<Vec<LeanReadExpr>> {
        match &term.node {
            TermNode::Lit(Literal::List(items)) if !items.is_empty() => {
                let mut cols = Vec::with_capacity(items.len());
                for it in items {
                    let (l, e) = self.resolve_read_expr(it)?;
                    if l != expected_domain {
                        return None;
                    }
                    cols.push(e);
                }
                Some(cols)
            }
            _ => {
                let (l, e) = self.resolve_read_expr(term)?;
                if l == expected_domain {
                    Some(vec![e])
                } else {
                    None
                }
            }
        }
    }

    fn eval_judgment(
        &mut self,
        index: usize,
        j: &JudgmentDecl,
    ) -> Result<JudgmentOutcome, EvalError> {
        if j.head == DictWord::Compose {
            return self.eval_compose_judgment(index, j);
        }
        let mut ev = Vec::with_capacity(j.args.len());
        for a in &j.args {
            ev.push(self.eval_term(a)?);
        }
        let (goal_summary, verdict, evidence, lean_payload) =
            self.eval_judgment_inner(j.head, &ev, &j.args)?;
        let satisfied = match j.mode {
            JudgmentMode::Prove => verdict == Verdict::Proved,
            JudgmentMode::Refute => verdict == Verdict::Refuted,
        };
        Ok(JudgmentOutcome {
            index,
            mode: j.mode,
            head: j.head,
            goal_summary,
            verdict,
            satisfied,
            evidence,
            lean_payload,
        })
    }

    fn eval_compose_judgment(
        &mut self,
        index: usize,
        j: &JudgmentDecl,
    ) -> Result<JudgmentOutcome, EvalError> {
        let v0 = self.eval_term(&j.args[0])?;
        let v1 = self.eval_term(&j.args[1])?;
        let (
            Val::Line {
                line: l1,
                p_name,
                q_name: q1_name,
                coords: c1,
                ..
            },
            Val::Line {
                line: l2,
                p_name: q2_name,
                q_name: r_name,
                coords: c2,
                ..
            },
        ) = (&v0, &v1)
        else {
            return Err(EvalError {
                message: "compose(E1, E2) requires two Line states".into(),
            });
        };
        let junction_ok = l1.q == l2.p;
        let outer_distinct = l1.p != l2.q
            && match (c1, c2) {
                (Some((p_c, _)), Some((_, r_c))) => p_c.bracket(*r_c) != 0,
                _ => true,
            };
        let valid = junction_ok && outer_distinct;
        let coords = match (c1, c2) {
            (Some((p_c, q_c)), Some((_, r_c))) if junction_ok => Some((*p_c, *q_c, *r_c)),
            _ => None,
        };
        let verdict = if valid {
            Verdict::Proved
        } else {
            Verdict::Refuted
        };
        let reason = if valid {
            "quadratic_shared_port_elimination"
        } else if !junction_ok {
            "port_mismatch"
        } else {
            "borel_one_end_collapse"
        };
        let satisfied = match j.mode {
            JudgmentMode::Prove => verdict == Verdict::Proved,
            JudgmentMode::Refute => verdict == Verdict::Refuted,
        };
        Ok(JudgmentOutcome {
            index,
            mode: j.mode,
            head: DictWord::Compose,
            goal_summary: format!("compose({p_name}..{q1_name}, {q2_name}..{r_name})"),
            verdict,
            satisfied,
            evidence: json!({
                "status": reason,
                "left_ports": [l1.p, l1.q],
                "right_ports": [l2.p, l2.q],
                "paid_change_cost": 1,
            }),
            lean_payload: LeanProofPayload::ComposeChecked {
                p_id: l1.p,
                q1_id: l1.q,
                q2_id: l2.p,
                r_id: l2.q,
                coords,
                valid,
            },
        })
    }

    fn eval_judgment_inner(
        &mut self,
        head: DictWord,
        ev: &[Val],
        raw_args: &[Term],
    ) -> Result<(String, Verdict, Value, LeanProofPayload), EvalError> {
        match head {
            DictWord::Covers => {
                let r = self.to_u64_vec(&ev[0])?;
                let q = self.to_u64_vec(&ev[1])?;
                if r.len() != q.len() || r.is_empty() {
                    return Err(EvalError {
                        message: format!(
                            "covers(W, q) domain mismatch ({} vs {})",
                            r.len(),
                            q.len()
                        ),
                    });
                }
                let domain = r.len();
                let r_expr = raw_args
                    .first()
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                let q_expr = raw_args
                    .get(1)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                match eval_covers(&r, &q) {
                    CoversVal::Determined { decoder } => Ok((
                        format!("covers(domain={domain})"),
                        Verdict::Proved,
                        json!({
                            "status": "determined",
                            "attained_classes": decoder.len(),
                            "decoder": decoder,
                        }),
                        LeanProofPayload::CoversProved {
                            domain,
                            r,
                            r_expr,
                            q,
                            q_expr,
                        },
                    )),
                    CoversVal::Collision {
                        i,
                        j,
                        shared_record,
                        ans_i,
                        ans_j,
                        supplement_labels,
                    } => Ok((
                        format!("covers(domain={domain})"),
                        Verdict::Refuted,
                        json!({
                            "status": "collision",
                            "collision": [i, j],
                            "shared_record": shared_record,
                            "answers": [ans_i, ans_j],
                            "supplement_labels": supplement_labels,
                        }),
                        LeanProofPayload::CoversRefuted {
                            domain,
                            r,
                            r_expr,
                            q,
                            q_expr,
                            left: i,
                            right: j,
                        },
                    )),
                }
            }
            DictWord::Force => {
                let w_vec = self.to_u64_vec(&ev[0])?;
                let fibre = Self::val_as_usize(&ev[1])? as u64;
                let q_vec = self.to_bool_vec(&ev[2])?;
                if w_vec.len() != q_vec.len() || w_vec.is_empty() {
                    return Err(EvalError {
                        message: "force(W, w, q) case length mismatch".into(),
                    });
                }
                let domain = w_vec.len();
                let w_expr = raw_args
                    .first()
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                let q_expr = raw_args
                    .get(2)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                let fv = eval_force(&w_vec, &fibre, &q_vec);
                let verdict = if ev.len() == 4 {
                    let matches_expected = match (&ev[3], fv) {
                        (Val::Bit(0) | Val::Int(0), ForceVal::ForcedFalse { .. }) => true,
                        (Val::Bit(1) | Val::Int(1), ForceVal::ForcedTrue { .. }) => true,
                        (Val::Str(s), ForceVal::Infeasible) if s == "infeasible" => true,
                        (Val::Str(s), ForceVal::Free { .. }) if s == "free" => true,
                        _ => false,
                    };
                    if matches_expected {
                        Verdict::Proved
                    } else {
                        Verdict::Refuted
                    }
                } else {
                    match fv {
                        ForceVal::ForcedFalse { .. } | ForceVal::ForcedTrue { .. } => {
                            Verdict::Proved
                        }
                        ForceVal::Free { .. } | ForceVal::Infeasible => Verdict::Refuted,
                    }
                };
                Ok((
                    format!("force(fibre={fibre}, domain={domain})"),
                    verdict,
                    fv.to_json(),
                    LeanProofPayload::ForceChecked {
                        domain,
                        w_vec,
                        w_expr,
                        fibre,
                        q_vec,
                        q_expr,
                        outcome: fv,
                    },
                ))
            }
            DictWord::Switch => {
                let n_vars = Self::val_as_usize(&ev[0])?;
                let clauses = extract_clauses(&ev[1], n_vars)?;
                let fv = eval_switch(n_vars, &clauses);
                let verdict = match fv {
                    ForceVal::ForcedFalse { .. } => Verdict::Proved,
                    _ => Verdict::Refuted,
                };
                Ok((
                    format!("switch(vars={n_vars}, clauses={})", clauses.len()),
                    verdict,
                    fv.to_json(),
                    LeanProofPayload::SwitchChecked {
                        n_vars,
                        clauses,
                        outcome: fv,
                    },
                ))
            }
            DictWord::Perp => {
                let (domain, _, rows) = self.to_reads_matrix(&ev[0])?;
                let reads_expr = raw_args
                    .first()
                    .and_then(|t| self.resolve_read_cols(t, domain))
                    .map(|cols| LeanReadExpr::PackJoint { cols, domain });
                let mut seen: BTreeMap<Vec<bool>, u64> = BTreeMap::new();
                let mut packed = Vec::with_capacity(domain);
                for r in &rows {
                    let next_id = seen.len() as u64;
                    let id = *seen.entry(r.clone()).or_insert(next_id);
                    packed.push(id);
                }
                let mut twin_pair = None;
                'search: for i in 0..domain {
                    for j in (i + 1)..domain {
                        if packed[i] == packed[j] {
                            twin_pair = Some((i, j));
                            break 'search;
                        }
                    }
                }
                let verdict = if twin_pair.is_none() {
                    Verdict::Proved
                } else {
                    Verdict::Refuted
                };
                Ok((
                    format!("perp(domain={domain})"),
                    verdict,
                    json!({
                        "has_hidden_twins": twin_pair.is_some(),
                        "least_twin": twin_pair,
                    }),
                    LeanProofPayload::PerpChecked {
                        domain,
                        packed_reads: packed,
                        reads_expr,
                        twin_pair,
                    },
                ))
            }
            DictWord::Cancel => {
                let (domain, bank_masks) = self.extract_mask_bank(&ev[0])?;
                let subset: Vec<usize> = if ev.len() == 2 {
                    let Val::List(idxs) = &ev[1] else {
                        return Err(EvalError {
                            message: "cancel(W, subset) expects list of case indices".into(),
                        });
                    };
                    let mut s: Vec<usize> = idxs
                        .iter()
                        .map(Self::val_as_usize)
                        .collect::<Result<_, _>>()?;
                    s.sort_unstable();
                    s.dedup();
                    s
                } else {
                    let dual = cancellation_dual(domain, &bank_masks);
                    if let Some(&first_mask) = dual.first() {
                        (0..domain)
                            .filter(|&i| ((first_mask >> i) & 1) == 1)
                            .collect()
                    } else {
                        vec![]
                    }
                };
                let even_nonempty = subset.len() >= 2 && subset.len() % 2 == 0;
                let cancels_all = even_nonempty
                    && bank_masks.iter().all(|&qm| {
                        let parity: u64 = subset.iter().fold(0u64, |acc, &i| acc ^ ((qm >> i) & 1));
                        parity == 0
                    });
                let verdict = if cancels_all {
                    Verdict::Proved
                } else {
                    Verdict::Refuted
                };
                Ok((
                    format!("cancel(domain={domain}, |S|={})", subset.len()),
                    verdict,
                    json!({
                        "subset": subset,
                        "in_cancellation_dual": cancels_all,
                    }),
                    LeanProofPayload::CancelChecked {
                        domain,
                        bank_masks,
                        subset,
                        in_dual: cancels_all,
                    },
                ))
            }
            DictWord::Derive => {
                let (domain, k_reads, reads_mat) = self.to_reads_matrix(&ev[0])?;
                let target = self.to_bool_vec(&ev[1])?;
                if domain != target.len() {
                    return Err(EvalError {
                        message: "derive(reads, target) case length mismatch".into(),
                    });
                }
                let col_exprs = raw_args
                    .first()
                    .and_then(|t| self.resolve_read_cols(t, domain))
                    .filter(|c| c.len() == k_reads);
                let target_expr = raw_args
                    .get(1)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                match derive_formula(&reads_mat, &target) {
                    Ok(formula) => Ok((
                        format!("derive(domain={domain}, reads={k_reads})"),
                        Verdict::Proved,
                        json!({
                            "status": "derived",
                            "formula": formula.to_expr_string(),
                            "tree_change_cost": formula.tree_change_cost(),
                        }),
                        LeanProofPayload::DeriveProved {
                            domain,
                            k_reads,
                            reads_mat,
                            col_exprs,
                            target,
                            target_expr,
                            formula,
                        },
                    )),
                    Err((left, right)) => Ok((
                        format!("derive(domain={domain}, reads={k_reads})"),
                        Verdict::Refuted,
                        json!({
                            "status": "collision",
                            "least_twin": [left, right],
                        }),
                        LeanProofPayload::DeriveRefuted {
                            domain,
                            k_reads,
                            reads_mat,
                            col_exprs,
                            target,
                            target_expr,
                            left,
                            right,
                        },
                    )),
                }
            }
            DictWord::Witness => {
                let (c_ports, c_tl) = extract_ports_and_tl(&ev[0])?;
                let (a_ports, a_tl) = extract_ports_and_tl(&ev[1])?;
                let (b_ports, b_tl) = extract_ports_and_tl(&ev[2])?;
                let (omega, sq, on_shared_port) = IntTL::witness_junction(c_tl, a_tl, b_tl);
                let verdict = if on_shared_port {
                    Verdict::Proved
                } else {
                    Verdict::Refuted
                };
                Ok((
                    "witness(C, A, B)".into(),
                    verdict,
                    json!({
                        "omega": omega.to_string(),
                        "sq": sq.to_string(),
                        "on_shared_port": on_shared_port,
                    }),
                    LeanProofPayload::WitnessChecked {
                        c_ports,
                        a_ports,
                        b_ports,
                        omega,
                        sq,
                        on_shared_port,
                    },
                ))
            }
            DictWord::Compile => {
                let (tr_by_state, en_by_state, _) =
                    self.realize_endogenous_transforms(&ev[0], &ev[2])?;
                if en_by_state.iter().any(|row| row.iter().any(|&b| !b)) {
                    return Err(EvalError {
                        message: "compile requires total enabled endogenous transforms".into(),
                    });
                }
                let view = self.to_u64_vec(&ev[1])?;
                let n = view.len();
                let m = tr_by_state[0].len();
                let mut tr_by_act = vec![vec![0usize; n]; m];
                for s in 0..n {
                    for a in 0..m {
                        tr_by_act[a][s] = tr_by_state[s][a];
                    }
                }
                let q = compile_reversible_quotient(&view, &tr_by_act);
                let expected = if ev.len() == 4 {
                    Self::val_as_usize(&ev[3])?
                } else {
                    q.num_classes
                };
                let matched = q.num_classes == expected;
                let class_u64: Vec<u64> = q.class_of.iter().map(|&c| c as u64).collect();
                let view_expr = raw_args
                    .get(1)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == n)
                    .map(|(_, e)| e);
                let endo_steps = if raw_args.len() >= 3 {
                    self.resolve_endo_steps(&raw_args[0], &raw_args[2])
                        .filter(|(_, l, _)| *l == n)
                        .map(|(_, _, st)| st)
                } else {
                    None
                };
                let cls_expr = match (&view_expr, &endo_steps) {
                    (Some(ve), Some(st)) => Some(LeanReadExpr::CompileQuotient {
                        domain: n,
                        view: Box::new(ve.clone()),
                        steps: st.clone(),
                    }),
                    _ => None,
                };
                Ok((
                    format!("compile(classes={}/{})", q.num_classes, expected),
                    if matched {
                        Verdict::Proved
                    } else {
                        Verdict::Refuted
                    },
                    json!({
                        "num_classes": q.num_classes,
                        "expected_classes": expected,
                        "class_of": q.class_of,
                        "is_reversible": q.is_reversible,
                    }),
                    LeanProofPayload::CompileChecked {
                        domain: n,
                        class_of: class_u64,
                        cls_expr,
                        view,
                        view_expr,
                        transitions: q.transitions,
                        endo_steps,
                        expected_classes: expected,
                        actual_classes: q.num_classes,
                        matched,
                    },
                ))
            }
            DictWord::Reuse => {
                let (transitions, enabled, labels) =
                    self.realize_endogenous_transforms(&ev[0], &ev[2])?;
                let r = self.to_u64_vec(&ev[1])?;
                let states = transitions.len();
                if r.len() != states {
                    return Err(EvalError {
                        message: "reuse(domain, W, transforms) reading length mismatch".into(),
                    });
                }
                let actions = labels.len();
                let r_expr = raw_args
                    .get(1)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == states)
                    .map(|(_, e)| e);
                let endo_steps = if raw_args.len() >= 3 {
                    self.resolve_endo_steps(&raw_args[0], &raw_args[2])
                        .filter(|(_, l, st)| *l == states && st.len() == actions)
                        .map(|(_, _, st)| st)
                } else {
                    None
                };
                let mut witness = None;
                'outer: for s in 0..states {
                    for t in 0..states {
                        if r[s] != r[t] {
                            continue;
                        }
                        for a in 0..actions {
                            for b in 0..actions {
                                if labels[a] != labels[b] {
                                    continue;
                                }
                                if enabled[s][a] != enabled[t][b] {
                                    witness = Some(("permission_mismatch", s, t, a, b));
                                    break 'outer;
                                }
                                if enabled[s][a] && r[transitions[s][a]] != r[transitions[t][b]] {
                                    witness = Some(("successor_divergence", s, t, a, b));
                                    break 'outer;
                                }
                            }
                        }
                    }
                }
                match witness {
                    None => Ok((
                        format!("reuse(cases={states}, steps={actions})"),
                        Verdict::Proved,
                        json!({ "status": "reusable" }),
                        LeanProofPayload::ReuseProved {
                            states,
                            actions,
                            transitions,
                            enabled,
                            r,
                            r_expr,
                            endo_steps,
                            labels,
                        },
                    )),
                    Some((reason, s, t, a, b)) => Ok((
                        format!("reuse(cases={states}, steps={actions})"),
                        Verdict::Refuted,
                        json!({
                            "reason": reason,
                            "colliding_states": [s, t],
                            "actions": [a, b],
                        }),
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
                        },
                    )),
                }
            }
            DictWord::Reversible => {
                let (tr_by_state, en_by_state, _) =
                    self.realize_endogenous_transforms(&ev[0], &ev[3])?;
                if en_by_state.iter().any(|row| row.iter().any(|&b| !b)) {
                    return Err(EvalError {
                        message: "reversible requires total endogenous transforms".into(),
                    });
                }
                let w_vec = self.to_u64_vec(&ev[1])?;
                let view_vec = self.to_u64_vec(&ev[2])?;
                let domain = tr_by_state.len();
                if w_vec.len() != domain || view_vec.len() != domain || domain == 0 {
                    return Err(EvalError {
                        message: "reversible(domain, W, view, transforms) domain mismatch".into(),
                    });
                }
                let actions = tr_by_state[0].len();
                let w_expr = raw_args
                    .get(1)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                let view_expr = raw_args
                    .get(2)
                    .and_then(|t| self.resolve_read_expr(t))
                    .filter(|(l, _)| *l == domain)
                    .map(|(_, e)| e);
                let endo_steps = if raw_args.len() >= 4 {
                    self.resolve_endo_steps(&raw_args[0], &raw_args[3])
                        .filter(|(_, l, st)| *l == domain && st.len() == actions)
                        .map(|(_, _, st)| st)
                } else {
                    None
                };
                let mut transforms = vec![vec![0usize; domain]; actions];
                for s in 0..domain {
                    for a in 0..actions {
                        transforms[a][s] = tr_by_state[s][a];
                    }
                }
                let mut fail: Option<(&str, usize, usize, usize)> = None;
                if let CoversVal::Collision { i, j, .. } = eval_covers(&w_vec, &view_vec) {
                    fail = Some(("view_collision", usize::MAX, i, j));
                }
                if fail.is_none() {
                    'fwd: for (a_idx, tr) in transforms.iter().enumerate() {
                        for i in 0..domain {
                            for j in (i + 1)..domain {
                                if w_vec[i] == w_vec[j] && w_vec[tr[i]] != w_vec[tr[j]] {
                                    fail = Some(("forward_divergence", a_idx, i, j));
                                    break 'fwd;
                                }
                            }
                        }
                    }
                }
                if fail.is_none() {
                    'bwd: for (a_idx, tr) in transforms.iter().enumerate() {
                        for i in 0..domain {
                            for j in (i + 1)..domain {
                                if w_vec[i] != w_vec[j] && w_vec[tr[i]] == w_vec[tr[j]] {
                                    fail = Some(("backward_collision", a_idx, i, j));
                                    break 'bwd;
                                }
                            }
                        }
                    }
                }
                match fail {
                    None => Ok((
                        format!("reversible(domain={domain}, transforms={actions})"),
                        Verdict::Proved,
                        json!({ "status": "bijective_two_sided_congruence" }),
                        LeanProofPayload::ReversibleProved {
                            domain,
                            actions,
                            w_vec,
                            w_expr,
                            view_vec,
                            view_expr,
                            transforms,
                            endo_steps,
                        },
                    )),
                    Some((reason, act, i, j)) => Ok((
                        format!("reversible(domain={domain}, transforms={actions})"),
                        Verdict::Refuted,
                        json!({
                            "reason": reason,
                            "action_index": if act == usize::MAX { Value::Null } else { json!(act) },
                            "colliding_cases": [i, j],
                        }),
                        LeanProofPayload::ReversibleRefuted {
                            domain,
                            actions,
                            w_vec,
                            w_expr,
                            view_vec,
                            view_expr,
                            transforms,
                            endo_steps,
                            collision: (act, i, j),
                        },
                    )),
                }
            }
            DictWord::Build => {
                let (domain, bank) = self.extract_mask_bank(&ev[0])?;
                let (t_dom, targets) = self.extract_mask_bank(&ev[1])?;
                if domain != t_dom {
                    return Err(EvalError {
                        message: "build(V, T, k) case count mismatch between bank and targets"
                            .into(),
                    });
                }
                let budget = Self::val_as_usize(&ev[2])?;
                if let Some(prods) = eval_shared_build(domain, &bank, &targets, budget) {
                    let (gates, target_exprs) =
                        decompose_shared_circuit(domain, &bank, &prods, &targets)?;
                    Ok((
                        format!(
                            "build(|V|={}, |T|={}, budget={budget})",
                            bank.len(),
                            targets.len()
                        ),
                        Verdict::Proved,
                        json!({
                            "status": "synthesized",
                            "gates_used": gates.len(),
                            "budget": budget,
                        }),
                        LeanProofPayload::BuildProved {
                            domain,
                            bank,
                            targets,
                            gates,
                            target_exprs,
                        },
                    ))
                } else if budget == 0 {
                    let aff = affine_span(domain, &bank);
                    let failing_target = *targets
                        .iter()
                        .find(|t| aff.binary_search(t).is_err())
                        .unwrap_or(&targets[0]);
                    let dual = cancellation_dual(domain, &bank);
                    let cancel_mask = dual
                        .into_iter()
                        .find(|&sm| ((sm & failing_target).count_ones() % 2) == 1)
                        .unwrap_or(0);
                    let cancel_subset: Vec<usize> = (0..domain)
                        .filter(|&i| ((cancel_mask >> i) & 1) == 1)
                        .collect();
                    Ok((
                        format!("build(|V|={}, |T|={}, budget=0)", bank.len(), targets.len()),
                        Verdict::Refuted,
                        json!({
                            "reason": "cancellation_obstruction",
                            "cancellation_subset": cancel_subset,
                        }),
                        LeanProofPayload::BuildRefutedZero {
                            domain,
                            bank,
                            failing_target,
                            cancel_subset,
                        },
                    ))
                } else {
                    Ok((
                        format!(
                            "build(|V|={}, |T|={}, budget={budget})",
                            bank.len(),
                            targets.len()
                        ),
                        Verdict::Refuted,
                        json!({
                            "reason": "shared_budget_insufficient",
                            "budget": budget,
                        }),
                        LeanProofPayload::BuildRefutedOne {
                            domain,
                            bank,
                            targets,
                        },
                    ))
                }
            }
            DictWord::Encode => {
                let (domain, bank) = self.extract_mask_bank(&ev[0])?;
                let (f_dom, target) = self.to_truth_mask(&ev[1])?;
                if domain != f_dom {
                    return Err(EvalError {
                        message: "encode(V, f, w, k) case count mismatch".into(),
                    });
                }
                let width = Self::val_as_usize(&ev[2])?;
                let budget = Self::val_as_usize(&ev[3])?;
                if let Some((j_w, panel)) = eval_panel_cost_jw(domain, &bank, target, width, budget)
                {
                    let prods = eval_shared_build(domain, &bank, &panel, j_w).unwrap_or_default();
                    let (gates, panel_exprs) =
                        decompose_shared_circuit(domain, &bank, &prods, &panel)?;
                    Ok((
                        format!("encode(width={width}, budget={budget})"),
                        Verdict::Proved,
                        json!({
                            "status": "encoded",
                            "j_w": j_w,
                            "panel_width": panel.len(),
                        }),
                        LeanProofPayload::EncodeProved {
                            domain,
                            bank,
                            panel,
                            target,
                            gates,
                            panel_exprs,
                        },
                    ))
                } else {
                    Ok((
                        format!("encode(width={width}, budget={budget})"),
                        Verdict::Refuted,
                        json!({
                            "reason": "panel_budget_below_jw",
                            "width": width,
                            "budget": budget,
                        }),
                        LeanProofPayload::EncodeRefutedOneOne {
                            domain,
                            bank,
                            target,
                        },
                    ))
                }
            }
            DictWord::Decide => {
                let dtm = extract_dtm_positional(&ev[0], &ev[1], &ev[2], &ev[3])?;
                let tests = extract_dtm_tests(&ev[4])?;
                let mut failing_idx = None;
                for (idx, (bits, expected)) in tests.iter().enumerate() {
                    let steps = poly_bound(dtm.bound_c, dtm.bound_k, bits.len());
                    let (halted, accepted) = run_dtm(&dtm, bits, steps);
                    if !halted || accepted != *expected {
                        failing_idx = Some(idx);
                        break;
                    }
                }
                let all_pass = failing_idx.is_none();
                Ok((
                    format!(
                        "decide(states={}, O(n^{}), tests={})",
                        dtm.num_states,
                        dtm.bound_k,
                        tests.len()
                    ),
                    if all_pass {
                        Verdict::Proved
                    } else {
                        Verdict::Refuted
                    },
                    json!({
                        "all_pass": all_pass,
                        "failing_test": failing_idx,
                        "poly_bound": [dtm.bound_c, dtm.bound_k],
                    }),
                    LeanProofPayload::DecideChecked {
                        dtm,
                        tests,
                        all_pass,
                        failing_idx,
                    },
                ))
            }
            DictWord::PerpInf => {
                if ev.len() == 2 {
                    let Val::Str(tag) = &ev[0] else {
                        return Err(EvalError {
                            message: "2-arg perp_inf expects ('nonuniform_zero_gate', panel_dtms)"
                                .into(),
                        });
                    };
                    if tag != "nonuniform_zero_gate" && tag != "ppoly" {
                        return Err(EvalError {
                            message: format!("unknown nonuniform barrier tag '{tag}'"),
                        });
                    }
                    let Val::List(panel_list) = &ev[1] else {
                        return Err(EvalError {
                            message: "perp_inf(tag, panel) expects list of DTM tuples".into(),
                        });
                    };
                    let mut diag_bits = Vec::with_capacity(panel_list.len());
                    for (n, m_val) in panel_list.iter().enumerate() {
                        let Val::List(m_args) = m_val else {
                            return Err(EvalError {
                                message: "each panel DTM must be [states, accept, rules, [c, k]]"
                                    .into(),
                            });
                        };
                        if m_args.len() != 4 {
                            return Err(EvalError {
                                message: "panel DTM tuple requires 4 fields".into(),
                            });
                        }
                        let dtm =
                            extract_dtm_positional(&m_args[0], &m_args[1], &m_args[2], &m_args[3])?;
                        let x_n = vec![false; n];
                        let steps = poly_bound(dtm.bound_c, dtm.bound_k, n);
                        let (_, acc) = run_dtm(&dtm, &x_n, steps);
                        diag_bits.push(!acc);
                    }
                    return Ok((
                        format!("perp_inf({tag}, panel_prefix={})", diag_bits.len()),
                        Verdict::Refuted,
                        json!({
                            "reason": "cantor_diagonal_nonuniform_barrier",
                            "diagonal_advice_prefix": diag_bits,
                        }),
                        LeanProofPayload::PerpInfChecked {
                            is_nonuniform_barrier: true,
                            dtm: None,
                            pairs: vec![],
                            threshold: 0,
                            eventual_blind: false,
                        },
                    ));
                }
                let dtm = extract_dtm_positional(&ev[0], &ev[1], &ev[2], &ev[3])?;
                let pairs = extract_bitstring_pairs(&ev[4])?;
                let threshold = Self::val_as_usize(&ev[5])?;
                let mut eventual_blind = true;
                for (n, (x_n, y_n)) in pairs.iter().enumerate() {
                    if n < threshold {
                        continue;
                    }
                    let sx = poly_bound(dtm.bound_c, dtm.bound_k, x_n.len());
                    let sy = poly_bound(dtm.bound_c, dtm.bound_k, y_n.len());
                    let (hx, ax) = run_dtm(&dtm, x_n, sx);
                    let (hy, ay) = run_dtm(&dtm, y_n, sy);
                    if !hx || !hy || ax != ay {
                        eventual_blind = false;
                        break;
                    }
                }
                Ok((
                    format!("perp_inf(pairs={}, N0={threshold})", pairs.len()),
                    if eventual_blind {
                        Verdict::Proved
                    } else {
                        Verdict::Refuted
                    },
                    json!({
                        "eventual_blind": eventual_blind,
                        "universal_even_blocks_tail": dtm.is_canonical_parity_dtm(),
                        "threshold": threshold,
                    }),
                    LeanProofPayload::PerpInfChecked {
                        is_nonuniform_barrier: false,
                        dtm: Some(dtm),
                        pairs,
                        threshold,
                        eventual_blind,
                    },
                ))
            }
            _ => Err(EvalError {
                message: format!("'{}' is not a judgment predicate", head.as_str()),
            }),
        }
    }
}

fn is_alg_profile(e: &LeanAlgExpr) -> bool {
    matches!(
        e,
        LeanAlgExpr::ProfileAtom(_)
            | LeanAlgExpr::ProfileRef(_)
            | LeanAlgExpr::ProfileOther(_, _)
            | LeanAlgExpr::ProfileTurn(_, _)
            | LeanAlgExpr::ProfileProduce(_, _)
    )
}

fn is_alg_tuple(e: &LeanAlgExpr) -> bool {
    matches!(
        e,
        LeanAlgExpr::TupleLit(_) | LeanAlgExpr::TupleRef(_) | LeanAlgExpr::TupleBraid(_, _)
    )
}

fn is_alg_word(e: &LeanAlgExpr) -> bool {
    matches!(
        e,
        LeanAlgExpr::WordLit(_, _)
            | LeanAlgExpr::WordRef(_)
            | LeanAlgExpr::WordMul(_, _)
            | LeanAlgExpr::WordDual(_)
            | LeanAlgExpr::WordInv(_)
    )
}

fn extract_static_nat_list(term: &Term) -> Option<Vec<usize>> {
    match &term.node {
        TermNode::Lit(Literal::Int(v)) if *v >= 0 => Some(vec![*v as usize]),
        TermNode::Lit(Literal::List(items)) => items
            .iter()
            .map(|it| match &it.node {
                TermNode::Lit(Literal::Int(v)) if *v >= 0 => Some(*v as usize),
                _ => None,
            })
            .collect(),
        _ => None,
    }
}

fn parse_word_alg_lit(s: &str) -> Option<LeanAlgExpr> {
    let mut phase_acc: usize = 0;
    let mut toks = Vec::new();
    let mut chars = s.chars().peekable();
    if let Some(&'+') = chars.peek() {
        chars.next();
    } else if let Some(&'-') = chars.peek() {
        chars.next();
        phase_acc += 2;
    }
    while let Some(&'i') = chars.peek() {
        chars.next();
        phase_acc += 1;
    }
    for ch in chars {
        match ch {
            'I' | 'X' | 'Z' | 'J' | 'Y' => toks.push(ch),
            _ => return None,
        }
    }
    if toks.is_empty() {
        return None;
    }
    Some(LeanAlgExpr::WordLit(toks, (phase_acc % 4) as u8))
}

fn to_formula(v: &Val) -> Result<FormulaVal, EvalError> {
    match v {
        Val::Formula(f) => Ok(f.clone()),
        Val::Bit(b) => Ok(FormulaVal::Bit(*b == 1)),
        other => Err(EvalError {
            message: format!("expected Formula or Bit, got {:?}", other),
        }),
    }
}

fn extract_int_tl(v: &Val) -> Result<IntTL, EvalError> {
    if let Val::Line { tl: Some(op), .. } = v {
        return Ok(*op);
    }
    Err(EvalError {
        message: "witness(C, A, B) requires Lines built on algebraic [u, v] boundary ports".into(),
    })
}

fn extract_ports_and_tl(v: &Val) -> Result<((IntPort, IntPort), IntTL), EvalError> {
    if let Val::Line {
        coords: Some(c),
        tl: Some(op),
        ..
    } = v
    {
        return Ok((*c, *op));
    }
    Err(EvalError {
        message: "witness(C, A, B) requires Lines built on algebraic [u, v] boundary ports".into(),
    })
}

fn extract_clauses(v: &Val, n_vars: usize) -> Result<Vec<[i32; 3]>, EvalError> {
    let Val::List(rows) = v else {
        return Err(EvalError {
            message: "switch(n_vars, clauses) expects list of 3-literal clauses".into(),
        });
    };
    let mut out = Vec::with_capacity(rows.len());
    for r in rows {
        let Val::List(lits) = r else {
            return Err(EvalError {
                message: "each 3-CNF clause must be [l1, l2, l3]".into(),
            });
        };
        if lits.len() != 3 {
            return Err(EvalError {
                message: "each 3-CNF clause must contain exactly 3 signed literals".into(),
            });
        }
        let mut arr = [0i32; 3];
        for (i, lv) in lits.iter().enumerate() {
            let v_i64 = Runtime::val_as_i64(lv)?;
            let abs_v = v_i64.unsigned_abs() as usize;
            if abs_v == 0 || abs_v > n_vars {
                return Err(EvalError {
                    message: format!("3-CNF literal {v_i64} out of variable range 1..={n_vars}"),
                });
            }
            arr[i] = v_i64 as i32;
        }
        out.push(arr);
    }
    Ok(out)
}

pub fn find_affine_decomposition(
    domain: usize,
    wires: &[u64],
    target: u64,
) -> Option<(Vec<usize>, bool)> {
    let all_ones = if domain == 64 {
        u64::MAX
    } else {
        (1u64 << domain) - 1
    };
    let k = wires.len();
    let mut basis: Vec<(u64, u128)> = Vec::new();
    let gens: Vec<(u64, u128)> = std::iter::once((all_ones, 1u128))
        .chain(
            wires
                .iter()
                .enumerate()
                .map(|(idx, &w)| (w & all_ones, 1u128 << (idx + 1))),
        )
        .collect();
    for (mut vec_mask, mut combo) in gens {
        for &(b_mask, b_combo) in &basis {
            let pivot = 63 - b_mask.leading_zeros();
            if ((vec_mask >> pivot) & 1) == 1 {
                vec_mask ^= b_mask;
                combo ^= b_combo;
            }
        }
        if vec_mask != 0 {
            basis.push((vec_mask, combo));
            basis.sort_by(|a, b| a.0.leading_zeros().cmp(&b.0.leading_zeros()));
        }
    }
    let mut rem = target & all_ones;
    let mut used = 0u128;
    for &(b_mask, b_combo) in &basis {
        let pivot = 63 - b_mask.leading_zeros();
        if ((rem >> pivot) & 1) == 1 {
            rem ^= b_mask;
            used ^= b_combo;
        }
    }
    if rem != 0 {
        return None;
    }
    let c = (used & 1) == 1;
    let mut idxs = Vec::new();
    for i in 0..k {
        if ((used >> (i + 1)) & 1) == 1 {
            idxs.push(i);
        }
    }
    Some((idxs, c))
}

#[allow(clippy::type_complexity)]
pub fn decompose_shared_circuit(
    domain: usize,
    bank: &[u64],
    prods: &[(u64, u64, u64)],
    targets: &[u64],
) -> Result<(Vec<GateStep>, Vec<(Vec<usize>, bool)>), EvalError> {
    let mut wires = bank.to_vec();
    let mut gates = Vec::with_capacity(prods.len());
    for &(a_mask, b_mask, out_mask) in prods {
        let (left_expr, left_const) = find_affine_decomposition(domain, &wires, a_mask)
            .ok_or_else(|| EvalError {
                message: "internal error: left AND operand not in affine span".into(),
            })?;
        let (right_expr, right_const) = find_affine_decomposition(domain, &wires, b_mask)
            .ok_or_else(|| EvalError {
                message: "internal error: right AND operand not in affine span".into(),
            })?;
        gates.push(GateStep {
            left_mask: a_mask,
            left_expr,
            left_const,
            right_mask: b_mask,
            right_expr,
            right_const,
            out_mask,
        });
        wires.push(out_mask);
    }
    let mut target_exprs = Vec::with_capacity(targets.len());
    for &t in targets {
        let expr = find_affine_decomposition(domain, &wires, t).ok_or_else(|| EvalError {
            message: "internal error: target not in synthesized affine span".into(),
        })?;
        target_exprs.push(expr);
    }
    Ok((gates, target_exprs))
}

pub fn poly_bound(c: usize, k: usize, n: usize) -> usize {
    c.saturating_mul((n + 1).saturating_pow(k as u32))
}

fn extract_dtm_positional(
    states_v: &Val,
    accept_v: &Val,
    rules_v: &Val,
    bound_v: &Val,
) -> Result<DtmSpec, EvalError> {
    let num_states = Runtime::val_as_usize(states_v)?;
    if num_states == 0 {
        return Err(EvalError {
            message: "DTM states must be >= 1".into(),
        });
    }
    let Val::List(acc_list) = accept_v else {
        return Err(EvalError {
            message: "DTM accept flags must be a list of 0/1 bits".into(),
        });
    };
    if acc_list.len() != num_states {
        return Err(EvalError {
            message: "DTM accept list length must match num_states".into(),
        });
    }
    let accept_states: Vec<bool> = acc_list
        .iter()
        .map(|x| Ok(Runtime::val_as_usize(x)? != 0))
        .collect::<Result<_, EvalError>>()?;

    let Val::List(bound_list) = bound_v else {
        return Err(EvalError {
            message: "DTM bound must be [c, k]".into(),
        });
    };
    if bound_list.len() != 2 {
        return Err(EvalError {
            message: "DTM bound must have 2 elements [c, k]".into(),
        });
    }
    let bound_c = Runtime::val_as_usize(&bound_list[0])?;
    let bound_k = Runtime::val_as_usize(&bound_list[1])?;

    let Val::List(rule_rows) = rules_v else {
        return Err(EvalError {
            message: "DTM rules must be a list of transition tuples".into(),
        });
    };
    let mut rules = Vec::with_capacity(rule_rows.len());
    let mut max_work_sym = 0usize;
    let mut uses_work_tape = false;
    for rr in rule_rows {
        let Val::List(cols) = rr else {
            return Err(EvalError {
                message: "each DTM rule must be a tuple [...]".into(),
            });
        };
        if cols.len() == 4 {
            // Compact 0-work-tape rule `[q, in_sym, q_next, in_move]`
            rules.push(DtmRule {
                state: Runtime::val_as_usize(&cols[0])?,
                in_sym: Runtime::val_as_usize(&cols[1])? as u8,
                cert_sym: 0,
                work_sym: 0,
                next_state: Runtime::val_as_usize(&cols[2])?,
                in_move: Runtime::val_as_usize(&cols[3])? as u8,
                cert_move: 1,
                work_write: 0,
                work_move: 1,
            });
        } else if cols.len() == 7 {
            uses_work_tape = true;
            let ws_r = Runtime::val_as_usize(&cols[2])?;
            let ws_w = Runtime::val_as_usize(&cols[5])?;
            max_work_sym = max_work_sym.max(ws_r).max(ws_w);
            rules.push(DtmRule {
                state: Runtime::val_as_usize(&cols[0])?,
                in_sym: Runtime::val_as_usize(&cols[1])? as u8,
                cert_sym: 0,
                work_sym: ws_r,
                next_state: Runtime::val_as_usize(&cols[3])?,
                in_move: Runtime::val_as_usize(&cols[4])? as u8,
                cert_move: 1,
                work_write: ws_w,
                work_move: Runtime::val_as_usize(&cols[6])? as u8,
            });
        } else {
            return Err(EvalError {
                message: "DTM rule must be 4-tuple [q, in_sym, q', in_mv] or 7-tuple [q, in_sym, work_sym, q', in_mv, work_wr, work_mv]".into(),
            });
        }
    }

    Ok(DtmSpec {
        num_states,
        work_syms: max_work_sym + 1,
        num_tapes: usize::from(uses_work_tape),
        accept_states,
        rules,
        bound_c,
        bound_k,
    })
}

fn extract_bitstring(v: &Val) -> Result<Vec<bool>, EvalError> {
    match v {
        Val::List(bits) => bits
            .iter()
            .map(|b| Ok(Runtime::val_as_usize(b)? != 0))
            .collect(),
        Val::Str(s) => s
            .chars()
            .map(|ch| match ch {
                '0' => Ok(false),
                '1' => Ok(true),
                _ => Err(EvalError {
                    message: format!("bitstring literal expects '0'/'1', got '{ch}'"),
                }),
            })
            .collect(),
        other => Err(EvalError {
            message: format!(
                "expected bitstring ([0,1,...] or \"01...\"), got {:?}",
                other
            ),
        }),
    }
}

fn extract_dtm_tests(v: &Val) -> Result<Vec<(Vec<bool>, bool)>, EvalError> {
    let Val::List(items) = v else {
        return Err(EvalError {
            message: "decide tests must be a list of [input_bits, expected_bit]".into(),
        });
    };
    let mut out = Vec::with_capacity(items.len());
    for it in items {
        let Val::List(pair) = it else {
            return Err(EvalError {
                message: "each decide test must be [input, expected]".into(),
            });
        };
        if pair.len() != 2 {
            return Err(EvalError {
                message: "each decide test must have 2 elements".into(),
            });
        }
        out.push((
            extract_bitstring(&pair[0])?,
            Runtime::val_as_usize(&pair[1])? != 0,
        ));
    }
    Ok(out)
}

fn extract_bitstring_pairs(v: &Val) -> Result<Vec<(Vec<bool>, Vec<bool>)>, EvalError> {
    let Val::List(items) = v else {
        return Err(EvalError {
            message: "perp_inf pairs must be a list of [x_n, y_n]".into(),
        });
    };
    let mut out = Vec::with_capacity(items.len());
    for it in items {
        let Val::List(pair) = it else {
            return Err(EvalError {
                message: "each perp_inf stage must be [x_n, y_n]".into(),
            });
        };
        if pair.len() != 2 {
            return Err(EvalError {
                message: "each perp_inf stage must have 2 bitstrings".into(),
            });
        }
        out.push((extract_bitstring(&pair[0])?, extract_bitstring(&pair[1])?));
    }
    Ok(out)
}

fn read_ro_tape(bits: &[bool], pos: usize) -> u8 {
    if pos == 0 {
        0
    } else {
        match bits.get(pos - 1) {
            Some(false) => 1,
            Some(true) => 2,
            None => 3,
        }
    }
}

fn apply_move(pos: usize, mv: u8) -> usize {
    match mv {
        0 => pos.saturating_sub(1),
        1 => pos,
        _ => pos + 1,
    }
}

pub fn run_dtm(dtm: &DtmSpec, x: &[bool], max_steps: usize) -> (bool, bool) {
    let mut state = 0usize;
    let mut in_pos = 0usize;
    let mut work_pos = 0usize;
    let mut work_tape: BTreeMap<usize, usize> = BTreeMap::new();

    for _ in 0..max_steps {
        let in_sym = read_ro_tape(x, in_pos);
        let w_sym = if dtm.num_tapes == 0 {
            0
        } else {
            *work_tape.get(&work_pos).unwrap_or(&0)
        };
        let matched = dtm.rules.iter().find(|r| {
            r.state == state && r.in_sym == in_sym && (dtm.num_tapes == 0 || r.work_sym == w_sym)
        });
        let Some(rule) = matched else {
            return (true, dtm.accept_states[state]);
        };
        state = rule.next_state;
        in_pos = apply_move(in_pos, rule.in_move);
        if dtm.num_tapes > 0 {
            work_tape.insert(work_pos, rule.work_write);
            work_pos = apply_move(work_pos, rule.work_move);
        }
    }
    let in_sym = read_ro_tape(x, in_pos);
    let w_sym = if dtm.num_tapes == 0 {
        0
    } else {
        *work_tape.get(&work_pos).unwrap_or(&0)
    };
    let halted = !dtm.rules.iter().any(|r| {
        r.state == state && r.in_sym == in_sym && (dtm.num_tapes == 0 || r.work_sym == w_sym)
    });
    (halted, halted && dtm.accept_states[state])
}

fn val_to_json(v: &Val, env: &CheckedEnv) -> Value {
    match v {
        Val::Bit(b) => json!(b),
        Val::Int(i) => json!(i),
        Val::Str(s) => json!(s),
        Val::Port { id, name, coords } => json!({
            "kind": "port",
            "id": id,
            "name": name,
            "coords": coords.map(|c| vec![c.u.to_string(), c.v.to_string()]),
        }),
        Val::Line {
            line,
            p_name,
            q_name,
            tl,
            ..
        } => json!({
            "kind": "line",
            "ends": [p_name, q_name],
            "port_ids": [line.p, line.q],
            "sq": tl.map(|op| op.sq().to_string()),
        }),
        Val::Profile {
            coord,
            full_row,
            representatives,
        } => {
            let n = env
                .d_rows
                .as_ref()
                .map(|d| d.len())
                .unwrap_or(env.ports.len());
            let answers: Vec<u64> = (0..n).map(|j| (*full_row >> j) & 1).collect();
            json!({
                "kind": "profile",
                "coord": coord,
                "answers": answers,
                "item_representatives": representatives,
            })
        }
        Val::Graph { rows } => {
            let mut distinct = BTreeSet::new();
            for &r in rows {
                distinct.insert(r);
            }
            json!({
                "kind": "graph",
                "adjacency": rows,
                "distinct_roles": distinct.len(),
            })
        }
        Val::Transform(endo) => json!({
            "kind": "endogenous_transform",
            "op": format!("{endo:?}"),
        }),
        Val::CaseDomain(items) => json!({
            "kind": "case_domain",
            "size": items.len(),
        }),
        Val::Word(w) => {
            let xs: String = w.x.iter().map(|&b| if b { '1' } else { '0' }).collect();
            let zs: String = w.z.iter().map(|&b| if b { '1' } else { '0' }).collect();
            json!({
                "kind": "word",
                "x": xs,
                "z": zs,
                "phase": w.phase,
                "sign": u8::from(w.sign_bit()),
            })
        }
        Val::Formula(f) => json!({
            "kind": "formula",
            "expr": f.to_expr_string(),
            "tree_change_cost": f.tree_change_cost(),
        }),
        Val::Reading(r) => json!(r),
        Val::Quotient(q) => json!({
            "kind": "quotient",
            "num_classes": q.num_classes,
            "class_of": q.class_of,
            "transitions": q.transitions,
            "is_reversible": q.is_reversible,
            "backward_collision": q.backward_collision,
        }),
        Val::Witness {
            omega,
            sq,
            on_shared_port,
        } => json!({
            "kind": "witness",
            "omega": i64::try_from(*omega).map(|n| json!(n)).unwrap_or_else(|_| json!(omega.to_string())),
            "sq": i64::try_from(*sq).map(|n| json!(n)).unwrap_or_else(|_| json!(sq.to_string())),
            "on_shared_port": u8::from(*on_shared_port),
        }),
        Val::Force(fv) => fv.to_json(),
        Val::List(items) => json!(items
            .iter()
            .map(|x| val_to_json(x, env))
            .collect::<Vec<_>>()),
    }
}

pub fn execute_program(prog: &Program, env: &CheckedEnv) -> Result<ExecutionReport, EvalError> {
    let run_once = || -> Result<ExecutionReport, EvalError> {
        let mut rt = Runtime::new(env);
        let mut alg_checks = Vec::new();
        let mut case_decls = Vec::new();
        let mut read_decls = Vec::new();
        let d_n = env.d_rows.as_ref().map(|d| d.len()).unwrap_or(0);

        for decl in &prog.declarations {
            let alg_opt = rt.build_alg_expr(&decl.value);
            let read_opt = rt.resolve_read_expr(&decl.value);
            let mut val = rt.eval_term(&decl.value)?;
            match decl.tag {
                DeclTag::Port => {
                    if let Some(&pid) = env.port_index.get(&decl.name) {
                        let coords = env.port_coords.get(&decl.name).map(|&(u, v)| IntPort {
                            u: u as i128,
                            v: v as i128,
                        });
                        val = Val::Port {
                            id: pid,
                            name: decl.name.clone(),
                            coords,
                        };
                    }
                }
                DeclTag::Case => {
                    if let Val::List(items) = val {
                        if let Some(cd) = rt.build_case_domain(&decl.value, &items) {
                            rt.case_syms
                                .insert(decl.name.clone(), (items.len(), cd.clone()));
                            case_decls.push((decl.name.clone(), cd));
                        }
                        val = Val::CaseDomain(items);
                    }
                }
                _ => {}
            }
            if let Val::Line { line, .. } = &val {
                rt.active_lines.push((decl.name.clone(), *line));
            }
            // Record symbolic algebraic verification check for `.cert.lean`
            if let Some(alg) = alg_opt {
                match (&val, &alg) {
                    (Val::Profile { full_row, .. }, _) if d_n > 0 && is_alg_profile(&alg) => {
                        let expected_answers: Vec<bool> =
                            (0..d_n).map(|j| ((*full_row >> j) & 1) == 1).collect();
                        rt.alg_syms.insert(decl.name.clone(), alg.clone());
                        alg_checks.push(LeanAlgCheck::Profile {
                            name: decl.name.clone(),
                            expr: alg,
                            expected_answers,
                        });
                    }
                    (Val::List(slots), _)
                        if d_n > 0
                            && is_alg_tuple(&alg)
                            && matches!(
                                slots.first(),
                                Some(Val::Profile { .. } | Val::Port { .. })
                            ) =>
                    {
                        let head_row = match &slots[0] {
                            Val::Profile { full_row, .. } => *full_row,
                            Val::Port { id, .. } => env.d_rows.as_ref().unwrap()[*id],
                            _ => 0,
                        };
                        let expected_head_answers: Vec<bool> =
                            (0..d_n).map(|j| ((head_row >> j) & 1) == 1).collect();
                        rt.alg_syms.insert(decl.name.clone(), alg.clone());
                        alg_checks.push(LeanAlgCheck::Tuple {
                            name: decl.name.clone(),
                            expr: alg,
                            expected_head_answers,
                        });
                    }
                    (Val::Bit(b), LeanAlgExpr::BitCompare(_, _) | LeanAlgExpr::BitWordSign(_)) => {
                        rt.alg_syms.insert(decl.name.clone(), alg.clone());
                        alg_checks.push(LeanAlgCheck::Bit {
                            name: decl.name.clone(),
                            expr: alg,
                            expected: *b == 1,
                        });
                    }
                    (Val::Word(w), _) if is_alg_word(&alg) => {
                        rt.alg_syms.insert(decl.name.clone(), alg.clone());
                        alg_checks.push(LeanAlgCheck::Word {
                            name: decl.name.clone(),
                            width: w.x.len(),
                            expr: alg,
                            expected: w.clone(),
                        });
                    }
                    _ => {}
                }
            }
            // Record endogenous reading & compiled Nerode quotient definitions for `.cert.lean`
            if let Some((rlen, rexpr)) = read_opt {
                match (&val, &rexpr) {
                    (_, LeanReadExpr::BitList(_)) => {
                        // Inline `[(if alg_b then 1 else 0), ...]` directly at judgment sites
                        rt.read_syms.insert(decl.name.clone(), (rlen, rexpr));
                    }
                    (Val::Reading(_) | Val::Quotient(_), _) => {
                        read_decls.push((decl.name.clone(), rexpr));
                        rt.read_syms.insert(
                            decl.name.clone(),
                            (rlen, LeanReadExpr::Ref(decl.name.clone())),
                        );
                    }
                    (Val::Port { .. } | Val::Profile { .. }, _) if decl.tag == DeclTag::Read => {
                        read_decls.push((decl.name.clone(), rexpr));
                        rt.read_syms.insert(
                            decl.name.clone(),
                            (rlen, LeanReadExpr::Ref(decl.name.clone())),
                        );
                    }
                    (Val::List(_), LeanReadExpr::PackJoint { .. }) => {
                        read_decls.push((decl.name.clone(), rexpr));
                        rt.read_syms.insert(
                            decl.name.clone(),
                            (rlen, LeanReadExpr::Ref(decl.name.clone())),
                        );
                    }
                    _ => {}
                }
            }
            rt.vals.insert(decl.name.clone(), val);
        }

        let mut judgments = Vec::with_capacity(prog.judgments.len());
        let mut all_satisfied = true;
        for (idx, j) in prog.judgments.iter().enumerate() {
            let out = rt.eval_judgment(idx, j)?;
            if !out.satisfied {
                all_satisfied = false;
            }
            judgments.push(out);
        }

        let space_summary = if let Some(sp) = &env.space {
            let rank = sp.basis.len();
            json!({
                "ports": env.d_port_count,
                "rank": rank,
                "generated_profiles": 1u64 << rank,
            })
        } else {
            json!({
                "ports": env.ports.len(),
                "cases": env.case_count,
            })
        };

        let mut hyper: BTreeMap<String, Vec<String>> = BTreeMap::new();
        for (lname, lv) in &rt.active_lines {
            let p_label = env
                .ports
                .get(lv.p)
                .cloned()
                .unwrap_or_else(|| format!("port_{}", lv.p));
            let q_label = env
                .ports
                .get(lv.q)
                .cloned()
                .unwrap_or_else(|| format!("port_{}", lv.q));
            hyper.entry(p_label).or_default().push(lname.clone());
            hyper.entry(q_label).or_default().push(lname.clone());
        }

        let mut occ_counts: BTreeMap<String, usize> = BTreeMap::new();
        for (_, sym, _) in &env.leaf_occurrences {
            *occ_counts.entry(sym.clone()).or_insert(0) += 1;
        }

        let mut values_json = BTreeMap::new();
        let mut raw_vals = BTreeMap::new();
        for decl in &prog.declarations {
            if let Some(v) = rt.vals.get(&decl.name) {
                values_json.insert(decl.name.clone(), val_to_json(v, env));
                raw_vals.insert(decl.name.clone(), v.clone());
            }
        }

        Ok(ExecutionReport {
            model_name: env.model_name.clone(),
            space_summary,
            occurrence_summary: json!({
                "total_leaf_occurrences": env.leaf_occurrences.len(),
                "by_symbol": occ_counts,
            }),
            derived_hyperedges: json!(hyper),
            values: values_json,
            raw_vals,
            active_lines: rt.active_lines,
            alg_checks,
            case_decls,
            read_decls,
            judgments,
            all_satisfied,
        })
    };

    let first = run_once()?;
    let second = run_once()?;
    if first.values != second.values || first.derived_hyperedges != second.derived_hyperedges {
        return Err(EvalError {
            message: "deterministic replay invariant failed".into(),
        });
    }
    Ok(first)
}
