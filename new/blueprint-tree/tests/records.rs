//! Direct feasibility by enumeration of 63 starts, test code only.
use tree10::{codec, Net};
type Query = (bool, u128, u128);
type Pair = (u128, u128);
fn hit(y: u8, a: u8) -> bool {
    let f = ((y & 21) << 1) | ((y & 42) >> 1);
    (f & a).count_ones() % 2 == 1
}
fn plays(x: u8, w: &[u8]) -> bool {
    w.iter()
        .try_fold(x, |y, &a| hit(y, a).then_some(y ^ a))
        .is_some()
}
// Reference encoder uses the least numerical surviving profile, without
// the gate implementation's moving affine set.
fn packet(start: Option<u8>, w: &[u8], tag: u128) -> Option<u128> {
    let mut y = match start {
        Some(x) if x != 0 && plays(x, w) => x,
        Some(_) => return None,
        None if w.is_empty() => 0,
        None => (1..64).find(|&x| plays(x, w))?,
    };
    let mut z = (tag << 56) + u128::from(y);
    for (k, &a) in w.iter().enumerate() {
        let p = (0..6).find(|i| hit(y, 1 << i)).unwrap();
        let low = (1 << p) - 1;
        let d = (a & low) | ((a >> 1) & !low);
        z |= u128::from(d) << (6 + 5 * k);
        y ^= a;
    }
    Some(z)
}
fn lanes(g: &Net, batch: &[Query], width: usize, second: usize) -> Vec<Option<Pair>> {
    assert!(batch.len() <= 64);
    let mut input = vec![0; 1 + width + second];
    for (i, &(m, x, y)) in batch.iter().enumerate() {
        input[0] |= u64::from(m) << i;
        for (off, n, z) in [(1, width, x), (1 + width, second, y)] {
            for j in 0..n {
                input[off + j] |= ((z >> j & 1) as u64) << i;
            }
        }
    }
    let values = g.eval(&input);
    let get = |lo: usize, hi: usize, i: usize| {
        (lo..hi).fold(0u128, |z, j| {
            z | (u128::from(values[j] >> i & 1) << (j - lo))
        })
    };
    (0..batch.len())
        .map(|i| (values[0] >> i & 1 == 1).then(|| (get(1, 70, i), get(70, values.len(), i))))
        .collect()
}

#[test]
fn all_loads_and_triples() {
    let (load, join, split) = (codec::load(), codec::join(), codec::split());
    for m in [false, true] {
        for x in 0..64u8 {
            let req: Vec<_> = (0..64).map(|a| (m, x as u128, a)).collect();
            for (a, v) in lanes(&load, &req, 6, 6).into_iter().enumerate() {
                let w = [a as u8];
                let expected = if !m && x != 0 {
                    None
                } else {
                    packet(
                        m.then_some(x),
                        if a == 0 { &[] } else { &w },
                        u128::from(a != 0),
                    )
                };
                assert_eq!(v.map(|p| p.0), expected);
            }
        }
    }
    let mut total = 0;
    let mut accepted = 0;
    let singles: Vec<_> = (0..64).map(|a| packet(None, &[a], 1)).collect();
    for a in 1..64u8 {
        let ca = singles[a as usize].unwrap();
        for b in 1..64u8 {
            let ab = packet(None, &[a, b], 2).unwrap();
            let mut queries = Vec::new();
            let mut targets = Vec::new();
            for c in 1..64u8 {
                let p = packet(None, &[a, b, c], 3);
                queries.push((false, ab, singles[c as usize].unwrap()));
                targets.push(p.map(|z| z + (1 << 56)));
                queries.push((false, ca, packet(None, &[b, c], 2).unwrap()));
                targets.push(p);
            }
            for (q, t) in queries.chunks(64).zip(targets.chunks(64)) {
                let result = lanes(&join, q, 69, 69);
                let mut undo = vec![];
                let mut pair = vec![];
                for ((v, z), &(_, l, r)) in result.into_iter().zip(t).zip(q) {
                    assert_eq!(v.map(|p| p.0), *z);
                    total += 1;
                    if let Some(parent) = z {
                        undo.push((false, *parent, 0));
                        pair.push(Some((l, r)));
                        accepted += 1;
                    }
                }
                assert_eq!(lanes(&split, &undo, 69, 0), pair);
            }
        }
    }
    assert_eq!((total, accepted), (500094, 492282));
    println!("8192 loads and {total} unpointed bracketed triple proposals, {accepted} exact two-child inverses");
}

