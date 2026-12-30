use blueprint_cyclic::{fixtures::*, Graph, Intervals, Row};
use num_bigint::BigInt as Z;
use serde_json::{json, Value};

fn wire(input: &str) -> impl Fn(&str, usize) -> usize {
    let receipt: Value = serde_json::from_str(input).unwrap();
    assert_eq!(receipt["payload"]["result"]["all_satisfied"], true);
    move |name, i| {
        receipt["payload"]["result"]["values"][name][i]
            .as_u64()
            .unwrap() as usize
    }
}
fn run(name: &str, g: Graph, r: usize, want: usize, class: &str) {
    let growth = g.growth_certificate(r);
    assert_eq!(growth["regime"], class);
    let (best, y, no) = g.radix();
    assert_eq!(best, want);
    let (_, answer, steps) = g.least(best, 10000);
    let cap = answer.unwrap();
    let prog = Intervals::new(&g, best, cap.clone()).unwrap();
    let mut checks = 0;
    for row in g.rows() {
        for &s in &row.sources {
            let i = &cap[s] - 1u8;
            let (t, j, d) = prog.dispatch(row.letter, s, &i).unwrap();
            assert_eq!(t, row.target);
            assert_eq!(prog.undo(row.letter, t, &j, d), Some((s, i)));
            checks += 1;
        }
    }
    println!(
        "{}",
        json!({"name":name,"growth":growth,"radix":best,"yes":y.json(),"no":no.map(|p|p.json()),"least":cap.iter().map(ToString::to_string).collect::<Vec<_>>(),"steps":steps,"reversed":checks})
    );
}
fn main() {
    let read = wire(include_str!("../evidence/Phase.json"));
    let mut v = vec![];
    let mut merged = vec![];
    for i in 0..4 {
        if read("enabled", i) == 1 {
            let dest = read("nextP", i) * 2 + read("nextH", i);
            v.push((0, i, dest));
            merged.push((0, i, 2 * read("nextP", i) + read("nextVisible", i)));
        }
    }
    run("phase.raw", Graph::edges(4, &v).unwrap(), 1, 1, "bounded");
    run(
        "phase.merged",
        Graph::edges(3, &merged).unwrap(),
        1,
        1,
        "bounded",
    );
    let rot = wire(include_str!("../evidence/Cycle.json"));
    let rotor = (0..8)
        .map(|i| (0, i, 4 * rot("U1", i) + 2 * rot("V1", i) + rot("K", i)))
        .collect::<Vec<_>>();
    run("cycle", Graph::edges(8, &rotor).unwrap(), 1, 1, "bounded");
    let sign = wire(include_str!(
        "../../blueprint-realization/evidence/signed.json"
    ));
    let mut words = vec![];
    let mut code = vec![];
    for i in 0..64 {
        let word = [0, 1, 2, 3].map(|b| sign("answer", i ^ b));
        if !words.contains(&word) {
            words.push(word)
        }
        code.push(words.iter().position(|w| *w == word).unwrap())
    }
    assert_eq!(words.len(), 9);
    let mut v = vec![];
    for i in 0..64 {
        for a in [1, 2] {
            v.push((a, code[i], code[i ^ a]));
        }
    }
    v.sort();
    v.dedup();
    run(
        "signed.flips",
        Graph::edges(words.len(), &v).unwrap(),
        1,
        1,
        "bounded",
    );
    let read = wire(include_str!(
        "../../blueprint-realization/evidence/dispatch.json"
    ));
    let mut v = vec![];
    let mut hold = vec![];
    for i in 0..64 {
        if i % 4 == 1 {
            continue;
        }
        let input = 3 * read("pulse", i)
            + if read("M", i) == 1 {
                1 + read("B", i)
            } else {
                0
            };
        let t = read("Unext", i) * 4 + read("Vnext", i) * 2 + read("Knext", i);
        assert_eq!(
            read("K", i),
            read("Knext", i) ^ read("D", i) ^ (read("U", i) & read("pulse", i))
        );
        v.push((input, i / 8, t));
        if read("M", i) == 0 {
            hold.push((input, i / 8, t))
        }
    }
    run(
        "pulse.miss",
        Graph::edges(8, &hold).unwrap(),
        1,
        1,
        "bounded",
    );
    run(
        "pulse.live",
        Graph::edges(8, &v).unwrap(),
        1,
        2,
        "exponential",
    );
    run(
        "pulse.with_digit",
        Graph::edges(8, &v).unwrap(),
        2,
        2,
        "bounded",
    );
    run("split", critical(false), 2, 2, "bounded");
    run("shared", critical(true), 2, 3, "critical");
    run("shared.fast", critical(true), 1, 3, "exponential");
    run("slow.20", slow(20), 2, 2, "bounded");
    for d in 1..=5 {
        let rows = (1..=2 * d)
            .map(|j| {
                let u = 2 * ((j - 1) / 2) + 1;
                Row {
                    letter: j,
                    target: j,
                    sources: vec![u, u + 1, u - 1],
                }
            })
            .collect();
        run(
            &format!("chain.{d}"),
            Graph::new(1 + 2 * d, rows).unwrap(),
            2,
            3,
            "critical",
        );
    }
    let reset = Graph::edges(2, &[(0, 0, 0), (0, 1, 0)]).unwrap();
    let (_, joint) = reset.product(&reset).unwrap();
    assert_eq!(joint.least(2, 10).1.unwrap(), [3, 1, 1, 1].map(Z::from));
    run("shared_log", joint, 2, 2, "bounded");
    let (_, pair) = critical(true).product(&critical(false)).unwrap();
    run("critical_product", pair, 4, 5, "critical");
    let (_, pair) = critical(false).product(&critical(false)).unwrap();
    run("balanced_product", pair, 4, 4, "bounded");
    // Shared stage-by-stage native wires. The current source capacity differs
    // from the next one, so perform the interval indexing with public stages.
    let pack = wire(include_str!("../evidence/Pack.json"));
    let unpack = wire(include_str!("../evidence/Unpack.json"));
    let mut accepted = vec![];
    for i in 0..24 {
        if pack("enabled", i) == 0 {
            continue;
        }
        let t = 2 - 2 * pack("first", i) - pack("mid", i);
        let a = pack("A", i);
        let old = pack("Y", i) + 2 * pack("Z", i);
        let source = pack("C", i);
        let offsets = [0, 1 + t.div_ceil(2), 2 + t];
        let k = offsets[old] + source;
        let dest = pack("NY", i) + 2 * pack("NZ", i);
        let id = 2 * pack("hi", i) + pack("lo", i);
        let digit = pack("D", i);
        assert_eq!((dest, id, digit), (a, k / 2, k % 2));
        assert_eq!(
            old,
            (pack("NY", i) ^ pack("flipY", i)) + 2 * (pack("NZ", i) ^ pack("flipZ", i))
        );
        accepted.push((t, a, dest, id, digit, old, source))
    }
    let mut rev = vec![];
    for i in 0..60 {
        if unpack("legal", i) != 0 {
            let u = |n| unpack(n, i);
            rev.push((
                2 - 2 * u("first") - u("mid"),
                u("A"),
                u("NY") + 2 * u("NZ"),
                2 * u("hi") + u("lo"),
                u("D"),
                u("Y") + 2 * u("Z"),
                u("C"),
            ))
        }
    }
    accepted.sort();
    rev.sort();
    assert_eq!(accepted, rev);
    assert_eq!(rev.len(), 21);
}
