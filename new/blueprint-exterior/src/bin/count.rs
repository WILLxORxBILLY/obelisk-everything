use exterior07::*;
use std::collections::BTreeMap;
fn main() {
    println!("rank,t,effects,words,max_fibre,bits,flat_bits,effect_bits,split_bits,exec_bits");
    for n in [2, 4, 6] {
        let v = Space::new(n);
        let mut p = BTreeMap::from([(v.identity(), 1u64)]);
        let mut peak = 0;
        for t in 0..=10 {
            let total = p.values().sum::<u64>();
            let size = p.len() as u64;
            let max = *p.values().max().unwrap();
            let b = bits(max);
            peak = peak.max(b);
            let e = bits(size);
            assert_eq!(
                p.iter()
                    .map(|(e, c)| c * e.domain.count_ones() as u64)
                    .sum::<u64>(),
                ((1u64 << n) - 1) << ((n - 1) * t)
            );
            println!(
                "{n},{t},{size},{total},{max},{b},{},{e},{},{peak}",
                bits(total),
                b + e
            );
            let mut row = BTreeMap::new();
            if t > 0 {
                for (&key, &x) in &p {
                    let r = n - key.domain.count_ones().ilog2();
                    let a = row.entry(r).or_insert([0, u64::MAX, 0, 0]);
                    a[0] += 1;
                    a[1] = a[1].min(x);
                    a[2] = a[2].max(x);
                    a[3] += x;
                }
            }
            for (r, [k, l, h, w]) in row {
                eprintln!("{n},{t},{r},{k},{l},{h},{w}")
            }
            if t < 10 {
                p = v.next(&p);
            }
        }
    }
}
