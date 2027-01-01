//! Fixed-pivot carrier for these two paths. Metadata protection belongs to Gate.
//! Each virtual role is one coefficient mask and one relation-sign bit.
use crate::{b, installation, rank, roots, Bank, Word, H};
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
struct Shadow {
    c: u8,
    d: u8,
}
#[derive(Clone, Debug, Eq, PartialEq)]
struct Packed {
    g: [u8; 8],
    signs: u8,
    extra: Vec<Shadow>,
}
fn pick(m: u8, i: usize) -> u8 {
    (m >> i) & 1
}
impl Packed {
    fn new(t: char) -> Self {
        Self {
            g: roots(t),
            signs: 0,
            extra: vec![],
        }
    }
    fn mask(&self, i: usize) -> Shadow {
        if i < 8 {
            Shadow { c: 1 << i, d: 0 }
        } else {
            self.extra[i - 8]
        }
    }
    fn role(&self, i: usize) -> (u8, Word) {
        let Shadow { c, d } = self.mask(i);
        let grade = (0..8)
            .filter(|j| pick(c, *j) == 1)
            .fold(0, |v, j| v ^ self.g[j]);
        (grade, Word::at(grade).neg(d ^ crate::dot(self.signs, c)))
    }
    fn product(&self, x: usize, a: usize) -> Shadow {
        assert!(x < 8 && a < 8 && x != a && b(self.g[x], self.g[a]) == 1);
        let wx = Word::at(self.g[x]);
        let wa = Word::at(self.g[a]);
        Shadow {
            c: (1 << x) | (1 << a),
            d: wx.mul(wa).s,
        }
    }
    fn open(&mut self, x: usize, a: usize) {
        self.extra.push(self.product(x, a));
    }
    fn close(&mut self, x: usize, a: usize) {
        let last = *self.extra.last().unwrap();
        assert_eq!(last, self.product(x, a));
        self.extra.pop();
    }
    fn step(&mut self, i: usize, j: usize, silent: bool, undo: bool, flip: u8) -> u8 {
        let (a, u) = self.role(i);
        let (x, v) = self.role(j);
        let h = b(a, x);
        if silent {
            assert_eq!((i, j, h), (6, 8, 0));
        } else if h == 0 {
            return h;
        }
        let Shadow { c, d } = self.mask(i);
        let f = if undo { u.inv() } else { u };
        let new = v.mul(f).neg(flip);
        let carry = new.s ^ v.s ^ u.s;
        if j < 8 {
            assert_eq!(pick(c, j), 0, "pivot required on other paths");
            for r in &mut self.extra {
                if pick(r.c, j) == 1 {
                    r.c ^= c;
                    r.d ^= d ^ carry;
                }
            }
            self.g[j] ^= a;
            self.signs ^= (new.s ^ v.s) << j;
        } else {
            let r = &mut self.extra[j - 8];
            r.c ^= c;
            r.d ^= d ^ carry;
        }
        assert_eq!(self.role(j), (a ^ x, new));
        assert_eq!(rank(self.g.into_iter().map(u16::from)), 8);
        h
    }
    fn phase(&self) -> u8 {
        let rel = self.extra[1];
        let now = self.product(7, 6);
        assert_eq!(rel.c, now.c);
        rel.d ^ now.d
    }
    fn repair(&mut self, measured: u8) {
        self.signs ^= measured << 7;
        for r in &mut self.extra {
            r.d ^= measured & pick(r.c, 7);
        }
    }
    fn check(&self, a: &Bank) {
        // Offline cross-check. No values flow from a to the packed implementation.
        assert_eq!(self.extra.len() + 8, a.slots.len());
        for (i, r) in a.slots.iter().enumerate() {
            assert_eq!(self.role(i), (r.g, r.w));
        }
    }
}
pub(crate) fn compare(tag: char, word: [u8; 8], fault: i8) {
    let mut p = Packed::new(tag);
    let original = p.clone();
    let mut a = Bank::new(tag);
    p.open(0, 1);
    a.open(0, 1);
    p.check(&a);
    p.step(6, 8, true, false, 0);
    a.silent64(false);
    p.check(&a);
    for (i, j) in installation(tag) {
        assert_eq!(p.step(i, j, false, false, 0), 1);
        a.hit(i, j, false, 0);
        p.check(&a);
    }
    let axes = [6, 1, 8, 5, if tag == 'E' { 2 } else { 3 }];
    assert_eq!(axes.map(|i| p.role(i).0), H);
    p.open(7, 6);
    a.open(7, 6);
    p.check(&a);
    for k in 0..8 {
        if k == 4 {
            let before = p.clone();
            assert_eq!(p.step(axes[4], 7, false, false, 0), 0);
            assert_eq!(p, before);
            assert_eq!(a.bit(axes[4], 7), 0);
        }
        let i = axes[word[k] as usize];
        let f = u8::from(k as i8 == fault);
        assert_eq!(p.step(i, 7, false, false, f), 1);
        a.hit(i, 7, false, f);
        p.check(&a);
    }
    let theta = p.phase();
    p.repair(theta);
    assert_eq!(p.phase(), 0);
    assert_eq!(theta, a.terminal());
    a.slots[7].w = a.slots[7].w.neg(theta);
    p.check(&a);
    p.close(7, 6);
    a.close(7, 6);
    for (i, j) in installation(tag).into_iter().rev() {
        assert_eq!(p.step(i, j, false, true, 0), 1);
        a.hit(i, j, true, 0);
        p.check(&a);
    }
    p.step(6, 8, true, true, 0);
    a.silent64(true);
    p.check(&a);
    p.close(0, 1);
    a.close(0, 1);
    assert_eq!(p, original);
    p.check(&a);
}
