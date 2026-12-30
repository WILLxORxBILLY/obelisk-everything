// Read the two factors without constructing their Cartesian product.
// Per-phase bitsets are little-endian. Agreement under the palette average
// determines all nine cells, including every zero, even on a return.
use std::io::{Cursor, Read};
use std::{env, fs};
fn small(c: &mut Cursor<Vec<u8>>) -> usize {
    let mut a = [0; 4];
    c.read_exact(&mut a).unwrap();
    u32::from_le_bytes(a) as usize
}
fn big(c: &mut Cursor<Vec<u8>>) -> u64 {
    let mut a = [0; 8];
    c.read_exact(&mut a).unwrap();
    u64::from_le_bytes(a)
}
fn check(dir: &str, name: &str) {
    let mut c = Cursor::new(fs::read(format!("{dir}/{name}.bin")).unwrap());
    let (n, p, h, m, l) = (
        small(&mut c),
        small(&mut c),
        small(&mut c),
        small(&mut c),
        small(&mut c),
    );
    assert_eq!(p, 4);
    assert_eq!(n % 64, 0);
    let w: Vec<u128> = (0..n).map(|_| big(&mut c) as u128).collect();
    let total: u128 = w.iter().sum();
    let uniform = w.iter().all(|&v| v == 1);
    let stride = n / 64;
    let pool: Vec<Vec<u64>> = (0..h)
        .map(|_| (0..3 * stride).map(|_| big(&mut c)).collect())
        .collect();
    for col in &pool {
        for k in 0..stride {
            let (x, y, z) = (col[k], col[k + stride], col[k + 2 * stride]);
            assert_eq!(x | y | z, !0);
            assert_eq!(x & y | x & z | y & z, 0);
        }
    }
    let names: Vec<Vec<usize>> = (0..m)
        .map(|_| (0..p).map(|_| small(&mut c)).collect())
        .collect();
    // Factor joining is valid only if all four shared names agree pointwise.
    for (a, row) in names.iter().enumerate().take(4) {
        for (i, &col) in row.iter().enumerate() {
            let label = if a < 3 { a } else { usize::from(i == 0) };
            assert!(pool[col][label * stride..(label + 1) * stride]
                .iter()
                .all(|&u| u == !0));
        }
    }
    let mut good = 0;
    let mut broken = 0;
    for _ in 0..l {
        let (x, y, lag, num, den) = (
            small(&mut c),
            small(&mut c),
            small(&mut c),
            small(&mut c) as u128,
            small(&mut c) as u128,
        );
        for i in 0..p {
            for j in 0..p {
                if lag != 2 && j != (i + lag) % p {
                    continue;
                }
                let mut agree = 0u128;
                let mut shifted = 0u128;
                for t in 0..p {
                    let a = &pool[names[x][(t + i) % p]];
                    let b = &pool[names[y][(t + j) % p]];
                    let mutant = &pool[names[y][(t + j + 1) % p]];
                    for k in 0..3 * stride {
                        let mass = |mut v: u64| {
                            if uniform {
                                return v.count_ones() as u128;
                            }
                            let mut z = 0;
                            while v != 0 {
                                z += w[64 * (k % stride) + v.trailing_zeros() as usize];
                                v &= v - 1;
                            }
                            z
                        };
                        agree += mass(a[k] & b[k]);
                        shifted += mass(a[k] & mutant[k]);
                    }
                }
                assert_eq!(agree * den, num * total * (p as u128));
                if shifted * den != agree * den {
                    broken += 1
                }
                good += 1;
            }
        }
    }
    assert_eq!(c.position() as usize, c.get_ref().len());
    assert!(broken > 0);
    println!("Rust {name}: {good} ordered tests, {broken} violations when undo advances the phase");
}
fn main() {
    let d = env::args().nth(1).unwrap();
    check(&d, "control");
    check(&d, "mark");
    for a in 0..=12i128 {
        let mut m = 1i128;
        for _ in 0..a {
            m *= 2;
        }
        let x = 4 * m * m;
        let y = 4 * m;
        let t = 4 * m * m * m;
        assert_eq!(m * m * y - 2 * m * x + t, 0);
    }
    for d in 1..=48i64 {
        for p in 0..=d {
            for a in 0..d {
                for b in 0..d {
                    let k = |x: i64| (x + p) % d;
                    assert_eq!(
                        i64::from(k(a) >= k(b)) - i64::from(a >= b),
                        (b + p) / d - (a + p) / d
                    );
                }
            }
        }
    }
    println!(
        "Rust: tangent contact through exponent 12 and all carry transitions through modulus 48"
    );
}
