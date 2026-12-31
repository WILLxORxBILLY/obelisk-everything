//! An independent bit-sliced interpreter of the two register instructions.
//! No use of generator assertions to choose or score an action.
use std::{collections::BTreeSet, env, fs};
type Col = [u64; 8];
const W: usize = 1836;
fn pack(f: impl Fn(usize) -> u8) -> Col {
    let mut x = [0; 8];
    for b in 0..64 {
        let v = f(b);
        for (k, w) in x.iter_mut().enumerate() {
            *w |= u64::from((v >> k) & 1) << b
        }
    }
    x
}
fn hit(a: u8, b: u8) -> bool {
    (a.rotate_left(4) & b).count_ones() % 2 == 1
}
fn positive(a: u8) -> bool {
    ((a >> 4) & a).count_ones() % 2 == 1
}
fn gf(a: u8, b: u8) -> u16 {
    let mut p = 0u16;
    for i in 0..6 {
        if (a >> i) & 1 == 1 {
            p ^= u16::from(b) << i
        }
    }
    for i in (6..11).rev() {
        if (p >> i) & 1 == 1 {
            p ^= 67 << (i - 6)
        }
    }
    p
}
#[derive(Debug, PartialEq, Eq, Clone, Copy)]
struct Op(usize, usize, u8);
fn apply(m: &mut [Col], op: Op) -> u64 {
    let Op(t, s, k) = op;
    let mut fire = u64::MAX;
    if k == 1 {
        fire = 0;
        for i in 0..8 {
            fire ^= m[t][i] & m[s][i ^ 4]
        }
    }
    for i in 0..8 {
        m[t][i] ^= fire & m[s][i]
    }
    fire
}
struct Input {
    a: u8,
    j: u8,
    r: [u8; 64],
}
impl Input {
    fn contact(&self, j: u8) -> u8 {
        if j != 0 && positive(self.a) && hit(self.a, self.r[j as usize]) {
            j
        } else {
            0
        }
    }
    fn code(&self, k: u8) -> u16 {
        if k == 0 {
            0
        } else {
            let y = self.a >> 4;
            gf(k, y) * 16 + u16::from(y)
        }
    }
    fn fields(&self) -> [u8; 23] {
        let k = self.contact(self.j);
        let b = (self.r[k as usize] >> 1) & 1;
        let n = k ^ b;
        let mut v = [0u8; 23];
        for i in 0..10 {
            v[i] = ((self.code(k) >> i) & 1) as u8;
            v[i + 13] = ((self.code(self.contact(n)) >> i) & 1) as u8;
        }
        v[10] = k;
        v[11] = b;
        v[12] = n;
        v
    }
}
fn execute(ops: &[Op], a: u8, kind: u8) {
    let input: [Input; 64] = std::array::from_fn(|b| {
        let mut r = [0; 64];
        for i in 1..64 {
            let h = (i * 73 + b * 11 + a as usize * 23) as u8;
            r[i] = match kind {
                0 | 1 => {
                    if hit(a, h) == (kind == 0) || a == 0 {
                        h
                    } else {
                        h ^ (1u8 << (a.rotate_left(4).trailing_zeros()))
                    }
                }
                _ => {
                    if i == 26 {
                        1 + 2 * (b as u8 & 1)
                    } else if i == 27 {
                        1
                    } else {
                        h
                    }
                }
            }
        }
        Input {
            r,
            a,
            j: if kind == 2 { 26 } else { b as u8 },
        }
    });
    let mut m = vec![[0; 8]; W];
    for i in 0..8 {
        m[i + 1][i] = !0
    }
    for i in 1..64 {
        m[i + 8] = pack(|b| input[b].r[i])
    }
    m[72] = pack(|b| input[b].a);
    m[73] = pack(|b| input[b].j);
    let boot = m.clone();
    let mut ready = vec![];
    let fields: Vec<_> = input.iter().map(Input::fields).collect();
    let mut target = 0;
    for (i, op) in ops.iter().enumerate() {
        let step = i + 1;
        let fire = apply(&mut m, *op);
        if step == 29 {
            ready = m.clone()
        }
        if (9..72).contains(&op.0) && step <= 28321 {
            assert_eq!(op.2, 1);
            let site = op.0 - 8;
            assert_eq!(site, target / 2 % 63 + 1);
            let mask = pack(|b| {
                let k = if target < 126 {
                    fields[b][10]
                } else {
                    input[b].contact(fields[b][12])
                };
                u8::from(k as usize == site)
            })[0];
            assert_eq!(fire, mask);
            assert_eq!(
                m[op.0],
                pack(|b| input[b].r[site]
                    ^ if target % 2 == 0 && (mask >> b) & 1 != 0 {
                        a
                    } else {
                        0
                    })
            );
            target += 1;
        }
        if let Some(n) = match step {
            9629 => Some(10),
            18721 => Some(13),
            28321 => Some(23),
            _ => None,
        } {
            let mut expected = ready.clone();
            for t in 0..n {
                expected[t + 74] = pack(|b| fields[b][t])
            }
            assert!(m == expected, "cut {step}");
            if step == 18721 {
                // An already computed nonzero successor can be left unused indefinitely.
                let held = m.clone();
                for op in ops[..step].iter().rev() {
                    apply(&mut m, *op);
                }
                assert!(m == boot);
                m = held;
            }
        }
    }
    assert_eq!(target, 252);
    assert!(m == boot);
}

