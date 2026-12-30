//! Compose first, price the resulting reachable graph, keep separate history forms.
use blueprint_binary::cut::Affine;
use blueprint_cyclic::{Graph, Intervals};
use blueprint_one::allocate;
use num_bigint::BigInt as Z;
use serde_json::json;

fn main() {
    let mut cases = vec![];
    // State IDs encode the pair. Synchronized calls reset both to 00 or 11.
    for (name, n, one) in [("full_starts", 4usize, 3usize), ("diagonal_only", 2, 1)] {
        let edges = (0..n)
            .flat_map(|i| [(0, i, 0), (1, i, one)])
            .collect::<Vec<_>>();
        let g = Graph::edges(n, &edges).unwrap();
        let r = g.radix().0;
        let cert = match allocate(&g) {
            Ok(a) => a.json(),
            Err(_) => g.certify(2).json(),
        };
        let c = g.least(r, 5).1.unwrap();
        let p = Intervals::new(&g, r, c.clone()).unwrap();
        for (a, s, t) in edges {
            for j in [Z::ZERO, &c[s] - 1u8] {
                let (y, k, d) = p.dispatch(a, s, &j).unwrap();
                assert_eq!(y, t);
                assert_eq!(p.undo(a, y, &k, d), Some((s, j)));
            }
        }
        cases.push(
            json!({"name":name,"graph":g.json(),"radix_two":cert,"least_radix":r,
                 "capacity_at_least_radix":blueprint_binary::words(&c)}),
        );
    }
    // Earlier Sync.obl: z=(U,E), left=U, right=U xor E, future recovers E.
    let mut a = Affine::new(2);
    let at_read = a.cut(&[1], &[3]).unwrap();
    let at_reuse = a.cut(&[1], &[3, 2]).unwrap();
    a.keep(1, true);
    let after = a.cut(&[1], &[3, 2]).unwrap();
    let data: serde_json::Value =
        serde_json::from_str(include_str!("../../blueprint-binary/evidence/Sync.json")).unwrap();
    let v = &data["payload"]["result"]["values"];
    let mut count = [0usize; 2];
    let mut mass = [0usize; 2];
    for i in 0..16 {
        let r = |name: &str| v[name][i].as_u64().unwrap() as usize;
        if r("together") == 1 && r("L") == 1 {
            assert_eq!(r("R") ^ r("R0"), r("future"));
            count[r("R")] += 1;
            mass[r("R")] += if r("E") == 0 { 3 } else { 0 };
        }
    }
    assert_eq!(count, [1, 1]);
    assert_eq!(mass, [0, 3]);
    assert_eq!(
        (at_read.forms.len(), at_reuse.forms.len(), after.forms.len()),
        (0, 1, 0)
    );
    println!(
        "{}",
        json!({"joint_controller":cases,"sync_observer":{"forms":[at_read.forms,at_reuse.forms,after.forms],"count":count,"mass":mass,
            "parity":count.map(|n|n%2),"support":count.map(|n|n>0),"force":"both"}})
    );
}
