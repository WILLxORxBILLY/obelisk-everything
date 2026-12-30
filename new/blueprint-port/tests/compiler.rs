use blueprint_port::compile;
use num_bigint::BigInt as Z;
use std::collections::BTreeSet;

#[test]
fn expand() {
    for h in 0..=4 {
        for k in 0..=h {
            let w = vec![h, k, k, 0];
            let e = [
                (0, 0, 1),
                (0, 1, 1),
                (1, 1, 2),
                (0, 2, 1),
                (1, 2, 3),
                (1, 0, 3),
            ];
            let mut p = compile(w.clone(), &e, 600).unwrap();
            let masks: Vec<Z> = (0..k).map(|i| Z::from(1) << (k - 1 - i)).collect();
            let off = Z::from((1 << k) - 1);
            p.chart(0, 0, masks, off).unwrap();
            let mut base = vec![0];
            for b in w.iter() {
                base.push(base.last().unwrap() + (1usize << b))
            }
            let mut graph = vec![];
            let mut reached = BTreeSet::new();
            let mut count = 0;
            for (a, i, t) in e {
                for x in 0..(1usize << w[i]) {
                    let r = if i == 0 && a == 0 {
                        (0..k).fold(0, |v, b| 2 * v + 1 - (x >> b & 1))
                    } else {
                        x % (1 << w[t])
                    };
                    graph.push((a, base[i] + x, base[t] + r));
                    let mut c = Z::ZERO;
                    while c < p.hi[i] {
                        let z = p.pack(i, &x.into(), &c).unwrap();
                        let (y, d) = p.call(a, &z).unwrap();
                        let (u, q, _) = p.unpack(&y).unwrap();
                        assert_eq!((u, q), (t, r.into()));
                        assert!(reached.insert((a, y.clone(), d)));
                        assert_eq!(p.undo(a, &y, d), Some(z));
                        c += 1u8;
                        count += 1;
                    }
                }
            }
            let f = compile(vec![0; *base.last().unwrap()], &graph, 600).unwrap();
            assert_eq!(f.lo, f.hi);
            assert_eq!(p.lo, p.hi);
            for (i, b) in base.windows(2).enumerate() {
                assert!(f.hi[b[0]..b[1]].iter().all(|a| a == &p.hi[i]))
            }
            assert_eq!(count, reached.len());
            for y in 0..p.summary()["upper"]
                .as_str()
                .unwrap()
                .parse::<usize>()
                .unwrap()
            {
                for a in 0..2 {
                    for d in 0..3 {
                        assert_eq!(
                            p.undo(a, &y.into(), d).is_some(),
                            reached.contains(&(a, y.into(), d))
                        )
                    }
                }
            }
        }
    }
}
#[test]
fn saturation() {
    let e = [(0, 0, 0), (1, 0, 1), (1, 1, 1), (0, 1, 0), (1, 2, 0)];
    let p = compile(vec![2, 2, 35], &e, 0).unwrap();
    assert_eq!(p.lo, p.hi);
    assert_eq!(p.hi[0], Z::from(1) << 32);
    let mut bad = e;
    bad[4].0 = 0;
    assert!(compile(vec![2, 2, 35], &bad, 30).is_err());
}
#[test]
fn reject() {
    assert!(compile(vec![1, 2], &[(1, 0, 1)], 0).is_err());
    assert!(compile(vec![1], &[(1, 0, 0), (1, 0, 0)], 0).is_err());
    let mut p = compile(vec![3, 2], &[(0, 0, 1)], 0).unwrap();
    assert!(p.chart(0, 0, vec![3.into(), 3.into()], 1.into()).is_err());
    assert!(p.chart(0, 0, vec![2.into(), 8.into()], 1.into()).is_err());
    assert!(p.chart(0, 0, vec![2.into(), 3.into()], 4.into()).is_err());
    assert!(p.unpack(&(-1).into()).is_none());
    assert!(p.unpack(&12.into()).is_none());
}
#[test]
fn brackets() {
    for b in 2..=6 {
        let g = blueprint_one::fixture(b, 1);
        let e: Vec<_> = g
            .rows()
            .iter()
            .flat_map(|r| r.sources.iter().map(move |&s| (r.letter, s, r.target)))
            .collect();
        let opt = blueprint_one::optimum(b, 1);
        for limit in [0, 5, 5000] {
            let p = compile(vec![73; g.n()], &e, limit).unwrap();
            assert!(g.feasible(2, &p.hi));
            for (i, x) in opt.iter().enumerate() {
                assert!(p.lo[i] <= *x && *x <= p.hi[i]);
            }
            if limit == 5000 {
                assert_eq!(p.lo, p.hi)
            }
        }
    }
}
