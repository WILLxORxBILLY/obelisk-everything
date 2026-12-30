use blueprint_realization::machine::*;
use num_bigint::BigUint;
#[test]
fn exhaustive_two_state() {
    // Two letters, two states, each edge goes left, right or is absent.
    for mut k in 0..81 {
        let mut dest = vec![vec![0; 2]; 2];
        let rows = (0..2)
            .map(|s| Row {
                visible: s,
                actions: (0..2)
                    .map(|a| {
                        let t = k % 3;
                        k /= 3;
                        dest[s][a] = t;
                        (t < 2).then(|| {
                            vec![Edge {
                                slot: 0,
                                out: s,
                                command: t,
                                target: t,
                                weight: 1,
                            }]
                        })
                    })
                    .collect(),
            })
            .collect();
        let m = Machine::compile(rows, Mode::Live).unwrap();
        for r in [1, 2] {
            let bound = 2 * r * r;
            let mut feasible = vec![];
            for x in 1..=bound {
                for y in 1..=bound {
                    let n = [x, y];
                    if (0..2).all(|a| {
                        (0..2).all(|t| {
                            let total = (0..2)
                                .filter(|&s| dest[s][a] == t)
                                .map(|s| n[s])
                                .sum::<u64>();
                            total <= r * n[t]
                        })
                    }) {
                        feasible.push(n)
                    }
                }
            }
            let answer = m.lift(r, 100);
            if feasible.is_empty() {
                assert_eq!(answer.err(), Some(Failure::Impossible));
                continue;
            }
            let lift = answer.unwrap();
            let opt = feasible[0];
            assert!(feasible.iter().all(|f| f[0] >= opt[0] && f[1] >= opt[1]));
            assert_eq!(lift.copies(), &opt.map(BigUint::from));
            for (s, &cnt) in opt.iter().enumerate() {
                for id in 0..cnt {
                    let c = Cursor {
                        block: s,
                        copy: id.into(),
                    };
                    for a in 0..2 {
                        if let Some(w) = lift.dispatch(&c, a, 0) {
                            assert_eq!(w.next.block, dest[s][a]);
                            assert_eq!(lift.undo(&w.next, a, 0, w.receipt).as_ref(), Some(&c));
                        } else {
                            assert_eq!(dest[s][a], 2)
                        }
                        for d in 0..=r {
                            if let Some(prev) = lift.undo(&c, a, 0, d) {
                                let w = lift.dispatch(&prev, a, 0).unwrap();
                                assert_eq!(w.next, c);
                                assert_eq!(w.receipt, d)
                            } else {
                                let total = (0..2)
                                    .filter(|&p| dest[p][a] == s)
                                    .map(|p| opt[p])
                                    .sum::<u64>();
                                assert!(d >= r || r * id + d >= total);
                            }
                        }
                    }
                }
            }
        }
    }
}
#[test]
fn expansion_and_round_budget() {
    let m = Machine::compile(
        vec![
            Row {
                visible: 0,
                actions: vec![Some(vec![Edge {
                    slot: 0,
                    out: 0,
                    command: 0,
                    target: 1,
                    weight: 1,
                }])],
            },
            Row {
                visible: 1,
                actions: vec![Some(vec![Edge {
                    slot: 0,
                    out: 1,
                    command: 0,
                    target: 1,
                    weight: 1,
                }])],
            },
        ],
        Mode::Live,
    )
    .unwrap();
    assert_eq!(m.lift(1, 1).err(), Some(Failure::RoundBudget));
    assert_eq!(m.lift(1, 2).err(), Some(Failure::Impossible));
    assert_eq!(m.lift(0, 2).err(), Some(Failure::ZeroAlphabet));
}
