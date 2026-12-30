use blueprint_cyclic::{fixtures::*, Graph, Intervals, Proof, Row};
use blueprint_realization::machine::{Edge, Failure, Machine, Mode, Row as LiveRow};
use num_bigint::BigInt as Z;
#[test]
fn old_differential() {
    // All 3-state 2-letter partial functions. An independent check uses
    // report 02's integer scan starting from raw states and terminal labels.
    for mut i in 0..4096 {
        let mut edges = vec![];
        let raw = (0..3)
            .map(|s| LiveRow {
                visible: s,
                actions: (0..2)
                    .map(|a| {
                        let t = i % 4;
                        i /= 4;
                        if t == 3 {
                            None
                        } else {
                            edges.push((a, s, t));
                            Some(vec![Edge {
                                slot: 0,
                                out: s,
                                command: t,
                                target: t,
                                weight: 0,
                            }])
                        }
                    })
                    .collect(),
            })
            .collect();
        let g = Graph::edges(3, &edges).unwrap();
        let m = Machine::compile(raw, Mode::Live).unwrap();
        let mut min = 4;
        for r in 1..=3 {
            let (proof, c, _) = g.least(r, 500);
            assert!(g.verify(r, &proof));
            match m.lift(r as u64, 500) {
                Ok(l) => {
                    min = min.min(r);
                    let c = c.unwrap();
                    assert_eq!(
                        c,
                        l.copies().iter().cloned().map(Z::from).collect::<Vec<_>>()
                    );
                    let lift = Intervals::new(&g, r, c.clone()).unwrap();
                    for &(a, s, t) in &edges {
                        let z: usize = c[s].clone().try_into().unwrap();
                        for id in 0..z {
                            let w = lift.dispatch(a, s, &id.into()).unwrap();
                            assert_eq!(w.0, t);
                            assert_eq!(lift.undo(a, t, &w.1, w.2), Some((s, id.into())));
                        }
                    }
                }
                Err(e) => {
                    assert_eq!(e, Failure::Impossible);
                    assert!(!proof.finite());
                    assert!(c.is_none())
                }
            }
        }
        assert_eq!(g.radix().0, min)
    }
}
#[test]
fn inadmissible() {
    assert!(Graph::new(0, vec![]).is_err());
    assert!(Graph::edges(2, &[(0, 0, 0), (0, 0, 1)]).is_err());
    assert!(Graph::edges(2, &[(0, 0, 2)]).is_err());
    assert!(Graph::new(
        2,
        vec![
            Row {
                letter: 1,
                target: 1,
                sources: vec![0]
            },
            Row {
                letter: 1,
                target: 1,
                sources: vec![1]
            }
        ]
    )
    .is_err());
    let g = critical(true);
    let ray = g.certify(2);
    assert!(g.verify(2, &ray));
    assert!(!g.verify(3, &ray));
    let yes = g.certify(3);
    assert!(g.verify(3, &yes));
    assert!(!g.verify(2, &yes));
    assert!(!g.verify(
        2,
        &Proof::Impossible {
            ray: vec![0.into(); 2]
        }
    ));
    assert!(!g.verify(
        2,
        &Proof::Impossible {
            ray: vec![1.into()]
        }
    ));
    let excess = Proof::Finite {
        cap: vec![2.into(); 3],
        den: 1.into(),
        price: vec![0.into(); 2],
    };
    assert!(g.feasible(3, &[2.into(), 2.into(), 2.into()]));
    assert!(!g.verify(3, &excess));
    assert_eq!(critical(false).radix().0, 2);
    assert_eq!(g.radix().0, 3);
    let m = Intervals::new(&g, 3, vec![1.into(); 3]).unwrap();
    assert!(m.dispatch(1, 2, &0.into()).is_none());
    assert!(m.dispatch(0, 1, &(-1).into()).is_none());
    assert!(m.undo(1, 1, &0.into(), 2).is_none());
    assert!(m.undo(1, 0, &0.into(), 0).is_none());
}
#[test]
fn tight() {
    for k in [1, 2, 3, 6, 20, 64] {
        let g = slow(k);
        let (_, c, _) = g.least(2, 0);
        assert_eq!(c.unwrap()[0], (Z::from(1) << k) + 1);
    }
}
#[test]
fn rounding_is_not_closure() {
    // Four independent inputs need copies even after their fractional LP optima. ceil(4*1.5/2)=3 < 4.
    let g = Graph::edges(
        8,
        &[
            (0, 0, 3),
            (0, 1, 3),
            (0, 2, 3),
            (1, 0, 4),
            (1, 1, 4),
            (1, 2, 4),
            (2, 0, 5),
            (2, 1, 5),
            (2, 2, 5),
            (3, 0, 6),
            (3, 1, 6),
            (3, 2, 6),
            (4, 3, 7),
            (4, 4, 7),
            (4, 5, 7),
            (4, 6, 7),
            (5, 7, 7),
        ],
    )
    .unwrap();
    let (proof, miss, _) = g.least(2, 0);
    assert!(proof.finite());
    assert!(miss.is_none());
    let (_, c, k) = g.least(2, 1);
    assert_eq!(k, 1);
    assert_eq!(c.unwrap(), [1, 1, 1, 2, 2, 2, 2, 4].map(Z::from));
}
