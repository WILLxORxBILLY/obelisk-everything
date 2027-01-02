use std::fs;
fn main() {
    let mut z = vec![0_i128];
    for _ in 0..22 {
        z = z
            .iter()
            .flat_map(|c| if *c == 0 { vec![0, 1] } else { vec![0] })
            .collect();
    }
    let l = [vec![0_i128], z].concat();
    let v: Vec<_> = l
        .iter()
        .flat_map(|c| if *c == 0 { vec![0, 0, 1] } else { vec![0, 1] })
        .collect();
    assert!(v.starts_with(&l));
    let q = |n: i128, j: i128| n * n - 3 * n * j + j * j;
    let mut seen = 0;
    for (i, x) in l.iter().enumerate() {
        let n = (i + 1) as i128;
        if *x == 1 {
            seen += 1;
            assert!(q(n, seen) > 0 && q(n - 1, seen) < 0);
            // Discount identity after clearing all denominators.
            for b in [64_i128, 1024] {
                let h = |i: i128| {
                    b * q(i, seen) * (b - 1) * (b - 1)
                        + (2 * i - 3 * seen) * b * (b - 1)
                        + b * (b + 1)
                };
                assert_eq!(b * h(n) - h(n + 1), b * (b - 1).pow(3) * q(n, seen));
            }
        }
    }
    let rows = fs::read_to_string("data/contacts.csv").unwrap();
    let mut last = vec![2_i128, 3];
    let mut count = 0;
    for r in rows.lines().skip(1).take(8) {
        let w: Vec<_> = r.split(',').collect();
        let n = w[1].parse::<usize>().unwrap();
        let x = w[2].parse::<i128>().unwrap();
        let (mut a, mut d, mut f, mut g) = (1_i128, 0, 0, 1);
        for c in l[1..n - 1].iter().rev() {
            if *c == 0 {
                a += f;
                d += g
            } else {
                f += a;
                g += d
            }
        }
        assert_eq!(a, g);
        assert_eq!(a * a - d * f, 1);
        assert_eq!(x, 3 * a + d + f);
        assert_eq!(w[4], (9 * x - a).to_string());
        assert_eq!(w[5], (16 * x).to_string());
        let s = last.len();
        if s >= 3 {
            assert_eq!(x, last[s - 1] * last[s - 2] - last[s - 3]);
        }
        last.push(x);
        count += 1;
    }
    println!("Rust: {} ordered switches at both discounts, {} independent palindrome products, fixed substitution.",seen,count);
}
