//! Direct signed experiment. No precomputed station state or verdict tables.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct V(u8, bool);
fn eta(x: u8, y: u8) -> bool {
    let mut r = 0;
    for (i, b) in [22u8, 41, 73, 134, 97, 146, 148, 104].iter().enumerate() {
        if x >> i & 1 == 1 {
            r ^= (1 << i) | (b & ((1 << i) - 1))
        }
    }
    (r & y).count_ones() % 2 == 1
}
fn b(x: u8, y: u8) -> bool {
    eta(x, y) ^ eta(y, x)
}
fn turn(a: u8, z: u8) -> u8 {
    if b(a, z) {
        a ^ z
    } else {
        z
    }
}
fn produce(x: u8, y: u8) -> u8 {
    if b(x, y) {
        x ^ y
    } else {
        0
    }
}
fn lift(a: u8, z: V, back: bool) -> V {
    assert!(eta(a, a) && eta(z.0, z.0));
    if b(a, z.0) {
        V(a ^ z.0, z.1 ^ eta(a, z.0) ^ back)
    } else {
        z
    }
}
fn station(d: u8, v: u8, z: V) -> (V, bool, bool) {
    let w = v ^ turn(d, z.0);
    let u = d ^ produce(z.0, w);
    let hit = b(u, z.0);
    let age = b(d, u);
    let r = lift(u, z, false);
    (r, hit, hit && !age)
}
fn independent() {
    let mut n = 0;
    for d in 1..=255u8 {
        if !eta(d, d) {
            continue;
        }
        for v in 1..=255u8 {
            if !eta(v, v) || !b(d, v) {
                continue;
            }
            for z in 1..=255u8 {
                if !eta(z, z) {
                    continue;
                }
                let (r, h, f) = station(d, v, V(z, false));
                assert_eq!(h, b(v, z));
                assert_eq!(f, h && b(d, z));
                if h {
                    let actor = if f { d } else { d ^ v };
                    assert_eq!(lift(actor, r, true), V(z, false));
                    assert!(!station(d, v, r).1)
                } else {
                    assert_eq!(r, V(z, false))
                }
                n += 1;
            }
        }
    }
    assert_eq!(n, 806400);
    println!("Independent operator identity over {n} charged triples, active inverse and disable verified");
}
type P = [usize; 7];
fn partitions(n: usize, p: &mut P, cb: &mut impl FnMut(P)) {
    if n == 7 {
        cb(*p);
        return;
    }
    for j in 0..=1 + *p[..n].iter().max().unwrap() {
        p[n] = j;
        partitions(n + 1, p, cb)
    }
}
fn perm(n: usize, p: &mut P, vec: &mut Vec<P>) {
    if n == 7 {
        vec.push(*p);
        return;
    }
    for j in n..7 {
        p.swap(n, j);
        perm(n + 1, p, vec);
        p.swap(n, j)
    }
}
struct Law {
    x: u8,
    h: [u8; 7],
}
impl Law {
    fn run(&self, i: usize, z: V) -> (V, bool, bool) {
        station(self.h[i], self.h[(i + 6) % 7], z)
    }
    fn undo(&self, i: usize, z: V, f: bool) -> V {
        let actor = self.h[i] ^ (if f { 0 } else { self.h[(i + 6) % 7] });
        lift(actor, z, true)
    }
    fn pass(&self, p: P, order: P, s: bool) -> (u8, u8) {
        let start = V(self.x, s);
        let mut slots = [start; 7];
        let (mut mask, mut hot) = (0u8, 0u8);
        for (k, i) in order.into_iter().enumerate() {
            let y = &mut slots[p[i]];
            let (r, h, f) = self.run(i, *y);
            assert_eq!(f, y.0 == self.x);
            *y = r;
            mask |= (f as u8) << k;
            hot |= (h as u8) << k;
        }
        assert_eq!(mask.count_ones() as usize, p.iter().max().unwrap() + 1);
        // Detect an effective transition by its post grade. Every station was offered just once.
        // Undo consumes only the order and saved fresh bits, never the old grades or hit tape.
        for (k, i) in order.into_iter().enumerate().rev() {
            let y = &mut slots[p[i]];
            let h = y.0 == self.x ^ self.h[i];
            assert_eq!(h, hot >> k & 1 != 0);
            if h {
                *y = self.undo(i, *y, mask >> k & 1 != 0)
            }
        }
        assert_eq!(slots, [start; 7]);
        (mask, hot)
    }
    // Explore every genuine positive choice until a local second launch.
    fn rank(&self, p: P, slots: [V; 7], n: usize, edges: &mut usize) -> usize {
        assert!(n < 7);
        let mut worst = 0;
        for i in 0..7 {
            let j = p[i];
            let mut q = slots;
            let (r, h, f) = self.run(i, q[j]);
            if !h {
                assert_eq!(r, q[j]);
                continue;
            }
            *edges += 1;
            q[j] = r;
            assert_eq!(self.undo(i, r, f), slots[j]);
            let delay = if n > 0 && f {
                1
            } else {
                1 + self.rank(p, q, n + 1, edges)
            };
            worst = worst.max(delay);
        }
        assert!(worst > 0, "deadlock before separation");
        worst
    }
    fn check(&self, label: &str) {
        let mut orders = vec![];
        perm(0, &mut [0, 1, 2, 3, 4, 5, 6], &mut orders);
        assert_eq!(orders.len(), 5040);
        let mut delays = [0usize; 8];
        let (mut edges, mut passes, mut blind) = (0, 0, 0);
        let mut masks = std::collections::BTreeSet::new();
        for s in [false, true] {
            partitions(1, &mut [0; 7], &mut |p| {
                if *p.iter().max().unwrap() > 0 {
                    let r = self.rank(p, [V(self.x, s); 7], 0, &mut edges);
                    let worst = 1
                        + (0..7)
                            .map(|i| (1..=7).find(|&k| p[(i + k) % 7] != p[i]).unwrap())
                            .max()
                            .unwrap();
                    assert_eq!(r, worst);
                    delays[r] += 1;
                } else {
                    for i in 0..7 {
                        let start = V(self.x, s);
                        let mut z = start;
                        let mut log = vec![];
                        for k in 0..22 {
                            let j = (i + k) % 7;
                            let (t, h, f) = self.run(j, z);
                            assert!(h);
                            assert_eq!(f, k == 0);
                            log.push((j, f));
                            z = t;
                        }
                        for (j, f) in log.into_iter().rev() {
                            z = self.undo(j, z, f)
                        }
                        assert_eq!(z, start)
                    }
                    delays[0] += 1;
                }
                for &order in &orders {
                    let (m, h) = self.pass(p, order, s);
                    if order == orders[0] {
                        masks.insert(m);
                        if m != 1 && h == 127 {
                            blind += 1
                        }
                    }
                    passes += 1;
                }
            });
        }
        assert_eq!(masks.len(), 64);
        assert_eq!(delays, [2, 0, 324, 938, 350, 98, 28, 14]);
        println!("{label} 877 partitions x 5040 orders x 2 signs = {passes} round trips, {} fresh masks, {} split all-hit controls (ordered, both signs), positive edges {edges}, deadline histogram {delays:?}",masks.len(),blind);
        let (z, h, f) = self.run(0, V(self.x, false));
        assert!(h && f);
        for _ in 0..1000 {
            assert_eq!(self.run(0, z), (z, false, false))
        }
        // Same terminal and same receipt after unauthorized perfect copying
        let u = self.run(1, z);
        let fake = self.run(1, z);
        assert_eq!(u, fake);
        assert_ne!(self.run(1, V(self.x, false)), u);
    }
}
fn main() {
    independent();
    Law {
        x: 1,
        h: [2, 5, 34, 69, 176, 216, 94],
    }
    .check("E");
    Law {
        x: 14,
        h: [11, 32, 128, 10, 29, 124, 232],
    }
    .check("U");
}
