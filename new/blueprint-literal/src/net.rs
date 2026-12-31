use std::{cell::RefCell, collections::HashMap, fmt::Write};
pub type Bit = usize;
#[derive(Default)]
struct Bank {
    seen: HashMap<(bool, Bit, Bit), Bit>,
    gates: Vec<(bool, Bit, Bit)>,
    names: Vec<String>,
    outs: Vec<(String, Bit)>,
}
pub struct Net(RefCell<Bank>);
impl Default for Net {
    fn default() -> Self {
        Self::new()
    }
}
impl Net {
    pub fn new() -> Self {
        Self(RefCell::new(Bank {
            names: vec!["zero".into(), "unit".into()],
            ..Bank::default()
        }))
    }
    pub fn input<const N: usize>(&self, name: &str) -> [Bit; N] {
        let mut d = self.0.borrow_mut();
        assert!(d.gates.is_empty());
        std::array::from_fn(|i| {
            d.names.push(format!("{name}{i}"));
            d.names.len() - 1
        })
    }
    pub fn output(&self, name: &str, x: &[Bit]) {
        let mut d = self.0.borrow_mut();
        for (i, &v) in x.iter().enumerate() {
            d.outs.push((format!("{name}{i}"), v))
        }
    }
    fn gate(&self, p: bool, x: Bit, y: Bit) -> Bit {
        let (a, b) = (x.min(y), x.max(y));
        if a == 0 {
            return if p { 0 } else { b };
        }
        if a == b {
            return if p { a } else { 0 };
        }
        if p && a == 1 {
            return b;
        }
        let mut d = self.0.borrow_mut();
        let key = (p, a, b);
        if let Some(&i) = d.seen.get(&key) {
            return i;
        }
        let i = d.names.len() + d.gates.len();
        d.gates.push(key);
        d.seen.insert(key, i);
        i
    }
    pub fn and(&self, a: Bit, b: Bit) -> Bit {
        self.gate(true, a, b)
    }
    pub fn xor(&self, a: Bit, b: Bit) -> Bit {
        self.gate(false, a, b)
    }
    pub fn or(&self, a: Bit, b: Bit) -> Bit {
        self.xor(self.xor(a, b), self.and(a, b))
    }
    pub fn not(&self, a: Bit) -> Bit {
        self.xor(1, a)
    }
    pub fn sel(&self, c: Bit, y: Bit, n: Bit) -> Bit {
        self.xor(n, self.and(c, self.xor(y, n)))
    }
    pub fn any(&self, v: &[Bit]) -> Bit {
        v.iter().fold(0, |x, &b| self.or(x, b))
    }
    pub fn all(&self, v: &[Bit]) -> Bit {
        v.iter().fold(1, |x, &b| self.and(x, b))
    }
    pub fn parity(&self, v: &[Bit]) -> Bit {
        match v.len() {
            0 => 0,
            1 => v[0],
            m => self.xor(self.parity(&v[..m / 2]), self.parity(&v[m / 2..])),
        }
    }
    pub fn eqk(&self, x: &[Bit], k: usize) -> Bit {
        if k >> x.len() != 0 {
            return 0;
        }
        x.iter().enumerate().fold(1, |c, (i, &b)| {
            self.and(c, if k >> i & 1 == 1 { b } else { self.not(b) })
        })
    }
    pub fn eq(&self, x: &[Bit], y: &[Bit]) -> Bit {
        assert_eq!(x.len(), y.len());
        x.iter()
            .zip(y)
            .fold(1, |c, (&a, &b)| self.and(c, self.not(self.xor(a, b))))
    }
    pub fn arith<const N: usize>(&self, a: &[Bit; N], b: &[Bit; N], sub: bool) -> ([Bit; N], Bit) {
        let mut c = sub as usize;
        let out = std::array::from_fn(|i| {
            let x = a[i];
            let y = self.xor(b[i], sub as usize);
            let p = self.xor(x, y);
            let z = self.xor(c, p);
            c = self.xor(x, self.and(p, self.xor(x, c)));
            z
        });
        (out, c)
    }
    pub fn stats(&self) -> (usize, usize) {
        let d = self.0.borrow();
        let n = d.gates.iter().filter(|e| e.0).count();
        (n, d.gates.len() - n)
    }
    pub fn pins(&self) -> Vec<String> {
        self.0.borrow().names[2..].to_vec()
    }
    pub fn taps(&self) -> Vec<String> {
        self.0.borrow().outs.iter().map(|p| p.0.clone()).collect()
    }
    pub fn eval(&self, inputs: &[u64]) -> Vec<u64> {
        let d = self.0.borrow();
        assert_eq!(inputs.len() + 2, d.names.len());
        let mut v = Vec::with_capacity(d.names.len() + d.gates.len());
        v.extend([0, !0]);
        v.extend_from_slice(inputs);
        for &(p, a, b) in &d.gates {
            v.push(if p { v[a] & v[b] } else { v[a] ^ v[b] })
        }
        d.outs.iter().map(|p| v[p.1]).collect()
    }
    pub fn source(&self) -> String {
        let d = self.0.borrow();
        let mut s = String::from("model Literal { case [z0] }\n");
        let mut names = d.names.clone();
        for (i, n) in names.iter().enumerate() {
            writeln!(s, "read {n} = [{}]", usize::from(i == 1)).unwrap()
        }
        for &(p, a, b) in &d.gates {
            let n = format!("w{}", names.len());
            writeln!(
                s,
                "read {n} = {}({},{})",
                if p { "change" } else { "other" },
                names[a],
                names[b]
            )
            .unwrap();
            names.push(n)
        }
        for (n, b) in &d.outs {
            writeln!(s, "read {n} = {}", names[*b]).unwrap()
        }
        s
    }
}

