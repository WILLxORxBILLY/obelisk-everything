//! Independent exact arithmetic for six-bin PairFold. No .obl output is consulted.
//! Rows and columns count ordered bins from zero. A cut k is just before bin k.
use std::collections::{BTreeMap, BTreeSet};
type Z = i64;
type T = [Z; 21];
type H = [Z; 10];
type Matrix = Vec<Vec<Z>>;
const Q: Z = 24;
const CUTS: [(usize, usize); 10] = [
    (1, 2),
    (1, 3),
    (1, 4),
    (1, 5),
    (2, 3),
    (2, 4),
    (2, 5),
    (3, 4),
    (3, 5),
    (4, 5),
];
const SCHEDULE: [usize; 4] = [3, 2, 3, 2];

fn ix(i: usize, j: usize) -> usize {
    assert!(i <= j && j < 6);
    i * (13 - i) / 2 + (j - i)
}
fn tab(f: impl Fn(usize, usize) -> Z) -> T {
    let mut x = [0; 21];
    for i in 0..6 {
        for j in i..6 {
            x[ix(i, j)] = f(i, j);
        }
    }
    x
}
fn delta(x: T, y: T) -> T {
    std::array::from_fn(|i| x[i] - y[i])
}
fn tick(x: T) -> T {
    // Unit numerator at tick d is 1/(Q*4^d). This implements 4 I + sealedL.
    let temp = |i, j| x[ix(i, j)] * if i == j { 2 } else { 1 };
    tab(|i, j| {
        let mut y = 4 * x[ix(i, j)];
        let here = temp(i, j);
        if i > 0 {
            y += temp(i - 1, j) - here
        }
        if i < j {
            y += temp(i + 1, j) - here;
            y += temp(i, j - 1) - here
        }
        if j < 5 {
            y += temp(i, j + 1) - here
        }
        y
    })
}
fn prefix(x: T, a: usize, b: usize) -> Z {
    let mut v = 0;
    for j in 0..b {
        for i in 0..a.min(j + 1) {
            v += x[ix(i, j)]
        }
    }
    v
}
fn margins(x: T) -> ([Z; 6], [Z; 6]) {
    let mut r = [0; 6];
    let mut c = [0; 6];
    for i in 0..6 {
        for j in i..6 {
            r[i] += x[ix(i, j)];
            c[j] += x[ix(i, j)];
        }
    }
    (r, c)
}
fn read(mut x: T) -> (H, T) {
    assert!(x.iter().all(|&v| v >= 0));
    assert_eq!(x.iter().sum::<Z>(), Q);
    let mut y = [0; 10];
    let mut k = 0;
    let mut total = Q;
    for w in SCHEDULE {
        x = tick(x);
        total *= 4;
        assert!(x.iter().all(|&v| v >= 0));
        assert_eq!(x.iter().sum::<Z>(), total);
        for i in 1..=w {
            y[k] = prefix(x, i, i);
            k += 1
        }
    }
    (y, x)
}
fn rectangle(a: usize, b: usize) -> T {
    tab(|i, j| (Z::from(i + 1 == a) - Z::from(i == a)) * (Z::from(j + 1 == b) - Z::from(j == b)))
}
fn expand(base: T, u: H) -> T {
    let mut x = base;
    for ((a, b), v) in CUTS.into_iter().zip(u) {
        for (r, d) in x.iter_mut().zip(rectangle(a, b)) {
            *r += v * d
        }
    }
    x
}
fn observation_matrix() -> Matrix {
    let mut m = vec![vec![0; 10]; 10];
    for (j, (a, b)) in CUTS.into_iter().enumerate() {
        let mut x = rectangle(a, b);
        let mut u = [[0; 7]; 7];
        u[a][b] = 1;
        u[b][a] = 1;
        let mut k = 0;
        for w in SCHEDULE {
            x = tick(x);
            let old = u;
            for i in 1..=5 {
                for p in 1..=5 {
                    u[i][p] = old[i - 1][p] + old[i + 1][p] + old[i][p - 1] + old[i][p + 1];
                    // Lift is represented doubled, including when a cut is on the diagonal.
                    assert_eq!(u[i][p], prefix(x, i, p) + prefix(x, p, i));
                }
            }
            for i in 1..=w {
                m[k][j] = prefix(x, i, i);
                k += 1
            }
        }
    }
    m
}

