//! A small failure mode for an explicit map of current answers.
use blueprint_memory::{Contract, Memory, Step};
use blueprint_width::Wide;
fn main() {
    println!("sites,old_peak,new_bins,old_bytes,new_bytes,zero_mass_words");
    for b in 1..=10 {
        let sites: Vec<_> = (0..b).collect();
        let uses = sites.iter().map(|&x| vec![x]).collect();
        let spec = Contract::new(b, 1, sites, uses).unwrap();
        let mut initial = Wide::new(b, 1);
        initial.uniform(&[0]);
        let mut r = initial.checkpoint(&vec![false; b]);
        let mut m = Memory::from_pinned(&r, spec).unwrap();
        for i in 0..b {
            r.draw(&[i], &[1, 0]);
            m.step(&Step::Draw(i, vec![1, 0])).unwrap();
        }
        let mut peak = 0;
        let mut zeros = 0;
        for word in 0usize..(1 << b) {
            let q: Vec<_> = (0..b).map(|i| (i, (word >> i) & 1 != 0)).collect();
            let (old, s) = r.inspect(&q);
            let now = m.ask(&q).unwrap();
            assert_eq!(old, now);
            assert_eq!(now.yes.count, 1u32.into());
            assert_eq!(now.yes.mass, u8::from(word == 0).into());
            zeros += usize::from(now.yes.mass.bits() == 0);
            peak = peak.max(s.peak_states);
        }
        assert_eq!(m.bins(), 1 << b);
        assert_eq!(zeros + 1, m.bins());
        println!(
            "{b},{peak},{},{},{},{zeros}",
            m.bins(),
            r.save().len(),
            m.save().len()
        );
    }
}
