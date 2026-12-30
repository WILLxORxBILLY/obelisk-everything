use blueprint::{Edge, Force, Plan, Record, Total};
fn total(n: u64, m: u64) -> Total {
    Total {
        count: n.into(),
        mass: m.into(),
    }
}

#[test]
fn future_refinement() {
    // First site 1 reports j>=2. It cannot distinguish j=0,1.
    // A later prefix beginning at 1 tests j>=1 on the same site.
    let p = Plan::new(4, &[1], 2, &[vec![0], vec![1]]).unwrap();
    let short = Plan::new(4, &[1], 2, &[vec![0]]).unwrap();
    assert_eq!((short.gap_count(), p.gap_count()), (2, 3));
    assert!(p.origin().reuse(0).is_none());
    let r = p
        .origin()
        .draw(0, Some(&[0, 2, 3]))
        .unwrap()
        .keep(&[(1, false)])
        .unwrap();
    assert_eq!(r.total(), total(2, 2));
    assert!(r.ask(&[(2, true)]).is_none());
    assert!(short.load(&r.save()).is_none());
    let r = p.load(&r.save()).unwrap();
    let a = r.reuse(1).unwrap().ask(&[(1, true)]).unwrap();
    assert_eq!(a.force(), Force::Both);
    assert_eq!((a.yes, a.no), (total(1, 2), total(1, 0)));
    let b = r
        .draw(1, Some(&[0, 2, 3]))
        .unwrap()
        .ask(&[(1, true)])
        .unwrap();
    assert_eq!((b.yes, b.no), (total(4, 10), total(2, 0)));
    assert!(r.draw(2, None).is_none());
    assert!(r.draw(1, Some(&[1])).is_none());
    println!("first use alone gives 2 gaps; future-compatible wiring needs 3");
}

#[test]
fn dynamic_and_overlapping() {
    let uses = [vec![0, 2], vec![0, 0, 1], vec![2]];
    let p = Plan::new(6, &[0, 2, 4, 5], 4, &uses).unwrap();
    let mut r = p.origin();
    let mut full = Record::origin(6);
    let weights = [0, 2, 3, 4, 2];
    for (step, op) in [0, 1, 2, 2, 1, 0, 1, 2, 0].into_iter().enumerate() {
        let fresh = step % 3 == 0;
        r = if fresh {
            r.draw(op, Some(&weights))
        } else {
            r.reuse(op)
        }
        .unwrap();
        let mut edges = vec![];
        for m in 0..5 {
            for (j, &w) in weights.iter().enumerate() {
                if fresh || j == m {
                    let flips = uses[op].iter().flat_map(|&l| l..l + j).collect();
                    edges.push(Edge::new(
                        m as u32,
                        j as u32,
                        flips,
                        if fresh { w } else { 1 },
                    ));
                }
            }
        }
        full = full.step(&edges);
        if step == 1 || step == 5 {
            let q = [(4, step == 1)];
            r = r.keep(&q).unwrap();
            full = full.keep(&q);
        }
        assert!(r.total().possible());
        assert_eq!(r.total(), full.total());
        for mut v in 0..81 {
            let mut q = vec![];
            for i in [0, 2, 4, 5] {
                if v % 3 != 2 {
                    q.push((i, v % 3 == 1))
                }
                v /= 3;
            }
            assert_eq!(r.ask(&q).unwrap(), full.ask(&q));
        }
    }
    println!("729 projected queries against the full exact backend, including overlaps");
}

#[test]
fn long_weighted_shared_stop() {
    let width = 6146;
    let sites = [0, 1, 1024, 3071, 5119, 6143];
    let ops = [vec![0, 2048, 4096], vec![1, 2049, 4097]];
    let p = Plan::new(width, &sites, 2048, &ops).unwrap();
    let weights: Vec<u64> = (0..=2048).map(|j| j % 7).collect();
    let r = p
        .origin()
        .draw(0, Some(&weights))
        .unwrap()
        .keep(&[(0, true)])
        .unwrap();
    let saved = r.save();
    let r = p.load(&saved).unwrap().reuse(1).unwrap();
    let mut cases = [[0u64; 2]; 64];
    for j in 1..=2048 {
        let mut word = 0;
        for op in &ops {
            for &l in op {
                for (k, &i) in sites.iter().enumerate() {
                    if (l..l + j).contains(&i) {
                        word ^= 1 << k;
                    }
                }
            }
        }
        cases[word][0] += 1;
        cases[word][1] += j as u64 % 7;
    }
    for mut v in 0..729 {
        let (mut mask, mut want) = (0, 0);
        let mut q = vec![];
        for (k, &i) in sites.iter().enumerate() {
            if v % 3 != 2 {
                q.push((i, v % 3 == 1));
                mask |= 1 << k;
                want |= (v % 3) << k;
            }
            v /= 3;
        }
        let mut target = [[0; 2]; 2];
        for (word, h) in cases.iter().enumerate() {
            let side = usize::from(word & mask == want);
            target[side][0] += h[0];
            target[side][1] += h[1];
        }
        let a = r.ask(&q).unwrap();
        assert_eq!(a.yes, total(target[1][0], target[1][1]));
        assert_eq!(a.no, total(target[0][0], target[0][1]));
    }
    println!("2049 weighted stops shared across three sectors, {} gaps, {} saved bytes, 729 queries checked",p.gap_count(),saved.len());
}

#[test]
fn uniform_without_expansion() {
    let l = 1_000_000_000usize;
    let p = Plan::new(
        l * 3,
        &[0, l - 1, l, 2 * l, 3 * l - 1],
        l,
        &[vec![0, l, 2 * l]],
    )
    .unwrap();
    assert_eq!(p.gap_count(), 3);
    let r = p
        .origin()
        .draw(0, None)
        .unwrap()
        .keep(&[(0, true)])
        .unwrap();
    assert_eq!(r.total(), total(l as u64, l as u64));
    let a = r.reuse(0).unwrap();
    assert_eq!(
        a.ask(&[(l, false), (2 * l, false)]).unwrap().force(),
        Force::Is
    );
    let b = r.draw(0, None).unwrap();
    assert_eq!(
        b.total(),
        total(1_000_000_001_000_000_000, 1_000_000_001_000_000_000)
    );
    assert_eq!(b.ask(&[(l, false)]).unwrap().no, total(l as u64, l as u64));
    println!(
        "1,000,000,001 uniform shared stops in three gaps; renewed paths {}",
        b.total().count
    );
}
