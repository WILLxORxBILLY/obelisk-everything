use crate::ast::*;
use obelisk_core::otherness::Space;
use std::collections::{BTreeMap, BTreeSet};
use std::fmt;

#[derive(Debug, Clone)]
pub struct TypeError {
    pub span: Span,
    pub message: String,
}

impl fmt::Display for TypeError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(
            f,
            "type/semantic error at {}:{}: {}",
            self.span.line, self.span.col, self.message
        )
    }
}

impl std::error::Error for TypeError {}

#[derive(Debug, Clone)]
pub struct TypedBinding {
    pub name: String,
    pub ty: ObType,
    pub change_cost: usize,
    pub occ: OccurrenceId,
}

#[derive(Debug)]
pub struct CheckedEnv {
    pub model_name: String,
    pub ports: Vec<String>,
    pub d_port_count: usize,
    pub port_index: BTreeMap<String, usize>,
    pub port_coords: BTreeMap<String, (i64, i64)>,
    pub cases: Vec<String>,
    pub case_count: Option<usize>,
    pub d_rows: Option<Vec<u64>>,
    pub space: Option<Space>,
    pub bindings: BTreeMap<String, TypedBinding>,
    pub leaf_occurrences: Vec<(OccurrenceId, String, Span)>,
}

pub fn check_program(prog: &Program) -> Result<CheckedEnv, TypeError> {
    let mname = prog.model.name.clone();
    let mut ports = Vec::new();
    let mut port_index = BTreeMap::new();
    let mut port_coords = BTreeMap::new();
    let mut bindings = BTreeMap::new();

    for (idx, p) in prog.model.ports.iter().enumerate() {
        if port_index.insert(p.name.clone(), idx).is_some() {
            return Err(TypeError {
                span: p.span,
                message: format!("duplicate port identifier '{}'", p.name),
            });
        }
        if let Some((u, v)) = p.coords {
            if u == 0 && v == 0 {
                return Err(TypeError {
                    span: p.span,
                    message: format!(
                        "NoIdleState: boundary port '{}' cannot have zero direction [0, 0]",
                        p.name
                    ),
                });
            }
            port_coords.insert(p.name.clone(), (u, v));
        }
        ports.push(p.name.clone());
        bindings.insert(
            p.name.clone(),
            TypedBinding {
                name: p.name.clone(),
                ty: ObType::Port(mname.clone()),
                change_cost: 0,
                occ: OccurrenceId(usize::MAX - idx),
            },
        );
    }
    let d_port_count = ports.len();

    let mut cases = Vec::new();
    let mut case_count = None;
    if let Some(cs) = &prog.model.cases {
        match cs {
            CaseSpec::Named(list) => {
                let mut seen = BTreeSet::new();
                for cname in list {
                    if !seen.insert(cname.clone()) {
                        return Err(TypeError {
                            span: prog.model.span,
                            message: format!("duplicate case identifier '{cname}'"),
                        });
                    }
                }
                case_count = Some(list.len());
                cases = list.clone();
            }
            CaseSpec::Count(n) => {
                case_count = Some(*n);
            }
        }
    }

    let mut d_rows = None;
    let mut space = None;
    if let Some((cmp_spec, cmp_span)) = &prog.model.compare {
        let parsed_d = extract_d_spec(cmp_spec, &port_index, *cmp_span)?;
        if !ports.is_empty() && parsed_d.len() != ports.len() {
            return Err(TypeError {
                span: *cmp_span,
                message: format!(
                    "comparison table D has {} rows, expected {} to match declared ports",
                    parsed_d.len(),
                    ports.len()
                ),
            });
        }
        let sp = Space::new(&parsed_d).map_err(|msg| TypeError {
            span: *cmp_span,
            message: format!("invalid comparison table D: {msg}"),
        })?;
        d_rows = Some(parsed_d);
        space = Some(sp);
        bindings.insert(
            "compare".into(),
            TypedBinding {
                name: "compare".into(),
                ty: ObType::Graph(mname.clone()),
                change_cost: 0,
                occ: OccurrenceId(usize::MAX / 2),
            },
        );
    }

    let mut env = CheckedEnv {
        model_name: mname.clone(),
        ports,
        d_port_count,
        port_index,
        port_coords,
        cases,
        case_count,
        d_rows,
        space,
        bindings,
        leaf_occurrences: Vec::new(),
    };

    for decl in &prog.declarations {
        if env.bindings.contains_key(&decl.name) {
            return Err(TypeError {
                span: decl.span,
                message: format!("redefinition of '{}'", decl.name),
            });
        }
        let (inferred_ty, cost) = check_term(&mut env, &decl.value)?;
        let final_ty = match decl.tag {
            DeclTag::Bare => inferred_ty,
            DeclTag::Port => {
                let coords = extract_static_coords(&decl.value, decl.span)?;
                if coords == (0, 0) {
                    return Err(TypeError {
                        span: decl.span,
                        message: format!(
                            "NoIdleState: boundary port '{}' cannot have zero direction [0, 0]",
                            decl.name
                        ),
                    });
                }
                let next_idx = env.ports.len();
                env.ports.push(decl.name.clone());
                env.port_index.insert(decl.name.clone(), next_idx);
                env.port_coords.insert(decl.name.clone(), coords);
                ObType::Port(mname.clone())
            }
            DeclTag::Line => {
                if !matches!(inferred_ty, ObType::Line(_)) {
                    return Err(TypeError {
                        span: decl.span,
                        message: format!(
                            "'line {}' must evaluate to an active 2-end Line, found {:?}",
                            decl.name, inferred_ty
                        ),
                    });
                }
                inferred_ty
            }
            DeclTag::Word => {
                if !matches!(inferred_ty, ObType::SignedWord(_)) {
                    return Err(TypeError {
                        span: decl.span,
                        message: format!(
                            "'word {}' must evaluate to a SignedWord, found {:?}",
                            decl.name, inferred_ty
                        ),
                    });
                }
                inferred_ty
            }
            DeclTag::Case => {
                let TermNode::Lit(Literal::List(items)) = &decl.value.node else {
                    return Err(TypeError {
                        span: decl.span,
                        message: format!(
                            "'case {} = [...]' must enumerate a non-empty list of active configurations",
                            decl.name
                        ),
                    });
                };
                if items.is_empty() {
                    return Err(TypeError {
                        span: decl.span,
                        message: "case domain cannot be empty".into(),
                    });
                }
                // Reject raw integer enumerations posing as passive states
                if matches!(inferred_ty, ObType::List(ref inner) if matches!(**inner, ObType::Bit | ObType::Int))
                {
                    return Err(TypeError {
                        span: decl.span,
                        message: "case domain must enumerate active Obelisk configurations (Profiles, Lines, Tuples, or Words), not passive integer IDs".into(),
                    });
                }
                ObType::CaseDomain(items.len())
            }
            DeclTag::Read => match inferred_ty {
                ObType::Port(_) => {
                    if env.d_rows.is_none() {
                        return Err(TypeError {
                            span: decl.span,
                            message: "reading a Port as an observation requires 'compare' in model"
                                .into(),
                        });
                    }
                    ObType::Reading
                }
                ObType::Profile(_)
                | ObType::Reading
                | ObType::Formula(_)
                | ObType::Bit
                | ObType::List(_)
                | ObType::Quotient => ObType::Reading,
                other => {
                    return Err(TypeError {
                        span: decl.span,
                        message: format!("invalid type {:?} for 'read {}'", other, decl.name),
                    });
                }
            },
        };

        env.bindings.insert(
            decl.name.clone(),
            TypedBinding {
                name: decl.name.clone(),
                ty: final_ty,
                change_cost: cost,
                occ: decl.value.occ,
            },
        );
    }

    for j in &prog.judgments {
        let _ = check_call(&mut env, j.head, &j.args, j.span, true)?;
    }

    Ok(env)
}

