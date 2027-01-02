//! Independent exhaustive rank-one discovery. All positive rationals to cutoff.
//! Uses explicit local rows including unramified data primes and repeated factors.
use std::collections::BTreeSet;
const P: [u32; 8] = [3, 5, 11, 13, 19, 29, 37, 43];
fn sign(a: u32, p: u32) -> u32 {
    let (mut x, mut v, mut k) = (a % p, 1, (p - 1) / 2);
    assert!(x != 0);
    while k > 0 {
        if k & 1 == 1 {
            v = v * x % p;
        }
        x = x * x % p;
        k >>= 1;
    }
    assert!(v == 1 || v == p - 1);
    (v != 1) as u32
}
fn entries(d: u32, primes: &[u32]) -> u32 {
    // No product-formula shortcut.
    let odd = d >> d.trailing_zeros();
    let two = (d.trailing_zeros() & 1) as u32;
    let mut m = 0;
    let mut dyad = 0;
    for (i, p) in P.iter().copied().enumerate() {
        let mut u = d;
        let mut e = 0;
        while u % p == 0 {
            u /= p;
            e ^= 1;
        }
        let mut h = 0;
        if e == 1 {
            for (j, r) in P.iter().copied().enumerate() {
                if r != p {
                    h |= sign(r, p) << j;
                }
            }
        }
        h |= (sign(u, p) ^ (((p - 1) >> 1) & e)) << i;
        if h != 0 {
            if m != 0 && h != m {
                return 0;
            }
            m = h;
        }
        let t = ((((p - 1) >> 1) & (odd >> 1)) ^ (two * ((p * p - 1) / 8))) & 1;
        dyad |= t << i;
    }
    if dyad != 0 {
        if m != 0 && dyad != m {
            return 0;
        }
        m = dyad;
    }
    let mut n = odd;
    for &p in primes {
        if n == 1 {
            break;
        }
        if p > n / p && n != p {
            if !P.contains(&n) {
                let h = P
                    .iter()
                    .enumerate()
                    .fold(0, |acc, (i, &q)| acc | (sign(q, n) << i));
                if h != 0 {
                    if m != 0 && h != m {
                        return 0;
                    }
                    m = h;
                }
            }
            break;
        }
        let mut e = 0;
        while n % p == 0 {
            n /= p;
            e ^= 1;
        }
        if e == 0 || P.contains(&p) {
            continue;
        }
        let h = P
            .iter()
            .enumerate()
            .fold(0, |acc, (i, &q)| acc | (sign(q, p) << i));
        if h != 0 {
            if m != 0 && h != m {
                return 0;
            }
            m = h;
        }
    }
    m
}
fn feasible(a: &[u32]) -> bool {
    for k in 1..256 {
        let cnt = a.iter().filter(|&&m| (m & k).count_ones() % 2 == 1).count();
        if cnt < 3 {
            return false;
        }
    }
    true
}
fn choice(a: &[u32], v: &mut Vec<u32>) -> bool {
    if v.len() == 12 {
        return feasible(v);
    }
    if v.len() + a.len() < 12 {
        return false;
    }
    v.push(a[0]);
    let good = choice(&a[1..], v);
    v.pop();
    good || choice(&a[1..], v)
}
fn run(rational: bool, bound: u32) {
    let primes: Vec<u32> = (3..=24500)
        .step_by(2)
        .filter(|&q| (2..).take_while(|i| i * i <= q).all(|i| q % i != 0))
        .collect();
    let mut bank = BTreeSet::new();
    let mut n = 0;
    for a in 1..=bound {
        let mut fresh = false;
        for b in 1..=if rational { a } else { 1 } {
            n += 1;
            let m = entries(a * b, &primes);
            if m != 0 && bank.insert(m) {
                fresh = true;
            }
        }
        if fresh && choice(&bank.iter().cloned().collect::<Vec<_>>(), &mut vec![]) {
            assert_eq!(a, bound);
            println!(
                "rational={rational} height={a} tested={n} rank_one={}",
                bank.len()
            );
            return;
        }
    }
    panic!("no attaining panel");
}
fn main() {
    run(false, 24469);
    run(true, 1223);
}
