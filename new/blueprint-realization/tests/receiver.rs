use blueprint::Force;
use blueprint_realization::{machine::*, product::*};
fn e(slot: usize, target: usize, command: usize, weight: u64) -> Edge {
    Edge {
        slot,
        target,
        command,
        weight,
        out: 0,
    }
}
fn r(visible: usize, step: Option<Vec<Edge>>) -> Row {
    Row {
        visible,
        actions: vec![step],
    }
}
#[test]
fn phase_and_legality() {
    let rows = vec![
        r(0, Some(vec![e(0, 2, 0, 1)])),
        r(1, Some(vec![e(0, 3, 0, 1)])),
        r(2, None),
        r(2, None),
    ];
    let live = Machine::compile(rows.clone(), Mode::Live).unwrap();
    let both = Machine::compile(rows, Mode::BothWays).unwrap();
    assert_eq!(live.codes(), &[0, 1, 2, 2]);
    assert_eq!(live.receipt_alphabet(), Some(2));
    assert_eq!(both.size(), 4);
    assert_eq!(both.receipt_alphabet(), Some(1));
    for m in [&both, &live] {
        for s in 0..2 {
            let w = m.dispatch(s, 0, 0).unwrap();
            assert_eq!(m.undo(w.target, 0, 0, w.receipt), Some(s));
            assert_eq!(m.enabled(w.target, 0), Some(false));
            assert_eq!(m.dispatch(w.target, 0, 0), None);
            assert_eq!(m.undo(s, 0, 0, 0), None);
        }
        let mut p = m
            .load(&[Bin::of(1, 5), Bin::of(1, 0), Bin::of(1, 0), Bin::of(0, 0)])
            .unwrap();
        let old = p.bins().to_vec();
        assert!(p.step(0, None).is_err());
        assert_eq!(p.bins(), old);
        let (mut legal, off) = p.split_enabled(0).unwrap();
        legal.step(0, Some(0)).unwrap();
        for (rec, n, w) in [(legal, 2u8, 5u8), (off, 1, 0)] {
            let Reply::Exact(ans) = rec.ask(|s| s == 2) else {
                panic!()
            };
            assert_eq!(ans.force(), Force::Is);
            assert_eq!(ans.yes.count, n.into());
            assert_eq!(ans.yes.mass, w.into());
        }
    }
}
#[test]
fn private_commands_and_slots() {
    let rows = vec![
        r(0, Some(vec![e(0, 0, 0, 1)])),
        r(0, Some(vec![e(0, 1, 1, 1)])),
    ];
    for m in [
        Mode::Count,
        Mode::Mass,
        Mode::Parity,
        Mode::Support,
        Mode::Force,
        Mode::Exact,
        Mode::Live,
        Mode::BothWays,
    ] {
        let a = Machine::compile(rows.clone(), m).unwrap();
        if matches!(m, Mode::Live | Mode::BothWays) {
            assert_eq!(a.size(), 2);
            assert_eq!(a.dispatch(1, 0, 0).unwrap().command, 1)
        } else {
            assert_eq!(a.size(), 1);
            assert_eq!(a.dispatch(0, 0, 0), None);
        }
    }
    let a = Machine::compile(
        vec![
            r(0, None),
            r(0, Some(vec![])),
            r(0, Some(vec![e(1, 2, 0, 0)])),
        ],
        Mode::Live,
    )
    .unwrap();
    assert_eq!(a.size(), 3);
    assert!(Machine::compile(
        vec![r(0, Some(vec![e(2, 0, 0, 1), e(2, 0, 1, 1)]))],
        Mode::Live
    )
    .is_err());
    assert!(Machine::compile(
        vec![
            r(0, Some(vec![e(2, 0, 0, 1)])),
            r(1, Some(vec![e(2, 0, 1, 1)]))
        ],
        Mode::BothWays
    )
    .is_err());
}
#[test]
fn separate_readouts() {
    let rows: Vec<Row> = [(0, 0), (1, 0), (1, 1), (2, 1), (3, 2)]
        .into_iter()
        .map(|(n, w)| {
            r(
                0,
                Some(
                    (0..n)
                        .map(|i| e(i, 0, 0, if i == 0 { w } else { 0 }))
                        .collect(),
                ),
            )
        })
        .collect();
    for (m, expected) in [
        (Mode::Mass, [0, 0, 1, 1, 2]),
        (Mode::Count, [0, 1, 1, 2, 3]),
        (Mode::Parity, [0, 1, 1, 0, 1]),
        (Mode::Support, [0, 1, 1, 1, 1]),
        (Mode::Force, [0, 1, 1, 1, 1]),
        (Mode::Exact, [0, 1, 2, 3, 4]),
    ] {
        let a = Machine::compile(rows.clone(), m).unwrap();
        assert_eq!(a.codes(), expected);
    }
}
#[test]
fn reused_stop() {
    let rows = (0..4)
        .map(|i| r(i % 2, Some(vec![e(0, i ^ (i / 2), i / 2, 1)])))
        .collect();
    let a = Machine::compile(rows, Mode::BothWays).unwrap();
    let mut p = a
        .load(&[Bin::of(1, 2), Bin::default(), Bin::of(1, 1), Bin::default()])
        .unwrap();
    p.step(0, None).unwrap();
    p.keep(|y| y == 1);
    p.step(0, None).unwrap();
    p.step(0, None).unwrap();
    let Reply::Exact(ans) = p.ask(|y| y == 1) else {
        panic!()
    };
    assert_eq!(ans.force(), Force::Is);
    assert_eq!(ans.ratio(), Some((1u8.into(), 1u8.into())));
}
