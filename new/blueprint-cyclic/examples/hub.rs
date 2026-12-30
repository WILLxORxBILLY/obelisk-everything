use blueprint_cyclic::hub::Hub;
use blueprint_realization::product::Bin;
use num_bigint::BigUint;
fn main() {
    let j: serde_json::Value =
        serde_json::from_str(include_str!("../evidence/Couple.json")).unwrap();
    let col = &j["payload"]["result"]["values"];
    let wire = |name: &str, i: usize| col[name][i].as_u64().unwrap() as usize;
    let one = Bin::of(1, 1);
    let mut logs = vec![];
    for n in 1..=7 {
        for w in [0u64, 1] {
            let mut h = Hub::new(
                [one.clone(), one.clone()],
                vec![std::array::from_fn(|_| [Bin::of(1, 3), Bin::of(1, w)]); n],
            )
            .unwrap();
            let mut flat = (0..(1usize << (n + 1)))
                .map(|x| {
                    let z = x / 2;
                    let m = z.count_ones();
                    (x % 2, z, Bin::of(1, 3u64.pow(n as u32 - m) * w.pow(m)))
                })
                .collect::<Vec<_>>();
            for t in 0..=2 * n {
                for leaf in 0..n {
                    let y = h.ask(leaf, |_, v| v != 0).unwrap();
                    let mut p = [Bin::default(), Bin::default()];
                    for (_, z, b) in &flat {
                        p[(z >> leaf) & 1].add(b)
                    }
                    assert_eq!(p, y);
                    if n == 2 && leaf == 1 {
                        logs.push((t, w, p))
                    }
                }
                if t == 2 * n {
                    break;
                }
                let a = t % n;
                h.pulse(a).unwrap();
                for (u, z, _) in &mut flat {
                    let v = (*z >> a) & 1;
                    let i = *u * 2 + v;
                    assert_eq!((*u, v), (wire("X", i), wire("Y", i)));
                    let next = wire("Ynext", i);
                    assert_eq!(wire("Yback", i), v);
                    *z ^= (v ^ next) << a;
                }
                if t == n - 1 {
                    h.keep(0, |_, y| y == 1).unwrap();
                    for (_, z, b) in &mut flat {
                        if *z & 1 == 0 {
                            *b = Bin::default()
                        }
                    }
                }
            }
        }
    }
    let n = 256usize;
    let mut h = Hub::new(
        [one.clone(), one],
        vec![std::array::from_fn(|_| [Bin::of(1, 3), Bin::of(1, 0)]); n],
    )
    .unwrap();
    for i in 0..n {
        h.pulse(i).unwrap()
    }
    h.keep(0, |_, y| y == 1).unwrap();
    let result = h.ask(255, |_, y| y == 1).unwrap();
    assert_eq!(result[0].0, BigUint::from(1u8) << 255usize);
    assert_eq!(result[0].0, result[1].0);
    assert_eq!(result[0].1, 0u8.into());
    assert_eq!(result[1].1, BigUint::from(3u8).pow(256));
    println!(
        "targets,stage,rare_weight,count0,count1,mass0,mass1,odd0,odd1,support0,support1,force"
    );
    for (n, t, w, [no, yes]) in logs
        .into_iter()
        .map(|(t, w, p)| (2, t, w, p))
        .chain([(256, 256, 0, result)])
    {
        let a = no.total();
        let b = yes.total();
        let force = match (a.possible(), b.possible()) {
            (true, true) => "both",
            (true, false) => "zero",
            (false, true) => "one",
            _ => "neither",
        };
        println!(
            "{n},{t},{w},{},{},{},{},{},{},{},{},{force}",
            a.count,
            b.count,
            a.mass,
            b.mass,
            a.odd(),
            b.odd(),
            a.possible(),
            b.possible()
        );
    }
}
