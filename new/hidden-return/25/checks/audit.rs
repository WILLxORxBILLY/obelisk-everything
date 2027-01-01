use std::collections::BTreeMap;
use std::fs;
fn main() {
    let raw = fs::read_to_string("../24/data/words.csv").unwrap();
    let mut records = BTreeMap::new();
    let mut short = 0;
    let mut condition = 0;
    let mut slack_bad = 0;
    for line in raw.lines().skip(2) {
        let (w, row) = line.split_once(',').unwrap();
        let nums: Vec<i64> = row.split(',').map(|s| s.parse().unwrap()).collect();
        let (mut m, mut n, mut o, mut p) = (1, 0, 0, 1);
        let (mut x, mut y, mut lost) = (1, 0, 0);
        for s in w.bytes().rev() {
            if s == b'A' {
                n += m;
                p += o
            } else {
                m += n;
                o += p
            }
        }
        for s in w.bytes() {
            if s == b'A' {
                lost = 2 * lost + x;
                x += y
            } else {
                lost = 2 * lost + y;
                y += x
            }
        }
        assert_eq!([m, n, o, p], nums[1..]);
        assert_eq!((x, y, x + y + lost), (m, o, 1i64 << w.len()));
        let mut h = 0;
        let mut pass = true;
        for (a, b) in w.bytes().zip(w.bytes().rev()) {
            h += (a as i64) - (b as i64);
            if h > 1 {
                pass = false
            }
        }
        if pass {
            assert!(m <= n + o);
            condition += 1;
        }
        if m > n + o {
            slack_bad += 1;
        }
        let key = (w.len(), nums[0]);
        let t = records.entry(key).or_insert((0, false));
        if m > t.0 {
            *t = (m, pass);
        }
        // At s=t=1/2, G=I gives strict contraction and the absorbing triangle just fits.
        assert!(m > 0 && m <= 1 << w.len());
        short += 1;
    }
    assert_eq!(records.len(), 119);
    assert_eq!(short, 32766);
    assert!(records.values().all(|x| x.1));
    println!(
        "Rust {} products, {} prefix/suffix passes, {} failing endpoints, {} winners",
        short,
        condition,
        slack_bad,
        records.len()
    );
    // Rational slope intervals via direct homogeneous action, independently of the Python constants.
    let gs: Vec<u128> = (0..=34u128)
        .map(|j| {
            (0..=j)
                .filter(|k| (3 * j - 2 * k).pow(2) >= 5 * j * j)
                .max()
                .unwrap()
        })
        .collect();
    for side in [false, true] {
        let (mut x, mut y) = if side { (0u128, 1u128) } else { (1, 0) };
        for i in (0..34).rev() {
            if gs[i + 1] == gs[i] {
                x += y
            } else {
                y += x
            }
        }
        let k = 10u128.pow(12) * y;
        assert!(366997543677 * x < k && k < 366997543678 * x);
        let hi = 16 * (x * x + y * (x - y));
        assert!(
            50717743441 * hi < 10u128.pow(12) * x * x && 10u128.pow(12) * x * x < 50717743442 * hi
        );
    }
    // x,y measured in units of 1/100. Boundary including equality.
    let mut zones = [0; 3];
    for x in 1..=100i64 {
        for y in 1..=100i64 {
            let tri = (100 - x) * (100 - y) >= x * y;
            let ell = (10000 - x * x) * (10000 - y * y) >= 10000 * x * y;
            assert_eq!(tri, x + y <= 100);
            assert!(!tri || ell);
            zones[if tri {
                0
            } else if ell {
                1
            } else {
                2
            }] += 1;
        }
    }
    println!(
        "10000-grid isolation {:?}, 12 decimal midpoint-error bracket checked",
        zones
    );
}
