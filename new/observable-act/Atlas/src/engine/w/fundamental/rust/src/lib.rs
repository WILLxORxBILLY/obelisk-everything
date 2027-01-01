pub mod ast;
pub mod checker;
pub mod codegen;
pub mod dictionary;
pub mod engine;
pub mod lean_cert;
pub mod parser;

use checker::{check_program, CheckedEnv};
use engine::{execute_program, ExecutionReport};
use obelisk_core::receipt;
use parser::parse_program;
use serde_json::{json, Value};
use sha2::{Digest, Sha256};

pub fn sha256_hex(bytes: &[u8]) -> String {
    let digest = Sha256::digest(bytes);
    format!("{digest:x}")
}

pub fn compile_and_check(src: &str) -> Result<(ast::Program, CheckedEnv), String> {
    let prog = parse_program(src).map_err(|e| e.to_string())?;
    let env = check_program(&prog).map_err(|e| e.to_string())?;
    Ok((prog, env))
}

pub fn compile_and_run(src: &str) -> Result<(ast::Program, CheckedEnv, ExecutionReport), String> {
    let (prog, env) = compile_and_check(src)?;
    let report = execute_program(&prog, &env).map_err(|e| e.to_string())?;
    Ok((prog, env, report))
}

pub fn report_to_receipt(src: &str, report: &ExecutionReport, lean_info: Option<Value>) -> Value {
    let src_digest = sha256_hex(src.as_bytes());
    let judgments: Vec<Value> = report
        .judgments
        .iter()
        .map(|j| {
            json!({
                "index": j.index,
                "mode": j.mode.as_str(),
                "head": j.head.as_str(),
                "goal": j.goal_summary,
                "verdict": j.verdict.as_str(),
                "satisfied": j.satisfied,
                "evidence": j.evidence,
            })
        })
        .collect();
    let mut result = json!({
        "model": report.model_name,
        "space": report.space_summary,
        "occurrences": report.occurrence_summary,
        "derived_hyperedges": report.derived_hyperedges,
        "values": report.values,
        "judgments": judgments,
        "all_satisfied": report.all_satisfied,
    });
    if let Some(li) = lean_info {
        result["lean_kernel"] = li;
    }
    receipt(
        "obelisk-lang",
        json!({
            "model": report.model_name,
            "source_sha256": src_digest,
        }),
        result,
    )
}
