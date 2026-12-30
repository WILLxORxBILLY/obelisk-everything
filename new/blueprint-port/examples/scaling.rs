use blueprint_port::compile;
use num_bigint::BigInt as Z;
use std::{hint::black_box, time::Instant};
fn timed(mut f: impl FnMut(), n: u128) -> u128 {
    let mut samples = [0; 7];
    for t in &mut samples {
        let start = Instant::now();
        for _ in 0..n {
            f()
        }
        *t = start.elapsed().as_nanos() / n;
    }
    samples.sort_unstable();
    samples[3]
}
fn main() {
    println!(
        "b,shared,independent,shared_bits,independent_bits,types,build_ns,dispatch_ns,undo_ns"
    );
    for b in [1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024] {
        let make = |k| compile(vec![k, 0], &[(0, 0, 1)], 0).unwrap();
        let shared = make(b);
        let independent = make(2 * b);
        let x = (Z::from(1) << (2 * b)) - 1u8;
        let (y, d) = independent.call(0, &x).unwrap();
        assert_eq!(independent.undo(0, &y, d), Some(x.clone()));
        for (p, k) in [(&shared, b), (&independent, 2 * b)] {
            assert_eq!(p.hi, p.lo);
            assert_eq!(p.hi[1], Z::from(1) << (k - 1));
        }
        let build = timed(
            || {
                black_box(make(2 * b));
            },
            100,
        );
        let dispatch = timed(
            || {
                black_box(independent.call(0, black_box(&x)).unwrap());
            },
            1000,
        );
        let undo = timed(
            || {
                black_box(independent.undo(0, black_box(&y), d).unwrap());
            },
            1000,
        );
        println!(
            "{b},{},{},{},{},2,{build},{dispatch},{undo}",
            &shared.hi[1] * 3u8,
            &independent.hi[1] * 3u8,
            b + 1,
            2 * b + 1
        );
    }
}
