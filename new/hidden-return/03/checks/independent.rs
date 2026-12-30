// Reconstruct visitor maps from the call table. Enumerate all physical ternary
// paths with integer masses, without using the Python probability recursion.
type Z = i128;
fn q(s: &str) -> (Z, Z) {
    let mut p = s.split('/');
    (
        p.next().unwrap().parse().unwrap(),
        p.next().unwrap_or("1").parse().unwrap(),
    )
}
fn number(s: &str) -> usize {
    s.parse().unwrap()
}
fn map(k: usize) -> [usize; 4] {
    [0, 1, 2, 3].map(|i| (k / (4usize.pow(3 - i))) % 4)
}
fn main() {
    let mut n = 0;
    for (k, s) in include_str!("../data/actuators.csv")
        .lines()
        .skip(1)
        .enumerate()
    {
        let a = map(k);
        let f: Vec<_> = s.split(',').collect();
        assert_eq!(f[0], a.iter().map(|i| i.to_string()).collect::<String>());
        let mut size = [1; 4];
        let mut price = 1;
        for (j, v) in f[4].split(' ').enumerate() {
            assert_eq!(number(v), size.iter().sum::<usize>());
            if j == 4 {
                break;
            }
            let mut d = size;
            for b in 0..2 {
                let mut t = [0usize; 4];
                for x in 0..4 {
                    let y = if x / 2 == b { x } else { a[x] };
                    t[y] += size[x];
                }
                for y in 0..4 {
                    d[y] = d[y].max(t[y]);
                    if j == 0 {
                        price = price.max(t[y]);
                    }
                }
            }
            size = d;
        }
        assert_eq!(price, number(f[3]));
        n += 1;
    }
    assert_eq!(n, 256);
    let mut tested = 0;
    for line in include_str!("../data/receipts.csv").lines().skip(1) {
        let f: Vec<_> = line.split(',').collect();
        let (num, den) = q(f[0]);
        let t = number(f[1]);
        let mut best = [Z::MAX; 6];
        for i in 0..256 {
            let a = map(i);
            let mut diff = [[0i128; 32]; 6];
            for mut w in 0..3usize.pow(t as u32) {
                let word = w;
                for first in 0..2 {
                    w = word;
                    let mut x = 2 * first;
                    let mut p = if first == 0 { 1 } else { -1 };
                    let (mut success, mut hit, mut call) = (0, 0, 0);
                    for _ in 0..t {
                        let d = w % 3;
                        w /= 3;
                        p *= if d == 0 { den - 2 * num } else { num };
                        if d != 0 {
                            hit = 1
                        }
                        let old = x;
                        if d == 2 {
                            x = a[x];
                            call ^= 1;
                        }
                        success = success * 2 + usize::from(d == 1 || old / 2 != x / 2);
                    }
                    for (b, r) in [
                        0,
                        success,
                        usize::from(success > 0),
                        hit,
                        first ^ (x / 2),
                        call,
                    ]
                    .iter()
                    .enumerate()
                    {
                        diff[b][2 * r + x / 2] += p;
                    }
                }
            }
            for j in 0..6 {
                best[j] = best[j].min(diff[j].iter().map(|v| v.abs()).sum::<Z>());
            }
            tested += 1;
        }
        for j in 0..6 {
            let (u, v) = q(f[2 + j]);
            assert_eq!(best[j] * v, 2 * den.pow(t as u32) * u);
        }
    }
    assert_eq!(tested, 3072);
    println!("Rust: {n} simultaneous loads, {tested} exact path tables over six receipt menus");
    // Propagate a 12-phase vector in the opposite indexing from the analytic recurrence.
    let mut p = [(0, 0); 12];
    for row in include_str!("../data/phase.csv").lines().skip(1) {
        let f: Vec<_> = row.split(',').collect();
        let a: Vec<Z> = f[1].split(' ').map(|x| x.parse().unwrap()).collect();
        p[number(f[0])] = (a[0], a[1]);
    }
    for i in 0..31 {
        assert_eq!(p[0] == (0, 0), i % 3 == 1);
        let old = p;
        for j in 0..12 {
            let (a, b) = old[j];
            let (c, d) = old[(j + 11) % 12];
            p[j] = (4 * a - 6 * b - 3 * c + 6 * d, 4 * b - 2 * a - 3 * d + 2 * c);
        }
    }
    println!("Rust: exact periodic cancellation through tick 30");
}
