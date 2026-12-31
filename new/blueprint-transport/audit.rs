// Independent bit-sliced model. Each check of all readers uses their full response vector.
fn linear(m: &[usize], z: usize) -> usize {
    m.iter()
        .enumerate()
        .fold(0, |a, (i, v)| a ^ ((z >> i & 1) * v))
}
fn dot(x: usize, y: usize) -> usize {
    (x & y).count_ones() as usize & 1
}
fn main() {
    for &(r, mat, word) in &[
        (
            6usize,
            &[36, 20, 11, 4, 2, 1, 128, 64, 512, 256][..],
            &[512, 832, 192, 73, 125, 948, 3, 515, 26, 164, 1, 236, 97][..],
        ),
        (
            6,
            &[36, 20, 11, 4, 2, 1, 128, 64, 512, 256],
            &[1020, 756, 97, 836, 790, 268, 880],
        ),
        (
            6,
            &[36, 20, 11, 4, 2, 1, 128, 64, 512, 256],
            &[140, 538, 553, 708, 884],
        ),
        (
            8,
            &[22, 41, 73, 134, 97, 146, 148, 104],
            &[23, 142, 178, 212],
        ),
    ] {
        let n = 1 << r;
        let b = |x, y| dot(linear(mat, x), y);
        let t = |x, y| y ^ (b(x, y) * x);
        let lift = |x| word.iter().fold(x, |s, &a| t(a, s));
        let undo = |x| word.iter().rev().fold(x, |s, &a| t(a, s));
        let dual = (1..n)
            .filter(|&x| linear(mat, x).is_power_of_two())
            .collect::<Vec<_>>();
        assert_eq!(dual.len(), r);
        let mut masked = 0;
        let mut erased = 0;
        for x in 0..n {
            assert_eq!(linear(mat, lift(x)) & (n - 1), x);
            assert_eq!(undo(lift(x)), x);
            if undo(lift(x) & (n - 1)) != x {
                erased += 1;
            }
        }
        for u in 0..2 {
            let mut frame = (0..r).map(|i| 1 << i).collect::<Vec<_>>();
            if u == 1 {
                frame[..4].copy_from_slice(&[14, 13, 11, 7]);
            }
            let pulses = if r == 6 {
                vec![lift(n - 1) & (n - 1)]
            } else {
                vec![3, 252]
            };
            for &v in &frame {
                let live = pulses.iter().fold(v, |s, &a| t(a, s));
                assert_eq!(b(v, live), 1);
                assert_eq!(pulses.iter().rev().fold(live, |s, &a| t(a, s)), v);
            }
            let meet = |x, y| {
                let (a, c) = (lift(x), lift(y));
                let mut raw = 0;
                for &v in &frame {
                    let f = t(v, c);
                    let m = t(a, f);
                    let h = t(v, m);
                    assert_eq!(t(v, t(a, t(v, h))), c);
                    raw ^= m ^ h;
                }
                raw ^ t(x, y)
            };
            for x in 0..n {
                assert_eq!(meet(x, x), x);
                for y in 0..n {
                    let q = meet(x, y);
                    let want = frame
                        .iter()
                        .fold(0, |s, &v| s ^ (v * dot(v, x) * dot(v, y)));
                    assert_eq!(q, want);
                    assert_eq!(meet(x, q), q);
                    let mut all_z = 0;
                    for i in 0..r {
                        all_z |= b(lift(1 << i), q) << i;
                    }
                    assert_eq!(all_z, want);
                    let d = b(lift(x), lift(y)) ^ b(lift(x) & (n - 1), lift(y) & (n - 1));
                    if d != 0 {
                        masked += n / 2;
                    }
                }
            }
        }
        println!("rank {} length {} lost residues {}/{} wrong-correction flips {}/{} all projected products, reader vectors, mounts and inverse signals checked",r,word.len(),erased,n,masked,2*n*n*n);
    }
}
