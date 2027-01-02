// Independent cube reconstruction, direct first-instrument coefficients and all two-answer rows.
type I = i128;
fn b(a: u32, x: u32) -> u32 {
    (0u32..8)
        .map(|j| ((a >> j) & 1) * ((x >> (j ^ 1)) ^ (x >> (j ^ 2)) ^ (x >> (j ^ 4))))
        .sum::<u32>()
        & 1
}
fn q(x: u32) -> u32 {
    (x.count_ones() + (0..8).map(|i| b(x & (1 << i), x % (1 << i))).sum::<u32>()) % 2
}
fn t(a: u32, x: u32) -> u32 {
    x ^ (b(a, x) * a)
}
fn r(x: u32, y: u32) -> I {
    if x == y {
        40
    } else if b(x, y) == 0 {
        4
    } else {
        -5
    }
}
fn main() {
    let s: Vec<_> = (1..256).filter(|&x| q(x) == 0).collect();
    assert_eq!(s.len(), 135);
    let a = [[1i128, 1], [104, 119], [120, 105]];
    let d = [[3i128, 3], [53, 653], [619, 19]];
    let den = 5 * 189 * 9999i128;
    let mut count = 0;
    for &x in &s {
        for i in (0..8).map(|k| 1 << k) {
            assert_eq!(t(i, t(i, x)), x);
            for j in (0..8).map(|k| 1 << k) {
                if b(i, j) == 0 {
                    assert_eq!(t(i, t(j, x)), t(j, t(i, x)))
                } else {
                    assert_eq!(t(i, t(j, t(i, x))), t(j, t(i, t(j, x))))
                }
            }
        }
        for &y in &s {
            let v = s
                .iter()
                .map(|&j| {
                    let z = 50000 * (516 * I::from(j == y) - 1 - 3 * I::from(b(j, y))) - 7;
                    (9999 * r(x, j).pow(2) + 32) * z
                })
                .sum::<I>();
            assert_eq!(v, 43200000 * den * I::from(x == y));
        }
        for l in (1..256).filter(|&k| q(k) == 1) {
            let mut total = 0;
            for first in a {
                for k in 0..3 {
                    let sum = s
                        .iter()
                        .map(|&j| (128 + r(x, j).pow(2)) * d[k][1 - b(l, j) as usize])
                        .sum::<I>();
                    let joint = sum * first[1 - b(1, x) as usize];
                    assert_eq!(
                        joint,
                        5 * 4320 * 3 * first[1 - b(1, x) as usize] * a[k][1 - b(l, x) as usize]
                    );
                    total += joint;
                    count += 1;
                }
            }
            assert_eq!(total, 225 * 225 * 5 * 4320 * 3);
        }
    }
    assert_eq!(count, 145800);
    println!("Rust cube, inversion and {count} joint cells verified");
}
