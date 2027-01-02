//! Signed representation kernel adapted from Blueprint 33 / rust/play.rs.
//! The extra ninth actor is the actual grade-3 opening. Output checks below are independent.
use std::{env, fs};
type P = [u64; 9];
const B: [usize; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
fn root(v: u8) -> P {
    std::array::from_fn(|i| if i < 8 && v >> i & 1 != 0 { !0 } else { 0 })
}
fn put(a: &mut P, i: usize, v: u8, s: u8) {
    for j in 0..8 {
        a[j] |= (((v >> j) & 1) as u64) << i;
    }
    a[8] |= (s as u64) << i;
}
fn bitrow(a: &mut P, i: usize, v: usize, bank: &[u8; 8]) {
    put(a, i, bank[v & 1], 0)
}
#[derive(Copy, Clone)]
struct Op {
    a: i16,
    b: usize,
    invert: bool,
}
#[inline(always)]
fn step(p: &mut [P], q: &[P; 9], op: Op, back: bool) -> u64 {
    let a = if op.a < 0 {
        q[(-1 - op.a) as usize]
    } else {
        p[op.a as usize]
    };
    let b = &mut p[op.b];
    let mut h = 0;
    let mut e = 0;
    for i in 0..8 {
        let mut row = B[i];
        e ^= a[i] & b[i];
        while row != 0 {
            let j = row.trailing_zeros() as usize;
            let c = a[i] & b[j];
            h ^= c;
            if i > j {
                e ^= c
            }
            row &= row - 1;
        }
    }
    for i in 0..8 {
        b[i] ^= h & a[i]
    }
    b[8] ^= h & (a[8] ^ e ^ if op.invert ^ back { !0 } else { 0 });
    h.count_ones() as u64
}
fn nums(s: &str) -> Vec<usize> {
    s.split(|c: char| !c.is_ascii_digit())
        .filter(|t| !t.is_empty())
        .map(|t| t.parse().unwrap())
        .collect()
}
fn arr(s: &str, n: &str) -> Vec<usize> {
    let v = s.split_once(&format!("\"{}\":[", n)).unwrap().1;
    nums(v.split_once(']').unwrap().0)
}
fn lin(m: &[usize], x: usize) -> usize {
    m.iter()
        .enumerate()
        .map(|(i, t)| (((t & x).count_ones() as usize) & 1) << i)
        .sum()
}
fn enc(k: usize, x: usize) -> usize {
    let mut j = 0;
    let mut h = 0;
    for col in 1usize..=k + 5 {
        if col.count_ones() > 1 && j < k {
            if x >> j & 1 == 1 {
                h ^= col;
            }
            j += 1;
        }
    }
    assert_eq!(j, k);
    x ^ (h << k)
}
fn fault(i: usize) -> usize {
    (1 << i) >> 1
}
fn channel(q: usize, v: usize, h: &[usize], send: &[usize]) -> usize {
    let x = q >> 8 & 7;
    let u = q ^ enc(15, enc(11, x << 8));
    assert_eq!(u & 1792, 0);
    let k = u & 255 | ((u >> 11) << 8);
    let r = lin(send, k | x << 17 | (v ^ x) << 20);
    assert_eq!(
        h.iter()
            .enumerate()
            .filter(|(j, _)| r >> j & 1 == 1)
            .fold(0, |a, (_, b)| a ^ b),
        0
    );
    r
}
fn main() {
    let base = env::args().nth(1).unwrap();
    let doc = fs::read_to_string(format!("{base}/generated/bridge.json")).unwrap();
    let live = arr(&doc, "live");
    let h = arr(&doc, "H");
    let send = arr(&doc, "send");
    let gn = fs::read_to_string(format!("{base}/generated/Correct.json")).unwrap();
    let outputs = arr(&gn, "outputs");
    let net: Vec<_> = gn
        .split_once("[")
        .unwrap()
        .1
        .split_once("]]")
        .unwrap()
        .0
        .split("],")
        .map(|t| {
            let ab = nums(t);
            assert_eq!(ab.len(), 2);
            (t.contains("change"), ab[0], ab[1])
        })
        .collect();
    assert_eq!((net.len(), outputs.len()), (259, 29));
    let mut seen = vec![0u64; 1 << 22];
    let mut used = 0usize;
    let mut raw = Vec::new();
    for label in live {
        for request in 0..8 {
            for a in 0..16 {
                for b in 0..21 {
                    raw.push(enc(15, enc(11, label | (request << 8)) ^ fault(a)) ^ fault(b));
                }
            }
        }
    }
    assert_eq!(raw.len(), 620928);
    // Exercise the actual Boolean receiver 29 cases per centre in parallel.
    let mut reg = vec![0u32; net.len() + 30];
    let mask = (1u32 << 29) - 1;
    reg[1] = mask;
    let synd: [u32; 5] = std::array::from_fn(|t| {
        h.iter()
            .enumerate()
            .map(|(j, w)| ((w >> t & 1) as u32) << (j + 1))
            .sum()
    });
    for &q in &raw {
        for v in 0..8 {
            let w = channel(q, v, &h, &send);
            for j in 0..29 {
                let t = w ^ fault(j);
                let f = 1u64 << (t & 63);
                assert_eq!(seen[t >> 6] & f, 0);
                seen[t >> 6] |= f;
                used += 1;
            }
            for j in 0..28 {
                reg[2 + j] = if w >> j & 1 == 1 { mask } else { 0 } ^ (1 << (j + 1));
            }
            for (i, &(p, j, k)) in net.iter().enumerate() {
                reg[30 + i] = if p { reg[j] & reg[k] } else { reg[j] ^ reg[k] };
            }
            let bottom = q | v << 20 | ((v != 0) as usize) << 28;
            for (j, &x) in outputs.iter().enumerate() {
                let want = if (23..28).contains(&j) {
                    synd[j - 23]
                } else if bottom >> j & 1 == 1 {
                    mask
                } else {
                    0
                };
                assert_eq!(reg[x], want);
            }
        }
    }
    assert_eq!(used, 620928 * 8 * 29);
    println!(
        "{} joint cases; {} distinct received words. 29 receiver outputs checked on each.",
        raw.len() * 8,
        used
    );
    for (key, basis) in [
        ("E", [1, 2, 4, 8, 16, 32, 64, 128]),
        ("U", [14, 13, 11, 7, 16, 32, 64, 128]),
    ] {
        let constants: [P; 9] =
            std::array::from_fn(|i| if i == 8 { root(3) } else { root(basis[i]) });
        let mut issued = 0;
        let mut checked = 0;
        for v in 1..8 {
            for link in [false, true] {
                let name = if link { "Join" } else { "Split" };
                let data = fs::read(format!("{base}/tapes/{key}{v}{name}.bin")).unwrap();
                let c: Vec<_> = data[..36]
                    .chunks_exact(4)
                    .map(|x| u32::from_le_bytes(x.try_into().unwrap()) as usize)
                    .collect();
                let n = c[0];
                let ops: Vec<_> = data[36..]
                    .chunks_exact(4)
                    .map(|x| {
                        let a = i16::from_le_bytes([x[0], x[1]]);
                        let r = u16::from_le_bytes([x[2], x[3]]);
                        let b = (r & 32767) as usize;
                        assert!(a >= -9 && a < n as i16 && b < n && a != b as i16);
                        Op {
                            a,
                            b,
                            invert: r >> 15 != 0,
                        }
                    })
                    .collect();
                assert_eq!(ops.len(), c[1..].iter().sum::<usize>());
                // Every original request rail value and every private replacement,
                // every single error, both nonblank and blank caller buffers.
                for j in 0..29 {
                    let mut start = vec![[0; 9]; n];
                    let mut expected = start.clone();
                    for i in 0..64 {
                        let mut y = raw[(i * 1031 + j * 13633 + v * 4093) % raw.len()];
                        let dx = (y >> 8 & 7) ^ (i & 7);
                        y ^= enc(15, enc(11, dx << 8));
                        let delta = if link { v } else { 0 };
                        let ans = y
                            | delta << 20
                            | if j > 0 { h[j - 1] << 23 } else { 0 }
                            | ((delta != 0) as usize) << 28;
                        let w = channel(y, delta, &h, &send) ^ fault(j);
                        for l in 0..n {
                            let a = match l {
                                0..20 => y >> l,
                                20..23 => i >> (l - 17),
                                51..79 => fault(j) >> (l - 51),
                                79..108 => (i + j + l) % 2,
                                _ => 0,
                            };
                            let b = a ^ match l {
                                23..51 => w >> (l - 23),
                                79..108 => ans >> (l - 79),
                                _ => 0,
                            };
                            bitrow(&mut start[l], i, a, &basis);
                            bitrow(&mut expected[l], i, b, &basis)
                        }
                    }
                    let mut p = start.clone();
                    for &op in &ops {
                        step(&mut p, &constants, op, false);
                    }
                    assert!(p == expected, "forward {key} {v} {name} {j}");
                    for &op in ops.iter().rev() {
                        step(&mut p, &constants, op, true);
                    }
                    assert!(p == start, "reverse");
                    issued += ops.len() * 128;
                    checked += 64;
                }
            }
        }
        println!("{key} {checked} signed round trips, {issued} issued turns including inverses, all slots checked.");
    }
}
