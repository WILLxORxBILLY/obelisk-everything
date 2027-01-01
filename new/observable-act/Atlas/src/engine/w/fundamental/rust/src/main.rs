use obelisk_core::receipt;
use obelisk_fundamental::{
    codegen::{emit_lattice_artifacts, emit_quantum_artifacts},
    compile_and_check, compile_and_run,
    dictionary::{dictionary_json, evaluate_force_request},
    lean_cert::{emit_lean_certificate, verify_lean_certificate_file},
    report_to_receipt, sha256_hex,
};
use serde_json::json;
use std::collections::BTreeMap;
use std::io::Read;
use std::path::PathBuf;

const USAGE: &str = "usage: obelisk-lang <dict | force <req.json|-> | check|run|certify <file.obl> [out.cert.lean] | emit <quantum|lattice> <file.obl> [out_prefix]>";

fn run_cli() -> Result<(), String> {
    let args: Vec<String> = std::env::args().skip(1).collect();
    if args.is_empty() {
        return Err(USAGE.into());
    }
    let cmd = args[0].as_str();
    if cmd == "dict" {
        let first = dictionary_json();
        let second = dictionary_json();
        if first != second {
            return Err("dictionary replay disagreed".into());
        }
        let out = receipt(
            "obelisk-lang:dict",
            json!({ "schema": "v3-sovereign" }),
            first,
        );
        println!("{out}");
        return Ok(());
    }
    if cmd == "force" {
        if args.len() < 2 {
            return Err("usage: obelisk-lang force <req.json|->".into());
        }
        let raw = if args[1] == "-" {
            let mut buf = String::new();
            std::io::stdin()
                .read_to_string(&mut buf)
                .map_err(|e| format!("stdin error: {e}"))?;
            buf
        } else {
            std::fs::read_to_string(&args[1])
                .map_err(|e| format!("cannot read {}: {e}", args[1]))?
        };
        let req: serde_json::Value =
            serde_json::from_str(&raw).map_err(|e| format!("invalid JSON: {e}"))?;
        let first = evaluate_force_request(&req)?;
        let second = evaluate_force_request(&req)?;
        if first != second {
            return Err("Force Logic deterministic replay disagreed".into());
        }
        let out = receipt("obelisk-lang:force", req, first);
        println!("{out}");
        return Ok(());
    }
    if cmd == "emit" {
        if args.len() < 3 {
            return Err(
                "usage: obelisk-lang emit <quantum|lattice> <file.obl> [out_prefix]".into(),
            );
        }
        let target = args[1].as_str();
        let src_path = PathBuf::from(&args[2]);
        let src = std::fs::read_to_string(&src_path)
            .map_err(|e| format!("cannot read {}: {e}", src_path.display()))?;
        let (_, env, report) = compile_and_run(&src)?;
        if !report.all_satisfied {
            return Err("cannot emit hardware/quantum artifacts: judgment mismatch".into());
        }
        let prefix = if args.len() >= 4 {
            Some(PathBuf::from(&args[3]))
        } else {
            None
        };
        match target {
            "quantum" => {
                let q1 = emit_quantum_artifacts(&env, &report)?;
                let q2 = emit_quantum_artifacts(&env, &report)?;
                if q1.qasm3 != q2.qasm3 || q1.stim != q2.stim {
                    return Err("quantum emitter deterministic replay disagreed".into());
                }
                let mut files = serde_json::Map::new();
                if let Some(pref) = prefix {
                    if let Some(parent) = pref.parent() {
                        let _ = std::fs::create_dir_all(parent);
                    }
                    let qasm_path = PathBuf::from(format!("{}.qasm", pref.display()));
                    let stim_path = PathBuf::from(format!("{}.stim", pref.display()));
                    std::fs::write(&qasm_path, &q1.qasm3)
                        .map_err(|e| format!("cannot write {}: {e}", qasm_path.display()))?;
                    std::fs::write(&stim_path, &q1.stim)
                        .map_err(|e| format!("cannot write {}: {e}", stim_path.display()))?;
                    files.insert("qasm3_path".into(), json!(qasm_path.display().to_string()));
                    files.insert("stim_path".into(), json!(stim_path.display().to_string()));
                }
                let out = receipt(
                    "obelisk-lang:emit:quantum",
                    json!({
                        "model": env.model_name,
                        "source_sha256": sha256_hex(src.as_bytes()),
                    }),
                    json!({
                        "summary": q1.summary,
                        "qasm3_sha256": sha256_hex(q1.qasm3.as_bytes()),
                        "stim_sha256": sha256_hex(q1.stim.as_bytes()),
                        "files": files,
                        "qasm3": q1.qasm3,
                        "stim": q1.stim,
                    }),
                );
                println!("{out}");
                return Ok(());
            }
            "lattice" => {
                let l1 = emit_lattice_artifacts(&env, &report)?;
                let l2 = emit_lattice_artifacts(&env, &report)?;
                if l1.bristol != l2.bristol || l1.prs != l2.prs {
                    return Err("lattice emitter deterministic replay disagreed".into());
                }
                let mut files = serde_json::Map::new();
                if let Some(pref) = prefix {
                    if let Some(parent) = pref.parent() {
                        let _ = std::fs::create_dir_all(parent);
                    }
                    let bristol_path = PathBuf::from(format!("{}.bristol", pref.display()));
                    let prs_path = PathBuf::from(format!("{}.prs", pref.display()));
                    std::fs::write(&bristol_path, &l1.bristol)
                        .map_err(|e| format!("cannot write {}: {e}", bristol_path.display()))?;
                    std::fs::write(&prs_path, &l1.prs)
                        .map_err(|e| format!("cannot write {}: {e}", prs_path.display()))?;
                    files.insert(
                        "bristol_path".into(),
                        json!(bristol_path.display().to_string()),
                    );
                    files.insert("prs_path".into(), json!(prs_path.display().to_string()));
                }
                let out = receipt(
                    "obelisk-lang:emit:lattice",
                    json!({
                        "model": env.model_name,
                        "source_sha256": sha256_hex(src.as_bytes()),
                    }),
                    json!({
                        "summary": l1.summary,
                        "bristol_sha256": sha256_hex(l1.bristol.as_bytes()),
                        "prs_sha256": sha256_hex(l1.prs.as_bytes()),
                        "files": files,
                        "bristol": l1.bristol,
                        "prs": l1.prs,
                    }),
                );
                println!("{out}");
                return Ok(());
            }
            other => {
                return Err(format!(
                    "unknown emit target '{other}' (expected 'quantum' or 'lattice')"
                ))
            }
        }
    }

    if args.len() < 2 {
        return Err(USAGE.into());
    }
    let src_path = PathBuf::from(&args[1]);
    let src = std::fs::read_to_string(&src_path)
        .map_err(|e| format!("cannot read {}: {e}", src_path.display()))?;

    match cmd {
        "check" => {
            let (_, env) = compile_and_check(&src)?;
            let mut types = BTreeMap::new();
            let mut costs = BTreeMap::new();
            for (k, b) in &env.bindings {
                types.insert(k.clone(), format!("{:?}", b.ty));
                costs.insert(k.clone(), b.change_cost);
            }
            let out = receipt(
                "obelisk-lang:check",
                json!({
                    "model": env.model_name,
                    "source_sha256": sha256_hex(src.as_bytes()),
                }),
                json!({
                    "ports": env.ports,
                    "cases": env.case_count,
                    "bindings": types,
                    "paid_change_costs": costs,
                    "leaf_occurrences": env.leaf_occurrences.len(),
                }),
            );
            println!("{out}");
            Ok(())
        }
        "run" => {
            let (_, _, report) = compile_and_run(&src)?;
            let out = report_to_receipt(&src, &report, None);
            println!("{out}");
            if !report.all_satisfied {
                return Err(
                    "one or more prove/refute judgments did not match computed verdict".into(),
                );
            }
            Ok(())
        }
        "certify" => {
            let (_, env, report) = compile_and_run(&src)?;
            if !report.all_satisfied {
                let out = report_to_receipt(&src, &report, None);
                println!("{out}");
                return Err("cannot certify: judgment mismatch".into());
            }
            let cert_code = emit_lean_certificate(&env, &report);
            let cert_path = if args.len() >= 3 {
                PathBuf::from(&args[2])
            } else {
                let stem = src_path
                    .file_stem()
                    .and_then(|s| s.to_str())
                    .unwrap_or("program");
                std::env::temp_dir().join(format!("{stem}.cert.lean"))
            };
            if let Some(parent) = cert_path.parent() {
                let _ = std::fs::create_dir_all(parent);
            }
            std::fs::write(&cert_path, &cert_code)
                .map_err(|e| format!("cannot write {}: {e}", cert_path.display()))?;
            let verified = verify_lean_certificate_file(&cert_path)?;
            let out = report_to_receipt(
                &src,
                &report,
                Some(json!({
                    "certificate_path": cert_path.display().to_string(),
                    "certificate_sha256": sha256_hex(cert_code.as_bytes()),
                    "theorems_checked": verified.theorems_checked,
                    "axiom_output": verified.stdout.lines().collect::<Vec<_>>(),
                })),
            );
            println!("{out}");
            Ok(())
        }
        other => Err(format!(
            "unknown subcommand '{other}' (expected dict, force, check, run, certify, or emit)"
        )),
    }
}

fn main() {
    if let Err(e) = run_cli() {
        eprintln!("{e}");
        std::process::exit(2);
    }
}
