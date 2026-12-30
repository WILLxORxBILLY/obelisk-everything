use blueprint::{Actual, Edge, Force, Independent, Record, Total};
use num_bigint::BigUint;
fn t(n: u64, m: u64) -> Total {
    Total {
        count: n.into(),
        mass: m.into(),
    }
}
const HOME: &[(usize, bool)] = &[(0, false), (1, false)];
const SCHEMA: &str = "sites=left,right;mode=remembered-length";
fn draw(weights: [u64; 3]) -> Vec<Edge> {
    (0..3)
        .flat_map(|from| {
            (0..3).map(move |k| Edge::new(from, k, (0..k as usize).collect(), weights[k as usize]))
        })
        .collect()
}
fn reuse() -> Vec<Edge> {
    (0..3)
        .map(|k| Edge::new(k, 0, (0..k as usize).collect(), 1))
        .collect()
}
#[test]
fn lean_and_native_witnesses() {
    let menu = draw([2, 0, 3]);
    let before = Record::origin(2).step(&menu);
    let seen = before.keep(&[(0, true)]);
    let high = seen.ask(&[(1, true)]);
    assert_eq!(
        (high.force(), high.ratio()),
        (Force::Both, Some((3u8.into(), 3u8.into())))
    );
    assert_eq!((high.yes, high.no), (t(1, 3), t(1, 0)));
    let s = seen.save(SCHEMA);
    let here = Record::load(SCHEMA, &s).unwrap();
    assert_eq!(seen, here);
    let same = here.step(&reuse());
    let fresh = here.step(&menu);
    assert_eq!(same.total(), t(2, 3));
    assert_eq!(same.ask(HOME).force(), Force::Is);
    assert_eq!(fresh.total(), t(6, 15));
    assert_eq!(fresh.ask(HOME).yes, t(2, 9));
    assert_eq!(fresh.ask(HOME).force(), Force::Both);
    assert_eq!(
        before.keep(&[(1, true)]).ask(&[(0, true)]).force(),
        Force::Is
    );
    assert_eq!(
        before.keep(&[(0, false)]).ask(&[(1, true)]).force(),
        Force::Isnt
    );
    let empty = before.keep(&[(0, false), (1, true)]).step(&menu);
    assert_eq!(empty.ask(&[]).force(), Force::Neither);
    assert_eq!(empty.ask(&[]).ratio(), None);
    assert_eq!(before.keep(&[(0, true), (0, false)]), empty);

    // Same visible assignment and weight, distinct remembered choice.
    let a = Record::origin(2);
    let b = a.step(&[Edge::new(0, 1, vec![], 1)]);
    assert_eq!(a.ask(HOME), b.ask(HOME));
    assert_ne!(a.step(&reuse()).ask(HOME), b.step(&reuse()).ask(HOME));

    let menu = draw([1, 2, 0]);
    let r = Record::origin(2).step(&menu);
    let zero = r.keep(&[(1, true)]);
    assert_eq!(zero.total(), t(1, 0));
    assert_eq!(zero.ask(HOME).force(), Force::Isnt);
    assert_eq!(zero.ask(HOME).ratio(), None);
    let start = Actual::origin(2);
    for command in [0, 1] {
        let x = start.enact(&menu, command).unwrap();
        assert!(x.observes(&[(0, command == 1), (1, false)]));
        assert!(r.at(x.state().0, x.state().1).possible());
    }
    assert_eq!(start.enact(&menu, 3), None);
    assert_eq!(start.enact(&menu, 10), None);
    assert_eq!(start.enact(&menu, 2).unwrap().state().1, [true, true]);
    println!("kept left=1: reuse 2/2 paths, mass 3/3; fresh 2/6 paths, mass 9/15");
}

#[test]
fn shared_sectors() {
    let mut fresh = Record::origin(6);
    for i in [0, 2, 4] {
        fresh = fresh.prefix(i, &[1, 1, 1]);
    }
    let shared: Vec<_> = (0..3)
        .map(|k| {
            Edge::new(
                0,
                0,
                [0, 2, 4].into_iter().flat_map(|i| i..i + k).collect(),
                1,
            )
        })
        .collect();
    let linked = Record::origin(6).step(&shared);
    assert_eq!(linked.total(), t(3, 3));
    assert_eq!(fresh.total(), t(27, 27));
    let q = [(3, true), (5, true)];
    let seen = [(1, true)];
    assert_eq!(linked.keep(&seen).ask(&q).force(), Force::Is);
    let a = fresh.keep(&seen).ask(&q);
    assert_eq!(a.force(), Force::Both);
    assert_eq!((a.yes, a.no), (t(1, 1), t(8, 8)));
    println!("sector A ends 1: linked B,C end 1 on 1/1; fresh on 1/9");
}

#[test]
fn checkpoint_rejects_wrong_interface_or_malformed_data() {
    let r = Record::origin(2);
    let s = r.save(SCHEMA);
    assert!(Record::load("other", &s).is_none());
    for bad in [
        "null",
        "",
        r#"["obl-joint-v1","s",1,[[0,1]],[["0","0"],[0,0,1]]]"#,
        r#"["obl-joint-v1","s",1,[[0,1]],[["0","0"],["0","3"]]]"#,
        r#"["obl-joint-v1","s",1,[[0,3]],[["0","0"]]]"#,
    ] {
        assert!(Record::load("s", bad).is_none());
    }
    let mut menu = draw([2, 0, 3]);
    let a = r.step(&menu);
    menu.reverse();
    assert_eq!(a.save(SCHEMA), r.step(&menu).save(SCHEMA));
    let full = r.prefix(0, &[1, 1]).prefix(1, &[1, 1]);
    assert_eq!(full.nodes(), 2);
    assert_eq!(full.keep(&[(0, true)]).total(), t(2, 2));
    assert_eq!(full.keep(&[(1, true)]).total(), t(2, 2));
    assert_eq!(full.ask(&[(1, true), (1, false)]).force(), Force::Isnt);
}

