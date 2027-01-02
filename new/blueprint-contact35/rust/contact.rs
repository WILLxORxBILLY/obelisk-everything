//! Standalone signed reference. No tables from the generator or access to
//! source/arrival choices in the decision function.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Word(pub u8, pub bool);
const ROW: [u8; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
fn eta(u: u8, v: u8) -> bool {
    let mut mask = 0u8;
    for i in 0..8 {
        if u >> i & 1 != 0 {
            mask ^= (1 << i) | (ROW[i] & ((1 << i) - 1));
        }
    }
    (mask & v).count_ones() & 1 != 0
}
pub fn b(x: u8, y: u8) -> bool {
    eta(x, y) ^ eta(y, x)
}
pub fn turn(a: Word, x: Word, inverse: bool) -> Word {
    assert!(eta(a.0, a.0));
    if !b(a.0, x.0) {
        return x;
    }
    let z = Word(a.0 ^ x.0, x.1 ^ a.1 ^ eta(a.0, x.0) ^ inverse);
    assert_eq!(eta(x.0, x.0), eta(z.0, z.0));
    z
}
fn step(q: &mut [Word], h: usize, j: usize, d: bool) {
    let y = turn(q[h], q[j], d);
    if h == j {
        assert_eq!(q[j], y)
    }
    q[j] = y;
}
fn exhaustive() {
    let mut hot = 0;
    let mut probes = 0;
    let mut missed = 0;
    for x in 0..=255u8 {
        if !eta(x, x) {
            continue;
        }
        for a in 0..=255u8 {
            if !eta(a, a) || !b(a, x) {
                continue;
            }
            hot += 1;
            for mask in 0..32 {
                let h = Word(a, mask & 1 != 0);
                let seed = Word(x, mask & 2 != 0);
                let u = if mask & 4 == 0 {
                    seed
                } else {
                    turn(h, seed, false)
                };
                let v = if mask & 8 == 0 {
                    seed
                } else {
                    turn(h, seed, false)
                };
                let hit = u.0 != v.0;
                let z = turn(u, v, false);
                assert_eq!(z.0 == a, hit);
                assert_eq!(!b(a, z.0), hit);
                assert_eq!(turn(u, z, true), v);
                let mut t = z;
                for _ in 0..4 {
                    assert_eq!(!b(a, t.0), hit);
                    if hit {
                        assert_eq!(t, z)
                    }
                    t = turn(h, t, false);
                }
                assert_eq!(t, z);
                let r = Word(a, mask & 16 != 0);
                let saved = turn(v, turn(u, r, false), true);
                assert_eq!(b(a, saved.0), hit);
                if hit {
                    assert_eq!(saved.0, v.0)
                } else {
                    assert_eq!(saved, r)
                }
                assert_eq!(turn(u, turn(v, saved, false), true), r);
                probes += 1;
            }
            let shared = Word(x, false);
            let y = turn(Word(a, false), shared, false);
            let w = turn(shared, Word(a, false), false);
            // Without matched access even the single resident can move between the taps.
            assert!(b(a, turn(y, w, true).0));
            missed += 1;
        }
    }
    assert_eq!(hot, 6720);
    println!("{hot} charged ordered openings; {probes} signed cut tests; {missed} unmatched-read false positives.");
}
fn read(w: u8) -> bool {
    let [a, b, c] = [0, 1, 2].map(|j| ((w >> j) | (w >> (j + 3))) & 1 != 0);
    a ^ ((a ^ b) & (a ^ c))
}
fn trials(bank: [u8; 8], tag: &str) {
    let mut active = 0;
    let mut stored = 0;
    let mut cases = 0;
    let mut openings = 0;
    let mut support = [0u8; 64];
    for &x in &bank {
        for &y in &bank {
            if !b(x, y) {
                continue;
            }
            openings += 1;
            let root = Word(x, false);
            let h = Word(x ^ y, false);
            // Two chances 0 -> 1 -> 2, interleaved with single pulses. Same alias in shared bank.
            for shared in [false, true] {
                for rev in [false, true] {
                    for r in 0..=2 {
                        let mut w = [h, root, root, root];
                        let init = w;
                        let mut log = Vec::new();
                        for t in 0..=2 {
                            for (j, time) in [0, r, 2].iter().enumerate() {
                                if *time == t && (!shared || j == 0) {
                                    log.push((0, j + 1))
                                }
                            }
                            if t != 2 {
                                let j = if rev { 2 - t } else { 1 + t };
                                log.push(if shared { (1, 1) } else { (j, j + 1) });
                            }
                        }
                        for &(u, v) in &log {
                            step(&mut w, u, v, false)
                        }
                        let found = !b(h.0, w[2].0) || !b(h.0, w[3].0);
                        assert_eq!(found, !shared && (!rev || r != 1));
                        for &(u, v) in log.iter().rev() {
                            step(&mut w, u, v, true)
                        }
                        assert_eq!(w, init);
                        active += 1;
                    }
                }
            }
            // Three two-contact chains. Exhaust even cuts with identical local observations.
            for schedule in 0..=343 {
                let shared = schedule == 343;
                let times = [0, schedule % 7, schedule / 7 % 7, schedule / 49, 6];
                let mut w = [h; 12];
                w[1..=5].fill(root);
                let init = w;
                let mut log = Vec::new();
                for t in 0..=6 {
                    for j in 0..5 {
                        if times[j] == t && (!shared || j == 0) {
                            log.push((0, j + 1, false))
                        }
                    }
                    if t < 6 {
                        let (u, v) = if shared {
                            (1, 1)
                        } else if t < 3 {
                            (1, t + 2)
                        } else {
                            (t - 1, 5)
                        };
                        log.push((u, t + 6, false));
                        log.push((v, t + 6, true));
                    }
                }
                for &(u, v, d) in &log {
                    step(&mut w, u, v, d)
                }
                for &v in &w[1..=if shared { 1 } else { 5 }] {
                    assert_eq!(v, turn(h, root, false))
                }
                let mut raw = 0;
                for j in 0..6 {
                    if b(h.0, w[6 + j].0) {
                        raw |= 1 << j
                    }
                }
                assert_eq!(raw == 0, shared);
                for err in 0..=6 {
                    let noisy = raw ^ ((1u8 << err) >> 1);
                    assert_eq!(read(noisy), !shared);
                    support[noisy as usize] |= if shared { 1 } else { 2 };
                    cases += 1;
                }
                for &(u, v, d) in log.iter().rev() {
                    step(&mut w, u, v, !d)
                }
                assert_eq!(init, w);
                stored += 1;
            }
        }
    }
    assert_eq!(support.iter().filter(|&&s| s != 0).count(), 61);
    assert!(!support.contains(&3));
    // Double error on shared and a single error on split give the same six observations.
    assert_eq!(0 ^ 3, 7 ^ 4);
    assert!(read(3));
    println!("{tag} {openings} ordered pairs; {active} active and {stored} passive signed round trips; {cases} noisy classifications.");
}
fn main() {
    exhaustive();
    trials([1, 2, 4, 8, 16, 32, 64, 128], "E");
    trials([14, 13, 11, 7, 16, 32, 64, 128], "U");
}
