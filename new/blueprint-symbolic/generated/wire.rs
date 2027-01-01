// Generated from Core and native derive.
#[allow(unused_variables)]
pub fn wire(x:[u8;6])->[u8;3]{
    let [v2,v3,v4,v5,v6,v7]=x;
    let v8 = v5 ^ v6;
    let v9 = v4 & v8;
    let v10 = v5 ^ v9;
    let v11 = v2 & v10;
    let v12 = v6 ^ v9;
    let v13 = v3 & v12;
    let v14 = v4 ^ v7;
    [v11,v13,v14]
}
