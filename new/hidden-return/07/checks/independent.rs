// Integer replay of every emitted sign, including unused and failed wraps.
// This checker does not call the trigonometric or word generator.
use std::convert::TryInto;
use std::{env, fs};
fn u64le(b: &[u8]) -> i128 {
    u64::from_le_bytes(b.try_into().unwrap()) as i128
}
fn bit(word: u8, a: usize) -> i128 {
    2 * ((word >> a) & 1) as i128 - 1
}
fn main() {
    const N: usize = 5;
    let raw = fs::read(env::args().nth(1).unwrap()).unwrap();
    let den = u64le(&raw[..8]);
    let mut mass = 0;
    let mut first = [[0i128; 7]; N];
    let mut products = [[[[0i128; 7]; 7]; N]; N];
    let mut count = 0;
    for row in raw[8..].chunks(N + 8) {
        let w = u64le(&row[N..]);
        assert!(w > 0);
        mass += w;
        count += 1;
        for i in 0..N {
            let s = |a| bit(row[i], a);
            assert_eq!(2 * s(1) - s(2) + 2 * s(3), s(4) + s(5) + s(6));
            if i < N - 1 {
                assert_eq!(s(2), bit(row[i + 1], 1));
                assert_eq!(s(3), bit(row[i + 1], 2));
            }
            for a in 0..7 {
                first[i][a] += w * s(a);
                for j in 0..N {
                    for b in 0..7 {
                        products[i][j][a][b] += w * s(a) * bit(row[j], b);
                    }
                }
            }
        }
    }
    assert_eq!(mass, den);
    assert_eq!(first, [[0; 7]; N]);
    // Local Gram matrix in units of 1/768.
    let g = [
        [768, 60, 240, 60, 0, 0, 0],
        [60, 768, 279, -210, 279, 279, 279],
        [240, 279, 768, 279, 116, 116, 116],
        [60, -210, 279, 768, 279, 279, 279],
        [0, 279, 116, 279, 768, 116, 116],
        [0, 279, 116, 279, 116, 768, 116],
        [0, 279, 116, 279, 116, 116, 768],
    ];
    for i in 0..N {
        for a in 0..7 {
            for b in 0..7 {
                assert_eq!(products[i][i][a][b] * 768, g[a][b] * den);
            }
        }
    }
    for a in [2, 3] {
        let sum: i128 = (0..N).map(|i| products[i][(i + 1) % N][a][a - 1]).sum();
        assert_eq!((N as i128 * den - sum) * 40960, 2 * 3791 * N as i128 * den);
    }
    for i in 0..N {
        for j in 0..N {
            for b in 4..7 {
                assert_eq!(products[i][j][0][b], 0);
            }
            if j + 2 < N {
                let c = |k: usize| products[i][k][0][2];
                assert_eq!(2 * c(j) - c(j + 1) + 2 * c(j + 2), 0);
            }
        }
    }
    println!("Rust: {} weighted words, {} phase points, all margins, lag products and both seam errors checked",count,count*N);
    let (mut a, mut b) = (2i128, 1i128);
    for _ in 1..116 {
        assert_ne!(b % 2, 0);
        (a, b) = (b, b - 4 * a);
    }
    // Construct pair of complementary sign strings. Periodic echoes cancel.
    let (mut x, mut y) = (vec![1i32], vec![1i32]);
    for _ in 0..10 {
        let n = x.len();
        for j in 1..n {
            let ac = |z: &Vec<i32>| (0..n).map(|i| z[i] * z[(i + j) % n]).sum::<i32>();
            assert_eq!(ac(&x) + ac(&y), 0);
        }
        let mut plus = x.clone();
        plus.extend(&y);
        let mut minus = x;
        minus.extend(y.iter().map(|v| -v));
        x = plus;
        y = minus
    }
    println!("Rust: odd recurrence numerators through 116 and complementary clocks through 512");
}
