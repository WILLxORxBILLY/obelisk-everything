use std::collections::{HashMap, HashSet};
fn eta(x: u8, y: u8) -> bool {
    let mut f = 0u8;
    for (i, a) in [22u8, 41, 73, 134, 97, 146, 148, 104].iter().enumerate() {
        if x >> i & 1 != 0 {
            f ^= (1u8 << i) | (a & ((1u8 << i) - 1))
        }
    }
    (f & y).count_ones() % 2 == 1
}
fn b(x: u8, y: u8) -> bool {
    eta(x, y) ^ eta(y, x)
}
fn colour(v: u8) -> u8 {
    let (a, b, c, d) = (v & 1, (v >> 1) & 1, (v >> 2) & 1, (v >> 3) & 1);
    let (p, q, r) = (a & c, b & d, (a ^ b) & (c ^ d));
    (a ^ b ^ p ^ q ^ d) | ((b ^ r ^ p ^ c) << 1)
}
fn context(v: u8, w: [u8; 4]) -> u8 {
    w.iter()
        .enumerate()
        .fold(0, |s, (i, &z)| s | ((b(z, v) as u8) << i))
}
fn star(n: usize) {
    // Enumerate all placements of n literal requests, with one turn per command.
    let mut count = 0;
    for mut k in 0..n.pow(n as u32) {
        let mut cells = vec![1u8; n];
        let mut roles = vec![0; n];
        for r in &mut roles {
            *r = k % n;
            k /= n
        }
        let root = roles[0];
        cells[root] ^= 3;
        for &r in &roles[1..] {
            let hit = b(cells[root], cells[r]);
            assert_eq!(hit, root != r);
            if hit {
                cells[r] ^= cells[root]
            }
        }
        for &r in roles[1..].iter().rev() {
            if b(cells[root], cells[r]) {
                cells[r] ^= cells[root]
            }
        }
        cells[root] ^= 3;
        assert!(cells.iter().all(|&x| x == 1));
        count += 1;
    }
    println!("Star {count} assignments, exact centre membership and undo.");
}
fn main() {
    let hot: Vec<u8> = (0..=255).filter(|&x| eta(x, x)).collect();
    assert_eq!(hot.len(), 120);
    for w in [[40, 72, 9, 151], [96, 174, 15, 55]] {
        let mut f = HashMap::new();
        let mut g = HashMap::new();
        let mut lines = HashSet::new();
        let mut count = 0;
        let mut bad = 0;
        for &x in &hot {
            let i = context(x, w);
            assert!(i > 0);
            let h = colour(i);
            assert!((1..4).contains(&h));
            *f.entry(i).or_insert(0) += 1;
            *g.entry(h).or_insert(0) += 1;
            for &y in &hot {
                if !b(x, y) {
                    continue;
                }
                let j = context(y, w);
                let k = context(x ^ y, w);
                assert!(i != j && j != k && k != i && i ^ j == k);
                assert!(colour(i) != colour(j) || colour(j) != colour(k));
                bad += usize::from(colour(i) == colour(j));
                count += 1;
                let mut row = [i, j, k];
                row.sort();
                lines.insert(row);
            }
        }
        assert_eq!((count, bad, lines.len()), (6720, 1920, 35));
        assert!(
            f.len() == 15
                && g.len() == 3
                && f.values().all(|&z| z == 8)
                && g.values().all(|&z| z == 40)
        );
        println!("Basis {w:?}, all {count} ordered hits, {bad} same coarse colour, 35 lines, no monochrome triple");
    }
    // Hot clique on five actors produces the 15 edges of K6.
    for k in [[1, 2, 5, 34, 69], [14, 11, 32, 128, 10]] {
        let mut edges = Vec::new();
        let sub = [0, k[0], k[1], k[2], k[3], k[4]];
        let mut triangles = Vec::new();
        for i in 0..6 {
            for j in 0..i {
                let u = sub[i] ^ sub[j];
                assert!(eta(u, u));
                edges.push(u);
                for l in 0..j {
                    let v = sub[i] ^ sub[l];
                    assert!(b(u, v));
                    let index = |a: usize, b: usize| a * (a - 1) / 2 + b;
                    triangles.push((1 << index(i, j)) | (1 << index(i, l)) | (1 << index(j, l)));
                }
            }
        }
        assert_eq!(edges.iter().collect::<HashSet<_>>().len(), 15);
        for mask in 0..32768 {
            assert!(triangles.iter().any(|&t| mask & t == t || mask & t == 0))
        }
    }
    println!("Two K6 witnesses, all 32768 binary colourings per witness fail");
    star(6);
}
