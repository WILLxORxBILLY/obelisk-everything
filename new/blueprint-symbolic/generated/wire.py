# Generated from Core and native derive.
def wire(v2,v3,v4,v5,v6,v7):
    v8 = v5 ^ v6
    v9 = v4 & v8
    v10 = v5 ^ v9
    v11 = v2 & v10
    v12 = v6 ^ v9
    v13 = v3 & v12
    v14 = v4 ^ v7
    return [v11,v13,v14]