fn gcd(mut a: i128, mut b: i128) -> i128 {
    while b != 0 {
        (a, b) = (b, a % b)
    }
    a.abs()
}
struct Inverse {
    det: Z,
    den: Z,
    coeff: Matrix,
}
impl Inverse {
    // Fraction-free Gauss-Jordan on [matrix | I]. Verify both output and all divisions.
    fn new(matrix: &Matrix) -> Self {
        let n = matrix.len();
        let mut a: Vec<Vec<i128>> = matrix
            .iter()
            .enumerate()
            .map(|(i, row)| {
                assert_eq!(row.len(), n);
                row.iter()
                    .map(|&x| i128::from(x))
                    .chain((0..n).map(|j| i128::from(i == j)))
                    .collect()
            })
            .collect();
        let mut prev = 1;
        let mut sign = 1;
        for k in 0..n {
            let h = (k..n)
                .find(|&h| a[h][k] != 0)
                .expect("invertible certificate");
            if h != k {
                a.swap(h, k);
                sign = -sign
            }
            let pivot = a[k].clone();
            for (i, row) in a.iter_mut().enumerate() {
                if i == k {
                    continue;
                }
                let elim = row[k];
                for j in 0..2 * n {
                    let num = row[j] * pivot[k] - elim * pivot[j];
                    assert_eq!(num % prev, 0);
                    row[j] = num / prev;
                }
            }
            prev = pivot[k];
        }
        let d = a
            .iter()
            .flat_map(|row| row[n..].iter())
            .fold(prev.abs(), |g, &v| gcd(g, v))
            * prev.signum();
        let den = Z::try_from(prev / d).unwrap();
        let coeff: Matrix = a
            .iter()
            .map(|row| {
                row[n..]
                    .iter()
                    .map(|&v| Z::try_from(v / d).unwrap())
                    .collect()
            })
            .collect();
        for i in 0..n {
            for j in 0..n {
                assert_eq!(
                    (0..n).map(|k| coeff[i][k] * matrix[k][j]).sum::<Z>(),
                    den * Z::from(i == j)
                );
            }
        }
        Self {
            det: Z::try_from(prev * sign).unwrap(),
            den,
            coeff,
        }
    }
    fn numerator<const N: usize>(&self, x: [Z; N]) -> [Z; N] {
        assert_eq!(self.coeff.len(), N);
        std::array::from_fn(|i| self.coeff[i].iter().zip(x).map(|(a, b)| a * b).sum())
    }
    fn apply<const N: usize>(&self, x: [Z; N]) -> [Z; N] {
        self.numerator(x).map(|v| {
            assert_eq!(v % self.den, 0);
            v / self.den
        })
    }
}
struct Decoder {
    base: T,
    public: H,
    inv: Inverse,
}
impl Decoder {
    fn new(m: &Matrix, base: T) -> Self {
        let public = read(base).0;
        let inv = Inverse::new(m);
        assert_eq!((inv.det, inv.den), (-12, 12));
        Self { base, public, inv }
    }
    fn decode(&self, y: H) -> (H, T) {
        let diff = std::array::from_fn(|i| y[i] - self.public[i]);
        let u = self.inv.apply(diff);
        (u, expand(self.base, u))
    }
    fn residue(&self, y: H, p: Z) -> H {
        let inv_den = (1..p).find(|k| (k * self.inv.den) % p == 1).unwrap();
        let residual: [Z; 10] =
            std::array::from_fn(|i| (y[i].rem_euclid(p) - self.public[i]).rem_euclid(p));
        let num = self.inv.numerator(residual);
        std::array::from_fn(|i| {
            let (a, b) = CUTS[i];
            let r = prefix(self.base, a, 6);
            let c = prefix(self.base, 6, b);
            let baseline = prefix(self.base, a, b);
            let lo = (r + c - Q).max(0) - baseline;
            let hi = r.min(c) - baseline;
            assert!(hi - lo < p);
            let u = lo + (inv_den * num[i] - lo).rem_euclid(p);
            assert!(u <= hi);
            u
        })
    }
    fn binary(&self, y: H) -> H {
        let d: H = std::array::from_fn(|i| {
            (y[i] - self.public[i]).rem_euclid(if i == 9 { 256 } else { 64 })
        });
        let [a, b, c, d0, e, f, g, h, k, l] = d;
        assert_eq!(l % 4, 0);
        [
            a,
            d0,
            f - 2 * a - 3 * b,
            k - d0 - 4 * e,
            b - a,
            e - 2 * d0,
            4 * a + 3 * b - 3 * c - 3 * f + g,
            a - b + c,
            4 * d0 - k + l / 4,
            -3 * a + 2 * f - g + 43 * h,
        ]
        .map(|x| (x + 32).rem_euclid(64) - 32)
    }
}

