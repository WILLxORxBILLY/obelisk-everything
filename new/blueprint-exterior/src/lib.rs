//! Literal guarded effects, complete prefix counts, compiled causal blocks.
use std::collections::{BTreeMap, HashMap};
#[derive(Clone, Copy, Debug, Hash, PartialEq, Eq, PartialOrd, Ord)]
pub struct Effect {
    pub domain: u64,
    pub shift: u8,
}
pub fn hit(x: u8, a: u8) -> bool {
    (((x & 0x55) << 1 | (x & 0xaa) >> 1) & a).count_ones() % 2 == 1
}
pub fn bits(n: u64) -> u32 {
    64 - (n - 1).leading_zeros()
}
pub struct Space {
    pub rank: u32,
    pub masks: Vec<u64>,
}
impl Space {
    pub fn new(rank: u32) -> Self {
        assert!([2, 4, 6].contains(&rank));
        let masks = (0..1u8 << rank)
            .map(|a| {
                (1..1u8 << rank)
                    .filter(|&x| hit(x, a))
                    .map(|x| 1u64 << x)
                    .sum()
            })
            .collect();
        Self { rank, masks }
    }
    pub fn identity(&self) -> Effect {
        Effect {
            domain: (u64::MAX >> (64 - self.masks.len())) & !1,
            shift: 0,
        }
    }
    pub fn act(&self, e: Effect, a: u8) -> Option<Effect> {
        let m = *self.masks.get(a as usize)?;
        let d = e.domain & if hit(e.shift, a) { !m } else { m };
        (d != 0).then_some(Effect {
            domain: d,
            shift: e.shift ^ a,
        })
    }
    pub fn actors(&self) -> std::ops::Range<u8> {
        1..self.masks.len() as u8
    }
    pub fn next(&self, p: &BTreeMap<Effect, u64>) -> BTreeMap<Effect, u64> {
        let mut q = HashMap::<Effect, u64>::new();
        for (&e, &c) in p {
            for a in self.actors() {
                if let Some(t) = self.act(e, a) {
                    let v = q.entry(t).or_default();
                    *v = v.checked_add(c).unwrap();
                }
            }
        }
        q.into_iter().collect()
    }
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Code {
    pub t: usize,
    pub e: Effect,
    pub j: u64,
}
#[derive(Default)]
struct Layer {
    // base within globally packed range and incoming block starts
    pos: BTreeMap<Effect, (u64, u64)>,
    ends: Vec<(u64, Effect)>,
    enc: BTreeMap<(Effect, u8), (Effect, u64)>,
    dec: BTreeMap<Effect, Vec<(u64, Effect, u8)>>,
    size: u64,
}
pub struct Machine {
    layers: Vec<Layer>,
}
impl Machine {
    pub fn new(n: u32, h: usize) -> Self {
        assert!(n <= 4 && h <= 12);
        let v = Space::new(n);
        let mut layers = vec![];
        let mut p = BTreeMap::from([(v.identity(), 1u64)]);
        for t in 0..=h {
            let mut l = Layer::default();
            for (&e, &c) in &p {
                l.pos.insert(e, (l.size, c));
                l.size += c;
                l.ends.push((l.size, e));
            }
            if t < h {
                let mut q = BTreeMap::new();
                for a in v.actors() {
                    for (&e, &c) in &p {
                        if let Some(u) = v.act(e, a) {
                            let b = q.entry(u).or_insert(0);
                            l.enc.insert((e, a), (u, *b));
                            *b += c;
                            l.dec.entry(u).or_default().push((*b, e, a));
                        }
                    }
                }
                p = q;
            }
            layers.push(l);
        }
        Self { layers }
    }
    pub fn size(&self, t: usize) -> u64 {
        self.layers[t].size
    }
    pub fn pack(&self, x: Code) -> Option<u64> {
        let &(b, c) = self.layers.get(x.t)?.pos.get(&x.e)?;
        (x.j < c).then(|| b + x.j)
    }
    pub fn unpack(&self, t: usize, z: u64) -> Option<Code> {
        let l = self.layers.get(t)?;
        let e = l.ends.get(l.ends.partition_point(|&(k, _)| k <= z))?.1;
        Some(Code {
            t,
            e,
            j: z - l.pos[&e].0,
        })
    }
    pub fn append(&self, x: Code, a: u8) -> Option<Code> {
        self.pack(x)?;
        let &(e, b) = self.layers[x.t].enc.get(&(x.e, a))?;
        Some(Code {
            t: x.t + 1,
            e,
            j: b + x.j,
        })
    }
    pub fn pop(&self, x: Code) -> Option<(Code, u8)> {
        self.pack(x)?;
        let t = x.t.checked_sub(1)?;
        let v = self.layers[t].dec.get(&x.e)?;
        let i = v.partition_point(|&(k, _, _)| k <= x.j);
        let &(_, e, a) = v.get(i)?;
        Some((
            Code {
                t,
                e,
                j: x.j - if i == 0 { 0 } else { v[i - 1].0 },
            },
            a,
        ))
    }
    pub fn effects(&self, t: usize) -> impl Iterator<Item = (Effect, u64)> + '_ {
        self.layers[t].pos.iter().map(|(&e, &(_, c))| (e, c))
    }
    pub fn block_count(&self, t: usize) -> usize {
        self.layers[t].enc.len()
    }
}
pub mod factor;
pub mod gates;
impl Machine {
    /// Exact restriction to the incoming star of the supplied singleton effect.
    /// Input ordinals follow factor::Counter, not the dense rank-four ordering.
    pub fn incoming(n: u32, h: usize, x: u64, y: u64) -> Self {
        assert!(matches!(n, 2 | 4 | 6) && h > 0 && h <= 10);
        let v = Space::new(n);
        let e = factor::Effect::singleton(n as usize, x, y);
        let dst = Effect {
            domain: 1 << x,
            shift: (x ^ y) as u8,
        };
        let mut counter = factor::Counter::default();
        let total = u64::try_from(counter.count(h, &e)).unwrap();
        assert!(total > 0);
        let (mut from, mut to) = (Layer::default(), Layer::default());
        let mut j = 0u64;
        while j < total {
            let (p, k, a) = counter.pop(h, &e, j as u128).unwrap();
            assert_eq!(k, 0);
            let (d, s) = p.describe(n);
            let u = Effect {
                domain: d,
                shift: s as u8,
            };
            assert_eq!(v.act(u, a as u8), Some(dst));
            let c = u64::try_from(counter.count(h - 1, &p)).unwrap();
            assert!(c > 0);
            assert!(from.pos.insert(u, (0, c)).is_none()); // shift fixes the last actor
            from.enc.insert((u, a as u8), (dst, j));
            j += c;
            from.dec.entry(dst).or_default().push((j, u, a as u8));
        }
        assert_eq!(total, j);
        for (&u, v) in &mut from.pos {
            v.0 = from.size;
            from.size += v.1;
            from.ends.push((from.size, u))
        }
        to.pos.insert(dst, (0, j));
        to.ends.push((j, dst));
        to.size = j;
        Self {
            layers: vec![from, to],
        }
    }
}
