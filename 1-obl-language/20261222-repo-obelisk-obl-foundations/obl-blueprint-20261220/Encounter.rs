// Independent bit-mask realization of the finite encounter proposed in this study.
// The byte stream is for the authorized conformance harness only.
fn filter(offer: u8, answer: u8) -> u8 {
    let one = if (offer - 1) & 1 == 0 { 0b1010 } else { 0b1100 };
    if answer == 0 {
        15 ^ one
    } else {
        one
    }
}
fn score(s: u8, offer: u8) -> u8 {
    if offer == 0 {
        return 0;
    }
    let zero = (s & filter(offer, 0)).count_ones();
    let one = s.count_ones() - zero;
    2 * zero.max(one) as u8 + (((offer - 1) >> 1) & 1)
}
fn row(s: u8, a: u8, b: u8, mode: u8) {
    let ra = score(s, a);
    let rb = score(s, b);
    let pick = match mode {
        3 => 1,
        4 => 2,
        _ if ra == 0 && rb == 0 => 0,
        _ if rb == 0 => 1,
        _ if ra == 0 => 2,
        _ if ra < rb => 1,
        _ if rb < ra => 2,
        _ => mode,
    };
    let o = if pick == 1 { a } else { b };
    let (status, next, spent) = if pick == 0 {
        (if ra == 0 { 0 } else { 1 }, s, 0)
    } else if o == 0 {
        (2, s, 0)
    } else {
        let v = s & filter(o, (o - 1) >> 2);
        let price = ((o - 1) >> 1) & 1;
        if v == 0 {
            (3, s, price)
        } else {
            (4, v, price)
        }
    };
    println!("Meet1 {s} {a} {b} {mode} {ra} {rb} {pick} {status} {next} {spent}");
}
fn main() {
    for s in 1..16 {
        for a in 0..9 {
            for b in 0..9 {
                for m in 0..5 {
                    row(s, a, b, m);
                }
            }
        }
    }
}
