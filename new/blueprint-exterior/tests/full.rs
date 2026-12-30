use exterior07::factor::{Counter, Effect};
use exterior07::{hit, Code, Machine, Space};
use std::collections::BTreeSet;
#[test]
fn complete_words() {
    for (n, h) in [(2, 10), (4, 4)] {
        let m = Machine::new(n, h);
        let v = Space::new(n);
        let mut c = Counter::default();
        for t in 0..h {
            let mut found = BTreeSet::new();
            for z in 0..m.size(t) {
                let x = m.unpack(t, z).unwrap();
                assert_eq!(m.pack(x), Some(z));
                for a in v.actors() {
                    let u = m.append(x, a);
                    assert_eq!(u.map(|q| q.e), v.act(x.e, a));
                    if let Some(y) = u {
                        let p = m.pack(y).unwrap();
                        assert!(found.insert(p));
                        assert_eq!(m.pop(y), Some((x, a)));
                        let mut r = y;
                        let mut actors = vec![];
                        while let Some((old, b)) = m.pop(r) {
                            actors.push(b);
                            r = old
                        }
                        assert_eq!(
                            r,
                            Code {
                                t: 0,
                                e: v.identity(),
                                j: 0
                            }
                        );
                        for start in v.actors() {
                            let mut s = start;
                            for &b in actors.iter().rev() {
                                s = if hit(s, b) { s ^ b } else { 0 }
                            }
                            assert_eq!(
                                s,
                                if (y.e.domain >> start) & 1 == 0 {
                                    0
                                } else {
                                    start ^ y.e.shift
                                }
                            );
                        }
                    }
                }
            }
            assert_eq!(found.len() as u64, m.size(t + 1));
            assert!(m.unpack(t, m.size(t)).is_none());
            // An independent encoding order. Every index must lead to a unique word.
            let mut words = BTreeSet::new();
            for (e, count) in m.effects(t + 1) {
                let p = Effect::from_table(n, e.domain, e.shift);
                assert_eq!(c.count(t + 1, &p), count as u128);
                assert!(c.pop(t + 1, &p, count as u128).is_none());
                for k in 0..count as u128 {
                    let (mut v, mut j) = (p.clone(), k);
                    let mut letters = vec![];
                    for s in (1..=t + 1).rev() {
                        let (q, r, a) = c.pop(s, &v, j).unwrap();
                        v = q;
                        j = r;
                        letters.push(a)
                    }
                    assert_eq!(v, Effect::root());
                    assert_eq!(j, 0);
                    for (s, &a) in letters.iter().rev().enumerate() {
                        (v, j) = c.append(s, &v, j, a).unwrap()
                    }
                    assert_eq!((v, j), (p.clone(), k));
                    assert!(words.insert(letters));
                }
            }
            assert_eq!(words.len(), found.len());
        }
    }
}
