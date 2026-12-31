// Exhaust the effective-turn preparation problem on the public cube axes.
use std::collections::HashSet;

const B: [u8; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
const NEED: [u8; 4] = [23, 142, 178, 212];

fn polar(x: u8) -> u8 {
    (0..8)
        .filter(|&i| x & (1 << i) != 0)
        .fold(0, |p, i| p ^ B[i])
}

fn hit(x: u8, y: u8) -> bool {
    (polar(x) & y).count_ones() % 2 == 1
}

struct State {
    vals: Vec<u8>,
    have: [bool; 256],
    extra: Vec<u8>,
    seen: HashSet<u64>,
    bound: usize,
}
impl State {
    fn add(&mut self, z: u8) {
        assert!(!self.have[z as usize]);
        self.vals.push(z);
        self.have[z as usize] = true;
    }
    fn pop(&mut self) {
        self.have[self.vals.pop().unwrap() as usize] = false
    }
    fn key(&self) -> u64 {
        let mut a = self.extra.clone();
        a.sort_unstable();
        a.into_iter().fold(0, |v, i| v * 256 + (i as u64))
    }
    fn search(&mut self) -> bool {
        let old = self.vals.len();
        loop {
            let before = self.vals.len();
            for a in NEED {
                if !self.have[a as usize]
                    && self
                        .vals
                        .iter()
                        .any(|&v| self.have[(a ^ v) as usize] && hit(v, a ^ v))
                {
                    self.add(a)
                }
            }
            if self.vals.len() == before {
                break;
            }
        }
        if NEED.iter().all(|&i| self.have[i as usize]) {
            return true;
        }
        if self.extra.len() < self.bound && self.seen.insert(self.key()) {
            let mut done = [false; 256];
            for i in 0..self.vals.len() {
                let a = self.vals[i];
                let p = polar(a);
                for j in 0..i {
                    let b = self.vals[j];
                    let c = (a ^ b) as usize;
                    if !self.have[c] && !done[c] && (p & b).count_ones() % 2 == 1 {
                        done[c] = true;
                        self.add(c as u8);
                        self.extra.push(c as u8);
                        if self.search() {
                            return true;
                        }
                        self.extra.pop();
                        self.pop()
                    }
                }
            }
        }
        while self.vals.len() > old {
            self.pop()
        }
        false
    }
}

fn main() {
    let flip = |x: u8| ((x & 85) << 1) | ((x & 170) >> 1);
    for i in 0..8 {
        assert_eq!(flip(B[i]), B[i ^ 1]);
    }
    let mut alt = NEED.map(flip);
    alt.sort_unstable();
    assert_eq!(alt, [43, 77, 113, 232]);
    let mut s = State {
        vals: vec![],
        have: [false; 256],
        extra: vec![],
        seen: HashSet::new(),
        bound: 7,
    };
    for i in 0..8 {
        s.add(1 << i)
    }
    assert!(!s.search());
    assert_eq!(s.seen.len(), 572886);
    println!(
        "No solution with <= 7 non-target intermediates. {} saturated partial sets.",
        s.seen.len()
    );
    for a in [3, 10, 34, 68, 7, 23, 14, 142, 50, 178, 84, 212] {
        let v = s
            .vals
            .iter()
            .copied()
            .find(|&v| s.have[(v ^ a) as usize] && hit(v, v ^ a))
            .unwrap();
        println!("T_{}({})={}", v, v ^ a, a);
        s.add(a)
    }
    assert!(NEED.iter().all(|&a| s.have[a as usize]));
    println!(
        "12 effective actor preparations are necessary and sufficient for both rank-eight optima"
    );
}
