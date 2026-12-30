use blueprint_binary::{allocate as old, bits};
use blueprint_cyclic::Intervals;
use blueprint_one::{allocate, fixture, optimum};
use num_bigint::BigInt as Z;
use std::{hint::black_box, time::Instant};
fn median(mut f: impl FnMut(), n: u128) -> u128 {
    let mut a = [0; 7];
    for v in &mut a {
        let now = Instant::now();
        f();
        *v = now.elapsed().as_nanos() / n;
    }
    a.sort();
    a[3]
}
fn main() {
    println!("delays,n,lower,optimal,guard,old,lower_bits,optimal_bits,guard_bits,old_bits,lp_calls,build_ns,dispatch_ns,undo_ns");
    for d in [0, 2, 4, 6, 8, 12, 16, 24, 32] {
        let g = fixture(8, d);
        let a = allocate(&g).unwrap();
        let b = old(&g).unwrap();
        let opt = optimum(8, d);
        let (_, scan, _) = g.least(2, 100000);
        assert_eq!(scan.unwrap(), opt);
        for (i, _) in opt.iter().enumerate() {
            assert!(a.lower[i] <= opt[i] && opt[i] <= a.upper[i] && a.upper[i] <= b.upper[i]);
        }
        let build = median(
            || {
                let q = allocate(&g).unwrap();
                black_box(Intervals::new(&g, 2, q.upper).unwrap());
            },
            1,
        );
        let p = Intervals::new(&g, 2, a.upper.clone()).unwrap();
        let (t, j, digit) = p.dispatch(0, 0, &Z::ZERO).unwrap();
        assert_eq!(p.undo(0, t, &j, digit), Some((0, Z::ZERO)));
        let send = median(
            || {
                for _ in 0..1000 {
                    black_box(p.dispatch(0, 0, black_box(&Z::ZERO)).unwrap());
                }
            },
            1000,
        );
        let back = median(
            || {
                for _ in 0..1000 {
                    black_box(p.undo(0, t, black_box(&j), digit).unwrap());
                }
            },
            1000,
        );
        let calls = a.evidence["steps"].as_array().unwrap().len() + 1;
        print!("{d},{}", g.n());
        for v in [&a.lower, &opt, &a.upper, &b.upper] {
            print!(",{}", v.iter().sum::<Z>());
        }
        for v in [&a.lower, &opt, &a.upper, &b.upper] {
            print!(",{}", bits(v));
        }
        println!(",{calls},{build},{send},{back}");
    }
}