// Live values in declaration order. Inputs/constants are distinct costs.
// The destination exists before releasing its operands. Drivers of output
// aliases are retained through the end of the gate list.
impl Net {
    pub fn peak(&self) -> usize {
        let d = self.0.borrow();
        let offset = d.names.len();
        let mut last = vec![0; offset + d.gates.len()];
        for (i, &(_, a, b)) in d.gates.iter().enumerate() {
            last[a] = offset + i;
            last[b] = offset + i;
        }
        let end = last.len();
        for &(_, b) in &d.outs {
            last[b] = end;
        }
        let (mut live, mut peak) = (0usize, 0usize);
        for (i, &(_, a, b)) in d.gates.iter().enumerate() {
            let id = offset + i;
            live += 1;
            peak = peak.max(live);
            for k in [a, b] {
                if k >= offset && last[k] == id {
                    live -= 1;
                }
            }
            if last[id] == 0 {
                live -= 1;
            }
        }
        peak
    }
    pub fn drivers(&self) -> Vec<Bit> {
        self.0.borrow().outs.iter().map(|p| p.1).collect()
    }
    pub fn gates(&self) -> Vec<(bool, Bit, Bit)> {
        self.0.borrow().gates.clone()
    }
}
impl Net {
    // Drop unused high columns and gates feeding no readout before scheduling.
    pub fn trim(self) -> Self {
        let mut d = self.0.into_inner();
        let start = d.names.len();
        let mut used = vec![false; start + d.gates.len()];
        for &(_, i) in &d.outs {
            used[i] = true
        }
        for (i, &(_, a, b)) in d.gates.iter().enumerate().rev() {
            if used[start + i] {
                used[a] = true;
                used[b] = true
            }
        }
        let mut map: Vec<_> = (0..start).collect();
        d.seen.clear();
        let mut gates = vec![];
        for &(p, a, b) in &d.gates {
            if used[map.len()] {
                d.seen.insert((p, map[a], map[b]), start + gates.len());
                map.push(start + gates.len());
                gates.push((p, map[a], map[b]));
            } else {
                map.push(0)
            }
        }
        for (_, i) in &mut d.outs {
            *i = map[*i]
        }
        d.gates = gates;
        Self(RefCell::new(d))
    }
}
