from area import *
n=4; A=[0,2]
# word code: alpha is copied to cell 0 (side A) and cell 1 (side B); cells 2 (A), 3 (B) start sharp
V0=word_code(4,["ZZII","IIZI","IIIZ"])
b="IIXY"; zb="ZIXY"
def show(name,V):
    r=analyse(V,A,n)
    print(f"{name}: complementary recovery {r['comp']}; area by block {[round(x[2],4) for x in r['blocks']]}; Harlow formula error {r['harlow_err']:.1e}; NOT constant: {nonconstant(r)}")
def norm(U,V): 
    M=U@V; g=M.conj().T@M; iso=np.allclose(g,g[0,0]*np.eye(len(g))); q,_=np.linalg.qr(M); return q,iso
show("word code",V0)
for nm,U in (("one (1,1) by zb",pool(1,1,zb)),("one (2,1) by b",pool(2,1,b)),("one (2,1) by zb",pool(2,1,zb)),
             ("(1,1) by b then (1,1) by zb",pool(1,1,zb)@pool(1,1,b)),
             ("(1,1) by b then (2,1) by zb",pool(2,1,zb)@pool(1,1,b)),
             ("(2,1) by b then (2,1) by zb",pool(2,1,zb)@pool(2,1,b)),
             ("one stage of three: 1+J_b+J_zb",np.eye(16)+J(b)+J(zb))):
    V,iso=norm(U,V0); print("  isometry up to scale:",iso,end=" | "); show(nm,V)
print("h(9/25) =",round(H(np.array([9/25,16/25])),4)," h(1/5) =",round(H(np.array([.2,.8])),4))
