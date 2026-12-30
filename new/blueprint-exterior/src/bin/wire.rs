//! Bind fresh input columns, invoke original native interpreter, project output pins.
//! No reference to machine, prefix counts or input history.
use serde_json::Value;
use std::{env, fs, path::Path, process::Command};
fn main() {
    let a: Vec<_> = env::args().collect();
    let input: Vec<[u64; 3]> = serde_json::from_reader(std::io::stdin()).unwrap();
    let template = fs::read_to_string(&a[2]).unwrap();
    let mut body = String::new();
    let mut widths = [0; 3];
    for line in template.lines() {
        if line.starts_with("model Carry") {
            body.push_str("model Carry { case [");
            for i in 0..input.len() {
                if i > 0 {
                    body.push(',')
                }
                body.push_str(&format!("z{i}"))
            }
            body.push_str("] }\n");
        } else if line.contains(" = [") {
            let name = line.split_whitespace().nth(1).unwrap();
            let values = if name == "zero" || name == "unit" {
                vec![u64::from(name == "unit"); input.len()]
            } else {
                let (i, b) = ["key", "ordinal", "actor"]
                    .iter()
                    .enumerate()
                    .find_map(|(k, p)| {
                        name.strip_prefix(p)
                            .map(|v| (k, v.parse::<usize>().unwrap()))
                    })
                    .unwrap();
                assert_eq!(b, widths[i]);
                widths[i] += 1;
                input.iter().map(|v| (v[i] >> b) & 1).collect()
            };
            body.push_str(&format!(
                "read {name} = [{}]\n",
                values
                    .iter()
                    .map(u64::to_string)
                    .collect::<Vec<_>>()
                    .join(",")
            ))
        } else {
            body.push_str(line);
            body.push('\n')
        }
    }
    for row in &input {
        assert!(widths.iter().enumerate().all(|(i, w)| row[i] < 1u64 << w));
    }
    let file = Path::new(&a[3]);
    fs::write(file, body).unwrap();
    let result = Command::new(&a[1]).arg("run").arg(file).output().unwrap();
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    let receipt: Value = serde_json::from_slice(&result.stdout).unwrap();
    let vals = &receipt["payload"]["result"]["values"];
    let mut rows = vec![[0u64; 6]; input.len()];
    for (k, label) in ["y", "r", "a", "d", "s", "v"].iter().enumerate() {
        for b in 0..64 {
            let Some(column) = vals.get(format!("{label}{b}")) else {
                break;
            };
            assert_eq!(column.as_array().unwrap().len(), rows.len());
            for (j, row) in rows.iter_mut().enumerate() {
                let x = column[j].as_u64().unwrap();
                assert!(x <= 1);
                row[k] |= x << b;
            }
        }
    }
    println!(
        "{}",
        serde_json::json!({"rows":rows,"source":receipt["payload"]["input"]["source_sha256"],"receipt":receipt["sha256"]})
    );
}
