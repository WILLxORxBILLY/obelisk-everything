# The bit that is the same for [u, v] and [v, u]: a function f on charge planes. Turns by charged items may change it only by names c(p)+c(r)+c(p+r).
import itertools,sys,time
def run(name,n,E,Q):   # n basis items, E edges (other), Q charges of the basis
    M=[[0]*n for _ in range(n)]
    for a,b in E: M[a][b]=M[b][a]=1
    row=[sum(M[i][j]<<j for j in range(n)) for i in range(n)]
    Bv=[0]*(1<<n); q=[0]*(1<<n)
    for v in range(1,1<<n):
        i=v.bit_length()-1; r=v^(1<<i); Bv[v]=Bv[r]^row[i]; q[v]=q[r]^Q[i]^(bin(Bv[r]>>i&1).count('1'))
    B=lambda a,b: bin(Bv[a]&b).count('1')&1
    ch=[v for v in range(1,1<<n) if q[v]]
    pl=sorted({tuple(sorted((p,r,p^r))) for p in ch for r in ch if B(p,r)}); ix={P:i for i,P in enumerate(pl)}
    if not pl: return
    C={}
    def ins(D,v):
        while v:
            h=v.bit_length()-1
            if h in D: v^=D[h]
            else: D[h]=v; return True
        return False
    for a in ch: ins(C,sum(1<<ix[P] for P in pl if a in P))
    for h in sorted(C):
        for k in C:
            if k!=h and C[k]>>h&1: C[k]^=C[h]
    piv=sum(1<<h for h in C)
    def red(v):
        x=v&piv
        while x:
            h=x.bit_length()-1; v^=C[h]; x=v&piv
        return v
    gens=ch if len(ch)<=36 else ch[:n]+ch[::max(1,len(ch)//14)]
    perm=[[ix[tuple(sorted((v^a if B(v,a) else v) for v in P))] for P in pl] for a in gens]
    m=len(pl); D={}; rk=0
    for i in range(m):
        v=0
        for j,g in enumerate(perm): v|=red((1<<i)^(1<<g[i]))<<(j*m)
        rk+=ins(D,v)
    print(f'{name}: {len(ch)} charged, {m} planes, names {len(C)}, extra bits {m-rk-len(C)}',flush=True)
P=lambda k:[(2*i,2*i+1) for i in range(k)]
t=time.time()
run('1 bare pair',2,P(1),[1,1])
run('1 bare pair + silent uncharged',3,P(1),[1,1,0]); run('1 bare pair + silent charged',3,P(1),[1,1,1])
run('1 bare pair + 2 silent uncharged',4,P(1),[1,1,0,0]); run('1 bare pair + 3 silent uncharged',5,P(1),[1,1,0,0,0])
run('2 bare pairs',4,P(2),[1]*4); run('1 bare pair + 1 disclosed',4,P(2),[1,1,0,0])
run('1 + 1 disclosed + silent uncharged',5,P(2),[1,1,0,0,0]); run('1 + 1 disclosed + silent charged',5,P(2),[1,1,0,0,1])
run('2 bare + silent uncharged',5,P(2),[1,1,1,1,0]); run('2 bare + silent charged',5,P(2),[1,1,1,1,1])
run('3 bare pairs',6,P(3),[1]*6); run('1 + ... Arf 0, 3 pairs (28)',6,P(3),[1,1,1,1,0,0])
run('3 bare + silent uncharged',7,P(3),[1]*6+[0])
if time.time()-t<30: run('4 pairs, bare',8,P(4),[1]*8)