fn extract_static_coords(term: &Term, span: Span) -> Result<(i64, i64), TypeError> {
    match &term.node {
        TermNode::Lit(Literal::List(items)) if items.len() == 2 => {
            let (TermNode::Lit(Literal::Int(u)), TermNode::Lit(Literal::Int(v))) =
                (&items[0].node, &items[1].node)
            else {
                return Err(TypeError {
                    span,
                    message: "port coordinates must be two exact integers [u, v]".into(),
                });
            };
            Ok((*u, *v))
        }
        TermNode::Call(DictWord::Port, args) if args.len() == 2 => {
            let (TermNode::Lit(Literal::Int(u)), TermNode::Lit(Literal::Int(v))) =
                (&args[0].node, &args[1].node)
            else {
                return Err(TypeError {
                    span,
                    message: "port(u, v) expects two exact integers".into(),
                });
            };
            Ok((*u, *v))
        }
        _ => Err(TypeError {
            span,
            message: "top-level 'port p = ...' expects [u, v] or port(u, v)".into(),
        }),
    }
}

fn extract_d_spec(
    spec: &CompareSpec,
    port_index: &BTreeMap<String, usize>,
    span: Span,
) -> Result<Vec<u64>, TypeError> {
    match spec {
        CompareSpec::Matrix(term) => match &term.node {
            TermNode::Lit(Literal::List(rows)) => {
                if rows.is_empty() {
                    return Ok(vec![]);
                }
                if matches!(rows[0].node, TermNode::Lit(Literal::Int(_))) {
                    let mut out = Vec::with_capacity(rows.len());
                    for r in rows {
                        match r.node {
                            TermNode::Lit(Literal::Int(v)) if v >= 0 => out.push(v as u64),
                            _ => {
                                return Err(TypeError {
                                    span: r.span,
                                    message: "packed D rows must be non-negative integers".into(),
                                })
                            }
                        }
                    }
                    Ok(out)
                } else {
                    let n = rows.len();
                    if n > 64 {
                        return Err(TypeError {
                            span,
                            message: "comparison D supports at most 64 ports".into(),
                        });
                    }
                    let mut out = Vec::with_capacity(n);
                    for r in rows {
                        let TermNode::Lit(Literal::List(cols)) = &r.node else {
                            return Err(TypeError {
                                span: r.span,
                                message: "D matrix rows must be lists of 0/1 bits".into(),
                            });
                        };
                        if cols.len() != n {
                            return Err(TypeError {
                                span: r.span,
                                message: format!(
                                    "D must be square ({n}x{n}), got row of {}",
                                    cols.len()
                                ),
                            });
                        }
                        let mut mask = 0u64;
                        for (j, cell) in cols.iter().enumerate() {
                            let bit = match &cell.node {
                                TermNode::Lit(Literal::Int(0)) => 0u64,
                                TermNode::Lit(Literal::Int(1)) => 1u64,
                                _ => {
                                    return Err(TypeError {
                                        span: cell.span,
                                        message: "D entries must be 0 or 1".into(),
                                    })
                                }
                            };
                            mask |= bit << j;
                        }
                        out.push(mask);
                    }
                    Ok(out)
                }
            }
            _ => Err(TypeError {
                span,
                message: "compare = ... expects a 0/1 matrix [[...]] or packed integer rows [...]"
                    .into(),
            }),
        },
        CompareSpec::Edges(edges_term) => {
            let n = port_index.len();
            if n == 0 || n > 64 {
                return Err(TypeError {
                    span,
                    message: "compare([[u, v], ...]) requires 1..=64 declared ports".into(),
                });
            }
            let TermNode::Lit(Literal::List(pairs)) = &edges_term.node else {
                return Err(TypeError {
                    span: edges_term.span,
                    message: "compare(...) inside model expects a list of [u, v] port pairs".into(),
                });
            };
            let mut out = vec![0u64; n];
            for p in pairs {
                let TermNode::Lit(Literal::List(uv)) = &p.node else {
                    return Err(TypeError {
                        span: p.span,
                        message: "each comparison edge must be a 2-element list [u, v]".into(),
                    });
                };
                if uv.len() != 2 {
                    return Err(TypeError {
                        span: p.span,
                        message: "each comparison edge must have exactly 2 endpoints".into(),
                    });
                }
                let (TermNode::Name(u), TermNode::Name(v)) = (&uv[0].node, &uv[1].node) else {
                    return Err(TypeError {
                        span: p.span,
                        message: "comparison edge endpoints must be declared port names".into(),
                    });
                };
                let &iu = port_index.get(u).ok_or_else(|| TypeError {
                    span: uv[0].span,
                    message: format!("unknown port '{u}' in compare edge"),
                })?;
                let &iv = port_index.get(v).ok_or_else(|| TypeError {
                    span: uv[1].span,
                    message: format!("unknown port '{v}' in compare edge"),
                })?;
                if iu == iv {
                    return Err(TypeError {
                        span: p.span,
                        message: format!(
                            "invalid comparison table D: self-edge [{u}, {v}] violates silent diagonal D(u,u)=0"
                        ),
                    });
                }
                out[iu] |= 1u64 << iv;
                out[iv] |= 1u64 << iu;
            }
            Ok(out)
        }
    }
}

