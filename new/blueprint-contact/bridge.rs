//! Typed-to-literal translation, standard adjacent-pair chart, rank six.
//! rustc --edition=2021 -O -C overflow-checks=yes bridge.rs -o /tmp/obl-bridge
//! /tmp/obl-bridge >bridge.csv
//! All addresses, including zero, occur as candidate starts. A first hit
//! automatically excludes zero. Counts distinguish ordered bracketings.

const R: usize = 6;
const U: usize = 1 << R;
const N: usize = 5; // cherries, two fresh leaves each
type Count = u128;
type Terms = [Count; N + 1];
type Histogram = [Terms; R + 1];

fn q(x: usize) -> bool {
    (x & (x >> 1) & 0b010101).count_ones() % 2 != 0
}
fn hits(x: usize, y: usize) -> bool {
    q(x ^ y) ^ q(x) ^ q(y)
}

// The marked transvections preserve Q, hence B. They are linear and
// invertible, so they permute d-subspaces. Verify the two orbits directly.
fn orbit(s: usize) -> Count {
    let mut seen = [false; U];
    seen[s] = true;
    let mut todo = vec![s];
    while let Some(x) = todo.pop() {
        for a in (1..U).filter(|&a| q(a) && hits(a, x)) {
            let y = x ^ a;
            if !seen[y] {
                seen[y] = true;
                todo.push(y);
            }
        }
    }
    for i in 0..U {
        assert_eq!(seen[i], i != 0 && q(i) == q(s));
    }
    seen.iter().filter(|&&v| v).count() as Count
}

// Binary Gaussian coefficient, by separating subspaces in a hyperplane.
fn gaussian(n: usize, k: usize) -> Count {
    if k == 0 || k == n {
        1
    } else {
        gaussian(n - 1, k) + (gaussian(n - 1, k - 1) << (n - k))
    }
}

// Enumerate each subspace once via its reduced row echelon basis.
fn subspaces(mut visit: impl FnMut(usize, &[usize])) {
    let mut counts = [0; R + 1];
    for pivots in 0usize..U {
        let mut row = Vec::new();
        let mut free = Vec::new();
        for p in 0..R {
            if pivots >> p & 1 == 0 {
                continue;
            }
            for j in p + 1..R {
                if pivots >> j & 1 == 0 {
                    free.push((row.len(), j));
                }
            }
            row.push(1 << p);
        }
        for bits in 0usize..(1 << free.len()) {
            let mut basis = row.clone();
            for (j, &(i, col)) in free.iter().enumerate() {
                basis[i] |= ((bits >> j) & 1) << col;
            }
            let mut w = vec![0];
            for v in basis {
                for j in 0..w.len() {
                    w.push(v ^ w[j]);
                }
            }
            counts[row.len()] += 1;
            visit(row.len(), &w);
        }
    }
    for (d, &num) in counts.iter().enumerate() {
        assert_eq!(num, gaussian(R, d));
    }
    eprintln!("subspaces by dimension {counts:?}");
}

// T_n(u,v) counts marked trees starting at u and ending at v, with
// every displacement in W. All visited ports lie in s+W. A marked
// root flips no chart bit along the literal walk, a fresh leaf flips
// it once. For legal children the root hit is exactly B(u,v)=1.
// Indeed B(u+y,y+v) = B(u,y)+B(u,v)+B(y,v) = B(u,v).
fn coset(s: usize, w: &[usize]) -> Terms {
    let ports: Vec<_> = w.iter().map(|&x| s ^ x).collect();
    assert_eq!(ports[0], s);
    // Keep only the endpoint chart component containing the start.
    // A fresh middle port need not belong to this component.
    let p: Vec<_> = ports.iter().copied().filter(|&x| q(x) == q(s)).collect();
    let m = p.len();
    let mut t = vec![[0; N + 1]; m * m];
    let mut edges = Vec::new();
    for (i, &u) in p.iter().enumerate() {
        for (j, &v) in p.iter().enumerate() {
            if hits(u, v) {
                edges.push((i, j));
                t[i * m + j][1] = ports
                    .iter()
                    .filter(|&&y| q(y) != q(s) && hits(u, y) && hits(y, v))
                    .count() as Count;
            }
        }
    }
    for n in 2..=N {
        for &(i, j) in &edges {
            let mut sum = 0;
            for k in 0..m {
                for left in 1..n {
                    sum += t[i * m + k][left] * t[k * m + j][n - left];
                }
            }
            t[i * m + j][n] = sum;
        }
    }
    let mut row = [0; N + 1];
    for v in &t[..m] {
        for n in 1..=N {
            row[n] += v[n];
        }
    }
    row
}

