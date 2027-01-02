//! Independent, 64 packets per word. Every elementary turn actually executes.
//! Context reference triples are only used on the tester side.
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
fn step(p: &mut [P], q: &[P; 8], op: Op, back: bool) -> u64 {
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
fn masks(file: &str) -> Vec<usize> {
    fs::read_to_string(file)
        .unwrap()
        .split(|c: char| !c.is_numeric())
        .filter(|s| !s.is_empty())
        .map(|s| s.parse().unwrap())
        .collect()
}
fn packed(k: usize, m: &[usize]) -> usize {
    let mut v = 0;
    for &a in m.iter().rev() {
        v = v * 2 + ((k & a).count_ones() as usize % 2)
    }
    (v & 255) ^ if v >= 768 { 128 } else { 0 }
}
fn encode(z: usize, h: &[usize]) -> usize {
    z | (h[..11]
        .iter()
        .enumerate()
        .filter(|(i, _)| z >> i & 1 == 1)
        .fold(0usize, |x, (_, v)| x ^ v)
        << 11)
}
fn main() {
    let p = env::args().nth(1).unwrap_or_else(|| "generated".into());
    let masks = masks(&format!("{p}/sender.json"));
    let y: Vec<_> = fs::read(format!("{p}/derived.bin"))
        .unwrap()
        .chunks_exact(8)
        .map(|v| u64::from_le_bytes(v.try_into().unwrap()))
        .collect();
    let mut raw = [None; 256];
    for k in 0..1024 {
        if (0..8).any(|r| y[8 * k + r] != (k as u64) << 48) {
            assert!(raw[packed(k, &masks)].replace(k).is_none())
        }
    }
    let h: Vec<_> = (1usize..16)
        .filter(|x| !x.is_power_of_two())
        .chain([1, 2, 4, 8])
        .collect();
    let mut received = vec![None; 32768];
    for z in 0..2048 {
        for e in 0..16 {
            let noise = (1 << e) >> 1;
            assert!(received[encode(z, &h) ^ noise]
                .replace((z, noise))
                .is_none());
        }
    }
    let ctx = fs::read(format!("{p}/reference.bin")).unwrap();
    assert_eq!(ctx.len(), 2 * 6 * 9);
    for (b, bank) in [
        [1u8, 2, 4, 8, 16, 32, 64, 128],
        [14, 13, 11, 7, 16, 32, 64, 128],
    ]
    .into_iter()
    .enumerate()
    {
        let tag = ["E", "U"][b];
        let code = fs::read(format!("{p}/program{tag}.bin")).unwrap();
        let head: Vec<_> = code[..36]
            .chunks_exact(4)
            .map(|v| u32::from_le_bytes(v.try_into().unwrap()) as usize)
            .collect();
        let n = head[0];
        let body = head[3..6].iter().sum::<usize>();
        let ops: Vec<_> = code[36..]
            .chunks_exact(4)
            .map(|v| {
                let a = i16::from_le_bytes([v[0], v[1]]);
                let w = u16::from_le_bytes([v[2], v[3]]);
                let t = (w & 32767) as usize;
                assert!(t < n && a >= -8 && a != t as i16 && (a as i32) < n as i32);
                Op {
                    a,
                    b: t,
                    invert: w >= 32768,
                }
            })
            .collect();
        assert_eq!(ops.len(), head[3..].iter().sum());
        let f = bank.map(root);
        let (mut links, mut context, mut measured, mut back) = (0, 0, 0, 0);
        for group in 0..512 {
            let mut v = vec![[0; 9]; n];
            let mut expect = v.clone();
            let mut index = [None; 64];
            for j in 0..64 {
                let r = 64 * group + j;
                let (z, noise) = received[r].unwrap();
                let mut reply = 0;
                let mut next = z;
                if let Some(k) = raw[z & 255] {
                    links += 1;
                    reply = y[8 * k + (z >> 8)];
                    let dest = ((reply >> 48) & 1023) as usize;
                    if reply >> 47 & 1 == 1 {
                        let cmd = if reply >> 63 == 1 {
                            ((reply >> 58) & 31).trailing_zeros() as usize
                        } else {
                            5
                        };
                        next = packed(dest, &masks) | (cmd << 8);
                    }
                    if next >> 8 < 6 {
                        index[j] = Some(next >> 8);
                        context += 1;
                    }
                }
                let output = encode(next, &h) ^ noise;
                assert_eq!(received[output], Some((next, noise)));
                for k in 0..15 {
                    bitrow(&mut v[k], j, r >> k, &bank);
                    bitrow(&mut expect[k], j, output >> k, &bank);
                }
                for k in 15..n - 5 {
                    let mut x = 0;
                    let mut y = 0;
                    if (30..94).contains(&k) {
                        x = (r + k) & 1;
                        y = x ^ ((reply >> (k - 30)) as usize & 1);
                    }
                    bitrow(&mut v[k], j, x, &bank);
                    bitrow(&mut expect[k], j, y, &bank);
                }
                for a in [&mut v, &mut expect] {
                    put(&mut a[n - 5], j, head[1] as u8, 0);
                    bitrow(&mut a[n - 4], j, head[2], &bank);
                    for i in 0..3 {
                        put(
                            &mut a[n - 3 + i],
                            j,
                            ctx[(6 * b + index[j].unwrap_or(0)) * 9 + i],
                            0,
                        );
                    }
                }
            }
            let start = v.clone();
            for &op in &ops[..body] {
                measured += step(&mut v, &f, op, false)
            }
            assert!(v == expect, "boundary {tag} {group}");
            for &op in &ops[body..] {
                measured += step(&mut v, &f, op, false)
            }
            assert!(v[..n - 5] == expect[..n - 5]);
            for (j, kind) in index.into_iter().enumerate() {
                if let Some(line) = kind {
                    for i in 0..3 {
                        let offset = (b * 6 + line) * 9;
                        for t in 0..8 {
                            assert_eq!(
                                (v[n - 3 + i][t] >> j) & 1,
                                ((ctx[offset + 3 + i] >> t) & 1) as u64
                            );
                        }
                        assert_eq!((v[n - 3 + i][8] >> j) & 1, ctx[offset + 6 + i] as u64);
                    }
                }
            }
            for &op in ops.iter().rev() {
                back += step(&mut v, &f, op, true)
            }
            assert!(v == start, "restore {tag} {group}");
        }
        assert_eq!(links, 29568);
        assert_eq!(context, 22176);
        assert_eq!(measured, back);
        println!("{tag} 32768 packet restores with nonblank buffers, {links} radius-one live, {context} signed context consultations. Issued {} each direction, effective {measured} across full panel each direction.",ops.len());
    }
}
