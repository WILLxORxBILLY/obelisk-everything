//! Replay the original producer, new client on aliased reserve, and original suffix.
use std::{env, fs};
fn map(v: u8) -> u8 {
    (0..8)
        .map(|k| ((v >> k) & 1) << [0, 4, 1, 5, 2, 6, 3, 7][k])
        .sum()
}
fn main() {
    let b = fs::read(env::args().nth(1).unwrap()).unwrap();
    assert_eq!(b.len(), 919842 * 5);
    let ops: Vec<_> = b
        .chunks_exact(5)
        .map(|a| {
            (
                usize::from(u16::from_le_bytes([a[0], a[1]])),
                usize::from(u16::from_le_bytes([a[2], a[3]])),
                a[4],
            )
        })
        .collect();
    let cut = 424454;
    for n in 0..64 {
        let bit = n & 1;
        let c = n >> 1 & 1;
        let packet: u128 = match n % 8 {
            4 | 5 => 11090,
            6 | 7 => (1 << 68) - 1,
            _ => 11089,
        };
        let ok = packet != (1 << 68) - 1;
        let mut r = vec![0u8; 10383];
        r[0] = 128;
        let mut flag = 1u64 | ((bit as u64) << 25);
        if n > 7 {
            flag |=
                (0x571a050b48816200u64.rotate_left(n as u32) & !((1 << 25) | 127)) & ((1 << 63) - 1)
        }
        for i in 1..64 {
            r[i] = map(i as u8) | ((flag >> (i - 1) & 1) as u8) * 8;
        }
        let mut boot = Vec::new();
        let mut boundary = Vec::new();
        let mut changes = vec![];
        for (h, &(t, s, k)) in ops.iter().enumerate() {
            let time = h + 1;
            assert!(s != t && k <= 1);
            if k == 0 || (r[t].rotate_left(4) & r[s]).count_ones() & 1 == 1 {
                r[t] ^= r[s];
                if (1..64).contains(&t) && time > cut && time <= cut + 28528 {
                    changes.push(t);
                }
            }
            if time == 96 {
                for j in 0..13 {
                    r[74 + j] = 128 + 8 * (((1 | (20 << 6) | (c << 12)) >> j) & 1) as u8
                }
                r[93..7873].fill(128);
                for j in 0..68 {
                    r[93 + j] = 128 + 8 * ((packet >> j) & 1) as u8;
                }
                boot = r.clone();
            }
            if time == cut {
                assert_eq!(r[87], if ok { map(26) } else { 0 });
                assert!(r[7873..].iter().all(|x| *x == 0));
                boundary = r.clone();
            }
            if time == cut + 28528 {
                // Free wire 0 at 7873, 8 and 9..71 are aliases. Inputs 72+ at 7881+.
                let get = |slot: usize| r[7881 + slot - 72];
                let value = |base: usize| {
                    (0..10)
                        .map(|j| usize::from(get(base + j)) << j)
                        .sum::<usize>()
                };
                if ok {
                    assert_eq!(changes, vec![26, 26, 26 + bit, 26 + bit]);
                    assert_eq!(
                        (value(74), get(84), get(85), get(86), value(87)),
                        (692, 26, bit as u8, (26 + bit) as u8, 692 + 64 * bit)
                    );
                } else {
                    assert!(changes.is_empty() && (74..97).all(|i| get(i) == 0));
                }
            }
            if time == cut + 57056 {
                assert_eq!(r, boundary)
            }
        }
        assert_eq!(r, boot);
    }
    println!("64 full linked register runs, with private tags, both lanes, both histories and refusal. Verified every site change in the extension, exact return of the reserve and final undo.");
}
