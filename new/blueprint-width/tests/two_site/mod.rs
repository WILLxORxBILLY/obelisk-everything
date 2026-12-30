//! Fixed final question. No retained stop is reused after this measurement.
use blueprint::{Answer, Force, Total};
use blueprint_width::Wide;
use num_bigint::BigUint;

fn total(count: u64, mass: u64) -> Total {
    Total {
        count: count.into(),
        mass: mass.into(),
    }
}

fn four_cells() -> [Total; 4] {
    let mut row = [total(1, 1), total(0, 0), total(0, 0), total(0, 0)];
    let mut all_mass = 1u64;
    for i in 1..=12u64 {
        // XOR masks 0, 1 and 3 for prefixes of length 0, 1 and 2. Site 0 is low.
        row = std::array::from_fn(|b| Total {
            count: &row[b].count + &row[b ^ 1].count + &row[b ^ 3].count,
            mass: &row[b].mass + &row[b ^ 1].mass * i + &row[b ^ 3].mass,
        });
        all_mass *= i + 2;
        assert_eq!(
            row.iter().map(|t| &t.count).sum::<BigUint>(),
            3u64.pow(i as u32).into()
        );
        assert_eq!(
            row.iter().map(|t| &t.mass).sum::<BigUint>(),
            all_mass.into()
        );
    }
    row
}

#[test]
fn connected_four_cells() {
    let row = four_cells();
    // Independent oracle, testing each site's coverage on every labelled history.
    // 3^12 histories and total mass 14!/2 fit u64.
    let mut oracle = [(0u64, 0u64); 4];
    for mut code in 0..3u64.pow(12) {
        let (mut covers0, mut covers1, mut weight) = (0, 0, 1);
        for i in 1..=12 {
            let length = code % 3;
            code /= 3;
            covers0 += usize::from(length > 0);
            covers1 += usize::from(length > 1);
            if length == 1 {
                weight *= i;
            }
        }
        let pair = &mut oracle[covers0 % 2 + 2 * (covers1 % 2)];
        pair.0 += 1;
        pair.1 += weight;
    }
    assert_eq!(row, oracle.map(|(n, m)| total(n, m)));
    assert_eq!(row[0], total(132861, 11136787200));
    for (b, yes) in row.into_iter().enumerate() {
        let no = Total {
            count: 531441u64 - &yes.count,
            mass: 43589145600u64 - &yes.mass,
        };
        let answer = Answer { yes, no };
        assert!(answer.yes.possible());
        assert_eq!(answer.yes.odd(), b == 0);
        assert_eq!(answer.force(), Force::Both);
        println!(
            "sites 0,1 = {}{}  {:?}  parity={}  support={}  Force={:?}",
            b & 1,
            b >> 1,
            answer,
            answer.yes.odd() as u8,
            answer.yes.possible(),
            answer.force()
        );
    }
}

#[test]
#[ignore = "replay the 4096-state historical sweep"]
fn connected_cost_witness() {
    let mut r = Wide::new(2, 2);
    for n in 1..=12u64 {
        r.draw(&[0], &[1, n, 1]);
    }
    for (b, expected) in four_cells().into_iter().enumerate() {
        let (a, s) = r.inspect(&[(0, b & 1 != 0), (1, b & 2 != 0)]);
        assert_eq!(a.force(), Force::Both);
        assert_eq!(a.yes, expected);
        assert_eq!(s.peak_states, 4096);
        println!("control cell {b}: {s:?}");
    }
}
