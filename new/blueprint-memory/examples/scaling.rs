//! Fixed comparison. Run from this crate with cargo run --release --example scaling.
use blueprint_memory::{Contract, Memory, Step::*};
use blueprint_width::Wide;
use num_bigint::BigUint;
use std::{hint::black_box, time::Instant};

fn timed<T>(f: impl FnOnce() -> T) -> (T, u128) {
    let now = Instant::now();
    let value = black_box(f());
    (value, now.elapsed().as_nanos())
}

fn main() {
    println!("stops,draws,history_bits,old_bins,new_bins,old_bits,new_bits,old_bytes,new_bytes,old_peak,old_ns,new_ns,checkpoint_ns,compile_ns");
    for n in [4usize, 16, 64, 256, 1024, 4096] {
        let l = n - 1;
        let width = 2 * l - 1;
        let x = l - 1;
        let a = vec![l - 3 * (n / 4), l - n / 4];
        let b = vec![l - n / 2];
        let q = [(x, true)];
        let mut raw = Wide::new(width, l);
        for _ in 0..64 {
            raw.uniform(&[0]);
            raw.reuse(&[0]);
        }
        let word = vec![false; width];
        let (p, cp) = timed(|| raw.checkpoint(&word));
        let spec = Contract::new(width, l, vec![x], vec![a.clone(), b.clone()]).unwrap();
        let (reduced, compile) = timed(|| Memory::from_pinned(&p, spec.clone()).unwrap());
        assert_eq!(reduced.bins(), 4);
        let histories = BigUint::from(n).pow(64);
        assert_eq!(p.total().count, histories);
        assert_eq!(p.total().mass, histories);
        let raw_query = || {
            let mut r = p.clone();
            r.reuse(&a);
            r.keep(&q);
            r.reuse(&a);
            r.reuse(&b);
            r.inspect(&q)
        };
        let ops = [Reuse(0), Keep(q.to_vec()), Reuse(0), Reuse(1)];
        let small_query = || {
            let mut r = reduced.clone();
            for op in &ops {
                r.step(op).unwrap();
            }
            r.ask(&q).unwrap()
        };
        let (oracle, stats) = raw_query();
        assert_eq!(oracle, small_query());
        assert_eq!(oracle.yes.count, &histories >> 2);
        assert_eq!(oracle.yes, oracle.no);
        let mut times = [Vec::new(), Vec::new()];
        for i in 0..31 {
            for k in [i % 2, 1 - i % 2] {
                let (answer, ns) = if k == 0 {
                    timed(|| raw_query().0)
                } else {
                    timed(small_query)
                };
                assert_eq!(answer, oracle);
                times[k].push(ns);
            }
        }
        for v in &mut times {
            v.sort_unstable();
        }
        let oldbits = 2 * n as u64 * BigUint::from(n).pow(63).bits();
        assert_eq!(reduced.bits(), 8 * (&histories >> 2usize).bits());
        println!(
            "{n},64,{},{n},4,{oldbits},{},{},{},{},{},{},{cp},{compile}",
            histories.bits(),
            reduced.bits(),
            p.save().len(),
            reduced.save().len(),
            stats.peak_states,
            times[0][15],
            times[1][15]
        );
    }
}
