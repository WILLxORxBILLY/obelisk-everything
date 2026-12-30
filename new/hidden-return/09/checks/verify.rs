use std::collections::BTreeMap;
fn main() {
    let input = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let mut it = input.split_whitespace().map(|x| x.parse::<i128>().unwrap());
    let size = it.next().unwrap() as usize;
    let n = it.next().unwrap();
    let mut rows = Vec::new();
    for _ in 0..n {
        let le = it.next().unwrap() == 1;
        let l = it.next().unwrap() as usize;
        let r = it.next().unwrap() as usize;
        let list = it
            .by_ref()
            .take(l + r)
            .map(|x| x as usize)
            .collect::<Vec<_>>();
        assert_eq!(list.len(), l + r);
        rows.push((le, l, list));
    }
    let mut count = 0;
    for pgm in [0, 5, 6, 11] {
        assert_eq!(it.next().unwrap(), pgm);
        let ticks = it.next().unwrap();
        let den = it.next().unwrap();
        for _ in 0..ticks {
            let data = it.by_ref().take(size).collect::<Vec<_>>();
            assert!(data.iter().all(|x| *x >= 0 && *x <= den));
            for (le, l, list) in &rows {
                let sum = |v: &[usize]| v.iter().map(|&i| data[i]).sum::<i128>();
                let a = sum(&list[..*l]);
                let b = sum(&list[*l..]);
                assert!(a == b || *le && a < b);
                count += 1;
            }
        }
    }
    assert_eq!(it.next(), None);
    println!("Rust: {count} signed rows in four closed runs");
    // Test transfer on all truth tables of two signs on a balanced selector.
    let mut good = 0;
    let mut fail = 0;
    for a in 0..256_u32 {
        for b in 0..256_u32 {
            let bad = a ^ b;
            if bad & 15 != 0 {
                continue;
            }
            let corr = |m: u32| 4 - 2 * ((bad & m).count_ones() as i32);
            if corr(15) - corr(240) == 0 {
                assert_eq!(a, b);
                good += 1;
            } else {
                fail += 1
            }
        }
    }
    println!("Rust: {good} transferred copies, {fail} false without balance");
    // Partial effect on all 15 nonzero profiles; encode as a 16-nibble word.
    let mut layer = BTreeMap::new();
    layer.insert(0xfedcba9876543210u64, 1u64);
    for i in 0..8 {
        let mut next = BTreeMap::new();
        for (word, c) in layer {
            for a in 1..16u64 {
                let d = ((a & 5) << 1) | ((a & 10) >> 1);
                let mut result = 0u64;
                for j in 1..16 {
                    let x = word >> (4 * j) & 15;
                    if (x & d).count_ones() % 2 == 1 {
                        result |= (x ^ a) << (4 * j)
                    }
                }
                if result != 0 {
                    *next.entry(result).or_insert(0) += c
                }
            }
        }
        layer = next;
        if i == 7 {
            let mut widths = Vec::new();
            for (word, v) in &layer {
                if (1..16).filter(|j| word >> (4 * j) & 15 != 0).count() == 1 {
                    widths.push(*v)
                }
            }
            widths.sort_unstable();
            assert_eq!(
                (widths.len(), widths[0], widths[224]),
                (225, 991872, 1075200)
            );
            println!(
                "Rust: 225 singleton-domain effects, maximum {} histories at length 8",
                widths[224]
            );
        }
    }
}
