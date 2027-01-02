import itertools
# items: x=1,y=2,t=4 ([x,y]),s=8 ([y,x]),W=16 (reads t), V=32 (reads s). t, s mean x+y to the old frame.
P=[(0,1),(2,0),(2,1),(3,0),(3,1),(2,4),(3,5)]
def frame(n,P):
    M=[[0]*n for _ in range(n)]
    for a,b in P: M[a][b]=M[b][a]=1
    B=lambda u,v: sum(M[i][j] for i in range(n) for j in range(n) if u>>i&1 and v>>j&1)%2
    q=[0]*(1<<n)
    for u in range(1,1<<n): i=u.bit_length()-1; r=u^(1<<i); q[u]=(q[r]+1+B(r,1<<i))%2
    return B,q
def made(S,B):
    W=set(S); fr=list(S)
    while fr:
        nx={u^v for u in fr for v in W if B(u,v)}-W; W|=nx; fr=list(nx)
    return W
B,q=frame(6,P); W=made([1<<i for i in range(6)],B); print('both read: made',len(W),'charged in the frame',sum(q),'all made charged',all(q[u] for u in W))
pairs=[(1,2),(16,1^2^4^32),(1^2^16^8,32)]
ok=all(B(a,b)==1 and q[a]==q[b]==q[a^b]==1 for a,b in pairs) and all(B(u,v)==0 for p,r in itertools.combinations(pairs,2) for u in p for v in r); print('three bare pairs inside, silent to each other:',ok)
B1,q1=frame(4,[(0,1),(2,0),(2,1),(2,3)]); W1=made([1,2,4,8],B1); print('one reader only: made',len(W1),'charged',sum(q1))
# every made thing read, one deep and two deep: is the frame a sum of bare pairs? count by the sum of (-1)^q = (-2)^pairs * 2^disclosures