// Independent tiny instance check. Directly generate fresh words, test
// B at each typed node and run the leaf obligations from all 64 starts.
// No coordinate orbit, coset recurrence or inversion is used here.
fn direct() -> Histogram {
    fn basis_rank(xs: &[usize]) -> usize {
        let mut pivots = [0; R];
        let mut rank = 0;
        for &x in xs {
            let mut v = x;
            for (i, pivot) in pivots.iter_mut().enumerate() {
                if v >> i & 1 == 0 {
                    continue;
                }
                if *pivot == 0 {
                    *pivot = v;
                    rank += 1;
                    break;
                }
                v ^= *pivot;
            }
        }
        rank
    }
    // Evaluate the adjacent form directly here.
    fn b(x: usize, y: usize) -> bool {
        let dual = ((x & 21) << 1) | ((x & 42) >> 1);
        (dual & y).count_ones() % 2 == 1
    }
    let fresh: Vec<_> = (1..U).filter(|&x| !q(x)).collect();
    let mut cherries = Vec::new();
    let mut all = [0; 3];
    let mut ok = [[0; N + 1]; R + 1];
    let mut check = |xs: &[usize]| {
        let n = xs.len() / 2;
        all[n] += 1;
        let starts = (0..U)
            .filter(|&s| {
                let mut p = s;
                xs.iter().all(|&x| {
                    let hit = b(x, p);
                    p ^= x;
                    hit
                })
            })
            .count();
        if starts != 0 {
            let rank = basis_rank(xs);
            assert_eq!(starts, 1 << (R - rank));
            ok[rank][n] += 1;
        }
    };
    for &x in &fresh {
        for &y in &fresh {
            if b(x, y) {
                cherries.push((x, y));
                check(&[x, y]);
            }
        }
    }
    for &(x, y) in &cherries {
        for &(z, w) in &cherries {
            if b(x ^ y, z ^ w) {
                check(&[x, y, z, w]);
            }
        }
    }
    assert_eq!(all, [0, 560, 134400]);
    ok
}

fn main() {
    let (zero, one) = (orbit(1), orbit(3));
    assert_eq!((zero, one), (35, 28));
    let mut pairs: Histogram = [[0; N + 1]; R + 1];
    subspaces(|d, w| {
        let a = coset(1, w);
        let b = coset(3, w);
        for n in 1..=N {
            pairs[d][n] += zero * a[n] + one * b[n];
        }
    });
    // A tree-start pair of actor rank j occurs once for every d-space
    // containing its span. Invert the resulting unit triangular system.
    for d in 0..=R {
        for j in 0..d {
            let multiplicity = gaussian(R - j, d - j);
            for n in 1..=N {
                pairs[d][n] = pairs[d][n].checked_sub(multiplicity * pairs[j][n]).unwrap();
            }
        }
    }
    let brute = direct();
    let mut per_root: Terms = [0; N + 1];
    per_root[1] = 20;
    println!("cherries,leaves,rank,starts_per_tree,admitted_trees,tree_start_pairs,typed_total");
    for n in 1..=N {
        if n > 1 {
            per_root[n] = (1..n).map(|i| 12 * per_root[i] * per_root[n - i]).sum();
        }
        let total = one * per_root[n];
        let mut admitted = 0;
        let mut starts = 0;
        for j in 0..=R {
            // Each leaf gives one affine equation in the initial port.
            // A consistent rank-j system has 2^(6-j) solutions.
            let k = 1 << (R - j);
            assert_eq!(pairs[j][n] % k, 0);
            let count = pairs[j][n] / k;
            if n <= 2 {
                assert_eq!(count, brute[j][n]);
            }
            if j < 2 || j > 2 * n {
                assert_eq!(count, 0);
                continue;
            }
            println!("{n},{},{j},{k},{count},{},{total}", 2 * n, pairs[j][n]);
            admitted += count;
            starts += pairs[j][n];
        }
        assert!(admitted <= total);
        eprintln!("n={n} admitted={admitted}/{total} pairs={starts}");
    }
    eprintln!("Direct enumeration through two cherries agrees at every rank.");
}
