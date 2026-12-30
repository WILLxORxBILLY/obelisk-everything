//! Native lowering. Zero and unit are explicit constant columns.
use super::{bits, Machine};
use std::{
    collections::{BTreeMap, HashMap},
    fmt::Write,
};
type W = usize;
#[derive(Default)]
pub struct Net {
    gates: Vec<(bool, W, W)>,
    seen: HashMap<(bool, W, W), W>,
    outputs: Vec<(String, W)>,
    names: Vec<String>,
    params: Vec<(String, usize)>,
}
impl Net {
    fn inputs(&mut self, name: &str, n: usize) -> Vec<W> {
        assert!(self.gates.is_empty());
        self.params.push((name.to_owned(), n));
        (0..n)
            .map(|i| {
                self.names.push(format!("{name}{i}"));
                self.names.len() - 1
            })
            .collect()
    }
    fn g(&mut self, and: bool, a: W, b: W) -> W {
        let k = (and, a.min(b), a.max(b));
        if k.1 == 0 {
            return if and { 0 } else { k.2 };
        }
        if a == b {
            return if and { a } else { 0 };
        }
        if and && k.1 == 1 {
            return k.2;
        }
        if let Some(&z) = self.seen.get(&k) {
            return z;
        }
        let z = self.names.len() + self.gates.len();
        self.seen.insert(k, z);
        self.gates.push(k);
        z
    }
    fn xor(&mut self, a: W, b: W) -> W {
        self.g(false, a, b)
    }
    fn and(&mut self, a: W, b: W) -> W {
        self.g(true, a, b)
    }
    fn sum(&mut self, v: &[W]) -> W {
        if v.is_empty() {
            return 0;
        }
        if v.len() == 1 {
            return v[0];
        }
        let k = v.len() / 2;
        let a = self.sum(&v[..k]);
        let b = self.sum(&v[k..]);
        self.xor(a, b)
    }
    fn eq(&mut self, x: &[W], c: u64) -> W {
        let mut ok = 1;
        for (i, &b) in x.iter().enumerate() {
            let z = if (c >> i) & 1 == 0 { self.xor(b, 1) } else { b };
            ok = self.and(ok, z)
        }
        ok
    }
    fn less(&mut self, x: &[W], c: u64) -> W {
        if c >= 1 << x.len() {
            return 1;
        }
        let mut w = 0;
        for (i, &b) in x.iter().enumerate() {
            let nb = self.xor(b, 1);
            if (c >> i) & 1 == 0 {
                w = self.and(nb, w)
            } else {
                let p = self.and(b, w);
                w = self.xor(nb, p)
            }
        }
        w
    }
    fn add(&mut self, x: &[W], p: &[W]) -> Vec<W> {
        let mut c = 0;
        let mut v = vec![];
        for (i, &b) in p.iter().enumerate() {
            let a = *x.get(i).unwrap_or(&0);
            let q = self.xor(a, b);
            v.push(self.xor(c, q));
            if i + 1 < p.len() {
                let w = self.and(a, b);
                let z = self.and(c, q);
                c = self.xor(w, z)
            }
        }
        v
    }
    // Mutually exclusive selectors. Share bit signatures within eight-row blocks.
    fn emit(&mut self, rows: &[(W, u64)], width: usize) -> Vec<W> {
        let mut out = vec![];
        for i in 0..width {
            let v: Vec<_> = rows
                .chunks(8)
                .map(|r| {
                    let items: Vec<_> = r
                        .iter()
                        .filter(|(_, x)| (x >> i) & 1 != 0)
                        .map(|&(w, _)| w)
                        .collect();
                    self.sum(&items)
                })
                .filter(|&w| w != 0)
                .collect();
            out.push(self.sum(&v));
        }
        out
    }
    fn observe(&mut self, s: &str, v: &[W]) {
        for (i, &x) in v.iter().enumerate() {
            self.outputs.push((format!("{s}{i}"), x))
        }
    }
    fn name(&self, x: W) -> String {
        if x < self.names.len() {
            self.names[x].clone()
        } else {
            format!("w{x}")
        }
    }
    pub fn prices(&self) -> [usize; 4] {
        let k = self.gates.iter().filter(|r| r.0).count();
        [
            self.names.len() - 2,
            self.outputs.len(),
            k,
            self.gates.len() - k,
        ]
    }
    pub fn source(&self, cases: &[[u64; 3]]) -> String {
        assert!(!cases.is_empty());
        let mut buf = String::from("model Carry { case [");
        for i in 0..cases.len() {
            if i > 0 {
                buf.push(',')
            }
            write!(buf, "z{i}").unwrap();
        }
        buf.push_str("] }\n");
        let mut input = |name: &str, vs: Vec<u64>| {
            writeln!(
                buf,
                "read {name} = [{}]",
                vs.iter().map(u64::to_string).collect::<Vec<_>>().join(",")
            )
            .unwrap();
        };
        input("zero", vec![0; cases.len()]);
        input("unit", vec![1; cases.len()]);
        for (k, (name, n)) in self.params.iter().enumerate() {
            assert!(cases.iter().all(|v| v[k] < (1 << n)));
            for i in 0..*n {
                input(
                    &format!("{name}{i}"),
                    cases.iter().map(|c| (c[k] >> i) & 1).collect(),
                )
            }
        }
        for (i, &(p, a, b)) in self.gates.iter().enumerate() {
            writeln!(
                buf,
                "read w{} = {}({},{})",
                self.names.len() + i,
                if p { "change" } else { "other" },
                self.name(a),
                self.name(b)
            )
            .unwrap();
        }
        for (name, w) in &self.outputs {
            writeln!(buf, "read {name} = {}", self.name(*w)).unwrap();
        }
        buf
    }
}
impl Machine {
    pub fn circuit(&self, n: u32, t: usize, undo: bool) -> Net {
        let from = &self.layers[t];
        let to = &self.layers[t + 1];
        let (i, o) = if undo { (to, from) } else { (from, to) };
        let mut g = Net {
            names: vec!["zero".into(), "unit".into()],
            ..Net::default()
        };
        let ei = bits(i.pos.len() as u64) as usize;
        let eo = bits(o.pos.len() as u64) as usize;
        let ri = bits(i.pos.values().map(|x| x.1).max().unwrap()) as usize;
        let ro = bits(o.pos.values().map(|x| x.1).max().unwrap()) as usize;
        let x = g.inputs("key", ei);
        let j = g.inputs("ordinal", ri);
        let a = g.inputs("actor", if undo { 0 } else { n as usize });
        let mut rows = vec![];
        let out: BTreeMap<_, _> = o
            .pos
            .keys()
            .enumerate()
            .map(|(i, &e)| (e, i as u64))
            .collect();
        let mut flags = vec![];
        for (k, (&e, &(_, count))) in i.pos.iter().enumerate() {
            let w = g.eq(&x, k as u64);
            if undo {
                let mut begin = 0;
                for &(end, p, b) in &from.dec[&e] {
                    let l = g.less(&j, begin);
                    let r = g.less(&j, end);
                    let between = g.xor(l, r);
                    let m = g.and(w, between);
                    let neg = begin.wrapping_neg() & ((1 << ro) - 1);
                    rows.push((m, out[&p] | (neg << eo) | ((b as u64) << (eo + ro))));
                    flags.push(m);
                    begin = end;
                }
                assert_eq!(begin, count);
            } else {
                let ok = g.less(&j, count);
                let good = g.and(ok, w);
                for b in 1..1u8 << n {
                    if let Some(&(u, offset)) = from.enc.get(&(e, b)) {
                        let q = g.eq(&a, b as u64);
                        let m = g.and(good, q);
                        rows.push((m, out[&u] | (offset << eo)));
                        flags.push(m);
                    }
                }
            }
        }
        let data = g.emit(&rows, eo + ro + if undo { n as usize } else { 0 });
        let ok = g.sum(&flags);
        let sum = g.add(&j, &data[eo..eo + ro]);
        let y = &data[..eo];
        g.observe("y", y);
        g.observe("r", &sum);
        g.observe("a", &data[eo + ro..]);
        g.observe("v", &[ok]);
        // Expose the actual full effect on the returned code.
        if n == 6 {
            let rows: Vec<_> = out.iter().map(|(e, &k)| (g.eq(y, k), e.domain)).collect();
            let shifts: Vec<_> = out
                .iter()
                .map(|(e, &k)| (g.eq(y, k), e.shift as u64))
                .collect();
            let d = g.emit(&rows, 64);
            let s = g.emit(&shifts, 6);
            g.observe("d", &d);
            g.observe("s", &s);
            return g;
        }
        let mut read = vec![];
        let width = 1 << n;
        for (&e, &k) in &out {
            let eq = g.eq(y, k);
            read.push((eq, e.domain | ((e.shift as u64) << width)))
        }
        let v = g.emit(&read, width + n as usize);
        g.observe("d", &v[..width]);
        g.observe("s", &v[width..]);
        g
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::Code;
    impl Net {
        fn simulate(&self, input: [u64; 3]) -> [u64; 6] {
            let mut v = Vec::with_capacity(self.names.len() + self.gates.len());
            v.extend([0, 1]);
            for (k, (_, n)) in self.params.iter().enumerate() {
                assert!(input[k] < (1 << n));
                for i in 0..*n {
                    v.push((input[k] >> i) & 1)
                }
            }
            for &(p, a, b) in &self.gates {
                v.push(if p { v[a] & v[b] } else { v[a] ^ v[b] })
            }
            let mut out = [0; 6];
            for (s, w) in &self.outputs {
                let i = "yradsv".find(&s[..1]).unwrap();
                out[i] |= v[*w] << s[1..].parse::<usize>().unwrap()
            }
            out
        }
    }
    fn bank(m: &Machine, n: u32, t: usize, undo: bool, all: bool) -> usize {
        let g = m.circuit(n, t, undo);
        let i = t + usize::from(undo);
        let o = t + usize::from(!undo);
        let src: Vec<_> = m.effects(i).collect();
        let dst: BTreeMap<_, _> = m
            .effects(o)
            .enumerate()
            .map(|(i, (e, _))| (e, i as u64))
            .collect();
        let mut passed = 0;
        let mut run = |k, j, a: u64| {
            let row = g.simulate([k, j, a]);
            let result = src.get(k as usize).and_then(|&(e, _)| {
                let c = Code { e, t: i, j };
                if undo {
                    m.pop(c)
                } else {
                    m.append(c, a as u8).map(|x| (x, 0))
                }
            });
            if let Some((c, b)) = result {
                assert_eq!(
                    row,
                    [dst[&c.e], c.j, b as u64, c.e.domain, c.e.shift as u64, 1]
                );
                passed += 1;
            } else {
                assert_eq!(row[5], 0)
            }
        };
        if all {
            for k in 0..1 << g.params[0].1 {
                for j in 0..1 << g.params[1].1 {
                    for a in 0..1 << g.params[2].1 {
                        run(k, j, a)
                    }
                }
            }
        } else {
            let keys: BTreeMap<_, _> = src
                .iter()
                .enumerate()
                .map(|(i, (e, _))| (*e, i as u64))
                .collect();
            for (&(e, b), &(u, start)) in &m.layers[t].enc {
                let size = m.layers[t].pos[&e].1;
                for j in [0, size - 1] {
                    if undo {
                        run(keys[&u], start + j, 0)
                    } else {
                        run(keys[&e], j, b as u64)
                    }
                }
            }
        }
        passed
    }
    #[test]
    fn all_patterns() {
        for (n, h) in [(2, 5), (4, 3)] {
            let m = Machine::new(n, h);
            for t in 0..h {
                for undo in [false, true] {
                    assert_eq!(bank(&m, n, t, undo, true) as u64, m.size(t + 1))
                }
            }
        }
    }
    #[test]
    fn star() {
        let m = Machine::incoming(6, 10, 1, 4);
        assert_eq!(m.size(1), 16862860541952);
        for undo in [false, true] {
            assert_eq!(bank(&m, 6, 0, undo, false), 1056)
        }
    }
}