// Signed primitive generator. Its first nonzero diagonal entry is at p.
// Here n denotes the number of bins; all indices start at zero.
fn mode(n: usize, p: usize, i: usize, j: usize) -> Z {
    assert!(p < n / 2 && i <= j && j < n);
    let sign = if (i + p) % 2 == 0 { 1 } else { -1 };
    let val =
        Z::from(i + j == 2 * p) - Z::from(i + j == 2 * (n - 1 - p)) - Z::from(j - i == 2 * p + 1);
    sign * val * (1 + Z::from(i != j))
}
fn modes() -> [T; 3] {
    std::array::from_fn(|p| tab(|i, j| mode(6, p, i, j)))
}
fn check_general() {
    for n in 2..=64 {
        let mut seen = vec![false; n * n];
        for p in 0..n / 2 {
            let get = |i, j| mode(n, p, i, j);
            let temp = |i, j| get(i, j) * (1 + Z::from(i == j));
            let (mut pos, mut neg) = (0, 0);
            for i in 0..n {
                for j in i..n {
                    let w = get(i, j);
                    if w != 0 {
                        assert!(!seen[n * i + j]);
                        seen[n * i + j] = true;
                    }
                    pos += w.max(0);
                    neg += (-w).max(0);
                    let h = temp(i, j);
                    let mut a = 4 * w;
                    if i > 0 {
                        a += temp(i - 1, j) - h
                    }
                    if i < j {
                        a += temp(i + 1, j) + temp(i, j - 1) - 2 * h
                    }
                    if j + 1 < n {
                        a += temp(i, j + 1) - h
                    }
                    assert_eq!(a, 0);
                    if j <= p {
                        assert_eq!(w, Z::from(i == p));
                    }
                }
            }
            assert_eq!((pos, neg), (n as Z, n as Z));
        }
    }
}
fn capacities(x: T, k: T) -> (Z, Z) {
    let mut a = Z::MAX;
    let mut b = Z::MAX;
    for (u, v) in x.into_iter().zip(k) {
        if v > 0 {
            a = a.min(u.div_euclid(v))
        }
        if v < 0 {
            b = b.min(u.div_euclid(-v))
        }
    }
    (a, b)
}
fn code(x: T) -> (Z, Z) {
    let mut rank = 0;
    let mut size = 1;
    for k in modes() {
        let (a, b) = capacities(x, k);
        assert!(a >= 0 && b >= 0);
        rank += size * a;
        size *= a + b + 1;
    }
    assert!(rank < size && size <= 12);
    (rank, size)
}
fn projected(x: T, v: [Z; 3]) -> T {
    let mut t = [0; 21];
    let mut n = 0;
    for (i, a) in x.into_iter().enumerate() {
        if ![0, 6, 11].contains(&i) {
            t[n] = a;
            n += 1
        }
    }
    t[18..].copy_from_slice(&v);
    t
}
fn initial(x: T) -> [Z; 3] {
    std::array::from_fn(|i| prefix(x, i + 1, i + 1))
}
fn reverse_at(t: usize) -> Inverse {
    let mut f = vec![vec![0; 21]; 21];
    for j in 0..21 {
        let mut e = [0; 21];
        e[j] = 1;
        let col = projected((0..t).fold(e, |x, _| tick(x)), initial(e));
        for i in 0..21 {
            f[i][j] = col[i];
        }
    }
    Inverse::new(&f)
}
// Precondition: terminal is an attainable full tick-four table.
// No assumption is made on the external ticket.
fn restore(inv: &Inverse, terminal: T, mut ticket: Z) -> Option<T> {
    if ticket < 0 {
        return None;
    }
    let mut x = inv.apply(projected(terminal, [0; 3]));
    for k in modes() {
        let (a, b) = capacities(x, k);
        let width = a + b + 1;
        assert!(width >= 1);
        let change = ticket % width - a;
        ticket /= width;
        for j in 0..21 {
            x[j] += change * k[j];
        }
    }
    if ticket != 0 {
        return None;
    }
    assert!(x.iter().all(|&x| x >= 0));
    Some(x)
}
fn terminal_tests(inv: &Inverse) {
    let [a, b, c] = modes();
    let plus = a.map(|v| v.max(0));
    let mut x = plus;
    x[20] += 18;
    let z = delta(x, a);
    assert_eq!(read(z), read(x));
    assert_ne!(margins(z), margins(x));
    assert_eq!(code(z).0, 0);
    assert_eq!(code(x).0, 1);
    println!("Equal terminal and all positive times, different initial margins");
    println!("P {x:?}\nN {z:?}");
    assert_eq!(tick(z), tick(x));
    let positive_x = plus.map(|v| v + 1);
    let positive_z = delta(positive_x, a);
    for v in [positive_x, positive_z] {
        assert!(v.iter().all(|&e| e > 0));
        assert_eq!(v.iter().sum::<Z>(), 27);
    }
    assert_eq!(tick(positive_x), tick(positive_z));
    println!("Strictly positive collision at total 27 verified");
    let mut candidates = BTreeSet::new();
    for s in 0..=2 {
        for t in 0..=1 {
            for u in 0..=1 {
                let x = std::array::from_fn(|i| {
                    let mut x = 0;
                    for (v, l, d) in [(a[i], 2, s), (b[i], 1, t), (c[i], 1, u)] {
                        x += v.max(0) * d + (-v).max(0) * (l - d);
                    }
                    x
                });
                let (rank, size) = code(x);
                assert_eq!((rank, size), (s + 3 * t + 6 * u, 12));
                let (history, terminal) = read(x);
                candidates.insert((history, terminal));
                assert_eq!(restore(inv, terminal, rank), Some(x));
                assert_eq!(restore(inv, terminal, -1), None);
                for bad in 12..16 {
                    assert_eq!(restore(inv, terminal, bad), None);
                }
            }
        }
    }
    assert_eq!(candidates.len(), 1);
    println!("Sharp 12-cover has 1 positive-time history, 1 full terminal, 12 decoded inputs");
}

