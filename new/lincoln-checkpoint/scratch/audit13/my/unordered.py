# F2's least start x, y with each pair acting again every round and leaving one item: counts by hand, 8 rounds
m=[1,1,0]
for r in range(5):
    print(r,m,'all present meanings equal:',len({c for c in m if c})==1); a,b,c=m; m=[a+b*c,b+a*c,c+a*b]
# the counting rule of BIT.md / step 58 (each ordered pair of entries once)
m0=[1,1,0]; m=m0[:]
for r in range(4):
    print('once, both ways',r,m); a,b,c=m; m=[m0[0]+2*b*c,m0[1]+2*a*c,m0[2]+2*a*b]
# unlike parts: a triangle and the ten meanings of a chain of four (rank 2 + rank 4), one item each. Counts after rounds differ -> not alike
import itertools
def B(u,v): return sum((u>>2*i&1)*(v>>2*i+1&1)+(u>>2*i+1&1)*(v>>2*i&1) for i in range(3))&1
def cl(S):
    S=set(S)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return S
        S|=n
t=cl([1,2]); ch=next(cl(p) for p in itertools.permutations(range(4,64,4),4) if all(B(p[i],p[j])==(abs(i-j)==1) for i in range(4) for j in range(4) if i!=j)); print('parts',len(t),len(ch),'silent to each other',not any(B(u,v) for u in t for v in ch))
deg=lambda S:{sum(B(u,v) for v in S) for u in S}; print('others per meaning',deg(t),deg(ch),'-> no symmetry joins the two parts; equal start (1 each), yet a nameless law has two bits')
