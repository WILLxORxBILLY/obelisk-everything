use blueprint_binary::{allocate, bits, gap, reset};
use blueprint_cyclic::{Graph, Intervals};
use num_bigint::BigInt as Z;
#[test]
fn exhaustive() {
    for mut code in 0..4096 {
        let mut edges = vec![];
        for a in 0..2 {
            for s in 0..3 {
                let t = code % 4;
                code /= 4;
                if t < 3 {
                    edges.push((a, s, t))
                }
            }
        }
        let g = Graph::edges(3, &edges).unwrap();
        let (proof, opt, _) = g.least(2, 500);
        let sol = allocate(&g);
        assert_eq!(proof.finite(), sol.is_ok());
        if let Ok(a) = sol {
            let op = opt.unwrap();
            assert!(g.feasible(2, &a.upper));
            for (j, x) in op.iter().enumerate() {
                assert!(&a.lower[j] <= x && x <= &a.upper[j] && a.upper[j] <= x * &a.factor)
            }
        } else {
            assert_eq!(g.growth_certificate(2)["regime"], "critical");
        }
    }
}
#[test]
fn gap_and_chain() {
    for n in (4..=24).step_by(2) {
        for g in [gap(n), reset(n)] {
            let a = allocate(&g).unwrap();
            assert_eq!(a.lower, a.upper);
            assert_eq!(a.transient, 0);
        }
        let a = allocate(&gap(n)).unwrap();
        assert_eq!(a.upper[1], Z::from(1) << (n - 3));
        assert_eq!(bits(&allocate(&reset(n)).unwrap().upper), n as u64 - 1);
    }
}
#[test]
fn slack() {
    let g = Graph::edges(
        7,
        &[
            (0, 0, 3),
            (0, 1, 3),
            (0, 2, 3),
            (1, 0, 4),
            (1, 1, 4),
            (1, 2, 4),
            (0, 3, 6),
            (0, 4, 6),
            (0, 5, 6),
        ],
    )
    .unwrap();
    let a = allocate(&g).unwrap();
    assert_ne!(a.upper, a.lower);
    assert!(!g.feasible(2, &a.lower));
    assert!(g.feasible(2, &a.upper));
    let mut edges = vec![];
    for row in g.rows() {
        for &s in &row.sources {
            edges.push((row.letter, s, row.target))
        }
    }
    edges.extend([(0, 7, 7), (1, 7, 8), (0, 8, 7), (1, 8, 8), (1, 6, 7)]);
    let g = Graph::edges(9, &edges).unwrap();
    let a = allocate(&g).unwrap();
    assert_eq!(a.transient, 7);
    assert!(g.feasible(2, &a.upper));
    assert_eq!(a.upper[7], a.upper[8]);
    for mut k in 1u64..=300 {
        let mut es = vec![];
        for a in 0..2 {
            for s in 0..8 {
                k = k
                    .wrapping_mul(6364136223846793005)
                    .wrapping_add(1442695040888963407);
                let t = (k >> 32) as usize % 9;
                if t < 8 {
                    es.push((a, s, t))
                }
            }
        }
        let g = Graph::edges(8, &es).unwrap();
        if let Ok(a) = allocate(&g) {
            let (_, o, _) = g.least(2, 4096);
            let o = o.unwrap();
            for (i, x) in o.iter().enumerate() {
                assert!(a.lower[i] <= *x && *x <= a.upper[i])
            }
        }
    }
}
#[test]
fn native() {
    let data: serde_json::Value =
        serde_json::from_str(include_str!("../evidence/Shift.json")).unwrap();
    let g = reset(4);
    let a = allocate(&g).unwrap();
    let map = Intervals::new(&g, 2, a.upper).unwrap();
    for i in 0usize..16 {
        let r = |name: &str| {
            data["payload"]["result"]["values"][name][i]
                .as_u64()
                .unwrap() as usize
        };
        let (s, old) = (2 * r("H") + r("L"), 2 * r("C1") + r("C0"));
        let act = r("A");
        let (t, j, d) = map.dispatch(act, s, &old.into()).unwrap();
        assert_eq!(
            (t, j.clone(), d),
            (
                2 * r("NH") + r("NL"),
                Z::from(2 * r("NC1") + r("NC0")),
                r("D")
            )
        );
        assert_eq!(map.undo(act, t, &j, d), Some((s, old.into())));
        assert_eq!(map.undo(1 - act, t, &j, d), None)
    }
}