fn main() {
    check_decoder();
    let bytes = fs::read(env::args().nth(1).expect("tape path")).unwrap();
    assert_eq!(bytes.len(), 56642 * 5);
    let ops: Vec<_> = bytes
        .chunks_exact(5)
        .map(|r| {
            let t = usize::from(u16::from_le_bytes([r[0], r[1]]));
            let s = usize::from(u16::from_le_bytes([r[2], r[3]]));
            assert!((9..W).contains(&t) && s < W && s != t && r[4] <= 1);
            Op(t, s, r[4])
        })
        .collect();
    assert_eq!(ops.iter().filter(|x| x.2 == 1).count(), 18236);
    assert_eq!(
        ops.iter()
            .map(|x| (x.0, x.1))
            .collect::<BTreeSet<_>>()
            .len(),
        4842
    );
    assert!(ops[..28321].iter().rev().eq(ops[28321..].iter()));
    for &Op(t, s, k) in &ops[9629..18721] {
        assert!(s != 72 && s != 73 && t >= 84);
        if t < 97 {
            assert!((84..=86).contains(&t) && k == 0)
        }
    }
    for seg in [&ops[29..9629], &ops[18721..28321]] {
        assert!(seg
            .iter()
            .filter(|x| x.0 < 97 && x.0 >= 74)
            .all(|x| x.2 == 0));
        assert_eq!(seg.iter().filter(|x| x.0 < 97 && x.0 >= 74).count(), 2040)
    }
    assert!(ops[18721..28321]
        .iter()
        .all(|x| x.1 != 73 && (!(74..86).contains(&x.1))));
    for a in 0..=255 {
        for kind in 0..2 {
            execute(&ops, a, kind)
        }
    }
    execute(&ops, 83, 2);
    println!("513 batches of 64 complete traces. Every input address, every actor, both comparison polarities when possible. All cuts, pulses and literal inverses passed.");
    println!("All 32832 prefix inverses also restore without issuing the follow block. Its static targets and sources exclude the original request and first receipt.");
}

fn check_decoder() {
    let bytes = fs::read(env::args().nth(2).expect("decoder path")).unwrap();
    assert_eq!(bytes.len(), 35479 * 5);
    let ops: Vec<_> = bytes
        .chunks_exact(5)
        .map(|r| {
            let t = usize::from(u16::from_le_bytes([r[0], r[1]]));
            let s = usize::from(u16::from_le_bytes([r[2], r[3]]));
            assert!(t >= 98 && (s < 2 || (76..98).contains(&s) || s == 420 || s >= 424));
            assert!(t != s && r[4] <= 1);
            Op(t, s, r[4])
        })
        .collect();
    let mut samples = vec![(0u8, 0u8, 0u8, 0u8)];
    for i in 1..64 {
        for v in 1..16 {
            samples.push((i, v, 0, 0));
            for j in i + 1..64 {
                for w in 1..16 {
                    samples.push((i, v, j, w));
                }
            }
        }
    }
    assert_eq!(samples.len(), 440371);
    for rows in samples.chunks(64) {
        let mut m = vec![[0; 8]; 1406];
        m[1][0] = !0;
        m[420][0] = !0;
        m[420][4] = !0;
        let mut out = [[0u64; 8]; 315];
        for (col, &(i, v, j, w)) in rows.iter().enumerate() {
            let mut p = v;
            let mut q = w;
            for (ptr, n) in [(76, 4), (80, 6), (86, 6), (92, 6)] {
                for h in 0..n {
                    m[ptr + h][0] |= u64::from((p ^ q) >> h & 1) << col;
                }
                p = gf(i, p) as u8;
                q = gf(j, q) as u8;
            }
            for (l, x) in [(i, v), (j, w)] {
                if l == 0 {
                    continue;
                }
                let ptr = (l as usize - 1) * 5;
                for k in 0..5 {
                    out[ptr + k][0] |= u64::from(((x * 2 + 1) >> k) & 1) << col;
                }
            }
        }
        let mut expected = m.clone();
        expected[98..413].copy_from_slice(&out);
        for &op in &ops {
            apply(&mut m, op);
        }
        assert!(m == expected);
    }
    println!("The 35479 decoder instructions recovered support and weights and cleared scratch on all 440371 promised vectors, including zero leading sums.");
}
