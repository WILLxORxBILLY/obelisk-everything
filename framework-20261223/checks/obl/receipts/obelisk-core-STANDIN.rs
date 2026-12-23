//! STAND-IN written by the framework session, 2026-12-23. The original crate
//! (obelisk-v8/rust/crates/obelisk-core) is not in the collection.
//! Only the two items obelisk-lang imports are provided.
use serde_json::{json, Value};

pub fn receipt(kind: &str, request: Value, result: Value) -> Value {
    json!({ "kind": kind, "request": request, "result": result })
}

pub mod otherness {
    /// Profiles are coordinates: port i sits at D[i] (a bitmask over ports).
    /// b(a,x) = u . x where D u = a (well defined because D is symmetric).
    #[derive(Debug, Clone, PartialEq)]
    pub struct Space { pub rows: Vec<u64>, pub basis: Vec<u64>, n: usize, d: Vec<u64> }
    impl Space {
        pub fn new(d: &[u64]) -> Result<Space, String> {
            let n = d.len();
            if n == 0 || n > 63 { return Err("D must have 1..63 rows".into()); }
            for i in 0..n {
                if (d[i] >> i) & 1 == 1 { return Err(format!("D[{i}][{i}] must be 0")); }
                for j in 0..n { if ((d[i] >> j) & 1) != ((d[j] >> i) & 1) { return Err(format!("D not symmetric at {i},{j}")); } }
            }
            if d.iter().all(|&r| r == 0) { return Err("D must be nonzero somewhere".into()); }
            // basis of the span of the rows (its length is the rank of D)
            let mut basis: Vec<u64> = Vec::new();
            for &r in d {
                let mut v = r;
                for &bv in &basis { if v & (bv & bv.wrapping_neg()) != 0 { v ^= bv; } }
                if v != 0 {
                    let lb = v & v.wrapping_neg();
                    for e in basis.iter_mut() { if *e & lb != 0 { *e ^= v; } }
                    basis.push(v);
                }
            }
            Ok(Space { rows: d.to_vec(), basis, n, d: d.to_vec() })
        }
        pub fn profile(&self, coord: u64) -> u64 { coord }
        /// Solve D u = a over GF(2); None if a is not a profile.
        fn preimage(&self, a: u64) -> Option<u64> {
            // Gaussian elimination on columns: D u = sum_j u_j D[j]
            let mut basis: Vec<(u64, u64)> = Vec::new(); // (vector, combination)
            for j in 0..self.n {
                let (mut v, mut c) = (self.d[j], 1u64 << j);
                for &(bv, bc) in &basis { if v & (bv & bv.wrapping_neg()) != 0 { v ^= bv; c ^= bc; } }
                if v != 0 {
                    let lb = v & v.wrapping_neg();
                    for e in basis.iter_mut() { if e.0 & lb != 0 { e.0 ^= v; e.1 ^= c; } }
                    basis.push((v, c));
                }
            }
            let (mut v, mut c) = (a, 0u64);
            for &(bv, bc) in &basis { if v & (bv & bv.wrapping_neg()) != 0 { v ^= bv; c ^= bc; } }
            if v == 0 { Some(c) } else { None }
        }
        pub fn b(&self, a: u64, x: u64) -> u64 {
            match self.preimage(a) { Some(u) => ((u & x).count_ones() & 1) as u64, None => 0 }
        }
        pub fn turn(&self, a: u64, x: u64) -> u64 { if self.b(a, x) == 1 { x ^ a } else { x } }
    }
}
