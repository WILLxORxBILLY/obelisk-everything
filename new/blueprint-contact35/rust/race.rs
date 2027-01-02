//! Independent one-direction BFS and direct signed E/U execution.
#[allow(dead_code)]
#[path = "contact.rs"]
mod physics;
use physics::{b, turn, Word};
use std::{
    collections::{HashSet, VecDeque},
    fs,
};
const START: [u8; 7] = [1, 1, 2, 1, 2, 1, 2];
const GOAL: [u8; 7] = [1, 3, 2, 3, 2, 1, 2];
fn h(x: u8, y: u8) -> bool {
    ((x & 5) & (y >> 1) | (x & 10) & (y << 1)).count_ones() % 2 == 1
}
fn q(x: u8) -> bool {
    (x & 3 != 0) ^ (x & 12 == 12)
}
fn t(x: u8, y: u8) -> u8 {
    if h(x, y) {
        x ^ y
    } else {
        y
    }
}
fn search(race: bool) {
    let mut seen = HashSet::from([START]);
    let mut queue = VecDeque::from([(START, 0)]);
    let mut level = 0;
    let mut below = 0;
    while let Some((s, d)) = queue.pop_front() {
        if d != level {
            below = seen.len() - queue.len() - 1;
            level = d;
        }
        if s == GOAL {
            assert_eq!(d, if race { 45 } else { 8 });
            println!("prefix safe {race}, shortest {d}, strictly closer states exhausted {below}");
            return;
        }
        for a in 0..16 {
            if a != 0 && !q(a) {
                continue;
            }
            let mut v = s;
            for (j, u) in [1, 2, 2, 3, 3, s[5], s[6]].into_iter().enumerate() {
                v[j] = t(if a == 0 { u } else { a }, s[j]);
            }
            if race
                && [1, 3].iter().any(|&i| {
                    let z = t(3, v[i]);
                    z != v[i] && z != v[i + 1]
                })
            {
                continue;
            }
            if seen.insert(v) {
                queue.push_back((v, d + 1));
            }
        }
    }
    panic!()
}
fn install(bank: [u8; 8]) -> [Word; 16] {
    let mut c = [Word(0, false); 16];
    c[1] = Word(bank[0], false);
    c[2] = Word(bank[1], false);
    c[5] = Word(bank[3], false);
    assert!(b(bank[5], bank[7]));
    c[9] = Word(bank[5] ^ bank[7], false);
    for (x, y) in [(1, 2), (2, 5), (2, 9), (1, 7), (1, 11), (5, 9)] {
        assert!(b(c[x].0, c[y].0));
        c[x ^ y] = Word(c[x].0 ^ c[y].0, false);
    }
    for i in 1..16 {
        for j in 1..16 {
            if q(i) && q(j) {
                assert_eq!(h(i, j), b(c[i as usize].0, c[j as usize].0))
            }
        }
    }
    c
}
fn apply(z: &mut [Word; 4], c: &[Word; 16], u: usize, j: usize, back: bool) {
    let actor = if u >= 16 { z[u - 16] } else { c[u] };
    z[j] = turn(actor, z[j], back)
}
fn play(
    c: &[Word; 16],
    w: &[usize],
    mode: u8,
    early: bool,
    gap: usize,
    signs: usize,
) -> (bool, bool) {
    let mut z = [c[1]; 4];
    for i in 0..4 {
        z[i].1 = signs >> i & 1 != 0;
    }
    let start = z;
    let mut log = vec![(3, 0)];
    if mode != 0 && early {
        log.push((3, 1));
    }
    if mode == 2 {
        log.push((3, 3));
    }
    if mode == 0 {
        log.push((16, 0));
    } else {
        log.push((16, 1));
        if !early {
            log.push((3, 1));
        }
    }
    for i in 0..=w.len() {
        if mode != 0 && i == gap {
            log.push((3, 2));
        }
        if i < w.len() {
            let a = w[i];
            let (l, r) = if mode == 0 { (0, 0) } else { (1, 2) };
            log.push((if a == 0 { 16 + l } else { a }, r));
        }
    }
    let (l, r) = if mode == 0 { (0, 0) } else { (2, 3) };
    log.push((16 + l, r));
    for &(a, j) in &log {
        apply(&mut z, c, a, j, false)
    }
    let now = b(z[l].0, z[r].0);
    if mode == 1 {
        apply(&mut z, c, 3, r, false);
        log.push((3, r));
    }
    let later = b(z[l].0, z[r].0);
    for &(a, j) in log.iter().rev() {
        apply(&mut z, c, a, j, true)
    }
    assert_eq!(z, start);
    (now, later)
}
fn main() {
    search(false);
    search(true);
    let words = fs::read_to_string("generated/relay.txt").unwrap();
    for (bank, name) in [
        ([1, 2, 4, 8, 16, 32, 64, 128], "E"),
        ([14, 13, 11, 7, 16, 32, 64, 128], "U"),
    ] {
        let c = install(bank);
        for s in words.lines() {
            let w: Vec<usize> = s.split_whitespace().map(|x| x.parse().unwrap()).collect();
            let mut misses = 0;
            let mut late = 0;
            let mut count = 0;
            for signs in 0..16 {
                for early in [false, true] {
                    for gap in 0..=w.len() {
                        let (m, n) = play(&c, &w, 1, early, gap, signs);
                        misses += usize::from(!m);
                        late += usize::from(!n);
                        count += 1;
                        if gap == 0 || gap == w.len() {
                            assert!(m && n)
                        }
                    }
                }
                for mode in [0, 2] {
                    assert_eq!(play(&c, &w, mode, true, 0, signs), (false, false));
                }
            }
            println!("{name} length {} delayed signed inverses {count}, early misses {misses}, late misses {late}, 32 alias and early-sync controls",w.len());
            assert_eq!(misses, if w.len() == 8 { 80 } else { 0 });
            assert_eq!(late, 0);
        }
    }
}
