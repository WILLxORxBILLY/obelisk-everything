use blueprint::Answer;
use blueprint_realization::product::*;
use std::hint::black_box;
use std::time::Instant;

fn time<T>(f: impl FnOnce() -> T) -> (T, u128) {
    let start = Instant::now();
    let value = black_box(f());
    (value, start.elapsed().as_nanos())
}
fn median(mut v: Vec<u128>) -> u128 {
    v.sort_unstable();
    v[v.len() / 2]
}
fn product(n: usize) -> Product {
    Product::new((0..n).map(|_| prior()).collect()).unwrap()
}
fn ask(v: &[Bin]) -> Answer {
    let mut totals = [Bin::default(), Bin::default()];
    for (i, x) in v.iter().enumerate() {
        totals[i % 2].add(x);
    }
    let [no, yes] = totals;
    Answer {
        yes: yes.total(),
        no: no.total(),
    }
}
fn toggle(v: &mut [Bin]) {
    for row in v.chunks_exact_mut(8) {
        row.swap(4, 5);
        row.swap(6, 7);
    }
}
fn main() {
    println!("blocks,states,explicit_bytes,factored_bytes,explicit_bits,factored_bits,build_explicit_ns,build_factored_ns,query_explicit_ns,query_factored_ns,update_explicit_ns,update_factored_ns");
    for n in 1..=7 {
        let nstates = 8usize.pow(n as u32);
        let mut samples: [Vec<u128>; 6] = Default::default();
        let mut sizes = None;
        for trial in 0..5 {
            let (mut dense, bt) = time(|| product(n).expand(nstates).unwrap());
            let (mut small, ft) = time(|| product(n));
            let (a, qt) = time(|| ask(&dense));
            let (b, rt) = time(|| small.ask(0, k()).unwrap());
            assert_eq!(a, b);
            let (_, ut) = time(|| toggle(&mut dense));
            let (_, vt) = time(|| small.hold_or_pulse(0, true).unwrap());
            assert_eq!(ask(&dense), small.ask(0, k()).unwrap());
            for (v, t) in samples.iter_mut().zip([bt, ft, qt, rt, ut, vt]) {
                v.push(t);
            }
            if trial == 0 {
                toggle(&mut dense);
                small.hold_or_pulse(0, true).unwrap();
                assert_eq!(ask(&dense), a);
                let db = serde_json::to_vec(&dense).unwrap().len();
                let fb = serde_json::to_vec(&small).unwrap().len();
                let bits: u64 = dense.iter().map(Bin::bits).sum();
                sizes = Some((db, fb, bits, small.bits()));
            }
        }
        let (db, fb, bits, smallbits) = sizes.unwrap();
        let [bt, ft, qt, rt, ut, vt] = samples.map(median);
        println!("{n},{nstates},{db},{fb},{bits},{smallbits},{bt},{ft},{qt},{rt},{ut},{vt}");
    }
}
