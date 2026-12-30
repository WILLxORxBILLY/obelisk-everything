// Independent integer audit. Use cut-normal determinants in the three free cells.
type V = [i128; 3];
fn dot(x: V, y: V) -> i128 {
    (0..3).map(|i| x[i] * y[i]).sum()
}
fn cross(x: V, y: V) -> V {
    [0, 1, 2].map(|i| x[(i + 1) % 3] * y[(i + 2) % 3] - x[(i + 2) % 3] * y[(i + 1) % 3])
}
fn q(s: &str) -> (i128, i128) {
    if s == "inf" {
        return (1, 0);
    }
    let mut a = s.split('/');
    (
        a.next().unwrap().parse().unwrap(),
        a.next().unwrap_or("1").parse().unwrap(),
    )
}
fn main() {
    let mut count = 0;
    let bits = b"UVZabcd";
    let cuts = [12, 10, 6, 1, 2, 4, 8].map(|g: i128| [0, 1, 2].map(|j| ((g >> j) & 1) - (g >> 3)));
    for line in include_str!("../data/menus.csv").lines().skip(1) {
        let f: Vec<_> = line.split(',').collect();
        let (p, d) = q(f[0]);
        let h: usize = f[1].parse().unwrap();
        let den = d * d;
        let mut w = vec![];
        for g in f[2].bytes() {
            let mut i = bits.iter().position(|&b| b == g).unwrap();
            for &m in &[den, p * d, p * p][..=h] {
                w.push(cuts[i].map(|v| m * v));
                i = [1, 2, 0, 3, 5, 6, 4][i]; // pull b->c->d->b
            }
        }
        let (a, b) = q(f[4]);
        let (s, t) = q(f[5]);
        let mut max_ok = false;
        let mut sum_ok = false;
        let objective = |x| den * cuts.iter().map(|&r| dot(r, x).abs()).max().unwrap();
        let mut full = false;
        for i in 0..w.len() {
            for j in 0..i {
                for k in 0..j {
                    let (u, v, z) = (w[i], w[j], w[k]);
                    let det = dot(u, cross(v, z)).abs();
                    if det == 0 {
                        continue;
                    }
                    full = true;
                    for l in [-1, 1] {
                        for r in [-1, 1] {
                            let x = [0, 1, 2]
                                .map(|i| cross(v, z)[i] + l * cross(z, u)[i] + r * cross(u, v)[i]);
                            if w.iter().any(|&n| dot(n, x).abs() > det) {
                                continue;
                            }
                            assert!(objective(x) * b <= det * a);
                            max_ok |= objective(x) * b == det * a;
                        }
                    }
                }
            }
        }
        for &u in &cuts {
            for &v in &cuts {
                let x = cross(u, v);
                if x == [0; 3] {
                    continue;
                }
                let cost: i128 = w.iter().map(|&n| dot(n, x).abs()).sum();
                assert!(objective(x) * t <= cost * s);
                sum_ok |= objective(x) * t == cost * s;
            }
        }
        assert_eq!(full, b != 0, "{}", line);
        assert_eq!(full, t != 0);
        assert!(!full || (max_ok && sum_ok));
        count += 1;
    }
    assert_eq!(count, 2667);
    println!("Rust verified rank, maximum and sum for {count} menus");
}
