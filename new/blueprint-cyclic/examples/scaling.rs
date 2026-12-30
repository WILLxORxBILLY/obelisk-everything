use blueprint_cyclic::{fixtures::*, Intervals};
use num_bigint::BigInt as Z;
use std::{hint::black_box, time::Instant};
fn median<F: FnMut()>(mut f: F, n: u128) -> u128 {
    let mut times = [0; 7];
    for t in &mut times {
        let now = Instant::now();
        f();
        *t = now.elapsed().as_nanos() / n;
    }
    times.sort();
    times[3]
}
fn main() {
    println!("k,states,radix,least_max,least_bits,naive_rounds,lp_ns,exact_ns,dispatch_ns,undo_ns");
    for k in [2, 3, 4, 5, 6, 7, 8, 10, 12, 14, 16, 18, 20] {
        let g = slow(k);
        let lp = median(
            || {
                black_box(g.certify(2));
            },
            1,
        );
        let exact = median(
            || {
                black_box(g.least(2, 0));
            },
            1,
        );
        let (_, c, _) = g.least(2, 0);
        let c = c.unwrap();
        let bits = c.iter().map(|x| x.bits()).sum::<u64>();
        let x = Z::from((1u64 << k) + 1);
        assert_eq!(c[0], x);
        for j in 1..=k {
            assert_eq!(c[j + 1], &x - (1u64 << (k - j)))
        }
        let i = &c[k + 1] - 1u8;
        let lift = Intervals::new(&g, 2, c).unwrap();
        let (s, v, d) = lift.dispatch(0, k + 1, &i).unwrap();
        assert_eq!((s, &v, d), (0, &(&x - 1u8), 1));
        assert_eq!(lift.undo(0, s, &v, d), Some((k + 1, i.clone())));
        let send = median(
            || {
                for _ in 0..1000 {
                    black_box(lift.dispatch(0, k + 1, black_box(&i)).unwrap());
                }
            },
            1000,
        );
        let undo = median(
            || {
                for _ in 0..1000 {
                    black_box(lift.undo(0, s, black_box(&v), d).unwrap());
                }
            },
            1000,
        );
        let count = strict_scans(k);
        println!(
            "{k},{},2,{x},{bits},{count},{lp},{exact},{send},{undo}",
            g.n()
        );
    }
}
