//! Convert the Boolean net to a scheduled reversible rank-four calculation.
//! Fixed names 3,5,8, two live rails 1,2 and Observer 26's narrow words.
//! The schedule assumes routable slots. No generated profile becomes a Port.
use tree10::{codec, Net};

const CX: &[u8] = b"x358x5x5x853x3";
const CCX: &[u8] = b"x5x538x358y5x853y835y5y";
fn turn(a: u8, z: u8) -> u8 {
    let h = (((a & 5) << 1 | (a & 10) >> 1) & z).count_ones() & 1;
    z ^ (a * h as u8)
}
fn name(c: u8, x: u8, y: u8) -> u8 {
    match c {
        b'x' => x,
        b'y' => y,
        k => k - b'0',
    }
}
fn word(z: &mut u8, seq: &[u8], x: u8, y: u8, inverse: bool) {
    for i in 0..seq.len() {
        let k = if inverse { seq.len() - 1 - i } else { i };
        *z = turn(name(seq[k], x, y), *z);
    }
}
#[test]
fn literal_peak() {
    for (seq, expected) in [(CX, 3), (CCX, 4)] {
        let mut seen = vec![0u16; seq.len() + 1];
        for x in 1..=2 {
            for y in 1..=2 {
                for init in 1..=2 {
                    let mut z = init;
                    seen[0] |= 1 << z;
                    for (i, &c) in seq.iter().enumerate() {
                        z = turn(name(c, x, y), z);
                        seen[i + 1] |= 1 << z;
                    }
                    let toggle = x == 2 && (seq == CX || y == 2);
                    assert_eq!(z, if toggle { 3 - init } else { init });
                    word(&mut z, seq, x, y, true);
                    assert_eq!(z, init);
                }
            }
        }
        assert_eq!(seen.iter().map(|x| x.count_ones()).max(), Some(expected));
    }
}
fn rail(z: u128, i: usize) -> u8 {
    1 + ((z >> i) & 1) as u8
}
fn bits(z: u128) -> Vec<u8> {
    (0..69).map(|i| rail(z, i)).collect()
}

fn apply(v: &mut [u8], idx: usize, (prod, a, b): (bool, usize, usize), inv: bool) {
    let (x, y) = (v[a], v[b]);
    if prod {
        word(&mut v[idx], CCX, x, y, inv);
    } else {
        let args = if inv { [y, x] } else { [x, y] };
        for p in args {
            word(&mut v[idx], CX, p, 1, inv);
        }
    }
}
// Controlled XOR into arbitrary old destination rails. All initially
// blank scratch returns to 1. Inverse runs the letters in reverse order.
fn oracle(g: &Net, m: u8, src: &[u8], dst: &mut [u8], inv: bool) -> usize {
    let gates = g.gates();
    let d = g.drivers();
    let mut values = vec![1, 2, 1 + m];
    values.extend_from_slice(src);
    let begin = values.len();
    assert_eq!(begin, g.pins().len() + 2);
    assert_eq!(dst.len() + 1, d.len());
    values.resize(begin + gates.len(), 1);
    for (i, &gate) in gates.iter().enumerate() {
        apply(&mut values, begin + i, gate, false)
    }
    // The exact partial-inverse theorem concerns only granted requests.
    // Checking the flag here is a test assertion, never a branch of the program.
    assert_eq!(values[d[0]], 2);
    for i in 0..dst.len() {
        let k = if inv { dst.len() - 1 - i } else { i };
        word(&mut dst[k], CX, values[d[k + 1]], 1, inv);
    }
    for (i, &gate) in gates.iter().enumerate().rev() {
        apply(&mut values, begin + i, gate, true)
    }
    assert!(values[begin..].iter().all(|x| *x == 1));
    let (p, x) = g.stats();
    2 * (p * CCX.len() + x * 2 * CX.len()) + dst.len() * CX.len()
}

#[test]
fn clean_join_and_exact_reverse() {
    let (join, split) = (codec::join(), codec::split());
    let mut trials = 0;
    for m in 0..=1 {
        let bytes = if m == 0 {
            include_bytes!("../evidence/roots0.bin")
        } else {
            include_bytes!("../evidence/roots1.bin")
        };
        for i in 0..8 {
            let mut parent: Vec<u8> = (69 * i..69 * i + 69)
                .map(|j| 1 + ((bytes[j / 8] >> (j % 8)) & 1))
                .collect();
            let saved = parent.clone();
            let mut children = vec![1; 138];
            // From root only to both operands, clearing the parent.
            let cost_s = oracle(&split, m, &parent, &mut children, false);
            let cost_j = oracle(&join, m, &children, &mut parent, false);
            assert_eq!(parent, bits(0));
            assert!(children.iter().all(|x| [1, 2].contains(x)));
            // Literally rewind both schedules.
            assert_eq!(oracle(&join, m, &children, &mut parent, true), cost_j);
            assert_eq!(oracle(&split, m, &parent, &mut children, true), cost_s);
            assert_eq!(saved, parent);
            assert!(children.iter().all(|x| *x == 1));
            if trials == 0 {
                println!("Clean split uses {cost_s} + {cost_j} = {} rank-four turns. Exact inverse has identical cost.",cost_s+cost_j);
            }
            trials += 1;
        }
    }
    println!(
        "{trials} native parent codes, all workspace and result slots restored on literal reverse"
    );
}