// Row k fills only columns k,...,5. Boundaries on remaining column sums prune choices.
fn enumerate(rows: [Z; 6], c: [Z; 6]) -> Vec<T> {
    fn fill(rows: &[Z; 6], mut c: [Z; 6], i: usize, j: usize, rem: Z, mut x: T, out: &mut Vec<T>) {
        if i == 0 {
            if c.iter().sum::<Z>() == rows[0] {
                x[..6].copy_from_slice(&c);
                out.push(x);
            }
            return;
        }
        if j == 5 {
            if c[5] >= rem {
                x[ix(i, 5)] = rem;
                c[5] -= rem;
                fill(rows, c, i - 1, i - 1, rows[i - 1], x, out);
            }
            return;
        }
        for v in 0..=c[j].min(rem) {
            x[ix(i, j)] = v;
            c[j] -= v;
            fill(rows, c, i, j + 1, rem - v, x, out);
            c[j] += v;
        }
    }
    let mut out = vec![];
    fill(&rows, c, 5, 5, rows[5], [0; 21], &mut out);
    out
}

fn summary(key: &str, counts: &BTreeMap<Vec<Z>, usize>) {
    let k = counts.len();
    let m = *counts.values().max().unwrap();
    println!(
        "{key:<18} {k:>7} {m:>7} {:>4}",
        usize::BITS - (m - 1).leading_zeros()
    );
}
fn class(name: &str, base: T, obs: &Matrix, inv: &Inverse) {
    let (rows, cols) = margins(base);
    let tables = enumerate(rows, cols);
    let d = Decoder::new(obs, base);
    let mut counts: Vec<BTreeMap<Vec<Z>, usize>> = vec![BTreeMap::new(); 18];
    let mut full = BTreeSet::new();
    let mut capacity = [0usize; 13];
    let mut sizes = [0; 10];
    for &x in &tables {
        assert_eq!(margins(x), (rows, cols));
        let (y, z) = read(x);
        let (u, got) = d.decode(y);
        assert_eq!(got, x);
        assert_eq!(u, d.residue(y, 13));
        assert_eq!(u, d.residue(y, 31));
        assert_eq!(u, d.binary(y));
        for ((a, b), v) in CUTS.into_iter().zip(u) {
            assert_eq!(prefix(x, a, b) - prefix(base, a, b), v);
        }
        for k in 0..10 {
            sizes[k] = sizes[k].max(y[k]);
        }
        assert_eq!(inv.apply(projected(z, initial(base))), x);
        let (rank, num) = code(x);
        capacity[num as usize] += 1;
        assert_eq!(restore(inv, z, rank), Some(x));
        assert_eq!(restore(inv, z, num), None);
        assert!(full.insert(z));
        let mut add = |i: usize, r: Vec<Z>| *counts[i].entry(r).or_default() += 1;
        add(0, vec![]);
        for (i, k) in [3, 5, 8, 10].into_iter().enumerate() {
            add(i + 1, y[..k].to_vec());
        }
        add(5, y[8..].to_vec());
        add(6, (1..=5).map(|i| prefix(z, i, i)).collect());
        add(7, z.to_vec());
        for j in 0..10 {
            add(
                8 + j,
                y.iter()
                    .enumerate()
                    .filter_map(|(k, &v)| (k != j).then_some(v))
                    .collect(),
            );
        }
    }
    let n = tables.len();
    assert_eq!(n, if name == "Base" { 25532 } else { 13 });
    assert_eq!(full.len(), n);
    println!("{name} margins {rows:?} | {cols:?}. Max raw numerators {sizes:?}");
    println!("Available            words max tie bits");
    for (k, h) in counts.iter().enumerate() {
        summary(
            &if k < 8 {
                [
                    "Margins alone",
                    "Through tick 1",
                    "Through tick 2",
                    "Through tick 3",
                    "All ten",
                    "Tick 4 two taps",
                    "Tick 4 profiles",
                    "Tick 4 table",
                ][k]
                    .to_string()
            } else {
                format!("Omit reading {}", k - 7)
            },
            h,
        );
    }
    println!("Unconditional fibre sizes at these inputs, bins 0 to 12 {capacity:?}");
}

