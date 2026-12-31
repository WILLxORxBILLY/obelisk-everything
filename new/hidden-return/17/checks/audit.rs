// Independent exhaustive subspace exclusion on the candidate list.
fn subspaces(s: &mut [usize; 16], l: usize, piv: usize, bad: &[bool], n: &mut [usize; 5]) {
    n[l] += 1;
    if l == 4 {
        return;
    }
    let b = 1 << l;
    // Increasing leading positions leave 3-l higher columns to be filled.
    for u in 1..(1 << (7 + l)) {
        if u & piv != 0 || u <= piv {
            continue;
        }
        for i in 0..b {
            s[b + i] = s[i] ^ u;
        }
        if s[b..2 * b].iter().all(|w| !bad[*w]) {
            subspaces(
                s,
                l + 1,
                piv | (1 << (usize::BITS - 1 - u.leading_zeros())),
                bad,
                n,
            );
        }
    }
}
fn check_space() {
    let v: Vec<usize> = include_str!("../data/panel.txt")
        .split_whitespace()
        .map(|s| s.parse().unwrap())
        .collect();
    let mut bad = [false; 1024];
    for x in &v[..52] {
        for y in &v[..52] {
            bad[x ^ y] = true;
        }
    }
    assert_eq!(bad.iter().filter(|&&x| x).count(), 472);
    let mut n = [0; 5];
    subspaces(&mut [0; 16], 0, 0, &bad, &mut n);
    assert_eq!(n, [1, 48, 1128, 6840, 0]);
    println!(
        "Fixed linear kernels avoiding every difference, extendible pivot ranges {:?}",
        n
    );
}
// Reverse sweep over all words, without constructing a permutation table.
fn history() {
    let mut checks = 0;
    for k in 1..=12 {
        for m in 0..k {
            let mut sum = 0;
            for t in 0..=k {
                let mut cells = std::collections::BTreeSet::new();
                for x in 0usize..1 << t {
                    let p = usize::min(t, m + 1);
                    let low = x & ((1 << p) - 1);
                    let first = (low.count_ones() & 1) as usize;
                    let mut record = first | ((x >> p) << 1);
                    cells.insert(record);
                    assert_eq!(record.count_ones() % 2, x.count_ones() % 2);
                    let side = low >> 1;
                    let mut recovered = 0;
                    for j in (0..t).rev() {
                        let a = if j > m {
                            let a = record >> (j - m);
                            record ^= a << (j - m);
                            a
                        } else if j > 0 {
                            let a = (side >> (j - 1)) & 1;
                            record ^= a;
                            a
                        } else {
                            record
                        };
                        recovered |= a << j;
                    }
                    assert_eq!(x, recovered);
                    checks += 1;
                }
                assert_eq!(
                    cells.len(),
                    if t == 0 {
                        1
                    } else {
                        1 << usize::max(1, t.saturating_sub(m))
                    }
                );
                sum += cells.len();
            }
            assert_eq!(sum, (1 << (k - m + 1)) + 2 * m - 1);
        }
    }
    println!("{} independent chronology inversions through k=12", checks);
}
fn main() {
    check_space();
    history();
}
