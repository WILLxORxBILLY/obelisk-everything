use blueprint_binary::cut::{core, Affine};
use blueprint_cyclic::Graph;
use num_bigint::BigInt as Z;
use std::collections::{BTreeMap, BTreeSet};

fn resets(n: usize, destinations: &[usize]) -> Graph {
    let v = destinations
        .iter()
        .flat_map(|&i| (0..n).map(move |s| (i, s, i)))
        .collect::<Vec<_>>();
    Graph::edges(n, &v).unwrap()
}

#[test]
fn controlled_drop() {
    let full = resets(4, &[0, 1, 2, 3]);
    let sync = resets(4, &[0, 3]);
    let diag = resets(2, &[0, 1]);
    let ones = vec![Z::from(1); 4];
    assert_eq!(core(&full, &ones, 4).unwrap(), vec![0, 1, 2, 3]);
    assert!(core(&sync, &ones, 4).unwrap().is_empty());
    assert!(core(&sync, &ones, 2).is_err());
    assert_eq!(core(&diag, &ones[..2], 2).unwrap(), vec![0, 1]);
    assert_eq!((full.radix().0, sync.radix().0, diag.radix().0), (4, 3, 2));
    assert_eq!(
        sync.least(3, 5).1.unwrap(),
        vec![2, 1, 1, 2]
            .into_iter()
            .map(Z::from)
            .collect::<Vec<_>>()
    );
}

#[test]
fn affine_and_native() {
    let result: serde_json::Value =
        serde_json::from_str(include_str!("../evidence/Sync.json")).unwrap();
    let v = &result["payload"]["result"]["values"];
    let mut all = BTreeSet::new();
    for i in 0..16 {
        let get = |s: &str| v[s][i].as_u64().unwrap();
        if get("together") == 1 {
            let u = get("U");
            let e = get("E");
            assert_eq!(
                (get("L"), get("R"), get("L0"), get("R0"), get("future")),
                (u, u ^ e, 0, e, u)
            );
            all.insert(u + 2 * e);
        }
    }
    assert_eq!(all.len(), 4);
    let mut a = Affine::new(2);
    let c = a.cut(&[1], &[3]).unwrap();
    assert_eq!((c.forms.len(), c.free), (0, 0));
    assert_eq!(a.cut(&[0], &[2]).unwrap().free, 1);
    assert_eq!(a.cut(&[1], &[2, 3]).unwrap().forms, vec![1]);
    a.keep(2, true);
    assert_eq!(a.cut(&[1], &[3]).unwrap().forms, vec![1]);
    a.keep(1, false);
    assert_eq!(a.cut(&[1], &[3]).unwrap().forms.len(), 0);
    a.keep(3, false);
    assert_eq!(a.cut(&[1], &[3]), None);
    let large = Affine::new(128);
    let ids = (0..128).map(|i| 1u128 << i).collect::<Vec<_>>();
    let c = large.cut(&ids, &ids).unwrap();
    assert_eq!((c.forms.len(), c.free), (128, 0));
}

fn eval(z: u128, bits: &[u128]) -> usize {
    bits.iter()
        .fold(0, |n, b| 2 * n + ((b & z).count_ones() as usize % 2))
}
#[test]
fn check_rectangles() {
    for k in 0..1024u128 {
        let l = [k & 15, (k >> 4) & 15];
        let r = [(k >> 6) & 15, (k * 11) & 15];
        let mut a = Affine::new(4);
        let eq = [((k * 3) & 15, k & 1 == 1), ((k >> 3) & 15, k & 32 == 32)];
        for (m, b) in eq {
            a.keep(m, b);
        }
        let cells = (0..16u128)
            .filter(|&z| {
                eq.iter()
                    .all(|&(m, b)| ((z & m).count_ones() % 2 == 1) == b)
            })
            .collect::<Vec<_>>();
        let Some(c) = a.cut(&l, &r) else {
            assert!(cells.is_empty());
            continue;
        };
        let mut groups = BTreeMap::<usize, BTreeMap<(usize, usize), usize>>::new();
        let mut left = BTreeMap::new();
        let mut right = BTreeMap::new();
        for z in cells {
            let (x, y, t) = (eval(z, &l), eval(z, &r), eval(z, &c.forms));
            *groups.entry(t).or_default().entry((x, y)).or_default() += 1;
            assert_eq!(*left.entry(x).or_insert(t), t);
            assert_eq!(*right.entry(y).or_insert(t), t);
        }
        assert_eq!(groups.len(), 1 << c.forms.len());
        for (t, joint) in groups {
            assert_eq!(
                joint.len(),
                left.values().filter(|&&s| s == t).count()
                    * right.values().filter(|&&s| s == t).count()
            );
            assert!(joint.values().all(|&n| n == 1 << c.free));
        }
    }
}
