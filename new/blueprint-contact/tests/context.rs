//! Complete truth-table audit by evaluating the physical-coordinate
//! polynomials and explicit basis vectors independently of Schur updates.
use contact12::context::build;

const LIM: usize = 499_968;
fn singleton_planes() -> [u64; 6] {
    std::array::from_fn(|i| (0u64..64).fold(0, |m, x| m | ((x >> i & 1) << x)))
}
fn row_tables(b: usize) -> ([usize; 64], [u32; 64]) {
    let mut row = [0; 64];
    let mut q = [0; 64];
    for x in 0..64 {
        let mut bit = 0;
        for i in 0..6 {
            for j in i + 1..6 {
                if b >> bit & 1 == 1 {
                    row[x] ^= ((x >> i & 1) << j) | ((x >> j & 1) << i);
                    q[x] ^= ((x >> i) & (x >> j) & 1) as u32;
                }
                bit += 1;
            }
        }
    }
    (row, q)
}
fn basis(row: &[usize; 64]) -> ([usize; 6], usize, usize) {
    let hit = |x: usize, y: usize| (row[x] & y).count_ones() as usize & 1;
    let mut names = [1, 2, 4, 8, 16, 32];
    let mut columns = 0;
    let mut pair_index = 0;
    for i in [0, 2] {
        let first = names[i];
        let partners = names[i + 1..]
            .iter()
            .enumerate()
            .fold(0, |a, (k, &v)| a | (hit(first, v) << k));
        let pick = i + 1 + partners.trailing_zeros() as usize;
        names[i + 1..=pick].rotate_right(1);
        let next = names[i + 1];
        pair_index = pair_index * ((1 << (5 - i)) - 1) + partners - 1;
        columns <<= 4 - i;
        for (j, v) in names[i + 2..].iter_mut().enumerate() {
            let c = hit(next, *v);
            columns |= c << j;
            *v ^= (first * c) ^ (next * hit(first, *v));
        }
    }
    for (i, &x) in names.iter().enumerate() {
        for (j, &y) in names.iter().enumerate() {
            assert_eq!(hit(x, y), usize::from(i ^ 1 == j));
        }
    }
    (names, pair_index, columns)
}
fn audit<const N: usize>(got: &[u64], expected: &[u64; N], start: usize) {
    assert_eq!(got.len(), N);
    for (i, (&a, &b)) in got.iter().zip(expected).enumerate() {
        assert_eq!(
            a,
            b,
            "first disagreement at base {start}, lane {}, tap {i}",
            (a ^ b).trailing_zeros()
        );
    }
}
#[test]
fn every_domain_and_code() {
    let pack = build("Pack");
    let unpack = build("Expand");
    for (name, g) in [("Pack", &pack), ("Expand", &unpack)] {
        let (p, x) = g.stats();
        eprintln!(
            "{name}: {} pins {} taps {p} products {x} XORs {} peak",
            g.pins().len(),
            g.taps().len(),
            g.peak()
        );
    }
    let sorted = (0usize..64)
        .filter(|&x| (x & (x >> 1) & 21).count_ones() % 2 == 0)
        .fold(0u64, |m, x| m | (1 << x));
    assert_eq!(sorted.count_ones(), 36);
    let mut inverse = vec![0u64; 1 << 19];
    let low = singleton_planes();
    let mut good = 0;
    for law in 0usize..1 << 15 {
        let mut input = [0u64; 21];
        for (i, p) in input[..15].iter_mut().enumerate() {
            if law >> i & 1 != 0 {
                *p = u64::MAX
            }
        }
        input[15..].copy_from_slice(&low);
        let (row, q) = row_tables(law);
        let mut expected = [0u64; 20];
        if !row[1..].contains(&0) {
            let (names, index, cols) = basis(&row);
            for chart in 0usize..64 {
                let eval = |x: usize| q[x] ^ ((chart & x).count_ones() & 1);
                let ones: u32 = (0..64).map(eval).sum();
                let shape = names
                    .iter()
                    .enumerate()
                    .fold(0usize, |a, (i, &v)| a | ((eval(v) as usize) << i));
                assert_eq!(ones == 28, sorted >> shape & 1 == 1);
                if ones != 28 {
                    continue;
                }
                let digit = (sorted & ((1 << shape) - 1)).count_ones() as usize;
                let code = 64 * (36 * index + digit) + cols;
                assert!(code < LIM && inverse[code] == 0);
                inverse[code] = ((law | (chart << 15)) as u64) << 1 | 1;
                for (i, p) in expected.iter_mut().enumerate() {
                    *p |= ((((code << 1) | 1) >> i & 1) as u64) << chart;
                }
                good += 1;
            }
        }
        audit(&pack.eval(&input), &expected, law);
    }
    assert_eq!(good, LIM);
    assert_eq!(inverse[0], ((1 + (1 << 9) + (1 << 14)) << 1) | 1);
    let mut good2 = 0;
    for (group, chunk) in inverse.chunks_exact(64).enumerate() {
        let mut input = [0u64; 19];
        input[..6].copy_from_slice(&low);
        for (i, p) in input[6..].iter_mut().enumerate() {
            if group >> i & 1 != 0 {
                *p = u64::MAX
            }
        }
        let mut expected = [0u64; 22];
        for (j, &entry) in chunk.iter().enumerate() {
            assert_eq!(entry != 0, group * 64 + j < LIM);
            good2 += usize::from(entry != 0);
            for (i, p) in expected.iter_mut().enumerate() {
                *p |= ((entry >> i) & 1) << j;
            }
        }
        audit(&unpack.eval(&input), &expected, group * 64);
    }
    assert_eq!(good2, LIM);
    eprintln!("Pack 2097152 submissions, Expand 524288 submissions, {good} accepted each way");
}