fn main() {
    check_general();
    println!("Signed disjoint kernel generators checked on 2..64 bins");
    for k in modes() {
        assert_eq!(tick(k), [0; 21]);
        println!("K {k:?} | initial cuts {:?}", initial(k));
    }
    for i in 1..=4 {
        let inv = reverse_at(i);
        assert_eq!(inv.den, [0, 2, 24, 288, 3456][i]);
        let max = inv.coeff.iter().flatten().map(|v| v.abs()).max().unwrap();
        println!("Full terminal plus first three initial cuts at t={i} | absolute det {}, inverse denominator {}, max numerator {}",inv.det.abs(),inv.den,max);
    }
    let inv = reverse_at(4);
    terminal_tests(&inv);
    let m = observation_matrix();
    println!("Observation matrix");
    for v in &m {
        println!("{v:?}");
    }
    let even = [
        [9, 1, 4, 0],
        [20, 4, 16, 4],
        [15, 6, 24, 15],
        [4, 4, 16, 20],
        [0, 1, 4, 9],
    ];
    for (a, b) in CUTS {
        let e = (0..4).fold(rectangle(a, b), |x, _| tick(x));
        for i in 1..=5 {
            let v = [(1, 3), (1, 5), (2, 4), (3, 5)]
                .iter()
                .position(|&p| p == (a, b))
                .map_or(0, |k| even[i - 1][k]);
            assert_eq!(prefix(e, i, i), v);
            assert_eq!(prefix(e, i, 6), -v);
        }
    }
    let minor = [0, 1, 4]
        .map(|r| [0, 1, 3].map(|c| even[r][c]).to_vec())
        .to_vec();
    assert_eq!(Inverse::new(&minor).det, 108);
    println!("All tick-four endpoint coefficients verified, rank 3, minor 108");
    let mut base = [1; 21];
    base[20] += 3;
    let first = tab(|i, j| 12 * Z::from([(1, 2), (2, 3)].contains(&(i, j))));
    let second = tab(|i, j| 12 * Z::from([(1, 3), (2, 2)].contains(&(i, j))));
    let odd = expand(base, [0, 0, 0, 0, 0, 0, 0, 0, 0, 1]);
    for (label, x) in [("I", first), ("II", second), ("Base", base), ("U45", odd)] {
        let (y, z) = read(x);
        println!("{label:<5} observations {y:?} | terminal {z:?}");
    }
    let (y, z) = read(odd);
    let (y0, z0) = read(base);
    assert_eq!(margins(z), margins(z0));
    assert_ne!(z, z0);
    assert_eq!(
        std::array::from_fn::<_, 10, _>(|i| y[i] - y0[i]),
        [0, 0, 0, 0, 0, 0, 0, 3, 0, 0]
    );
    assert_eq!(margins(read(first).1), margins(read(second).1));
    assert_ne!(read(first).1, read(second).1);
    let v = expand([0; 21], [0, 0, 0, -4, 0, 1, 0, 0, 0, 0]);
    let w = tick(tick(tick(tick(v))));
    assert_ne!(w, [0; 21]);
    assert_eq!(margins(w), ([0; 6], [0; 6]));
    class("Base", base, &m, &inv);
    class("I and II", second, &m, &inv);
}
