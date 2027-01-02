use std::collections::{BTreeSet, HashSet};
fn b(x: u16, y: u16) -> u16 {
    let mut z = 0;
    for (i, j) in [
        (1, 2),
        (1, 4),
        (1, 16),
        (2, 8),
        (2, 32),
        (4, 8),
        (4, 64),
        (8, 128),
        (16, 32),
        (16, 64),
        (32, 128),
        (64, 128),
    ] {
        z ^= ((x & i != 0) && (y & j != 0)) as u16;
        z ^= ((y & i != 0) && (x & j != 0)) as u16;
    }
    z
}
fn q(x: u16) -> u16 {
    if x == 0 {
        return 0;
    }
    let low = x & x.wrapping_neg();
    1 ^ q(x ^ low) ^ b(low, x)
}
fn t(a: u16, x: u16) -> u16 {
    x ^ (a * b(a, x))
}
const PLUS: [u16; 8] = [106, 108, 120, 126, 131, 133, 145, 151];
const MINUS: [u16; 8] = [107, 109, 121, 127, 130, 132, 144, 150];
fn log(mut x: u16, w: &[u16]) -> usize {
    let mut s = b(x, 1);
    for &a in w {
        x = t(a, x);
        s = 2 * s + b(x, 1)
    }
    s as usize
}
fn check(w: &mut Vec<u16>, turns: &[u16]) {
    let mut d = [0i16; 64];
    for (x, y) in PLUS.into_iter().zip(MINUS) {
        d[log(x, w)] += 1;
        d[log(y, w)] -= 1
    }
    assert_eq!(d, [0; 64]);
    if w.len() < 5 {
        for &a in turns {
            w.push(a);
            check(w, turns);
            w.pop();
        }
    }
}
struct Game {
    flip: Vec<Vec<u128>>,
    hit: u128,
    no: HashSet<(u128, i32)>,
}
impl Game {
    fn feasible(&mut self, s: u128, bud: i32, w: i32) -> bool {
        if s.count_ones() == 1 {
            return true;
        }
        if bud < 0 || self.no.contains(&(s, bud)) {
            return false;
        }
        let taps = if w == 0 { bud + 1 } else { (bud + w) / (w + 1) };
        if u128::from(s.count_ones()) > (1u128 << taps) {
            return false;
        }
        let y = s & self.hit;
        if y != 0 && y != s {
            let rem = bud - i32::from(w > 0);
            if self.feasible(y, rem, w) && self.feasible(s ^ y, rem, w) {
                return true;
            }
            if w == 0 {
                self.no.insert((s, bud));
                return false;
            }
        }
        if bud >= w.max(1) {
            for a in 0..8 {
                let mut m = s;
                let mut p = 0;
                while m != 0 {
                    p |= self.flip[a][m.trailing_zeros() as usize];
                    m &= m - 1
                }
                if p != s && self.feasible(p, bud - w.max(1), w) {
                    return true;
                }
            }
        }
        self.no.insert((s, bud));
        false
    }
}
fn main() {
    let basis: Vec<u16> = (0..8).map(|j| 1 << j).collect();
    let actors: Vec<u16> = (1..256).filter(|x| q(*x) == 1).collect();
    let s = [24, 205, 242, 132, 96, 144, 72, 88, 152, 219];
    for x in 0..256u16 {
        let wt = s.iter().filter(|&&z| (x & z).count_ones() % 2 == 1).count();
        assert_eq!(wt % 4, 2 * q(x) as usize);
        for y in 0..256u16 {
            let hits = s
                .iter()
                .filter(|&&z| (x & z).count_ones() * (y & z).count_ones() % 2 == 1)
                .count();
            assert_eq!(hits % 2, b(x, y) as usize);
        }
    }
    let mut keys = BTreeSet::new();
    for &u in &actors {
        for &v in &actors {
            keys.insert((u ^ v, b(u, v) * v));
        }
    }
    assert_eq!(keys.len(), 6856);
    check(&mut vec![], &basis);
    for (k, law) in [PLUS, MINUS].iter().enumerate() {
        for &x in law {
            let r = log(x, &[8, 4, 64, 32, 4, 2]);
            assert_eq!((r ^ (r >> 4)) & 1, k);
        }
    }
    println!("Rust: all 37449 complete path histograms agree through five, six separates.");
    let flip = basis
        .iter()
        .map(|&a| {
            actors
                .iter()
                .map(|&u| 1u128 << actors.binary_search(&t(a, u)).unwrap())
                .collect()
        })
        .collect();
    let hit = actors
        .iter()
        .enumerate()
        .fold(0u128, |m, (i, x)| m | ((b(1, *x) as u128) << i));
    let mut g = Game {
        flip,
        hit,
        no: HashSet::new(),
    };
    for (w, k) in [(0, 11), (1, 18), (2, 30)] {
        g.no.clear();
        assert!(!g.feasible((1 << 120) - 1, k, w));
        println!("Rust: rejected budget {} with move code {}", k, w)
    }
}
