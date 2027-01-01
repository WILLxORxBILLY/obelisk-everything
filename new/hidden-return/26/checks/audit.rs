use std::fs;
fn main() {
    // Generate the characteristic string by substitution, without square roots.
    let mut z = String::from("A");
    for _ in 0..19 {
        z = z
            .chars()
            .map(|s| if s == 'A' { "AB" } else { "A" })
            .collect();
    }
    let seq = format!("A{}", z);
    let l = seq.as_bytes();
    let mut k = 0;
    for n in 1..=8192_i64 {
        k += (l[n as usize - 1] == b'B') as i64;
        let (mut win, mut value, mut sum) = (0, 0, 0);
        for j in 1..=n {
            sum += j * j - 3 * n * j + n * n;
            if sum > value {
                (win, value) = (j, sum);
            } else {
                assert_ne!(sum, value);
            }
        }
        assert_eq!(win, k);
    }
    let f = fs::read_to_string("data/words.csv").unwrap();
    for row in f.lines().skip(1) {
        let mut c = row.split(',');
        let w = c.next().unwrap().as_bytes();
        let k = w.iter().rev().zip(l).take_while(|(a, b)| a == b).count();
        let (mut a, mut d) = (1, 0);
        for b in w.iter().rev() {
            if *b == b'A' {
                d += a
            } else {
                a += d
            }
        }
        assert_eq!(c.next().unwrap().parse::<usize>().unwrap(), k);
        assert_eq!(c.next().unwrap().parse::<usize>().unwrap(), a);
    }
    let scale = 10_i128.pow(21);
    let lo = 550717743441678354374_i128;
    let (mut best_p, mut best_d) = (0, 1);
    let mut records = Vec::new();
    for d in 1..=4096 {
        for p in 0..=d {
            let diff = |m: i128| {
                (p * scale - d * m).abs() * best_d - (best_p * scale - best_d * m).abs() * d
            };
            assert_eq!(diff(lo).signum(), diff(lo + 1).signum());
            if diff(lo) < 0 {
                (best_p, best_d) = (p, d);
            }
        }
        if best_d == d {
            records.push(format!("{},{},{},", d, best_p, d));
        }
    }
    let t = fs::read_to_string("data/calibration.csv").unwrap();
    assert_eq!(records.len(), t.lines().skip(1).count());
    for (row, pre) in t.lines().skip(1).zip(records) {
        assert!(row.starts_with(&pre));
    }
    println!("Rust: 8192 maximizing counts, reverse products, all 8394752 rational entries through denominator 4096");
}
