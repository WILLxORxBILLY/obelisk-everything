//! Independent 64-lane execution of the literal physical gates, with explicit
//! taps on named locations. Only the compiled five-byte gate stream is input.
use std::{
    collections::{BTreeSet, HashSet},
    env, fs,
};
type Reg = [u64; 8];
const SZ: usize = 10383;
const ENTRY: usize = 93;
const CAP: usize = 7873;
fn b(x: u8, y: u8) -> bool {
    (0..3).fold(0, |s, i| {
        s ^ (((x >> (2 * i)) & (y >> (2 * i + 1))) ^ ((y >> (2 * i)) & (x >> (2 * i + 1))))
    }) & 1
        != 0
}
fn t(a: u8, x: u8) -> u8 {
    if b(a, x) {
        x ^ a
    } else {
        x
    }
}
fn y(x: u8) -> u8 {
    (0..6).map(|i| 1 << i).find(|v| b(x, *v)).unwrap_or(0)
}
fn wire(x: u8) -> u8 {
    128 | x << 6
}
fn packed(mut f: impl FnMut(usize) -> u8) -> Reg {
    let mut acc = [0; 8];
    for k in 0..64 {
        let x = f(k);
        for (j, a) in acc.iter_mut().enumerate() {
            *a |= u64::from(x >> j & 1) << k
        }
    }
    acc
}
fn read(w: Reg, l: usize) -> u8 {
    w.into_iter()
        .enumerate()
        .map(|(j, v)| ((v >> l & 1) as u8) << j)
        .sum()
}
#[derive(Clone, Copy)]
struct Op {
    dst: usize,
    src: usize,
    turn: bool,
}
fn decode(a: &[u8]) -> Option<Op> {
    if a.len() != 5 {
        return None;
    }
    let dst = u16::from_le_bytes([a[0], a[1]]) as usize;
    let src = u16::from_le_bytes([a[2], a[3]]) as usize;
    (a[4] < 2 && src < SZ && dst < SZ && dst != src).then_some(Op {
        dst,
        src,
        turn: a[4] == 1,
    })
}
fn issue(op: Op, mem: &mut [Reg]) -> u64 {
    let x = mem[op.src];
    let z = &mut mem[op.dst];
    let fire = if op.turn {
        let mut hit = 0;
        for i in 0..8 {
            hit ^= x[i] & z[i ^ 1];
        }
        hit
    } else {
        !0
    };
    for i in 0..8 {
        z[i] ^= fire & x[i]
    }
    fire
}
#[derive(Clone, Copy)]
struct Input {
    a: u8,
    d: u8,
    lane: u8,
    bits: u64,
    packet: u128,
    x: u8,
}
impl Input {
    fn addr(self) -> u8 {
        t(self.d, t(self.a, self.x))
    }
    fn bit(self, j: u8) -> u8 {
        if j == 0 {
            0
        } else {
            (self.bits >> (j - 1) & 1) as u8
        }
    }
    fn tag(self, j: u8) -> u8 {
        j | self.bit(j) << 6
    }
    fn next(self, j: u8) -> u8 {
        if self.bit(j) == 0 {
            j
        } else {
            j ^ y(j)
        }
    }
    fn receipt(self) -> u8 {
        let j = self.addr();
        self.tag(j) | if j != 0 { self.lane << 7 } else { 0 }
    }
}
fn vectors(batch: usize) -> [Input; 64] {
    std::array::from_fn(|i| {
        let mut w = 0xd61a_0a37_f1c8_ca9fu64.rotate_left((batch + i) as u32) >> 1;
        if (w & 127).count_ones() & 1 == 0 {
            w ^= 1
        };
        let lane = ((batch ^ i) & 1) as u8;
        let mut v = Input {
            a: batch as u8,
            d: i as u8,
            lane,
            bits: w,
            packet: 11089,
            x: 15,
        };
        if batch == 64 {
            v.a = 0;
            v.d = 0;
            v.x = i as u8;
            v.packet = if i == 0 { (1 << 68) - 1 } else { i as u128 - 1 };
        }
        if batch == 65 {
            v.a = 1;
            v.d = if i & 16 == 0 { 20 } else { 4 };
            v.bits = 1 | ((i as u64 & 1) << 25);
            v.packet = 11089 + ((i >> 1) & 1) as u128;
            v.lane = (i >> 2 & 1) as u8;
        }
        v
    })
}
fn execute(batch: usize, prog: &[Op]) {
    let input = vectors(batch);
    let mut m = vec![[0; 8]; SZ];
    m[0] = packed(|_| 128);
    for (i, r) in m.iter_mut().enumerate().take(64).skip(1) {
        *r = packed(|k| input[k].tag(i as u8));
    }
    let mut boot = None;
    let mut count = 0;
    let mut changed = [0u64; 64];
    let mut port = 0;
    for (n, op) in prog.iter().copied().enumerate() {
        let step = n + 1;
        let fire = issue(op, &mut m);
        if op.dst < 64 {
            assert!(op.turn && op.dst > 0);
            if (207412..=212073).contains(&step) {
                assert_eq!(op.dst, port / 4 + 1);
                let owner = (port / 2 % 2) as u8;
                for (k, r) in input.iter().enumerate() {
                    let active = r.addr() == op.dst as u8 && r.lane == owner;
                    assert_eq!(fire >> k & 1, u64::from(active));
                    assert_eq!(
                        read(m[op.dst], k),
                        r.tag(op.dst as u8)
                            ^ if active && port % 2 == 0 {
                                y(r.addr())
                            } else {
                                0
                            }
                    )
                }
                port += 1;
            }
            changed[op.dst] ^= fire;
            count += 1;
        }
        match step {
            96 => {
                for (i, w) in [64, 192, 129, 2, 1, 2, 4, 8, 16, 32].iter().enumerate() {
                    assert_eq!(m[64 + i], packed(|_| *w));
                }
                assert!(m[74..].iter().all(|w| *w == [0; 8]));
                for i in 0..6 {
                    m[74 + i] = packed(|k| wire(input[k].a >> i & 1));
                    m[80 + i] = packed(|k| wire(input[k].d >> i & 1));
                }
                m[86] = packed(|k| wire(input[k].lane));
                m[ENTRY..CAP].fill(packed(|_| 128));
                for i in 0..68 {
                    m[ENTRY + i] = packed(|k| wire((input[k].packet >> i & 1) as u8));
                }
                boot = Some(m.clone())
            }
            206610 => {
                for i in 0..6 {
                    assert_eq!(m[ENTRY + 74 + i], packed(|k| wire(input[k].x >> i & 1)));
                }
            }
            424454 | 427936 | 427960 | 431441 => {
                let base = boot.as_ref().unwrap();
                assert_eq!(m[..87], base[..87]);
                assert_eq!(m[93..], base[93..]);
                for (k, v) in input.iter().enumerate() {
                    let j = v.addr();
                    let mut out = [
                        j,
                        v.receipt(),
                        v.bit(j) << 6,
                        j ^ y(j),
                        v.next(j),
                        v.bit(v.next(j)) << 6,
                    ];
                    let len = match step {
                        424454 => 2,
                        427936 => 4,
                        427960 => 5,
                        _ => 6,
                    };
                    out[len..].fill(0);
                    for (i, u) in out.iter().enumerate() {
                        assert_eq!(read(m[87 + i], k), *u);
                    }
                }
            }
            _ => {}
        }
    }
    assert_eq!(port, 252);
    assert_eq!(count, 2016);
    assert!(changed.iter().all(|v| *v == 0));
    assert_eq!(m, *boot.as_ref().unwrap());
    for rev in prog[..96].iter().rev() {
        issue(*rev, &mut m);
    }
    assert!(m[64..74].iter().all(|w| *w == [0; 8]));
}
fn geometry() {
    let mut routes = 0;
    for x in 1..=63 {
        let mut f = [0; 64];
        for a in 0..64 {
            for d in 0..64 {
                let j = t(d, t(a, x));
                assert_eq!(x, t(a, t(d, j)));
                f[j as usize] += 1;
                routes += 1;
            }
        }
        for j in 1..=63 {
            assert_eq!(
                f[j as usize],
                if x == j {
                    1056
                } else if b(x, j) {
                    80
                } else {
                    16
                }
            );
        }
    }
    let mut receipts = BTreeSet::from([0u8]);
    let mut endpoints = HashSet::new();
    for j in 1..=63 {
        let a = y(j);
        assert!(b(j, a) && b(a, j ^ a) && b(j, j ^ a));
        endpoints.insert((j.min(j ^ a), j.max(j ^ a)));
        for v in 0..4 {
            receipts.insert(j | (v << 6));
        }
    }
    assert_eq!(receipts.len(), 253);
    assert_eq!(endpoints.len(), 42);
    println!(
        "{routes} routed pairs across 63 entries, 253 receipt values, 42 unordered nominal outputs"
    );
    let fresh = |i: u8| ((i & (i >> 1) & 21).count_ones() & 1) == 0;
    let mut pairs = vec![];
    for a in 1..64 {
        for d in 1..64 {
            if fresh(a) && fresh(d) && b(a, d) {
                pairs.push((a, d));
            }
        }
    }
    assert_eq!(pairs.len(), 560);
    let mut hist = [0; 17];
    for &(u, v) in &pairs {
        for &(w, q) in &pairs {
            if !b(u ^ v, w ^ q) {
                continue;
            }
            let n = (1..64)
                .filter(|&s| b(s, u) && b(s ^ u, v) && b(s ^ u ^ v, w) && b(s ^ u ^ v ^ w, q))
                .count();
            if (u, v, w, q) == (1, 2, 1, 15) {
                assert_eq!(n, 0)
            }
            hist[n] += 1
        }
    }
    assert_eq!(hist[0], 6720);
    assert_eq!(hist[4], 120960);
    assert_eq!(hist[8], 6720);
    assert_eq!(hist.iter().sum::<i32>(), 134400);
    println!("Four-leaf start histogram {hist:?}");
}
fn main() {
    let raw = fs::read(env::args().nth(1).unwrap()).unwrap();
    assert!(
        decode(&[1, 0, 1, 0, 1]).is_none()
            && decode(&[0, 0, 255, 255, 1]).is_none()
            && decode(&[1, 0, 2, 0, 2]).is_none()
    );
    assert_eq!(raw.len(), 862786 * 5);
    let code = raw
        .chunks_exact(5)
        .map(|b| decode(b).unwrap())
        .collect::<Vec<_>>();
    let mut set = BTreeSet::new();
    let mut uses = 0;
    for (n, x) in code.iter().enumerate() {
        set.insert((x.src, x.dst));
        if (424454..431441).contains(&n) {
            assert!(!(74..87).contains(&x.src) && x.src != 88 && !(93..CAP).contains(&x.src));
        }
        if x.turn {
            uses += 1;
        }
    }
    assert_eq!(uses, 835068);
    assert_eq!(set.len(), 44812);
    geometry();
    for batch in 0..66 {
        execute(batch, &code)
    }
    println!("66 batches x 64 lanes passed every gate and complete undo, including all 4096 actor pairs for packet 11089");
}