#[test]
fn all_pointed_pairs() {
    let join = codec::join();
    let split = codec::split();
    let mut tried = 0;
    let mut good = 0;
    let all: Vec<_> = (1..64u8)
        .flat_map(|x| (1..64).filter_map(move |a| packet(Some(x), &[a], 1).map(|c| (x, a, c))))
        .collect();
    assert_eq!(all.len(), 2016);
    for &(x, a, l) in &all {
        for part in all.chunks(64) {
            let qs: Vec<_> = part.iter().map(|&(_, _, r)| (true, l, r)).collect();
            let mut undo = vec![];
            let mut expected = vec![];
            for ((&(_, _, r), &(y, b, _)), res) in
                qs.iter().zip(part).zip(lanes(&join, &qs, 69, 69))
            {
                tried += 1;
                assert_eq!(res.is_some(), x ^ a == y);
                if let Some((z, _)) = res {
                    good += 1;
                    assert_eq!(Some(z), packet(Some(x), &[a, b], 2));
                    undo.push((true, z, 0));
                    expected.push(Some((l, r)));
                }
            }
            if !undo.is_empty() {
                assert_eq!(lanes(&split, &undo, 69, 0), expected);
            }
        }
    }
    assert_eq!((tried, good), (2016 * 2016, 2016 * 32));
    println!("{tried} pointed leaf pairs, {good} exact two-operand restores");
}

#[test]
fn unpointed_seeds_are_local() {
    let (split, join) = (codec::split(), codec::join());
    let base = [0, 1, 2, 3, 5, 10, 24, 66, 198, 627, 2057, 6919];
    let w = [38, 38, 38, 38, 38, 47, 44, 52, 43, 63];
    let mut checked = 0;
    let mut changes = 0;
    for n in 2..=10 {
        let mut tag = base[n];
        for i in 1..n {
            let j = n - i;
            let mut rows = vec![];
            let mut answers = vec![];
            for l in base[i]..base[i + 1] {
                for r in base[j]..base[j + 1] {
                    let a = packet(None, &w[..i], l).unwrap();
                    let b = packet(None, &w[i..n], r).unwrap();
                    let z = packet(None, &w[..n], tag).unwrap();
                    let mid = w[..i].iter().fold((z & 63) as u8, |p, x| p ^ x);
                    if (a & 63) != (z & 63) || (b & 63) != mid as u128 {
                        changes += 1;
                    }
                    rows.push((false, a, b));
                    answers.push((false, z, 0));
                    tag += 1;
                }
            }
            for (pairs, parents) in rows.chunks(64).zip(answers.chunks(64)) {
                let forward = lanes(&join, pairs, 69, 69);
                let back = lanes(&split, parents, 69, 0);
                for (a, &(_, z, _)) in forward.into_iter().zip(parents) {
                    assert_eq!(a, Some((z, 0)));
                }
                for (v, &(_, l, r)) in back.into_iter().zip(pairs) {
                    assert_eq!(v, Some((l, r)));
                    checked += 1;
                }
            }
        }
        assert_eq!(tag, base[n + 1]);
    }
    assert_eq!(checked, 6917);
    assert!(changes > 0);
    println!("{checked} direct unpointed root checks through ten leaves, {changes} needed child seed replacement");
}