fn is_profile_like(ty: &ObType) -> bool {
    matches!(ty, ObType::Port(_) | ObType::Profile(_))
}

fn ensure_endogenous_transform_list(ty: &ObType, span: Span) -> Result<(), TypeError> {
    match ty {
        ObType::List(inner) if matches!(**inner, ObType::Transform(_)) => Ok(()),
        _ => Err(TypeError {
            span,
            message: "raw integer transition arrays are forbidden; transforms must be a list of endogenous dictionary operators (turn(p), produce(p), braid(steps), compose(line), enact(...))".into(),
        }),
    }
}

fn check_term(env: &mut CheckedEnv, term: &Term) -> Result<(ObType, usize), TypeError> {
    match &term.node {
        TermNode::Name(name) => {
            env.leaf_occurrences
                .push((term.occ, name.clone(), term.span));
            if let Some(b) = env.bindings.get(name) {
                Ok((b.ty.clone(), 0))
            } else {
                Err(TypeError {
                    span: term.span,
                    message: format!("unbound identifier '{name}'"),
                })
            }
        }
        TermNode::Lit(lit) => match lit {
            Literal::Int(v) => {
                if *v == 0 || *v == 1 {
                    Ok((ObType::Bit, 0))
                } else {
                    Ok((ObType::Int, 0))
                }
            }
            Literal::Str(_) => Ok((ObType::Str, 0)),
            Literal::List(elems) => {
                let mut total_cost = 0usize;
                let mut elem_ty = ObType::Int;
                for (idx, e) in elems.iter().enumerate() {
                    let (t, c) = check_term(env, e)?;
                    if idx == 0 {
                        elem_ty = t;
                    }
                    total_cost += c;
                }
                Ok((ObType::List(Box::new(elem_ty)), total_cost))
            }
        },
        TermNode::Call(dw, args) => check_call(env, *dw, args, term.span, false),
    }
}

