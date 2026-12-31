//! Independent audit of the action classes, probe strategies and feedback fibres.
use std::collections::{HashMap, HashSet};
fn b(x: u8, y: u8) -> bool {
    let v = ((x & 21) << 1) | ((x & 42) >> 1);
    (y & v).count_ones() % 2 == 1
}
fn t(a: u8, x: u8) -> u8 {
    if b(x, a) {
        x ^ a
    } else {
        x
    }
}
fn main() {
    let mut classes = HashMap::new();
    let mut records = 0;
    for x in 1..64u8 {
        let mut maps = (0..64).map(|_| HashSet::new()).collect::<Vec<_>>();
        let k = x.trailing_zeros();
        for a in 0..64u8 {
            for c in 0..64u8 {
                let f = |y| t(c, t(a, y));
                let sign: [u8; 6] = std::array::from_fn(|i| f(1 << i));
                let j = f(x);
                let d = x ^ j;
                maps[j as usize].insert(sign);
                if x == 1 {
                    *classes.entry(sign).or_insert(0) += 1;
                }
                let q: [u8; 5] =
                    std::array::from_fn(|p| if p as u32 + 1 == k { 1 } else { 2 << p });
                let answers = q.map(f);
                for z in 0..64u8 {
                    let bit = (z >> k) & 1;
                    let v = z ^ (bit * x);
                    let mut r = bit * j;
                    for i in 1..6 {
                        let u = if i == k { v & 1 } else { (v >> i) & 1 };
                        if u != 0 {
                            r ^= answers[i as usize - 1];
                        }
                    }
                    assert_eq!(r, f(z));
                    records += 1;
                }
                if j != x && !b(j, x) {
                    let w = (1..64u8).find(|w| b(*w, d)).unwrap();
                    let s = w ^ f(w);
                    assert_eq!(a ^ c, d);
                    assert!(!b(a, c));
                    assert!(s == a || s == c);
                    for z in 0..64u8 {
                        assert_eq!(t(d ^ s, t(s, z)), f(z));
                    }
                } else if b(j, x) {
                    let h = if !b(x, a) {
                        a
                    } else if !b(x ^ a, c) {
                        t(d, c)
                    } else {
                        c
                    };
                    assert!(!b(x, h));
                    for z in 0..64u8 {
                        assert_eq!(t(d, t(h, z)), f(z));
                    }
                }
            }
        }
        for j in 1..64u8 {
            let n = maps[j as usize].len();
            assert_eq!(
                n,
                if x == j {
                    417
                } else if b(x, j) {
                    32
                } else {
                    8
                }
            );
        }
    }
    assert_eq!(classes.len(), 1681);
    for (k, n) in [(2, 1008), (3, 672), (64, 1)] {
        assert_eq!(classes.values().filter(|&&v| v == k).count(), n);
    }
    println!("1681 actions, ordered fibres 2 x 1008, 3 x 672, 64 x 1");
    println!("417/32/8 conditional actions verified for every endpoint pair");
    println!("{records} reconstructed images including zero");
    for flags in 0..8 {
        let f = |i| {
            if flags & (4 >> i) != 0 {
                [2, 2, 1][i]
            } else {
                i
            }
        };
        let mut w = [0, 1, 2];
        let mut prev = 0;
        for n in 1..=16 {
            w = w.map(f);
            let m = w
                .into_iter()
                .map(|v| w.iter().filter(|&&z| z == v).count())
                .max()
                .unwrap();
            if n > 2 {
                assert_eq!(m, prev);
            }
            assert_eq!(m == 1, flags == 0 || flags == 3);
            assert_eq!(m == 3, flags == 6 || flags == 5 && n >= 2);
            prev = m;
        }
    }
    println!("Eight private feedback policies, all positive-depth collisions stabilized by two");
}