#[test]
fn exhaustive_small_dynamic_oracle() {
    // No sharing or memoization in this oracle: retain labelled paths even
    // when their current joint keys coincide.
    let mut seed = 29u64;
    let mut pick = |n: usize| {
        seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1);
        (seed >> 32) as usize % n
    };
    let mut checks = 0;
    for trial in 0..36 {
        let mut paths = vec![(0u32, 0usize, 1u64)];
        let mut r = Record::origin(4);
        for time in 0..6 {
            let mut edges = Vec::new();
            let mut next = vec![];
            for m in 0..3 {
                for _ in 0..3 {
                    let dest = pick(3) as u32;
                    let lo = pick(4);
                    let len = pick(5 - lo);
                    let mask = ((1 << len) - 1) << lo;
                    let w = pick(5) as u64;
                    edges.push(Edge::new(m, dest, (lo..lo + len).collect(), w));
                    for &(mode, bits, weight) in &paths {
                        if mode == m {
                            next.push((dest, bits ^ mask, weight * w));
                        }
                    }
                }
            }
            paths = next;
            r = r.step(&edges);
            if (time + trial) % 3 == 1 {
                let i = pick(4);
                let v = pick(2);
                paths.retain(|&(_, b, _)| b >> i & 1 == v);
                r = r.keep(&[(i, v == 1)]);
            }
            r = Record::load(SCHEMA, &r.save(SCHEMA)).unwrap();
            for m in 0..3 {
                for b in 0..16 {
                    let word = (0..4).map(|i| b >> i & 1 == 1).collect::<Vec<_>>();
                    let counts = paths
                        .iter()
                        .filter(|&&(a, x, _)| a == m && x == b)
                        .fold((0, 0), |(n, s), &(_, _, w)| (n + 1, s + w));
                    assert_eq!(r.at(m, &word), t(counts.0, counts.1));
                    checks += 1;
                }
            }
            for mut z in 0..81 {
                let mut q = Vec::new();
                for i in 0..4 {
                    if z % 3 != 2 {
                        q.push((i, z % 3 == 1));
                    }
                    z /= 3;
                }
                let mut n = [0; 2];
                let mut mass = [0; 2];
                for &(_, bits, w) in &paths {
                    let j = usize::from(q.iter().all(|&(i, v)| (bits >> i & 1 == 1) == v));
                    n[j] += 1;
                    mass[j] += w;
                }
                let ans = r.ask(&q);
                assert_eq!(ans.yes, t(n[1], mass[1]));
                assert_eq!(ans.no, t(n[0], mass[0]));
                checks += 1;
            }
        }
    }
    println!("{checks} exact mode/word or event checks across 216 serialized checkpoints");
}

#[test]
fn independent_crosscheck() {
    let mut fast = Independent::new(6);
    let mut exact = Record::origin(6);
    for (l, h) in [(1, 3), (1, 3), (0, 6), (1, 3), (2, 6), (0, 4)] {
        fast.prefix(l, h);
        exact = exact.prefix(l, &vec![1; h - l + 1]);
        for mut z in 0..729 {
            let mut q = Vec::new();
            for i in 0..6 {
                if z % 3 != 2 {
                    q.push((i, z % 3 == 1));
                }
                z /= 3;
            }
            let a = exact.ask(&q);
            assert_eq!(fast.event(&q), (a.yes.possible(), a.yes.odd()));
            assert_eq!(fast.force(&[], &q), a.force());
        }
    }
    println!("4374 independent support/parity/Force checks against the exact backend");
}

#[test]
fn compact_large_product_and_unbounded_precision() {
    let mut r = Record::origin(160);
    for i in 0..80 {
        r = r.prefix(2 * i, &[1, 1, 1]);
    }
    let three = BigUint::from(3u8);
    assert_eq!(r.total().count, three.pow(80));
    assert!(r.nodes() <= 162);
    let size = r.save("80 independent pairs").len();
    let n = r.nodes();
    let q = (0..40).map(|i| (2 * i, true)).collect::<Vec<_>>();
    r = r.keep(&q);
    assert_eq!(r.total().mass, three.pow(40) << 40);
    println!(
        "3^80 = {} paths, {n} nodes including zero, {size} bytes; conditioned paths {}",
        three.pow(80),
        r.total().count
    );
    let mut r = Record::origin(2);
    for j in 1..=100u32 {
        r = r.prefix(0, &[1, 1, 1]).prefix(0, &[1, 1, 1]);
        let a = r.ask(HOME);
        assert_eq!(
            a.ratio(),
            Some(((three.pow(2 * j) + 3u8) >> 2, three.pow(2 * j)))
        );
    }
    println!(
        "100 exact return fractions including {:?}",
        r.ask(HOME).ratio().unwrap()
    );
}
