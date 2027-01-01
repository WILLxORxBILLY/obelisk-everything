// Independent BFS over every sub-menu, contrasted with the linear tests.
use std::collections::BTreeMap;
fn main() {
    for (n, rows, frame) in [
        (6, vec![36usize, 20, 11, 4, 2, 1], [1, 33, 38, 54]),
        (
            8,
            vec![22usize, 41, 73, 134, 97, 146, 148, 104],
            [3, 35, 36, 100],
        ),
    ] {
        let cap = |a: usize, b: usize| -> usize {
            (0..n)
                .filter(|i| (a >> i) & 1 != 0)
                .map(|i| (b & rows[i] & ((1 << i) - 1)).count_ones() as usize)
                .sum::<usize>()
                & 1
        };
        let hit = |x, y| cap(x, y) ^ cap(y, x);
        let mut z = vec![0usize];
        for v in 1..1 << n {
            if frame.iter().all(|&y| hit(v, y) == 0) && !z.contains(&v) {
                for j in 0..z.len() {
                    z.push(z[j] ^ v);
                }
            }
        }
        let size = z.len();
        assert_eq!(size, 1 << (n - 4));
        let mut hist = BTreeMap::new();
        for m in (1..1 << size).step_by(2) {
            let args: Vec<usize> = (1..size).filter(|i| (m >> i) & 1 != 0).collect();
            // count reached scalars and images by direct group products
            let mut seen = [false; 64];
            seen[0] = true;
            let mut q = vec![(0, 0)];
            let mut r = 0;
            while r < q.len() {
                let (a, h) = q[r];
                r += 1;
                for &i in &args {
                    let u = a ^ i;
                    let k = (h + cap(z[i], z[i]) + 2 * cap(z[i], z[a])) % 4;
                    if !seen[4 * u + k] {
                        seen[4 * u + k] = true;
                        q.push((u, k));
                    }
                }
            }
            // rank plus descent on generator data, including the central half-turn test
            let mut basis = vec![];
            let mut repr = BTreeMap::from([(0, 0)]);
            for &i in &args {
                if !repr.contains_key(&i) {
                    basis.push(i);
                    for (a, h) in repr.clone() {
                        repr.insert(a ^ i, (h + cap(z[i], z[i]) + 2 * cap(z[i], z[a])) % 4);
                    }
                }
            }
            let odd = args.iter().any(|&i| repr[&i] % 2 != cap(z[i], z[i]));
            let sign = args.iter().any(|&i| {
                repr[&i] != cap(z[i], z[i]) || args.iter().any(|&j| hit(z[i], z[j]) != 0)
            });
            let scale = if odd {
                4
            } else if sign {
                2
            } else {
                1
            };
            assert_eq!(seen[..4].iter().filter(|&&s| s).count(), scale);
            assert_eq!(r, scale << basis.len());
            *hist.entry((basis.len(), scale)).or_insert(0usize) += 1;
        }
        println!(
            "Rank {n}. {} menus by (dimension, scalar order): {hist:?}",
            hist.values().sum::<usize>()
        );
    }
}
