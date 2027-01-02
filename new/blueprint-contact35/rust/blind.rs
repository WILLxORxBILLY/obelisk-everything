//! Direct E-coordinate check of the synthesized one-sided challenge, independently signed.
#[allow(dead_code)]
#[path = "contact.rs"]
mod physics;
use physics::{b, turn, Word};
fn q(x: u8) -> bool {
    let row = [22, 41, 73, 134, 97, 146, 148, 104];
    let mut z = x.count_ones();
    for j in 0..8 {
        if (x >> j) & 1 == 1 {
            z += (x & row[j] & ((1 << j) - 1)).count_ones();
        }
    }
    z % 2 == 1
}
fn main() {
    let mut basis = [0u64; 37];
    for x in 0..=255u8 {
        if !q(x) {
            continue;
        }
        let mut row = 0u64;
        for j in 0..8 {
            for k in 0..=j {
                row = (row << 1) | ((x >> j) & (x >> k) & 1) as u64;
            }
        }
        while row != 0 {
            let d = 64 - row.leading_zeros() as usize;
            if basis[d] == 0 {
                basis[d] = row;
                break;
            }
            row ^= basis[d]
        }
    }
    assert_eq!(basis.iter().filter(|&&x| x != 0).count(), 36);
    let text = std::fs::read_to_string("generated/bases.txt").unwrap();
    assert_eq!(text.lines().count(), 2);
    for (bank, line) in ["E", "U"].into_iter().zip(text.lines()) {
        let v: Vec<u8> = line
            .split_whitespace()
            .map(|x| x.parse().unwrap())
            .collect();
        assert_eq!(v.len(), 8);
        for i in 0..8 {
            assert!(q(v[i]));
            for j in 0..8 {
                assert_eq!(b(v[i], v[j]), i ^ j == 1);
            }
        }
        let mut supported = [0; 16];
        for x in 0..=255u8 {
            for s in [false, true] {
                let init = Word(x, s);
                let mut z = init;
                let mut code = 0;
                for j in 0..8 {
                    z = turn(Word(v[j], false), z, false);
                    assert!(!b(z.0, z.0));
                    if j % 2 == 1 {
                        code |= (b(x, z.0) as usize) << (j / 2);
                    }
                }
                assert_eq!(code != 0, x != 0);
                assert_eq!(b(x, z.0), q(x));
                if !s {
                    supported[code] += 1
                }
                let mut y = z;
                for _ in 0..2 {
                    for &a in &v {
                        y = turn(Word(a, false), y, false)
                    }
                }
                assert_eq!(y.0, x);
                for mode in 0..=2 {
                    let mut y = z;
                    if mode != 0 && q(x) {
                        for _ in 0..2 {
                            let left = if mode == 1 { y } else { init };
                            y = turn(left, y, false);
                        }
                    }
                    for &a in v.iter().rev() {
                        y = turn(Word(a, false), y, true)
                    }
                    assert_eq!(y, Word(x, s ^ (mode == 2 && q(x))));
                }
            }
        }
        assert_eq!(supported.iter().sum::<i32>(), 256);
        assert_eq!(supported[0], 1);
        println!("{bank} charge restriction rank 36, 512 signed launches, eight-turn restoration and charged double-turn echo passed. Prefix populations {supported:?}");
    }
}
