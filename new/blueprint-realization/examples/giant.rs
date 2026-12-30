use blueprint_realization::product::*;
use num_bigint::BigUint;
fn main() {
    for n in [1usize, 7, 32, 64, 256] {
        let mut s = Product::new(vec![prior(); n]).unwrap();
        let t = s.ask(0, k()).unwrap();
        assert_eq!(t.yes.count, BigUint::from(1u8) << (3 * n - 1));
        assert_eq!(t.yes.mass, BigUint::from(1u8) << (4 * n - 1));
        assert_eq!(t.yes, t.no);
        println!(
            "{n} blocks, 2^{} raw, {} entries, {} bits, {} bytes",
            3 * n,
            n * 8,
            s.bits(),
            serde_json::to_vec(&s).unwrap().len()
        );
        for i in 0..n {
            s.hold_or_pulse(i, true).unwrap();
            s.keep(i, k()).unwrap();
            s.hold_or_pulse(i, true).unwrap();
        }
        let t = s.ask(0, k()).unwrap();
        assert_eq!(t.yes.count, BigUint::from(1u8) << (2 * n - 1));
        assert_eq!(t.yes.mass, BigUint::from(1u8) << (3 * n - 1));
        assert_eq!(t.yes, t.no);
    }
}
