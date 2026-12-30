// Follow common suffixes directly, independently of the Python relation iteration.
fn agree(mut i: usize, mut j: usize, q: &[usize], tag: &[usize]) -> bool {
    let n = q.len();
    for _ in 0..=n * n {
        if tag[i] != 2 && tag[j] != 2 && tag[i] != tag[j] {
            return false;
        }
        if q[i] == n || q[j] == n {
            break;
        }
        (i, j) = (q[i], q[j]);
    }
    true
}
fn digits(mut a: usize, b: usize, n: usize) -> Vec<usize> {
    (0..n)
        .map(|_| {
            let x = a % b;
            a /= b;
            x
        })
        .collect()
}
fn census(n: usize) -> String {
    let mut all = 0;
    let mut non = 0;
    let mut gaps = 0;
    for t in 0..3usize.pow(n as u32) {
        let label = digits(t, 3, n);
        for w in 0..(n + 1).pow(n as u32) {
            let step = digits(w, n + 1, n);
            let r: Vec<bool> = (0..n * n)
                .map(|k| agree(k / n, k % n, &step, &label))
                .collect();
            let mut bad = false;
            let mut gap = false;
            all += 1;
            for i in 0..n {
                for j in 0..n {
                    if !r[i * n + j] {
                        if (0..n).any(|k| r[i * n + k] && r[k * n + j]) {
                            bad = true;
                        }
                        if step[i] < n && step[j] < n && r[step[i] * n + step[j]] {
                            gap = true;
                        }
                    }
                }
            }
            if bad {
                non += 1;
            } else if gap {
                gaps += 1;
            }
        }
    }
    format!("{n},{all},{non},{gaps}")
}
fn main() {
    for (n, r) in include_str!("../data/census.csv")
        .lines()
        .skip(1)
        .enumerate()
    {
        assert_eq!(census(n + 1), r);
    }
    println!("Rust common suffix census passed");
    for line in include_str!("../data/clocks.csv").lines().skip(1) {
        let a: Vec<usize> = line.split(',').map(|s| s.parse().unwrap()).collect();
        let (b, tap, t, n) = (a[0], a[1], a[2], a[3]);
        let mut signs = vec![vec![0i32; n]; t + 1];
        for x in 0..n {
            let mut y = x;
            for row in &mut signs {
                row[x] = if y % 2 == 0 { 1 } else { -1 };
                let bit = (0..b).filter(|k| (y & tap & (1 << k)) != 0).count() % 2;
                y = y / 2 + n / 2 * bit;
            }
        }
        assert_eq!(signs[0], signs[t]);
        for i in 0..t {
            assert_eq!(signs[i].iter().sum::<i32>(), 0);
            for j in 0..i {
                let gram: i32 = (0..n).map(|x| signs[i][x] * signs[j][x]).sum();
                assert_eq!(gram, 0);
            }
        }
    }
    println!("Rust all-pairs weighted Gram matrices through 255 dates passed");
    for m in (3..=11).step_by(2) {
        let mut count = 0;
        for w in 0u32..(1 << m) {
            let rotated = ((w << 1) & ((1 << m) - 1)) + (w >> (m - 1));
            let violations = m - (rotated ^ w).count_ones();
            assert_eq!(violations % 2, 1);
            if violations == 1 {
                count += 1;
            }
        }
        assert_eq!(count, 2 * m);
    }
    println!("Rust all odd cycle assignment lower bounds to eleven passed");
    // On a single permutation enumerate every emitted word, every four-atom
    // preparation, and every wait cycle by recursion. No LP or coloring used.
    for n in 1..=6 {
        let mut best = 0;
        let mut perm: Vec<usize> = (0..n).collect();
        fn visit(p: &mut [usize], start: usize, best: &mut usize) {
            if start < p.len() {
                for j in start..p.len() {
                    p.swap(j, start);
                    visit(p, start + 1, best);
                    p.swap(j, start);
                }
                return;
            }
            // Uniform four distinct initial atoms, each of the four answers
            // once. A narrow independent control for the first two lags.
            let n = p.len();
            let mut pos = vec![0usize; n];
            for mask in 0usize..(1 << n) {
                if mask.count_ones() != 4 {
                    continue;
                }
                for read in 1usize..(1 << n) {
                    for (i, v) in pos.iter_mut().enumerate() {
                        *v = i;
                    }
                    for d in 1..=3 {
                        let mut counts = [0; 4];
                        for i in 0..n {
                            pos[i] = p[pos[i]];
                            if mask & (1 << i) != 0 {
                                counts[2 * ((read >> i) & 1) + ((read >> pos[i]) & 1)] += 1;
                            }
                        }
                        if counts != [1; 4] {
                            break;
                        }
                        *best = (*best).max(d);
                    }
                    if *best == 3 {
                        return;
                    }
                }
            }
        }
        visit(&mut perm, 0, &mut best);
        assert_eq!(best, [0, 0, 0, 2, 2, 3][n - 1]);
    }
    println!("Rust anchored delays with four equiprobable atoms, sizes 1 through 6 passed");
}
