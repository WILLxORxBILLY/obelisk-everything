//! cat controller.json | cargo run --locked --release
use blueprint_cyclic::{Graph, Row};
use serde_json::{json, Value};
use std::io;
fn main() -> Result<(), Box<dyn std::error::Error>> {
    let input: Value = serde_json::from_reader(io::stdin().lock())?;
    let n = serde_json::from_value(input["states"].clone())?;
    let r = serde_json::from_value(input["radix"].clone())?;
    if r == 0 {
        return Err("positive radix required".into());
    }
    let limit = if input.get("rounds").is_some() {
        serde_json::from_value(input["rounds"].clone())?
    } else {
        0usize
    };
    let rows: Vec<(usize, usize, Vec<usize>)> = serde_json::from_value(input["rows"].clone())?;
    let g = Graph::new(
        n,
        rows.into_iter()
            .map(|(letter, target, sources)| Row {
                letter,
                target,
                sources,
            })
            .collect(),
    )?;
    let (best, upper, lower) = g.radix();
    let (p, c, steps) = g.least(r, limit);
    let status = if !p.finite() {
        "impossible"
    } else if c.is_none() {
        "feasible, minimum pending"
    } else {
        "least"
    };
    println!(
        "{}",
        json!({"growth":g.growth_certificate(r),"graph":g.json(),"radix":r,"proof":p.json(),"minimum_radix":best,"at_minimum":upper.json(),"below_minimum":lower.map(|p|p.json()),"least":c.map(|v|v.iter().map(ToString::to_string).collect::<Vec<_>>()),"steps":steps,"status":status})
    );
    Ok(())
}
