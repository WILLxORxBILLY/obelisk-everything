//! Serialize precisely the current grade/sign bank, code and only on push the issued label.
//! Exclusive borrow of this host instance lasts through the CLI response.
use super::Word;
use std::env;
use std::fmt::Write;
use std::fs;
use std::process::{self, Command};

fn profile(bank: char, x: u8) -> String {
    let mask = x ^ if bank == 'U' && (x & 15).count_ones() % 2 == 1 {
        15
    } else {
        0
    };
    (0..8)
        .filter(|i| mask >> i & 1 == 1)
        .map(|i| format!("p{i}"))
        .reduce(|l, r| format!("other({l},{r})"))
        .unwrap_or_else(|| "other(p0,p0)".into())
}
fn word(x: u8, s: u8) -> String {
    let r = Word::at(x);
    let mut out = if s == 1 {
        String::from("-")
    } else {
        String::new()
    };
    for i in 0..4 {
        out.push(b"IXZJ"[(((r.x >> i) & 1) + 2 * ((r.z >> i) & 1)) as usize] as char)
    }
    out
}
pub fn live(bank: char, residents: &[[u8; 2]], code: u8, request: Option<u8>) -> [u8; 13] {
    let template = match (bank, request.is_some()) {
        ('E', true) => include_str!("../native/EPush.in"),
        ('E', false) => include_str!("../native/EPop.in"),
        ('U', true) => include_str!("../native/UPush.in"),
        ('U', false) => include_str!("../native/UPop.in"),
        _ => unreachable!(),
    };
    assert_eq!(residents.len(), 10);
    let mut frame = String::new();
    for (i, &[x, s]) in residents.iter().enumerate() {
        writeln!(
            frame,
            "v{i} = {}\ns{i} = word(\"{}\")",
            profile(bank, x),
            word(x, s)
        )
        .unwrap();
    }
    write!(frame, "code = {code}").unwrap();
    if let Some(a) = request {
        write!(frame, "\nissue = {a}").unwrap();
    }
    let body = template.replace("@INPUT@", &frame);
    let path = env::temp_dir().join(format!("resident-{}.obl", process::id()));
    {
        let mut f = fs::File::create_new(&path).unwrap();
        std::io::Write::write_all(&mut f, body.as_bytes()).unwrap();
    }
    let out = Command::new(env::var_os("OBL").expect("set OBL to the matching obelisk-lang"))
        .arg("run")
        .arg(&path)
        .output();
    fs::remove_file(path).unwrap();
    let out = out.expect("native execution");
    assert!(
        out.status.success(),
        "{}",
        String::from_utf8_lossy(&out.stderr)
    );
    let s = std::str::from_utf8(&out.stdout).unwrap();
    let mut data = s.match_indices("\"packet\":[");
    let (p, k) = data.next().unwrap();
    assert!(data.next().is_none());
    let packet = s[p + k.len()..].split_once(']').unwrap().0;
    packet
        .split(',')
        .map(|x| x.parse::<u8>().unwrap())
        .collect::<Vec<_>>()
        .try_into()
        .unwrap()
}
