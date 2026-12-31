// Rebuild the actual positive matching test independently from transvection data.
// Enumerate both omissions and decoy choices. Multiple visits are never counted as singletons.
fn bil(a: u16, b: u16) -> bool {
    let mut bit = 0;
    for k in 0..10 {
        bit ^= (a >> k) & (b >> (k ^ 1)) & 1;
    }
    bit == 1
}
fn route(
    i: usize,
    roots: &mut [u16; 9],
    words: &[u16; 8],
    init: &[u16; 9],
    ok: bool,
    visited: &mut u64,
    accepted: &mut u64,
) {
    if i == 8 {
        *visited += 1;
        let mut good = true;
        for j in 0..8 {
            let t = [0, 1, 2, 3, 1, 2, 3, 2][j];
            if (roots[j] ^ init[j]) & (1 << (t + 6)) == 0 {
                good = false;
                break;
            }
        }
        assert_eq!(good, ok);
        *accepted += u64::from(good);
        return;
    }
    for j in 0..10 {
        if j == 9 {
            route(i + 1, roots, words, init, false, visited, accepted);
            continue;
        }
        let old = roots[j];
        let v = words[i];
        if bil(v, old) {
            roots[j] ^= v;
        }
        route(i + 1, roots, words, init, ok && i == j, visited, accepted);
        if bil(v, roots[j]) {
            roots[j] ^= v;
        }
        assert_eq!(roots[j], old);
    }
}
fn main() {
    let mut calls = 0;
    let mut accepted = 0;
    let mut init = [0u16; 9];
    let mut words = [0u16; 8];
    // Origin's redundant H=56 bank (K=7).
    for i in 0..8 {
        let v = [1, 2, 4, 7, 56, 55, 47, 31][i];
        let tag = [1u16, 2, 4, 8, 3, 5, 9, 6][i];
        init[i] = 1 << ((6 + tag.trailing_zeros()) ^ 1);
        words[i] = v | (tag << 6);
        assert!(bil(words[i], 63));
    }
    init[8] = init[0];
    let mut roots = init;
    route(
        0,
        &mut roots,
        &words,
        &init,
        true,
        &mut calls,
        &mut accepted,
    );
    assert_eq!(roots, init);
    assert_eq!(accepted, 1);
    assert_eq!(calls, 100_000_000);
    println!(
        "Rust full routing space {calls} schedules with one accepted, every changed port inverted"
    );
    // Independent accounting by dynamic programming on the widths, allowing
    // all positive compositions of at least 32 internal nodes through H.
    for h in 6..=10usize {
        for r in 0..=4 {
            let mut dp = [999usize; 33];
            dp[0] = 0;
            let mut best = 999;
            for d in 0..h {
                let mut next = [999usize; 33];
                let cap = 1 << r.min(h - 1 - d).min(d);
                for i in 0..=32 {
                    for w in 1..=(1 << d).min(32) {
                        let j = (i + w).min(32);
                        next[j] = next[j].min(dp[i] + w.div_ceil(cap));
                    }
                }
                dp = next;
                best = best.min(dp[32]);
            }
            let mut cost = 1;
            for d in 0..5 {
                cost += 1 << (d - r.min(h - 1 - d).min(d));
            }
            assert_eq!(cost, best);
        }
    }
    println!("Rust 25 exact failure-age packing bounds from independent width DP");
}
