// Generated from original E/U panels, Core compose and archived native derive.
pub fn branch(p:u8,k:u8,c:u8,s:u8,a:u8)->[u8;2] {
    let x7 = c & a;
    let x8 = a ^ x7;
    let x9 = x7 ^ x8;
    let x10 = k & x9;
    let x11 = x7 ^ x10;
    let x12 = x8 ^ x10;
    let x13 = x11 ^ x12;
    let x14 = p & x13;
    let x15 = x11 ^ x14;
    let x16 = s & a;
    let x17 = c & x16;
    let x18 = x16 ^ x17;
    let x19 = x17 ^ x18;
    let x20 = k & x19;
    let x21 = x17 ^ x20;
    let x22 = x18 ^ x20;
    let x23 = x21 ^ x22;
    let x24 = p & x23;
    let x25 = x21 ^ x24;
    [x15,x25]
}
