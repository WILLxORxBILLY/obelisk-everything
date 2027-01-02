# The bit that is the same for [u, v] and [v, u]: a function f on charge planes. (a) which f single out nothing, up to names? (b) which f let the turn itself carry firing to firing?
import itertools,time
def ins(D,v):
    while v:
        h=v.bit_length()-1
        if h in D: v^=D[h]
        else: D[h]=v; return True
    return False
def run(name,n,E,Q,turns=True):
    M=[[0]*n for _ in range(n)]
    for a,b in E: M[a][b]=M[b][a]=1
    row=[sum(M[i][j]<<j for j in range(n)) for i in range(n)]; Bv=[0]*(1<<n); q=[0]*(1<<n)
    for v in range(1,1<<n): i=v.bit_length()-1; r=v^(1<<i); Bv[v]=Bv[r]^row[i]; q[v]=q[r]^Q[i]^(Bv[r]>>i&1)
    B=lambda a,b: bin(Bv[a]&b).count('1')&1
    ch=[v for v in range(1,1<<n) if q[v]]; silent=[u for u in range(1,1<<n) if Bv[u]==0 and not q[u]]
    pl=sorted({tuple(sorted((p,r,p^r))) for p in ch for r in ch if B(p,r)}); ix={P:i for i,P in enumerate(pl)}; at=lambda p,r: ix[tuple(sorted((p,r,p^r)))]; m=len(pl)
    C={}
    for a in ch: ins(C,sum(1<<ix[P] for P in pl if a in P))
    # linked pieces
    left=set(ch); pieces=0
    while left:
        st=[left.pop()]; had=0
        while st:
            p=st.pop()
            for r in [r for r in left if B(p,r)]: left.discard(r); st.append(r); had=1
        pieces+=had
    # (b) loops of four planes: p, r, a each other to the other two
    Z={}; ZU={}
    for a in ch:
        O=[p for p in ch if B(p,a)]
        for p in O:
            for r in O:
                if p<r and B(p,r) and p^r!=a:
                    v=(1<<at(p,r))^(1<<at(p^a,r^a))^(1<<at(p,a))^(1<<at(r,a)); ins(Z,v)
                    if (p^r^a) not in silent: ins(ZU,v)
    extra_b=m-len(Z)-len(C); extra_no_silent=m-len(ZU)-len(C)
    print(f'{name}: {len(ch)} charged, {m} planes, {pieces} piece(s), {len(silent)} silent uncharged | single out nothing: extra bits {extra_no_silent} = pieces x silent {pieces*len(silent)} | turn carries firing to firing: extra bits {extra_b}',flush=True)
P=lambda k:[(2*i,2*i+1) for i in range(k)]
run('1 bare pair',2,P(1),[1,1]); run('... and one silent uncharged',3,P(1),[1,1,0]); run('... and one silent charged',3,P(1),[1,1,1]); run('... and two silent uncharged',4,P(1),[1,1,0,0]); run('... and three',5,P(1),[1,1,0,0,0])
run('2 bare pairs',4,P(2),[1]*4); run('... and one silent uncharged',5,P(2),[1,1,1,1,0]); run('... and one silent charged',5,P(2),[1]*5)
run('1 bare pair, one disclosure',4,P(2),[1,1,0,0]); run('... and one silent uncharged',5,P(2),[1,1,0,0,0]); run('... and two',6,P(2),[1,1,0,0,0,0])
run('3 bare pairs',6,P(3),[1]*6); run('2 bare pairs, one disclosure',6,P(3),[1,1,1,1,0,0]); run('3 bare pairs and one silent uncharged',7,P(3),[1]*6+[0])
run('4 bare pairs',8,P(4),[1]*8); run('3 bare pairs, one disclosure',8,P(4),[1]*6+[0,0])
