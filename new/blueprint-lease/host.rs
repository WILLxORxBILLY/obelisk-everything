//! External register scheduler for the archived interpreter. Compiled bodies are trusted.
//! It supplies request rails, END/liveness and a finite quota. All bank, clock,
//! answer and return expressions go through the original Runtime::eval_term.
use obelisk_fundamental::{
    ast::{Decl, DeclTag},
    compile_and_check,
    engine::{Runtime, Val},
};
use std::io::{self, BufRead, Write};
fn step(rt: &mut Runtime, d: &Decl) {
    assert!(matches!(d.tag, DeclTag::Bare | DeclTag::Read));
    let val = rt.eval_term(&d.value).unwrap();
    rt.vals.insert(d.name.clone(), val);
}
fn bit(v: &Val) -> u64 {
    if let Val::Bit(b) = v {
        *b
    } else {
        panic!("{v:?}")
    }
}
fn digits(v: &Val) -> String {
    if let Val::List(row) = v {
        row.iter()
            .map(|v| if bit(v) == 1 { '1' } else { '0' })
            .collect()
    } else {
        panic!("{v:?}")
    }
}
fn main() {
    let args: Vec<_> = std::env::args().collect();
    let initial: u64 = args[1].parse().unwrap();

    let sources: Vec<_> = args[2..]
        .iter()
        .map(|p| std::fs::read_to_string(p).unwrap())
        .collect();
    // Only allow a different continuation after literally the same installation and seal.
    let progs: Vec<_> = sources
        .iter()
        .map(|s| {
            assert_eq!(
                s.split("\nalive = ").next(),
                sources[0].split("\nalive = ").next()
            );
            compile_and_check(s).unwrap()
        })
        .collect();
    let env = &progs[0].1;
    let n = env.ports.iter().filter(|p| p.starts_with("root")).count();
    let mut rt = Runtime::new(env);
    let ds = &progs[0].0.declarations;
    let start = ds.iter().position(|d| d.name == "alive").unwrap();
    for d in &ds[..start] {
        step(&mut rt, d);
    }
    let mut live = bit(&rt.vals["sealed"]);
    let size = ds.iter().filter(|d| d.name.starts_with("left")).count();
    assert!(size > 0 && size < 63 && initial < (1u64 << size));
    for (p, _) in &progs {
        assert_eq!(
            p.declarations
                .iter()
                .filter(|d| d.name.starts_with("left"))
                .count(),
            size
        );
    }
    let mut left: Vec<Val> = (0..size).map(|i| Val::Bit((initial >> i) & 1)).collect();
    let mut closed = live == 0;
    println!("OPEN {live}");
    io::stdout().flush().unwrap();
    for line in io::stdin().lock().lines() {
        let line = line.unwrap();
        if line == "END" {
            if !closed {
                // Release is final. There is no receipt erasure operation.
                rt.vals.insert("accepted".into(), Val::Bit(live));
                for d in &ds[ds.len() - 2..] {
                    step(&mut rt, d);
                }
                assert_eq!(bit(&rt.vals["retired"]), 0);
                closed = true;
            }
            println!("CLOSED");
        } else if closed {
            println!("REFUSED");
        } else {
            let q: Vec<usize> = line
                .split_whitespace()
                .map(|x| x.parse().unwrap())
                .collect();
            if q.len() != 5
                || q[0] >= progs.len()
                || q[1] > 1
                || q[2..].iter().any(|&x| x >= 1 << n)
            {
                closed = true;
                println!("REFUSED");
            } else {
                let body = &progs[q[0]].0.declarations;
                let mut run = true;
                // Drop all previous scratch bindings. Only prefix values and
                // explicit returned roots and budget/acceptance state participate in the next job.
                for d in &body[start..body.len() - 2] {
                    let k = d.name.as_str();
                    let supplied = if k == "alive" {
                        Some(Val::Bit(live))
                    } else if k == "attached" {
                        Some(Val::Bit(q[1] as u64))
                    } else if let Some(idx) = k.strip_prefix("left") {
                        Some(left[idx.parse::<usize>().unwrap()].clone())
                    } else if k.get(1..5) == Some("feed") {
                        let i: usize = k[5..].parse().unwrap();
                        let j = "xyz".find(&k[..1]).unwrap();
                        Some(Val::Bit(((q[j + 2] >> i) & 1) as u64))
                    } else if k.get(1..5) == Some("rail") {
                        let i: usize = k[5..].parse().unwrap();
                        let j = "xyz".find(&k[..1]).unwrap();
                        let key = if q[j + 2] >> i & 1 == 1 {
                            format!("p{i}")
                        } else {
                            "blank".into()
                        };
                        Some(rt.vals[&key].clone())
                    } else {
                        None
                    };
                    if let Some(v) = supplied {
                        rt.vals.insert(k.to_string(), v);
                    } else {
                        step(&mut rt, d);
                    }
                    if k == "permit" && bit(&rt.vals[k]) == 0 {
                        run = false;
                        break;
                    }
                }
                live = if run { bit(&rt.vals["accepted"]) } else { 0 };
                if live == 0 {
                    closed = true;
                    println!("REFUSED");
                } else {
                    if rt.vals.contains_key("nextroot0") {
                        for i in 0..n {
                            let successor = rt.vals.remove(&format!("nextroot{i}")).unwrap();
                            rt.vals.insert(format!("boundroot{i}"), successor);
                        }
                    }
                    left = (0..size)
                        .map(|i| rt.vals[&format!("debit{i}")].clone())
                        .collect();
                    let out = digits(&rt.vals["packet"]);
                    if let Some(trace) = rt.vals.get("hidden") {
                        println!("{out} {}", digits(trace));
                    } else {
                        println!("{out}");
                    }
                }
                for d in &body[start..] {
                    rt.vals.remove(&d.name);
                }
            }
        }
        io::stdout().flush().unwrap();
    }
}