fn check_arity(
    dw: DictWord,
    args: &[Term],
    min: usize,
    max: usize,
    span: Span,
) -> Result<(), TypeError> {
    if args.len() < min || args.len() > max {
        let msg = if min == max {
            format!(
                "'{}' expects exactly {} argument(s), got {}",
                dw.as_str(),
                min,
                args.len()
            )
        } else {
            format!(
                "'{}' expects {}..={} arguments, got {}",
                dw.as_str(),
                min,
                max,
                args.len()
            )
        };
        return Err(TypeError { span, message: msg });
    }
    Ok(())
}

fn check_call(
    env: &mut CheckedEnv,
    dw: DictWord,
    args: &[Term],
    span: Span,
    in_judgment: bool,
) -> Result<(ObType, usize), TypeError> {
    let m = env.model_name.clone();
    let mut sub_cost = 0usize;
    let mut arg_tys = Vec::with_capacity(args.len());
    for a in args {
        let (t, c) = check_term(env, a)?;
        sub_cost += c;
        arg_tys.push(t);
    }

    match dw {
        DictWord::Port => {
            check_arity(dw, args, 2, 2, span)?;
            if let (TermNode::Lit(Literal::Int(0)), TermNode::Lit(Literal::Int(0))) =
                (&args[0].node, &args[1].node)
            {
                return Err(TypeError {
                    span,
                    message: "NoIdleState: port(0, 0) is not a valid boundary direction".into(),
                });
            }
            Ok((ObType::Port(m), sub_cost))
        }
        DictWord::Line => {
            check_arity(dw, args, 2, 2, span)?;
            for (idx, ty) in arg_tys.iter().enumerate() {
                if matches!(ty, ObType::Profile(_)) {
                    return Err(TypeError {
                        span: args[idx].span,
                        message: format!(
                            "cannot implicitly cast Profile to Port[{}]: generated profiles are not boundary ports",
                            m
                        ),
                    });
                }
                if !matches!(ty, ObType::Port(_)) {
                    return Err(TypeError {
                        span: args[idx].span,
                        message: format!("line(p, q) expects two Port endpoints, got {:?}", ty),
                    });
                }
            }
            if let (TermNode::Name(p), TermNode::Name(q)) = (&args[0].node, &args[1].node) {
                if p == q {
                    return Err(TypeError {
                        span,
                        message: format!(
                            "NoIdleState: 1-end collapse line({p}, {q}) cannot form a state; active state requires two distinct ends"
                        ),
                    });
                }
                if let (Some(&(u1, v1)), Some(&(u2, v2))) =
                    (env.port_coords.get(p), env.port_coords.get(q))
                {
                    if (u1 as i128) * (v2 as i128) - (v1 as i128) * (u2 as i128) == 0 {
                        return Err(TypeError {
                            span,
                            message: format!(
                                "NoIdleState: coincident boundary port directions [{u1}, {v1}] and [{u2}, {v2}] collapse to 1 end (bracket = 0)"
                            ),
                        });
                    }
                }
            }
            Ok((ObType::Line(m), sub_cost))
        }
        DictWord::Word => {
            check_arity(dw, args, 1, 16, span)?;
            let mut width = 0usize;
            for a in args {
                if let TermNode::Lit(Literal::Str(s)) = &a.node {
                    let parsed = crate::dictionary::SignedWordVal::parse_sites(s).map_err(|e| {
                        TypeError {
                            span: a.span,
                            message: e,
                        }
                    })?;
                    if width == 0 {
                        width = parsed.x.len();
                    } else if width != parsed.x.len() {
                        return Err(TypeError {
                            span: a.span,
                            message: format!(
                                "SignedWord width mismatch in word(...): expected {width}, got {}",
                                parsed.x.len()
                            ),
                        });
                    }
                }
            }
            Ok((ObType::SignedWord(width.max(1)), sub_cost))
        }
        DictWord::Bit => {
            check_arity(dw, args, 1, 1, span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Read => {
            check_arity(dw, args, 1, 2, span)?;
            if args.len() == 1 {
                Ok((ObType::Formula(0), sub_cost))
            } else {
                Ok((ObType::Reading, sub_cost))
            }
        }
        DictWord::Compare => {
            check_arity(dw, args, 2, 2, span)?;
            // `compare(port_or_line, case_domain)` projects endogenous comparisons across a CaseDomain!
            if matches!(arg_tys[1], ObType::CaseDomain(_)) {
                return Ok((ObType::Reading, sub_cost));
            }
            if env.d_rows.is_none() {
                return Err(TypeError {
                    span,
                    message: "compare(u, v) requires 'compare' in model".into(),
                });
            }
            for (idx, ty) in arg_tys.iter().enumerate() {
                let ok = is_profile_like(ty) || matches!(ty, ObType::List(_));
                if !ok {
                    return Err(TypeError {
                        span: args[idx].span,
                        message: format!(
                            "compare(u, v) expects Port/Profile or slot tuple, got {:?}",
                            ty
                        ),
                    });
                }
            }
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Other => {
            check_arity(dw, args, 2, 2, span)?;
            if is_profile_like(&arg_tys[0]) && is_profile_like(&arg_tys[1]) {
                if env.d_rows.is_none() {
                    return Err(TypeError {
                        span,
                        message: "other(p, q) on ports/profiles requires 'compare' in model".into(),
                    });
                }
                Ok((ObType::Profile(m), sub_cost))
            } else if matches!((&arg_tys[0], &arg_tys[1]), (ObType::Bit, ObType::Bit)) {
                Ok((ObType::Bit, sub_cost))
            } else if matches!(arg_tys[0], ObType::Formula(_))
                || matches!(arg_tys[1], ObType::Formula(_))
            {
                Ok((ObType::Formula(0), sub_cost))
            } else {
                Ok((ObType::Reading, sub_cost))
            }
        }
        DictWord::Change => {
            check_arity(dw, args, 2, 2, span)?;
            if is_profile_like(&arg_tys[0]) || is_profile_like(&arg_tys[1]) {
                return Err(TypeError {
                    span,
                    message: "change(p, q) operates on Bit, Reading, or Formula (not raw Port/Profile without case evaluation)".into(),
                });
            }
            let out_ty = if matches!((&arg_tys[0], &arg_tys[1]), (ObType::Bit, ObType::Bit)) {
                ObType::Bit
            } else if matches!(arg_tys[0], ObType::Formula(_))
                || matches!(arg_tys[1], ObType::Formula(_))
            {
                ObType::Formula(0)
            } else {
                ObType::Reading
            };
            Ok((out_ty, sub_cost + 1))
        }
        DictWord::Branch => {
            check_arity(dw, args, 3, 3, span)?;
            let out_ty = if matches!(
                (&arg_tys[0], &arg_tys[1], &arg_tys[2]),
                (ObType::Bit, ObType::Bit, ObType::Bit)
            ) {
                ObType::Bit
            } else if matches!(arg_tys[1], ObType::Formula(_))
                || matches!(arg_tys[2], ObType::Formula(_))
            {
                ObType::Formula(0)
            } else {
                ObType::Reading
            };
            Ok((out_ty, sub_cost + 1))
        }
        DictWord::Turn => {
            check_arity(dw, args, 1, 3, span)?;
            if env.d_rows.is_none() {
                return Err(TypeError {
                    span,
                    message: "turn(...) requires 'compare' in model".into(),
                });
            }
            if args.len() == 1 {
                if !is_profile_like(&arg_tys[0]) {
                    return Err(TypeError {
                        span: args[0].span,
                        message: format!(
                            "curried transform turn(a) expects Port/Profile, got {:?}",
                            arg_tys[0]
                        ),
                    });
                }
                return Ok((ObType::Transform(m), sub_cost));
            }
            if args.len() == 2 {
                if !is_profile_like(&arg_tys[0]) || !is_profile_like(&arg_tys[1]) {
                    return Err(TypeError {
                        span,
                        message: format!(
                            "turn(a, x) expects Port/Profile operands, got {:?} and {:?}",
                            arg_tys[0], arg_tys[1]
                        ),
                    });
                }
                Ok((ObType::Profile(m), sub_cost))
            } else {
                for idx in [0usize, 1usize] {
                    if matches!(arg_tys[idx], ObType::Profile(_)) {
                        return Err(TypeError {
                            span: args[idx].span,
                            message: format!(
                                "cannot implicitly cast Profile to Port[{}]: graph turn requires original boundary Port participants",
                                m
                            ),
                        });
                    }
                    if !matches!(arg_tys[idx], ObType::Port(_)) {
                        return Err(TypeError {
                            span: args[idx].span,
                            message: format!(
                                "turn(actor, recipient, graph) expects Port at arg {}, got {:?}",
                                idx + 1,
                                arg_tys[idx]
                            ),
                        });
                    }
                }
                if !matches!(arg_tys[2], ObType::Graph(_)) {
                    return Err(TypeError {
                        span: args[2].span,
                        message: format!(
                            "turn(actor, recipient, graph) expects Graph at arg 3, got {:?}",
                            arg_tys[2]
                        ),
                    });
                }
                Ok((ObType::Graph(m), sub_cost))
            }
        }
        DictWord::Braid => {
            check_arity(dw, args, 1, 2, span)?;
            if env.d_rows.is_none() {
                return Err(TypeError {
                    span,
                    message: "braid(...) requires 'compare' in model".into(),
                });
            }
            if args.len() == 1 {
                return Ok((ObType::Transform(m), sub_cost));
            }
            Ok((ObType::List(Box::new(ObType::Profile(m))), sub_cost))
        }
        DictWord::Produce => {
            check_arity(dw, args, 1, 2, span)?;
            if env.d_rows.is_none() {
                return Err(TypeError {
                    span,
                    message: "produce(...) requires 'compare' in model".into(),
                });
            }
            if args.len() == 1 {
                if !is_profile_like(&arg_tys[0]) {
                    return Err(TypeError {
                        span: args[0].span,
                        message: format!(
                            "curried transform produce(a) expects Port/Profile, got {:?}",
                            arg_tys[0]
                        ),
                    });
                }
                return Ok((ObType::Transform(m), sub_cost));
            }
            if !is_profile_like(&arg_tys[0]) || !is_profile_like(&arg_tys[1]) {
                return Err(TypeError {
                    span,
                    message: "produce(x, y) expects Port/Profile operands".into(),
                });
            }
            Ok((ObType::Profile(m), sub_cost))
        }
        DictWord::Witness => {
            check_arity(dw, args, 3, 3, span)?;
            for (idx, ty) in arg_tys.iter().enumerate() {
                if !matches!(ty, ObType::Line(_)) {
                    return Err(TypeError {
                        span: args[idx].span,
                        message: format!(
                            "witness(C, A, B) expects three 2-end Line states, got {:?} at arg {}",
                            ty,
                            idx + 1
                        ),
                    });
                }
            }
            Ok((ObType::Witness, sub_cost))
        }
        DictWord::Compose => {
            check_arity(dw, args, 1, 2, span)?;
            if args.len() == 1 {
                if !matches!(arg_tys[0], ObType::Line(_)) {
                    return Err(TypeError {
                        span: args[0].span,
                        message: format!(
                            "curried transform compose(E_qr) expects a 2-end Line, got {:?}",
                            arg_tys[0]
                        ),
                    });
                }
                return Ok((ObType::Transform(m), sub_cost + 1));
            }
            for (idx, ty) in arg_tys.iter().enumerate() {
                if !matches!(ty, ObType::Line(_)) {
                    return Err(TypeError {
                        span: args[idx].span,
                        message: format!(
                            "compose(E_pq, E_qr) expects two 2-end Line states, got {:?} at arg {}",
                            ty,
                            idx + 1
                        ),
                    });
                }
            }
            if !in_judgment {
                if let (TermNode::Call(DictWord::Line, a0), TermNode::Call(DictWord::Line, a1)) =
                    (&args[0].node, &args[1].node)
                {
                    if a0.len() == 2 && a1.len() == 2 {
                        if let (
                            TermNode::Name(p),
                            TermNode::Name(q1),
                            TermNode::Name(q2),
                            TermNode::Name(r),
                        ) = (&a0[0].node, &a0[1].node, &a1[0].node, &a1[1].node)
                        {
                            if q1 != q2 {
                                return Err(TypeError {
                                    span,
                                    message: format!(
                                        "PortMismatch: compose({p}..{q1}, {q2}..{r}) does not share junction port"
                                    ),
                                });
                            }
                            if p == r {
                                return Err(TypeError {
                                    span,
                                    message: format!(
                                        "NoIdleState: compose({p}..{q1}, {q2}..{r}) collapses outer ends ({p} == {r})"
                                    ),
                                });
                            }
                        }
                    }
                }
            }
            Ok((ObType::Line(m), sub_cost + 1))
        }
        DictWord::Compile => {
            // `compile(domain, view, transforms)` or `prove compile(domain, view, transforms, expected_k)`
            check_arity(dw, args, 3, 4, span)?;
            if !matches!(arg_tys[0], ObType::CaseDomain(_)) {
                return Err(TypeError {
                    span: args[0].span,
                    message: "compile(domain, view, transforms[, expected_k]) expects a declared 'case' domain as arg 1".into(),
                });
            }
            ensure_endogenous_transform_list(&arg_tys[2], args[2].span)?;
            Ok((ObType::Quotient, sub_cost))
        }
        DictWord::Enact => {
            check_arity(dw, args, 1, 3, span)?;
            if args.len() == 1 {
                return Ok((ObType::Transform(m), sub_cost));
            }
            if let ObType::SignedWord(w) = arg_tys[0] {
                if args.len() == 2 {
                    if let TermNode::Lit(Literal::Str(s)) = &args[1].node {
                        if s == "sign" {
                            return Ok((ObType::Bit, sub_cost));
                        }
                    }
                }
                Ok((ObType::SignedWord(w), sub_cost))
            } else {
                Err(TypeError {
                    span: args[0].span,
                    message: format!(
                        "enact(...) expects SignedWord operands (or 1-arg curried transform), got {:?}",
                        arg_tys[0]
                    ),
                })
            }
        }
        DictWord::Covers => {
            check_arity(dw, args, 2, 2, span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Force => {
            check_arity(dw, args, 3, 4, span)?;
            Ok((ObType::Force, sub_cost))
        }
        DictWord::Switch => {
            check_arity(dw, args, 2, 2, span)?;
            Ok((ObType::Force, sub_cost))
        }
        DictWord::Perp => {
            check_arity(dw, args, 1, 1, span)?;
            Ok((ObType::List(Box::new(ObType::Int)), sub_cost))
        }
        DictWord::Cancel => {
            check_arity(dw, args, 1, 2, span)?;
            Ok((ObType::List(Box::new(ObType::Int)), sub_cost))
        }
        DictWord::Derive => {
            check_arity(dw, args, 2, 2, span)?;
            Ok((ObType::Formula(0), sub_cost))
        }
        DictWord::Reuse => {
            check_arity(dw, args, 3, 3, span)?;
            if !matches!(arg_tys[0], ObType::CaseDomain(_)) {
                return Err(TypeError {
                    span: args[0].span,
                    message:
                        "reuse(domain, W, transforms) expects a declared 'case' domain as arg 1"
                            .into(),
                });
            }
            ensure_endogenous_transform_list(&arg_tys[2], args[2].span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Reversible => {
            check_arity(dw, args, 4, 4, span)?;
            if !matches!(arg_tys[0], ObType::CaseDomain(_)) {
                return Err(TypeError {
                    span: args[0].span,
                    message:
                        "reversible(domain, W, view, transforms) expects a declared 'case' domain as arg 1"
                            .into(),
                });
            }
            ensure_endogenous_transform_list(&arg_tys[3], args[3].span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Build => {
            check_arity(dw, args, 3, 3, span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Encode => {
            check_arity(dw, args, 4, 4, span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Decide => {
            // `decide(num_states, accept_flags, rules, [bound_c, bound_k], tests)`
            check_arity(dw, args, 5, 5, span)?;
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::PerpInf => {
            // `perp_inf("nonuniform_zero_gate", panel_specs)` OR
            // `perp_inf(num_states, accept_flags, rules, [bound_c, bound_k], prefix_pairs, threshold_n0)`
            if args.len() != 2 && args.len() != 6 {
                return Err(TypeError {
                    span,
                    message: format!(
                        "'perp_inf' expects 2 arguments (nonuniform barrier) or 6 arguments (DTM asymptotic blindness), got {}",
                        args.len()
                    ),
                });
            }
            Ok((ObType::Bit, sub_cost))
        }
        DictWord::Model | DictWord::Case | DictWord::Prove | DictWord::Refute => Err(TypeError {
            span,
            message: format!("'{}' cannot be called as an expression", dw.as_str()),
        }),
    }
}
