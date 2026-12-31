//! Reference installation. Exclusive ownership is an input assumption.
//! A service is invoked explicitly. There is no background dispatcher.
use std::collections::BTreeSet;
fn b(x: u8, y: u8) -> u8 {
    let mut z = 0;
    for j in 0..8 {
        for d in [1, 2, 4] {
            z ^= (x >> j) & (y >> (j ^ d)) & 1;
        }
    }
    z
}
fn q(a: u8) -> u8 {
    let mut z = a.count_ones() as u8 & 1;
    for j in 0..8 {
        for d in [1, 2, 4] {
            if j & d == 0 {
                z ^= (a >> j) & (a >> (j ^ d)) & 1
            }
        }
    }
    z
}
fn turn(v: u8, x: u8) -> u8 {
    x ^ v * b(v, x)
}
fn actor(u: u8, i: usize) -> u8 {
    (1 << i) ^ if i < 4 { u * 15 } else { 0 }
}
fn delta(u: u8, s: u8, x: u8) -> u8 {
    (0..8)
        .filter(|i| s & (1 << i) != 0)
        .fold(0, |z, i| z ^ x ^ turn(actor(u, i), x))
}
mod bank {
    use super::*;
    // The fixed ordinal lives on the receiver side. No API accepts it as a tag.
    struct Cell {
        index: u8,
        v: u8,
        live: u8,
    }
    pub struct Rack {
        site: [Cell; 5],
    }
    pub struct Seen {
        pub delta: u8,
        pub changed: u8,
        pub loc: u8,
    }
    impl Rack {
        pub fn install(frame: u8) -> Self {
            Self {
                site: std::array::from_fn(|i| Cell {
                    index: i as u8,
                    v: actor(frame, i % 4),
                    live: 0,
                }),
            }
        }
        pub fn fire(&mut self, address: usize, x: u8) -> Seen {
            let s = &mut self.site[address];
            assert_eq!(s.live, 0);
            s.live ^= x;
            s.live = turn(s.v, s.live);
            let d = x ^ s.live;
            let z = Seen {
                delta: d,
                changed: b(x, s.live),
                loc: s.index,
            };
            s.live = turn(s.v, s.live);
            s.live ^= x;
            assert_eq!(s.live, 0);
            z
        }
        pub fn invoke(&mut self, m: u8) -> (u8, u32) {
            assert!((1..15).contains(&m));
            let ids: Vec<_> = (0..4).filter(|i| m & (1 << i) != 0).collect();
            let mut hits = 0;
            let mut call = |i: usize, x: u8| {
                let a = self.fire(i, x);
                assert_eq!(a.loc, i as u8);
                assert_eq!(a.changed, 1);
                hits += 1;
                a.delta
            };
            let z = ids.iter().fold(0, |z, &i| z ^ call(i, 240));
            let r = b(48, z) as usize;
            let out = if ids.len() == 2 {
                let d = call(ids[0], [80, 48][r]);
                b([32, 64][r], d)
            } else {
                b([16, 64][r], z) ^ u8::from(ids.len() == 3)
            };
            (out, hits)
        }
    }
}
fn frames() {
    for u in 0..2 {
        let mut gen: BTreeSet<_> = (0..8).map(|i| actor(u, i)).collect();
        let edges = (0..8)
            .map(|i| (0..i).filter(|&j| b(actor(u, i), actor(u, j)) != 0).count())
            .sum::<usize>();
        assert_eq!(edges, [12, 20][u as usize]);
        loop {
            let old = gen.clone();
            for &x in &old {
                for &v in &old {
                    gen.insert(turn(v, x));
                }
            }
            if gen == old {
                break;
            }
        }
        assert_eq!(gen, (1..=255).filter(|x| q(*x) == 1).collect());
        assert_eq!(gen.len(), 120);
        println!("frame {} edges {} closure {}", u, edges, gen.len());
        let mut unit = bank::Rack::install(u);
        for x in 0..=255 {
            assert_eq!(delta(0, 255, x), delta(1, 255, x));
            assert_eq!(delta(u, 255, delta(u, 255, x)), x);
            let a = unit.fire(0, x);
            let copy = unit.fire(4, x);
            assert_eq!((a.delta, a.changed), (copy.delta, copy.changed));
            assert_ne!(a.loc, copy.loc);
            for m in 1u8..15 {
                let k = m.count_ones();
                let (frame, cost) = unit.invoke(m);
                assert_eq!(frame, u);
                assert_eq!(cost, if k == 2 { 3 } else { k });
                let first = b(48, delta(u, m, 240)) as usize;
                if k >= 2 {
                    let low = m.trailing_zeros() as usize;
                    let high = 7 - m.leading_zeros() as usize;
                    assert_eq!(b(128, unit.fire(low, 240).delta), u);
                    assert_eq!(b(128, unit.fire(high, 240).delta), u ^ u8::from(high == 3));
                }
                if k == 2 {
                    let launch = [80, 48][first];
                    assert_eq!(delta(u, m, launch), actor(u, m.trailing_zeros() as usize));
                }
                let compact = [(16, 32), if k == 2 { (16, 64) } else { (64, 128) }];
                let mut response = 0;
                for (x, y) in compact {
                    response |= b(y, delta(u, m, x))
                }
                assert_eq!(response, u);
                assert_eq!(
                    delta(u, m, x),
                    (0..4)
                        .filter(|i| m & (1 << i) != 0)
                        .fold(0, |d, i| d ^ unit.fire(i, x).delta)
                );
            }
        }
    }
    println!(
        "All 256 inputs, 14 proper apertures, both frames, restored sites and clone separation OK"
    );
}

