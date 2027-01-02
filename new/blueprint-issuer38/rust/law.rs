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

const N: usize = 7;
type Slots = [V; N];
type Wire = [usize; N];
struct Ring {
    x: u8,
    h: [u8; N],
}
fn mark(d: u8, v: u8, z: u8) -> u8 {
    turn(v, produce(z, produce(v, d ^ z)))
}
fn launch(d: u8, v: u8, z: u8) -> u8 {
    d ^ produce(v, d ^ v ^ z)
}
fn enter(d: u8, r: u8, z: u8) -> u8 {
    turn(turn(r, r ^ produce(d, z)), d)
}
fn send(d: u8, v: u8, z: u8, r: u8) -> u8 {
    produce(v, produce(z, v ^ turn(d, z ^ r)))
}
fn carry(d: u8, v: u8, z: u8, r: u8) -> u8 {
    produce(v, turn(z, turn(d, produce(z, r))))
}
impl Ring {
    fn head(&self, i: usize) -> (u8, u8) {
        (self.h[i], self.h[(i + 6) % 7])
    }
    fn cycle(&self, i: usize, z: u8, root: bool) -> u8 {
        let (d, v) = self.head(i);
        let m = mark(d, v, z);
        let c = self.x ^ self.h[(i + 1) % 7];
        let base = if root { launch(d, v, z) } else { z };
        base ^ turn(c, turn(z, m) ^ m)
    }
    fn panel(&self, p: Wire, s: Slots, inhibit: bool) -> ([u8; N], u8, u8) {
        let (mut h, mut o, mut r, mut a) = (0, 0, 0, [0; N]);
        for i in 0..N {
            let (d, v) = self.head(i);
            let z = s[p[i]].0;
            let m = mark(d, v, z);
            if m != 0 {
                o |= 1 << i
            }
            let u = if i == 0 {
                launch(d, v, z)
            } else {
                enter(d, r, z)
            };
            a[i] = u;
            assert!(eta(u, u));
            if b(z, u) {
                h |= 1 << i
            }
            r = if !inhibit || i == 0 {
                m
            } else {
                send(d, v, z, r)
            };
        }
        (a, h, o)
    }
    fn check(&self, label: &str) {
        let mut cases = vec![[0; N]];
        for i in 1..N {
            let mut more = vec![];
            for p in cases {
                for j in 0..=p[..i].iter().max().unwrap() + 1 {
                    let mut q = p;
                    q[i] = j;
                    more.push(q)
                }
            }
            cases = more
        }
        assert_eq!(cases.len(), 877);
        let (mut edges, mut osc, mut leaks, mut late) = (0, 0, 0, 0);
        let mut histogram = [0; N + 1];
        for p in cases {
            let k = p.iter().position(|&x| x != 0).unwrap_or(N); // assertions only
            let depth = N.min(k + 1);
            histogram[depth] += 1;
            for sign in [false, true] {
                let init = [V(self.x, sign); N];
                for i in 0..N {
                    let mut s = init;
                    let u = self.h[i];
                    let slot = p[i];
                    s[slot] = lift(u, s[slot], false);
                    let start = s;
                    for step in 0..4 {
                        for j in 0..N {
                            let z = s[p[j]];
                            let a = self.cycle(j, z.0, false);
                            assert_eq!(self.cycle(j, z.0, i == j), a);
                            let after = lift(a, z, false);
                            assert_eq!(z != after, i == j);
                            assert_eq!(lift(a, after, true), z);
                            if i == j {
                                assert_eq!(a, self.x ^ self.h[(i + 1) % 7])
                            }
                            osc += 1;
                        }
                        s[slot] = lift(self.cycle(i, s[slot].0, false), s[slot], false);
                        if step == 1 {
                            assert_eq!(s[slot], V(start[slot].0, !start[slot].1))
                        }
                    }
                    assert_eq!(s, start);
                    assert_eq!(lift(u, s[slot], true), init[slot]);
                    for j in 0..N {
                        let a = self.cycle(j, self.x, i == j);
                        assert_eq!(a, if j == i { u } else { self.x });
                        assert_eq!(self.cycle(j, self.x, false), self.x);
                    }
                }
                let mut s = init;
                let mut tape = vec![];
                let mut r = 0;
                for i in 0..=N {
                    let (a, h, o) = self.panel(p, s, true);
                    assert_eq!(h, if i < depth { 1 << i } else { 0 });
                    for j in 0..N {
                        let z = s[p[j]];
                        let y = lift(a[j], z, false);
                        assert_eq!(z != y, h >> j & 1 == 1);
                        assert_eq!(lift(a[j], y, true), z);
                        edges += 1;
                    }
                    if i == depth {
                        assert_eq!(o, (1 << (k - 1)) | if k < N { 1 << k } else { 0 });
                        assert_eq!(b(self.h[6], s[0].0), k == N);
                        assert_eq!(o & (o >> 1) != 0, k < N);
                        if self.panel(p, s, false).1 != 0 {
                            leaks += 1
                        }
                        if k == 6 {
                            late += 1
                        }
                    }
                    if i == N {
                        break;
                    }
                    let (d, v) = self.head(i);
                    let z = s[p[i]].0;
                    let y = if i == 0 {
                        launch(d, v, z)
                    } else {
                        enter(d, r, z)
                    };
                    assert_eq!(a[i], y);
                    tape.push((p[i], y));
                    s[p[i]] = lift(y, s[p[i]], false);
                    r = if i == 0 {
                        mark(d, v, s[p[i]].0)
                    } else {
                        carry(d, v, z, r)
                    };
                }
                for (j, a) in tape.into_iter().rev() {
                    s[j] = lift(a, s[j], true)
                }
                assert_eq!(s, init);
            }
        }
        assert!(leaks > 0 && late == 2);
        // If the installation mirrors every write across an illicit split,
        // every name sees the common current grade. This defeats the classifier.
        let private = [0, 1, 2, 3, 4, 5, 6];
        let mut s = [V(self.x, false); 7];
        for i in 0..7 {
            let (a, h, o) = self.panel(private, s, true);
            assert_eq!((a, h, o), self.panel([0; 7], s, true));
            s = [lift(a[i], s[i], false); 7]
        }
        assert!(b(self.h[6], s[0].0));
        println!("{label} depths {histogram:?} over 877 layouts. Both launch signs. Linear scan vs chain, all offers {edges}. Orbit all granted heads and phases {osc}. Without inhibition {leaks} live escapes. Final hit collisions {late}. Mirrored split agrees.");
    }
}
fn main() {
    Ring {
        x: 1,
        h: [2, 5, 34, 69, 176, 216, 94],
    }
    .check("E");
    Ring {
        x: 14,
        h: [11, 32, 128, 10, 29, 124, 232],
    }
    .check("U");
}
