use blueprint_binary::{allocate, bits, reset};
use blueprint_cyclic::Intervals;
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
    println!("n,states,live_bits,capacity_bits,build_ns,dispatch_ns,undo_ns");
    for n in 2..=20 {
        let g = reset(n);
        let build = median(
            || {
                let z = allocate(&g).unwrap();
                black_box(Intervals::new(&g, 2, z.upper).unwrap());
            },
            1,
        );
        let v = allocate(&g).unwrap();
        assert_eq!(v.upper, v.lower);
        let c = v.upper;
        for (i, x) in c.iter().enumerate() {
            assert_eq!(*x, Z::from(1) << ((n - 2).saturating_sub(i)))
        }
        let states = c.iter().sum::<Z>();
        let live = bits(&c);
        let size = c.iter().map(Z::bits).sum::<u64>();
        let prog = Intervals::new(&g, 2, c).unwrap();
        let z = Z::ZERO;
        let (target, j, d) = prog.dispatch(0, n - 1, &z).unwrap();
        assert_eq!(prog.undo(0, target, &j, d), Some((n - 1, Z::ZERO)));
        let send = median(
            || {
                for _ in 0..1000 {
                    black_box(prog.dispatch(0, n - 1, black_box(&z)).unwrap());
                }
            },
            1000,
        );
        let undo = median(
            || {
                for _ in 0..1000 {
                    black_box(prog.undo(0, target, black_box(&j), d).unwrap());
                }
            },
            1000,
        );
        println!("{n},{states},{live},{size},{build},{send},{undo}");
    }
}
