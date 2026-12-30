use blueprint_binary::{allocate as old, bits, reset};
use blueprint_cyclic::{Graph, Intervals};
use blueprint_one::{allocate, allocate_bits, arms, fixture, optimum};
use num_bigint::BigInt as Z;

#[test]
fn anchored() {
    for d in [1, 2, 4, 8] {
        let g = arms(d);
        assert_eq!(g.components().len(), 1);
        assert_eq!(g.radix().0, 2);
        let base = allocate(&g).unwrap();
        assert_eq!(base.upper, vec![Z::from(1); 3 * d]);
        for mask in 0..1 << d {
            let mut c = base.upper.clone();
            for j in 0..d {
                c[2 * d + j] += (mask >> j) & 1;
            }
            assert_eq!(bits(&c), bits(&base.lower));
            let map = Intervals::new(&g, 2, c.clone()).unwrap();
            for a in g.rows() {
                for &s in &a.sources {
                    for k in [Z::ZERO, &c[s] - 1u8] {
                        let (t, i, w) = map.dispatch(a.letter, s, &k).unwrap();
                        assert_eq!(a.target, t);
                        assert_eq!(map.undo(a.letter, t, &i, w), Some((s, k)));
                    }
                }
            }
        }
    }
}
#[test]
fn delay_amplification() {
    for b in 2..=10 {
        let g = fixture(b, 3);
        let opt = optimum(b, 3);
        assert_eq!(g.least(2, 50000).1.unwrap(), opt);
        let a = allocate(&g).unwrap();
        assert_eq!(a.evidence["steps"].as_array().unwrap().len(), 1);
        assert_eq!(a.upper[0], Z::from(if b % 2 == 0 { 4 } else { 6 }) << b);
        assert!(bits(&a.upper) <= bits(&opt) + 1);
        assert_eq!(bits(&allocate_bits(&g, 100).unwrap().upper), bits(&opt));
    }
}
#[test]
fn structured() {
    let g = reset(16);
    let a = allocate(&g).unwrap();
    assert_eq!(a.lower, a.upper);
    assert_eq!(bits(&a.lower), 15);
    let bad = Graph::edges(3, &[(0, 0, 0), (0, 1, 0), (0, 2, 0), (1, 0, 1), (1, 1, 1)]).unwrap();
    assert!(allocate(&bad).is_err());
    let mut base = fixture(3, 2).rows().to_vec();
    let t = fixture(3, 2).n();
    let mut es = vec![
        (0, t, t),
        (1, t, t + 1),
        (0, t + 1, t),
        (1, t + 1, t + 1),
        (0, 17, t + 1),
    ];
    for a in base.drain(..) {
        for s in a.sources {
            es.push((a.letter, s, a.target));
        }
    }
    let mixed = Graph::edges(t + 2, &es).unwrap();
    let a = allocate(&mixed).unwrap();
    let b = old(&mixed).unwrap();
    assert_eq!(a.transient, t);
    assert_eq!(a.upper[t], a.upper[t + 1]);
    assert!(a.upper.iter().zip(&b.upper).all(|(x, y)| x <= y));
}
#[test]
fn native_arms() {
    let data: serde_json::Value =
        serde_json::from_str(include_str!("../evidence/Arms.json")).unwrap();
    let g = arms(2);
    for i in 0..46 {
        let r = |key: &str| {
            data["payload"]["result"]["values"][key][i]
                .as_u64()
                .unwrap() as usize
        };
        let mut c = vec![Z::from(1); 6];
        c[4] += r("W");
        c[5] += r("V");
        let m = Intervals::new(&g, 2, c).unwrap();
        let s = 4 * r("H") + 2 * r("M") + r("L");
        let a = r("A");
        let j = Z::from(r("C"));
        let t = 4 * r("TH") + 2 * r("TM") + r("TL");
        let d = r("D");
        assert_eq!(m.dispatch(a, s, &j), Some((t, Z::ZERO, d)));
        assert_eq!(m.undo(a, t, &Z::ZERO, d), Some((s, j)));
    }
}
