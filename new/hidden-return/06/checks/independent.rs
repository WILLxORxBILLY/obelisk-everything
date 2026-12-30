// Verify actual color partitions and the nine-cell law without the Python
// compiler, its counter values or its evaluation of logical expressions.
use std::convert::TryInto;
use std::{env, fs};
fn take(b: &mut &[u8]) -> u32 {
    let (a, r) = b.split_at(4);
    *b = r;
    u32::from_le_bytes(a.try_into().unwrap())
}
fn verify(file: &str, single: bool) {
    let data = fs::read(file).unwrap();
    let b = &mut &data[..];
    let n = take(b) as usize;
    let (patterns, phases, count, menus) = (take(b), take(b), take(b), take(b));
    assert_eq!(n % 64, 0);
    let words = n / 64;
    let mut pool = Vec::new();
    for _ in 0..patterns {
        let mut col = Vec::new();
        for _ in 0..words * 3 {
            let (a, r) = b.split_at(8);
            *b = r;
            col.push(u64::from_le_bytes(a.try_into().unwrap()));
        }
        for i in 0..words {
            let (x, y, z) = (col[i], col[words + i], col[2 * words + i]);
            assert_eq!(x | y | z, !0);
            assert_eq!((x & y) | (x & z) | (y & z), 0);
        }
        pool.push(col);
    }
    let mut pos = Vec::new();
    for _ in 0..phases {
        let len = take(b);
        pos.push((0..len).map(|_| take(b) as usize).collect::<Vec<_>>());
    }
    let mut pairs = Vec::new();
    let mut succ = vec![None; phases as usize];
    for _ in 0..count {
        let (i, m, w, q) = (take(b), take(b), take(b), take(b));
        pairs.push((i as usize, m as usize));
        let dest = [i as usize, w as usize, q as usize];
        assert_eq!(*succ[i as usize].get_or_insert(dest), dest);
    }
    let next: Vec<_> = succ.into_iter().map(Option::unwrap).collect();
    for a in 1..3 {
        let mut v: Vec<_> = next.iter().map(|r| r[a]).collect();
        v.sort();
        assert_eq!(v, (0..phases as usize).collect::<Vec<_>>());
    }
    let mut rules = Vec::new();
    for _ in 0..menus {
        let mut list = Vec::new();
        for _ in 0..take(b) {
            list.push((
                take(b) as usize,
                take(b) as usize,
                take(b) as usize,
                take(b),
                take(b),
            ));
        }
        rules.push(list);
    }
    assert!(b.is_empty());
    // Reconstruct reachable overlays independently. Python sorts JSON keys.
    let mut oracle = vec![];
    if single {
        let mut z = 0;
        oracle.push((0, 1));
        for _ in 0..phases {
            z = next[z][1];
            oracle.push((z, 0));
        }
    } else {
        let mut z = 0;
        oracle.push((0, 1));
        for _ in 0..5 {
            z = next[z][1];
            oracle.push((z, 2));
            let mut x = z;
            loop {
                x = next[x][2];
                oracle.push((x, 0));
                if x == z {
                    break;
                }
            }
        }
    }
    pairs.sort();
    oracle.sort();
    assert_eq!(pairs, oracle);
    let mut hits = 0;
    let mut offsets = 0;
    let mut rejected = 0;
    for (i, m) in pairs {
        for &(a, k, c, num, den) in &rules[m] {
            assert!(if single { k != 2 } else { k != 3 });
            let mut h = if k == 3 { i } else { next[i][k] };
            loop {
                let x = &pool[pos[i][a]];
                let y = &pool[pos[h][c]];
                let equal: u64 = x
                    .iter()
                    .zip(y)
                    .map(|(v, w)| (v & w).count_ones() as u64)
                    .sum();
                assert_eq!(equal * den as u64, n as u64 * num as u64);
                // Mutation: disturb only the second palette (an unfaithful undo).
                if i == h && num == den {
                    let wrong: u64 = (0..3 * words)
                        .map(|j| (x[j] & y[(j + words) % (3 * words)]).count_ones() as u64)
                        .sum();
                    assert_eq!(wrong, 0);
                    rejected += 1;
                }
                hits += 1;
                if k != 3 {
                    break;
                }
                offsets += 1;
                h = next[h][1];
                if h == i {
                    break;
                }
            }
        }
    }
    assert!(rejected > 0);
    assert_eq!(hits, if single { 251325 } else { 576121 });
    println!("{} patterns, {} overlays, {} comparisons ({} all-lag cells), {} second-palette mutations rejected",patterns,count,hits,offsets,rejected);
}
fn main() {
    for i in 0..3 {
        for j in 0..3 {
            let mut orbit = [[0; 3]; 3];
            for a in 0..3 {
                for b in 0..3 {
                    if a != b {
                        let pi = [a, b, 3 - a - b];
                        orbit[pi[i]][pi[j]] += 1;
                    }
                }
            }
            for x in 0..3 {
                for y in 0..3 {
                    assert_eq!(
                        orbit[x][y],
                        if x == y {
                            2 * (i == j) as i32
                        } else {
                            (i != j) as i32
                        }
                    );
                }
            }
        }
    }
    let dir = env::args().nth(1).unwrap();
    verify(&format!("{}/old.bin", dir), false);
    verify(&format!("{}/new.bin", dir), true);
}
