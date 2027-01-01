//! Agent-written stand-in, 2026-12-24. The original obelisk-v8 crate `obelisk-core` is not in the collection.
//! This has only the two parts that the 32-word compiler calls: `receipt` and `otherness::Space`.
use serde_json::{json, Value};
use sha2::{Digest, Sha256};

/// Wraps a result and adds the SHA-256 of the payload text.
pub fn receipt(engine: &str, input: Value, result: Value) -> Value {
    let payload = json!({"engine": engine, "input": input, "result": result, "version": 1});
    let sha = format!("{:x}", Sha256::digest(payload.to_string().as_bytes()));
    json!({"payload": payload, "sha256": sha})
}

pub mod otherness {
    /// A comparison table D: zero on the diagonal, symmetric, yes or no. A row is a bit mask.
    #[derive(Clone, Debug)]
    pub struct Space {
        /// Ports whose rows are independent, first come first taken.
        pub basis: Vec<usize>,
        /// Each port's row, in coordinates of the basis.
        pub rows: Vec<u64>,
        d: Vec<u64>,
    }
    impl Space {
        pub fn new(d: &[u64]) -> Result<Space, String> {
            let n = d.len();
            for i in 0..n {
                if d[i] >> i & 1 == 1 { return Err(format!("row {i} is other to itself")); }
                for j in 0..n {
                    if (d[i] >> j & 1) != (d[j] >> i & 1) { return Err(format!("not symmetric at {i},{j}")); }
                }
            }
            let mut basis = Vec::new();
            let mut red: Vec<(u64, u64)> = Vec::new(); // reduced row, its coordinates
            let mut rows = Vec::new();
            for (i, &r) in d.iter().enumerate() {
                let (mut v, mut c) = (r, 0u64);
                for &(w, k) in &red {
                    if v & (w & w.wrapping_neg()) != 0 { v ^= w; c ^= k; }
                }
                if v != 0 {
                    let me = 1u64 << basis.len();
                    basis.push(i);
                    red.push((v, c | me));
                    rows.push(me);
                } else {
                    rows.push(c);
                }
            }
            Ok(Space { basis, rows, d: d.to_vec() })
        }
        /// The answers of a generated profile at every port, as a bit mask.
        pub fn profile(&self, coord: u64) -> u64 {
            self.basis.iter().enumerate().filter(|(k, _)| coord >> k & 1 == 1).fold(0, |a, (_, &p)| a ^ self.d[p])
        }
        /// The comparison, extended through `other` on both sides.
        pub fn b(&self, x: u64, y: u64) -> u64 {
            let row = self.profile(x);
            self.basis.iter().enumerate().filter(|(k, &p)| y >> k & 1 == 1 && row >> p & 1 == 1).count() as u64 & 1
        }
        pub fn turn(&self, a: u64, x: u64) -> u64 { if self.b(a, x) == 1 { a ^ x } else { x } }
    }
}
