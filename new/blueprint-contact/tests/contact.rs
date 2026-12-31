//! Independent scalar replay of the eight-dimensional responding installation.
use std::collections::BTreeSet;
const E: u8 = 64;
const F: u8 = 128;
const STD: u16 = 16897;

struct Space {
    row: [u8; 256],
    tag: [u8; 64],
}
fn parity(x: u8) -> u8 {
    (x.count_ones() % 2) as u8
}
impl Space {
    fn new(mut law: u16, chart: u8) -> Self {
        let mut row = [0; 256];
        let mut tag = [0; 64];
        let mut q = std::array::from_fn::<_, 64, _>(|x| parity(x as u8 & chart));
        for i in 0..6 {
            for j in i + 1..6 {
                if law & 1 != 0 {
                    for (x, r) in row.iter_mut().enumerate() {
                        *r ^= (((x >> i & 1) << j) | ((x >> j & 1) << i)) as u8;
                    }
                    for (x, b) in q.iter_mut().enumerate() {
                        *b ^= ((x >> i) & (x >> j) & 1) as u8;
                    }
                }
                law >>= 1;
            }
        }
        for (x, r) in row.iter_mut().enumerate() {
            *r |= ((x as u8 & E) << 1) | ((x as u8 & F) >> 1);
            assert_eq!(*r == 0, x == 0);
        }
        for x in 1..64 {
            tag[x] = x as u8 | ((1 ^ q[x]) << 6);
        }
        Self { row, tag }
    }
    fn b(&self, a: u8, x: u8) -> u8 {
        parity(self.row[a as usize] & x)
    }
    fn t(&self, a: u8, x: u8) -> u8 {
        x ^ (a * self.b(a, x))
    }
    fn hit(&self, a: u8, x: u8) -> u8 {
        self.t(a, x) ^ self.t(a ^ E, x)
    }
    fn mask(&self, c: u8, w: u8) -> u8 {
        self.t(w ^ F, c) ^ c ^ self.t(E ^ F, c)
    }
    fn acquire(&self, law: u16, chart: u8) -> [u8; 64] {
        assert_eq!(self.tag[1..8].iter().fold(0, |v, x| v ^ x), E);
        for w in 0..128 {
            assert_eq!(self.mask(E, w), w);
            assert_eq!(self.mask(0, w), 0);
        }
        let mut axes = [0; 6];
        let mut edges = [[0; 6]; 6];
        let mut k = 0;
        for (i, axis) in axes.iter_mut().enumerate() {
            let a = self.tag[1 << i];
            let role = self.t(F ^ E, self.t(F, a) ^ a);
            *axis = a ^ role;
            assert_eq!(*axis, 1 << i);
            assert_eq!(self.t(role, F ^ E), F | (((chart >> i) & 1) << 6));
            for j in i + 1..6 {
                let m = self.hit(a, self.tag[1 << j]);
                assert_eq!(self.t(m, F), F | ((((law >> k) & 1) as u8) << 6));
                edges[i][j] = m;
                edges[j][i] = m;
                k += 1;
            }
        }
        std::array::from_fn(|x| {
            let mut y = 0;
            for (j, &axis) in axes.iter().enumerate() {
                let c = edges
                    .iter()
                    .enumerate()
                    .filter(|(i, _)| x & (1 << i) != 0)
                    .fold(0, |v, (_, r)| v ^ r[j]);
                y ^= self.mask(c, y ^ axis);
            }
            if x != 0 {
                assert_eq!(y, 1u8 << (7 - self.row[x].leading_zeros()));
                assert_eq!(self.b(y, self.tag[x]), 1);
            }
            y
        })
    }
    fn issue(&self, word: &[u8], x: u8, y: u8, dual1: u8, mut v: u8, undo: bool) -> u8 {
        for k in 0..word.len() {
            let actor = match word[if undo { word.len() - 1 - k } else { k }] {
                b'x' => x,
                b'y' => y,
                b'3' => E,
                b'5' => F ^ 1,
                b'8' => dual1,
                _ => unreachable!(),
            };
            v = self.t(actor, v);
        }
        v
    }
    fn scan(&self, h: u8, t: u8, y: u8, d1: u8) {
        let v = F ^ ((1 ^ self.b(F, t)) * y);
        let k = v ^ t;
        let g = self.t(k, h);
        assert_eq!(self.b(g, t), u8::from(h != F));
        let active = self.t(g, t);
        assert_eq!(active != t, h != F);
        assert_eq!(self.t(g, active), t);
        let answer = self.t(t, g);
        let restored = self.t(v, self.t(k, answer));
        assert_eq!(restored, h);
        assert_eq!(self.t(v, self.t(k, g)) == h, h == F);
        for b in [F, F ^ E] {
            let tmp = self.issue(AND, restored, b, d1, F, false);
            for old in [F, F ^ E] {
                let out = self.issue(XOR, tmp, 0, d1, old, false);
                assert_eq!(out, old ^ ((h & b) & E));
                assert_eq!(self.issue(XOR, tmp, 0, d1, out, true), old);
            }
            assert_eq!(self.issue(AND, restored, b, d1, tmp, true), F);
        }
    }
    fn contact(&self, addr: usize, dual: &[u8; 64], fan: &[Gate]) -> u8 {
        let mut r = [F; 99];
        for (j, v) in r[..6].iter_mut().enumerate() {
            *v |= (((addr >> j) & 1) as u8) << 6;
        }
        let start = r;
        let issue = |r: &mut [u8; 99], &(dst, x, y, back): &Gate, undo: bool| {
            let word = if x == y { NEG } else { AND };
            r[dst] = self.issue(word, r[x], r[y], dual[1], r[dst], undo ^ back);
        };
        for gate in fan {
            issue(&mut r, gate, false);
        }
        assert_eq!(r[..6], start[..6]);
        assert_eq!(r[69..], start[69..]);
        let mut chosen = 0;
        for (x, &name) in self.tag.iter().enumerate().skip(1) {
            let s = r[5 + x] ^ F;
            assert_eq!(s, if x == addr { E } else { 0 });
            let g = self.mask(s, dual[x]);
            let active = self.t(g, name);
            let response = self.t(name, g);
            assert_eq!(active, name ^ if x == addr { dual[x] } else { 0 });
            assert_eq!(self.hit(active, name), s);
            assert_eq!(self.t(g, active), name);
            assert_eq!(self.t(name, response), g);
            chosen ^= response ^ g;
            self.scan(r[5 + x], name, dual[x], dual[1]);
        }
        assert_eq!(chosen, self.tag[addr]);
        for gate in fan.iter().rev() {
            issue(&mut r, gate, true);
        }
        assert_eq!(r, start);
        chosen
    }
    fn signature(&self, rho: u8) -> u64 {
        self.tag
            .iter()
            .fold(0, |v, &x| (v << 1) | u64::from(self.b(rho, x)))
    }
    fn readers(&self) -> BTreeSet<u8> {
        // Generate the physical transport orbit, keeping e-shifted readers distinct.
        let mut seen = BTreeSet::from([F]);
        let mut todo = vec![F];
        while let Some(r) = todo.pop() {
            for &actor in &self.tag[1..] {
                let next = self.t(actor, r);
                if seen.insert(next) {
                    todo.push(next);
                }
            }
        }
        assert_eq!(seen.len(), 72);
        let mut readings = BTreeSet::new();
        for &r in &seen {
            assert!(seen.contains(&(r ^ E)));
            assert_ne!(self.b(F, r), self.b(F, r ^ E));
            assert_eq!(self.signature(r), self.signature(r ^ E));
            readings.insert(self.signature(r));
        }
        assert_eq!(readings.len(), 36);
        seen
    }
}

