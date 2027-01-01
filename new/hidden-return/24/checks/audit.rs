use std::{collections::BTreeSet, fs};
fn main() {
    verify_price();
    let csv = fs::read_to_string("data/words.csv").unwrap();
    let mut rays = BTreeSet::new();
    for (idx, row) in csv.lines().skip(1).enumerate() {
        let (w, z) = row.split_once(',').unwrap();
        assert_eq!(
            format!("1{}", w.replace('A', "0").replace('B', "1")),
            format!("{:b}", idx + 1)
        );
        let vals: Vec<u64> = z.split(',').map(|u| u.parse().unwrap()).collect();
        // Independently postmultiply from the end of the transcript.
        let (mut a, mut b, mut c, mut d, mut p) = (1u64, 0u64, 0u64, 1u64, 0);
        for s in w.bytes().rev() {
            match s {
                b'A' => {
                    b += a;
                    d += c;
                }
                b'B' => {
                    a += b;
                    c += d;
                    p += 1;
                }
                _ => panic!(),
            }
        }
        assert_eq!(vals, [p, a, b, c, d]);
        assert_eq!(a * d, 1 + b * c);
        assert!(rays.insert((w.len(), a, c)));
        for s in w.bytes().rev() {
            assert_eq!(a <= c, s == b'B');
            if a <= c {
                c -= a
            } else {
                a -= c
            }
        }
        assert_eq!((a, c), (1, 0))
    }
    assert_eq!(rays.len(), 32767);
    println!(
        "Rust right multiplication + decoding: {} distinct length/column pairs",
        rays.len()
    );
    // Recompute scaled enclosures to 6 decimals via a wholly integer comparison.
    // e^p / r^q < 1/rho iff z<1 and 1+z^2 > tr z. Fixed-point upper bound on z.
    let base = 10u128.pow(16);
    let mut ok = 0;
    for line in csv.lines().skip(2) {
        let mut it = line.split(',');
        let w = it.next().unwrap();
        let z = it.map(|x| x.parse::<u128>().unwrap()).collect::<Vec<_>>();
        let mut up = base;
        for s in w.bytes() {
            up = (up * if s == b'A' { 1000000 } else { 749327 }).div_ceil(1409247);
        }
        assert!(up < base && (z[1] + z[4]) * up * base < base * base + up * up || w.len() >= 3);
        if up < base && (z[1] + z[4]) * up * base < base * base + up * up {
            ok += 1;
        }
    }
    println!(
        "Coarse independent upper bound proves {ok}/32766 strict. Remaining need finer bounds."
    );
    assert!(ok < 32766 && ok > 32000)
}
// Infer the exact first 34 bits by testing k <= j(3-sqrt(5))/2.
// Apply each nested map directly to zero and infinity in homogeneous coordinates.
fn verify_price() {
    let floors: Vec<u128> = (0u128..=34)
        .map(|j| {
            (0..=j)
                .filter(|&k| (3 * j - 2 * k).pow(2) >= 5 * j * j)
                .max()
                .unwrap()
        })
        .collect();
    let ray = |dual: bool, infty: bool| {
        let (mut x, mut y) = if infty { (0u128, 1u128) } else { (1, 0) };
        for i in (0..34).rev() {
            let bit = floors[i + 1] - floors[i];
            let lower = if dual { i > 0 && bit == 0 } else { bit == 1 };
            if lower {
                y += x
            } else {
                x += y
            }
        }
        (x, y)
    };
    for side in [false, true] {
        let (a, b) = ray(false, side);
        let (c, d) = ray(true, side);
        let n = 1000000000000 * a * c;
        let d = 16 * (a * c + b * d);
        assert!(50717743441 * d < n && n < 50717743442 * d);
    }
    println!("Independent price interval 0.050717743441 .. 0.050717743442");
}
