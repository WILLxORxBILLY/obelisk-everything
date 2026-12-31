//! Preorder of effective words, including every possible stopping depth.
//! Each slope depends only on height and span rank, never on a particular
//! word, effect, address or caller. All compile-time sums are exact.
pub const H: usize = 10;
pub const N: usize = 6;
pub const B: usize = 56;
pub type Row = [u64; N + 1];
pub fn inside(r: usize) -> u64 {
    (1 << r) / 2
}
pub fn outside(r: usize) -> u64 {
    (1 << N) - (1 << r)
}

pub fn sizes() -> [Row; H + 1] {
    let mut tab = [[1; N + 1]; H + 1];
    for h in 1..=H {
        let prev = tab[h - 1];
        for (r, x) in tab[h].iter_mut().enumerate() {
            let sum = 1
                + u128::from(inside(r)) * u128::from(prev[r])
                + u128::from(outside(r)) * u128::from(*prev.get(r + 1).unwrap_or(&0));
            assert!(sum < 1 << B);
            *x = sum as u64;
        }
        // The speculative top trial in six-bit restoring division must fit.
        assert!(prev.iter().all(|&x| x < 1 << (B - N + 1)));
    }
    tab
}
