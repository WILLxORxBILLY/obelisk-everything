//! Independent bit slices in the actual eight coordinates. No gate simulation.
use std::fs;
const B: [u8; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
type V = [u64; 8];
fn code(z: u64, v: &[u8; 8]) -> V {
    std::array::from_fn(
        |i| if v[1] >> i & 1 != 0 { z } else { 0 } ^ if v[0] >> i & 1 != 0 { !z } else { 0 },
    )
}
fn root(x: u8) -> V {
    std::array::from_fn(|i| 0u64.wrapping_sub((x >> i & 1) as u64))
}
fn operation(r: &mut [V], a: i16, t: usize, f: &[V; 8]) -> u64 {
    assert!(t >= 2 && a != t as i16);
    let u = if a < 0 {
        f[(-1 - a) as usize]
    } else {
        r[a as usize]
    };
    let x = r[t];
    let mut z = 0;
    for i in 0..8 {
        let mut mask = B[i];
        let mut bit = 0;
        while mask > 0 {
            bit ^= x[mask.trailing_zeros() as usize];
            mask &= mask - 1
        }
        z ^= u[i] & bit
    }
    for i in 0..8 {
        r[t][i] ^= z & u[i]
    }
    z.count_ones() as u64
}
fn main() {
    let raw = fs::read("raw.bin").unwrap();
    let y: Vec<_> = raw
        .chunks_exact(8)
        .map(|r| u64::from_le_bytes(r.try_into().unwrap()))
        .collect();
    for (name, bank) in [
        ("E", [1u8, 2, 4, 8, 16, 32, 64, 128]),
        ("U", [14, 13, 11, 7, 16, 32, 64, 128]),
    ] {
        let f = bank.map(root);
        let b = fs::read(format!("generated/word{name}.bin")).unwrap();
        let n = u32::from_le_bytes(b[..4].try_into().unwrap()) as usize;
        let word: Vec<_> = b[4..]
            .chunks_exact(4)
            .map(|v| {
                (
                    i16::from_le_bytes([v[0], v[1]]),
                    u16::from_le_bytes([v[2], v[3]]) as usize,
                )
            })
            .collect();
        let mut hits = 0;
        let mut back = 0;
        for g in 0..128 {
            let mut x = vec![f[0]; n];
            x[1] = f[1];
            let mut z = x.clone();
            for i in 0..13 {
                let mut start = 0;
                let mut end = 0;
                for j in 0..64 {
                    let id = 64 * g + j;
                    let v = y[id];
                    let key = (v >> 48) & 1023;
                    let cmd = if v >> 47 & 1 == 0 {
                        id as u64 & 7
                    } else if v >> 63 != 0 {
                        ((v >> 58) & 31).trailing_zeros() as u64
                    } else {
                        5
                    };
                    start |= ((id as u64 >> i) & 1) << j;
                    end |= (((8 * key + cmd) >> i) & 1) << j;
                }
                x[2 + i] = code(start, &bank);
                z[2 + i] = code(end, &bank);
            }
            for i in 0..64 {
                let data = (0..64).fold(0u64, |v, j| v | ((y[g * 64 + j] >> i & 1) << j));
                let mask = 0xaaaa_aaaa_aaaa_aaaau64.rotate_left(i as u32);
                x[15 + i] = code(mask, &bank);
                z[15 + i] = code(data ^ mask, &bank);
            }
            let original = x.clone();
            for &(u, v) in &word {
                hits += operation(&mut x, u, v, &f);
            }
            assert!(x == z, "forward {g}");
            for &(u, v) in word.iter().rev() {
                back += operation(&mut x, u, v, &f);
            }
            assert!(x == original, "restoration {g}");
        }
        assert_eq!(back, hits);
        println!("{name} 8192 inputs, nonblank output buffer, slots {n}, forward turns {} effective {hits}, reverse effective {back}",word.len());
    }
}
