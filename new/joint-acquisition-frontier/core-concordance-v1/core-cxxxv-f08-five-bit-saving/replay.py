W=(51767,64036,194986,168035,340466,460864,217,201,178)
names=[f'u{i+1}' for i in range(8)]+[f'v{i+1}' for i in range(8)]+['1']+[f'g{i+1}' for i in range(3)]
def expr(w):return '+'.join(n for i,n in enumerate(names) if w>>i&1) or '0'
for j in range(3):
    print(f'g{j+1}=({expr(W[2*j])})({expr(W[2*j+1])})')
for j in range(3):
    print(f'f{j+1}=g{j+1}+{expr(W[6+j])}')
def F(u,v):
    x=u|(v<<8)|(1<<16)
    for j in range(3):
        g=((x&W[2*j]).bit_count()%2)*((x&W[2*j+1]).bit_count()%2)
        x|=g<<(17+j)
    return (u^v)|sum((((x&W[6+j]).bit_count()%2)^((x>>(17+j))&1))<<(8+j) for j in range(3))
A={F(u,0) for u in range(256)}
B={F(0,v) for v in range(256)}
assert len(A)==len(B)==256 and A&B=={F(0,0)}
assert len(A|B)==511
delta=[int(F(x,0)==F(0,x)) for x in range(256)]
assert sum(delta)==1 and delta[0]==1
print('511 distinct outputs; 65,536 cross pairs; 256 matching-address comparisons, exactly one common origin.')
# Within the shared comparison address all three flag differences resolve a unique all-zero input.
tt=delta.copy()
for i in range(8):
    for mask in range(256):
        if mask>>i&1:tt[mask]^=tt[mask^(1<<i)]
assert all(tt)
print('Unique cross-collision indicator on equal addresses has degree 8.')
