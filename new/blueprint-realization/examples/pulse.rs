use blueprint::Force;
use blueprint_realization::{machine::*, product::*};

fn rows(menu: &str, p: u64, q: u64) -> Vec<Row> {
    // Compile directly from the evaluated .obl columns. Slot zero is
    // the unique miss. Both miss rows agree on every effective wire.
    let receipt: serde_json::Value =
        serde_json::from_str(include_str!("../evidence/dispatch.json")).unwrap();
    let read = |name: &str, j: usize| {
        receipt["payload"]["result"]["values"][name][j]
            .as_u64()
            .unwrap() as usize
    };
    (0..8)
        .map(|i| {
            let (u, v, k) = (i / 4, i / 2 % 2, i % 2);
            let visible = match menu {
                "blind" => 0,
                "K" | "switch" => k,
                "VK" => v & k,
                "pair" => i % 4,
                _ => panic!(),
            };
            let actions = (0..=usize::from(menu == "switch"))
                .map(|a| {
                    let star = k ^ (a & u);
                    Some(
                        [2 * p, q - p, q - p]
                            .into_iter()
                            .enumerate()
                            .map(|(slot, weight)| {
                                let d = if slot == 0 { 0 } else { star ^ (slot - 1) };
                                let j = 8 * i + 4 * a + [0, 2, 3][slot];
                                let cmd = |j| 2 * (read("K", j) ^ read("star", j)) + read("D", j);
                                let tgt = |j| {
                                    4 * read("Unext", j) + 2 * read("Vnext", j) + read("Knext", j)
                                };
                                if slot == 0 {
                                    assert_eq!((cmd(j), tgt(j)), (cmd(j + 1), tgt(j + 1)))
                                }
                                assert_eq!(4 * read("U", j) + 2 * read("V", j) + read("K", j), i);
                                assert_eq!(
                                    (cmd(j), tgt(j)),
                                    (2 * (a & u) + d, 4 * v + 2 * (u ^ v) + (star ^ d))
                                );
                                Edge {
                                    slot,
                                    out: visible,
                                    command: cmd(j),
                                    target: tgt(j),
                                    weight,
                                }
                            })
                            .collect(),
                    )
                })
                .collect();
            Row { visible, actions }
        })
        .collect()
}
fn partition(m: &Machine) -> String {
    (0..m.size())
        .map(|i| {
            m.codes()
                .iter()
                .enumerate()
                .filter(|&(_, &b)| b == i)
                .map(|(j, _)| j.to_string())
                .collect::<String>()
        })
        .collect::<Vec<_>>()
        .join(" ")
}
fn main() {
    println!("rho,menu,mass,count,parity,support,force,exact,live,receipts,mass_partition,live_partition");
    for case in include_str!("../fixtures/classes.csv").lines().skip(1) {
        let parts = case.split(',').collect::<Vec<_>>();
        let (rho, menu) = (parts[0], parts[1]);
        let (p, q) = rho.split_once('/').unwrap_or((rho, "1"));
        let (p, q) = (p.parse().unwrap(), q.parse().unwrap());
        let raw = rows(menu, p, q);
        let [mass, count, odd, support, force, exact, live] = [
            Mode::Mass,
            Mode::Count,
            Mode::Parity,
            Mode::Support,
            Mode::Force,
            Mode::Exact,
            Mode::Live,
        ]
        .map(|m| Machine::compile(raw.clone(), m).unwrap());
        assert_eq!(partition(&mass), parts[5]);
        assert_eq!(mass.size(), parts[3].parse::<usize>().unwrap());
        assert_eq!(support.codes(), force.codes());
        for (x, r) in raw.iter().enumerate() {
            let code = live.codes()[x];
            for (a, es) in r.actions.iter().enumerate() {
                for e in es.iter().flatten() {
                    let w = live.dispatch(code, a, e.slot).unwrap();
                    assert_eq!(
                        (w.command, w.target, w.out, w.weight),
                        (e.command, live.codes()[e.target], e.out, e.weight)
                    );
                    assert_eq!(live.undo(w.target, a, e.slot, w.receipt), Some(code));
                }
            }
        }
        // Independent local propagation including conditioned reuse and arbitrary precision.
        let mut f = prior();
        f[5] = Bin::of(1, 0);
        let mut oracle = Product::new(vec![f.clone()]).unwrap();
        let machines = [&mass, &count, &odd, &support, &force, &exact, &live];
        let mut records = machines.map(|m| m.load(&f).unwrap());
        for t in 0..48 {
            for y in 0..4 {
                let b = oracle
                    .ask(0, std::array::from_fn(|i| raw[i].visible == y))
                    .unwrap();
                let expected = [
                    Reply::Mass(b.yes.mass.clone(), b.no.mass.clone()),
                    Reply::Count(b.yes.count.clone(), b.no.count.clone()),
                    Reply::Parity(b.yes.odd(), b.no.odd()),
                    Reply::Support(b.yes.possible(), b.no.possible()),
                    Reply::Force(b.force()),
                    Reply::Exact(b.clone()),
                    Reply::Exact(b),
                ];
                for (r, z) in records.iter().zip(expected) {
                    assert_eq!(r.ask(|x| x == y), z)
                }
            }
            let a = t % raw[0].actions.len();
            let out = (t % 5 == 1).then_some(0);
            let kernel = raw
                .iter()
                .map(|r| {
                    r.actions[a]
                        .iter()
                        .flatten()
                        .filter(|e| out.is_none_or(|o| o == e.out))
                        .map(|e| (e.target, Bin::of(1, e.weight)))
                        .collect()
                })
                .collect::<Vec<_>>();
            oracle.local(0, &kernel).unwrap();
            for r in &mut records {
                r.step(a, out).unwrap()
            }
        }
        println!(
            "{rho},{menu},{},{},{},{},{},{},{},{},{},{}",
            mass.size(),
            count.size(),
            odd.size(),
            support.size(),
            force.size(),
            exact.size(),
            live.size(),
            live.receipt_alphabet().unwrap(),
            partition(&mass),
            partition(&live)
        );
    }
    // Presentation of the raw 4 x 2 cycle, including zero-weight occurrences.
    let v = Machine::compile(rows("VK", 3, 4), Mode::Exact).unwrap();
    let pair = Machine::compile(rows("pair", 3, 4), Mode::Exact).unwrap();
    for sign in 0..2u32 {
        for all in [true, false] {
            let f: Factor = std::array::from_fn(|i| {
                let w = (i.count_ones() % 2 == sign) as u64;
                Bin::of(u64::from(all).max(w), w)
            });
            let mut dist = v.load(&f).unwrap();
            dist.step(0, None).unwrap();
            let Reply::Exact(y) = dist.ask(|x| x == 1) else {
                panic!()
            };
            assert_eq!(y.yes.mass, if sign == 0 { 14u8 } else { 2u8 }.into());
            assert_eq!(y.yes.mass + y.no.mass, 32u8.into());
            let mut keep = pair.load(&f).unwrap();
            keep.keep(|x| x % 2 == 0);
            // U is a raw register, accessible separately for the same-trial gate below.
            let mut direct = Product::new(vec![f]).unwrap();
            direct.keep(0, std::array::from_fn(|i| i % 2 == 0)).unwrap();
            let Reply::Exact(ck) = keep.ask(|x| x >= 2) else {
                panic!()
            };
            assert_eq!(
                ck,
                direct
                    .ask(0, std::array::from_fn(|i| i / 2 % 2 == 1))
                    .unwrap()
            );
            direct.keep(0, std::array::from_fn(|i| i >= 4)).unwrap();
            let b = direct
                .ask(0, std::array::from_fn(|i| i / 2 % 2 == 1))
                .unwrap();
            assert_eq!(
                b.force(),
                if all {
                    Force::Both
                } else if sign == 0 {
                    Force::Is
                } else {
                    Force::Isnt
                }
            );
        }
    }
}
