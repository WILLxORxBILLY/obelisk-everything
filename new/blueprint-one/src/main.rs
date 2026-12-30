use blueprint_binary::bits;
use blueprint_cyclic::{Graph, Intervals, Row};
use blueprint_one::{allocate, allocate_bits};
use serde_json::{json, Value};
use std::io;
fn main() -> Result<(), Box<dyn std::error::Error>> {
    let input: Value = serde_json::from_reader(io::stdin().lock())?;
    let n = serde_json::from_value(input["states"].clone())?;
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
    if g.rows().iter().any(|r| r.letter > 1) || input.get("radix").is_some_and(|r| r != 2) {
        return Err("requires two letters 0 and 1 and radix 2".into());
    }
    if input.get("precision").is_some_and(|s| s == 0) {
        return Err("positive precision required".into());
    }
    let a = match input.get("precision") {
        Some(s) => allocate_bits(&g, serde_json::from_value(s.clone())?),
        None => allocate(&g),
    };
    let Ok(a) = a else {
        let p = g.certify(2);
        assert!(!p.finite());
        println!(
            "{}",
            json!({"graph":g.json(),"regime":"critical","obstruction":p.json()})
        );
        return Ok(());
    };
    let program = Intervals::new(&g, 2, a.upper.clone()).unwrap();
    let mut probes = vec![];
    if let Some(obj) = input.get("probes") {
        let tests: Vec<(usize, usize, String)> = serde_json::from_value(obj.clone())?;
        for (letter, s, num) in tests {
            let id = num.parse()?;
            let step = program.dispatch(letter, s, &id);
            if let Some((t, c, d)) = step {
                assert_eq!(program.undo(letter, t, &c, d), Some((s, id)));
                probes.push(json!([t, c.to_string(), d]));
            } else {
                probes.push(Value::Null)
            }
        }
    }
    println!(
        "{}",
        json!({"graph":g.json(),"regime":"bounded","allocation":a.json(),"excess_bits_at_most":bits(&a.upper)-bits(&a.lower),"results":probes})
    );
    Ok(())
}