// Enumerate projected launches and readers. Projection onto first-face
// comparisons is surjective, so 16 by 16 covers every ambient pair.
type Query = (u8, u8);
fn mix(x: u8, u: u8) -> u8 {
    x ^ (15 * u * (x.count_ones() as u8 & 1))
}
fn cost(k: u32, p: Query, q: [Query; 2]) -> Option<u32> {
    let mut images = [0u8; 2];
    let mut peak = 0;
    for u in 0..2 {
        let a = mix(p.0, u);
        let b = mix(p.1, u);
        for m in (1u8..15).filter(|m| m.count_ones() == k) {
            let r = (a & b & m).count_ones() & 1;
            let (x, y) = q[r as usize];
            let c = mix(x, u);
            if (a | c) & m != m {
                return None;
            }
            let s = (c & mix(y, u) & m).count_ones() & 1;
            images[u as usize] |= 1 << (2 * r + s);
            let n = (a & m).count_ones() + if p.0 == x { 0 } else { (c & m).count_ones() };
            peak = peak.max(n);
        }
    }
    (images[0] & images[1] == 0).then_some(peak)
}
fn frontier() {
    let queries: Vec<Query> = (0..16).flat_map(|x| (0..16).map(move |y| (x, y))).collect();
    for k in 1..=3 {
        let mut paired = 0;
        let mut same = 0;
        for &p in &queries {
            for &z in &queries {
                if cost(k, p, [z, z]).is_some() {
                    paired += 1;
                    same += usize::from(p.0 == z.0)
                }
            }
        }
        let mut best = 100;
        let mut works = 0;
        let mut one = 0;
        // Independently minimize each possible second branch after the first bit.
        for &p in &queries {
            let mut both = 0;
            let mut options = [0usize; 2];
            let mut single = [0usize; 2];
            for r in 0..2 {
                let mut cheapest = 100;
                for &(x, y) in &queries {
                    let mut images = [0u8; 2];
                    let mut peak = 0;
                    let mut covered = true;
                    for u in 0..2 {
                        let a = mix(p.0, u);
                        let z = mix(x, u);
                        for m in (1u8..15).filter(|m| {
                            m.count_ones() == k && (a & mix(p.1, u) & m).count_ones() & 1 == r
                        }) {
                            covered &= m & (a | z) == m;
                            images[u as usize] |= 1 << ((z & mix(y, u) & m).count_ones() & 1);
                            peak = peak.max(
                                (a & m).count_ones()
                                    + if x == p.0 { 0 } else { (z & m).count_ones() },
                            );
                        }
                    }
                    if covered && images[0] & images[1] == 0 {
                        options[r as usize] += 1;
                        single[r as usize] += usize::from(x == p.0);
                        cheapest = cheapest.min(peak)
                    }
                }
                both = both.max(cheapest)
            }
            works += options[0] * options[1];
            one += single[0] * single[1];
            best = best.min(both)
        }
        println!("size {k} | static {paired} | static shared launch {same} | adaptive {works} | adaptive shared launch {one} | least worst forward hits {best}");
        assert_eq!(best, [0, 1, 3, 3][k as usize]);
        assert_eq!(same, 0);
        assert_eq!(paired == 0, k == 2);
        assert_eq!(one == 0, k == 2);
    }
}
fn channels() {
    for x in [1, 2, 4, 8] {
        for a in [0, 3, 12] {
            let r = turn(a, x);
            assert_eq!(turn(a, r), x);
            assert_eq!(b(x, r), u8::from(a != 0));
            assert_eq!(b(16, r ^ x), u8::from(a == 3));
            if a != 0 {
                assert_eq!(q(a), 1)
            }
        }
    }
    // Equal payload on two ports defeats a common data-only record.
    for x in 0..=255 {
        assert_eq!(b(16, turn(3, x) ^ x), b(3, x))
    }
    println!("Two binary data actors with independent effective contact and undo verified");
}
fn main() {
    frames();
    frontier();
    channels()
}
