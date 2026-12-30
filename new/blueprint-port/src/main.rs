use blueprint_port::compile;
use num_bigint::BigInt as Z;
use serde_json::{from_value, json, Value};
use std::io::{self, BufRead};

fn run(v: Value) -> Result<Value, String> {
    let w = from_value(v["widths"].clone()).map_err(|e| e.to_string())?;
    let e: Vec<(usize, usize, usize)> =
        from_value(v["edges"].clone()).map_err(|e| e.to_string())?;
    let budget = from_value(v["budget"].clone()).map_err(|e| e.to_string())?;
    let mut p = compile(w, &e, budget)?;
    let number = |s: String| s.parse::<Z>().map_err(|e| e.to_string());
    if let Some(charts) = v.get("charts") {
        let list: Vec<(usize, usize, Vec<String>, String)> =
            from_value(charts.clone()).map_err(|e| e.to_string())?;
        for (a, i, rows, b) in list {
            p.chart(
                a,
                i,
                rows.into_iter()
                    .map(number)
                    .collect::<Result<Vec<_>, _>>()?,
                number(b)?,
            )?;
        }
    }
    let mut out = p.summary();
    let mut checks = vec![];
    if let Some(q) = v.get("probes") {
        let list: Vec<(usize, String)> = from_value(q.clone()).map_err(|e| e.to_string())?;
        for (a, z) in list {
            let x = number(z)?;
            checks.push(match p.call(a, &x) {
                None => Value::Null,
                Some((y, d)) => {
                    assert_eq!(Some(x), p.undo(a, &y, d));
                    json!([y.to_string(), d])
                }
            });
        }
    }
    out["outcomes"] = json!(checks);
    Ok(out)
}
fn main() {
    for s in io::stdin().lock().lines() {
        let v = serde_json::from_str(&s.unwrap())
            .map_err(|e| e.to_string())
            .and_then(run);
        println!("{}", v.unwrap_or_else(|e| json!({"error":e})));
    }
}