const NEG: &[u8] = b"x35x5x";
const AND: &[u8] = b"3x5y585x5y385";
const XOR: &[u8] = b"x358x5x5x853x3";
type Gate = (usize, usize, usize, bool);
fn fan() -> Vec<Gate> {
    let literal = |i, v| if v == 0 { 69 + i } else { i };
    let mut w: Vec<Gate> = (0..6).map(|i| (69 + i, i, i, false)).collect();
    for k in [0, 3] {
        let base = 75 + 4 * k;
        for v in 0..4 {
            w.push((base + v, literal(k, v & 1), literal(k + 1, v >> 1), false));
        }
        for v in 0..8 {
            w.push((base + 4 + v, base + v % 4, literal(k + 2, v >> 2), false));
        }
    }
    let front = w.len();
    for a in 1..64 {
        w.push((5 + a, 79 + a % 8, 91 + a / 8, false));
    }
    for i in (0..front).rev() {
        let (dst, x, y, _) = w[i];
        w.push((dst, x, y, true));
    }
    w
}

#[test]
fn all_addresses_and_two_recipient_transport() {
    let schedule = fan();
    let mut triples = 0;
    for law in [STD, 17474, 0x7fff, 656] {
        let mut plus = 0;
        for chart in 0..64 {
            let s = Space::new(law, chart);
            if s.tag.iter().filter(|&&v| v & E != 0).count() != 35 {
                continue;
            }
            plus += 1;
            let dual = s.acquire(law, chart);
            let readers = s.readers();
            for addr in 0..64 {
                let actor = s.contact(addr, &dual, &schedule);
                for &rho in &readers {
                    let moved = s.t(actor, rho);
                    assert_eq!(s.t(actor, moved), rho);
                    assert_eq!(s.t(actor, rho ^ E), moved ^ E);
                    for &v in &s.tag[1..] {
                        let out = s.t(actor, v);
                        assert_eq!(out, s.tag[s.t(addr as u8, v & 63) as usize]);
                        assert_eq!(s.b(moved, out), s.b(rho, v));
                        assert_eq!(s.t(actor, out), v);
                        triples += 1;
                    }
                }
            }
        }
        assert_eq!(plus, 36);
    }
    assert_eq!(triples, 41_803_776);
    println!(
        "144 installations, 9216 complete address fans and inverses, {triples} transported triples"
    );
}

#[test]
fn silent_lift_and_positive_role() {
    let s = Space::new(STD, 0);
    let path = [s.tag[1], s.tag[4], s.tag[5]];
    assert!(path.iter().all(|&a| path.iter().all(|&b| s.b(a, b) == 0)));
    assert_eq!(path[0] ^ path[1] ^ path[2], E);
    let r = path.iter().fold(F, |r, &a| s.t(a, r));
    assert_eq!(r, F ^ E);
    assert_eq!(s.signature(r), s.signature(F));
    assert_ne!(s.b(F, r), s.b(F, F));
    assert_eq!(path.iter().rev().fold(r, |r, &a| s.t(a, r)), F);

    let (a, b, c) = (s.tag[1], s.tag[2], s.tag[3]);
    assert_eq!(s.t(a, b), c);
    assert_eq!(s.t(a, c), b);
    assert_eq!((s.b(F, a), s.b(F, b), s.b(F, c)), (1, 1, 0));
    assert_eq!(s.b(s.t(a, F), c), 1);
    let shifted = Space::new(STD, 1);
    assert_eq!(s.row, shifted.row);
    assert_eq!(shifted.t(shifted.tag[1], shifted.tag[2]), shifted.tag[3]);
    assert_eq!(shifted.b(F, shifted.tag[3]), 1);
}
