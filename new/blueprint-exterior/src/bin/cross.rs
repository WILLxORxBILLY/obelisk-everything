//! Compare every effect count, including all lower-rank domains, before aggregating.
use exterior07::{
    factor::{Counter, Effect},
    Machine, Space,
};
use std::collections::{BTreeMap, HashMap};
fn main() {
    let mut c = Counter::default();
    for n in [2, 4, 6] {
        let v = Space::new(n);
        let mut p = BTreeMap::from([(v.identity(), 1u64)]);
        let mut maps = HashMap::new();
        let mut all = 0;
        for t in 1..=10 {
            p = v.next(&p);
            for (&e, &count) in &p {
                let z = maps.entry(e).or_insert_with(|| {
                    let u = Effect::from_table(n, e.domain, e.shift);
                    assert_eq!(u.describe(n), (e.domain, e.shift as u64));
                    u
                });
                assert_eq!(c.count(t, z), count as u128, "rank {n} t {t} {e:?}");
            }
            all += p.len();
            let types = c.types(t, n as usize);
            for r in 1..=n.min(t as u32) {
                let max = p
                    .iter()
                    .filter(|(e, _)| e.domain.count_ones() == 1 << (n - r))
                    .map(|(_, x)| *x)
                    .max()
                    .unwrap();
                assert_eq!(
                    types
                        .iter()
                        .filter(|z| z.0 == r as usize)
                        .map(|z| z.3)
                        .max()
                        .unwrap(),
                    max as u128
                )
            }
        }
        println!(
            "rank {n}: {all} fibre counts agree, {} different effects",
            maps.len()
        );
    }
    let m = Machine::incoming(6, 10, 1, 4);
    println!(
        "rank 6 terminal: {} predecessor effects, {} blocks, {} live histories",
        m.effects(0).count(),
        m.block_count(0),
        m.size(1)
    );
    let mut start = 0;
    for (k, (e, _)) in m.effects(0).enumerate() {
        if k == 0 {
            start = e.domain;
        }
    }
    assert_ne!(start, 0);
}
