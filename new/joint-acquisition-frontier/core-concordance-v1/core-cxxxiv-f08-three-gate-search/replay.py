from itertools import combinations
W=(552,2377,2618,4617,1547,5725,1183,123,3238)
names=[f'u{i+1}' for i in range(6)]+[f'v{i+1}' for i in range(5)]+['1']+[f'g{i+1}' for i in range(3)]
def expr(w):return '+'.join(n for i,n in enumerate(names) if w>>i&1) or '0'
for j in range(3): print(f'g{j+1}=({expr(W[2*j])})({expr(W[2*j+1])})')
for j in range(3): print(f'f{j+1}=g{j+1}+{expr(W[6+j])}')
def F(u,v):
    x=u|(v<<6)|(1<<11)
    for j in range(3):
        g=((x&W[2*j]).bit_count()%2)*((x&W[2*j+1]).bit_count()%2)
        x|=g<<(12+j)
    f=[((x&W[6+j]).bit_count()%2)^((x>>(12+j))&1) for j in range(3)]
    return ((u^v)&15)|sum(b<<(4+j) for j,b in enumerate(f))
A={F(u,0) for u in range(64)}
B={F(0,v) for v in range(32)}
assert len(A)==64 and len(B)==32 and A&B=={F(0,0)}
assert len(A|B)==95
for z in range(16):
    aa=sorted(F(z+16*j,0)>>4 for j in range(4))
    bb=sorted(F(0,z+16*j)>>4 for j in range(2))
    assert len(set(aa))==4 and len(set(bb))==2
    assert set(aa)&set(bb)==({F(0,0)>>4} if z==0 else set())
    print(f'{z:04b} A={aa} B={bb}')
# Exhaustively verify the collision indicator is 1 only at origin,
# equivalent to the unique multilinear Boolean polynomial of full degree 11.
tt=[int(F(x&63,0)==F(0,x>>6)) for x in range(2048)]
assert sum(tt)==1 and tt[0]==1
for i in range(11):
    for mask in range(2048):
        if mask>>i&1:tt[mask]^=tt[mask^(1<<i)]
assert all(tt)
print("95 distinct outputs; all 4,465 unordered domain pairs separated; full-degree cross-collision indicator verified.")
