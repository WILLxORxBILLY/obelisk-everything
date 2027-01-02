import itertools
# an item = tuple of bits over a basis; frame = (n, B matrix, q on basis). Compare frames by an explicit map.
def mk(n,pairs,q0):
    M=[[0]*n for _ in range(n)]
    for a,b in pairs: M[a][b]=M[b][a]=1
    B=lambda u,v: sum(M[i][j] for i in range(n) for j in range(n) if u>>i&1 and v>>j&1)%2
    Q=[0]*(1<<n)
    for u in range(1,1<<n):
        i=u.bit_length()-1; r=u^(1<<i); Q[u]=(Q[r]+q0[i]+B(r,1<<i))%2
    return n,B,Q
def disclosures(k):
    # step 59: u, v; trace t of (u, v) read by a new W. t is other to u, v (it means u + v) and to W. W silent to the rest. Each further disclosure: a new trace of (u, v).
    n=2+2*k; P=[(0,1)]
    for i in range(k):
        t,w=2+2*i,3+2*i; P+= [(t,0),(t,1),(t,w)]
        # two traces of the same pair mean the same, so they are silent to each other
    return mk(n,P,[1]*n)
bare=lambda r: mk(2*r,[(2*i,2*i+1) for i in range(r)],[1]*(2*r))
def cnt(F): n,B,Q=F; return sum(Q)
for k in range(4): print('one pair and',k,'disclosures: rank',2+2*k,'charged',cnt(disclosures(k)))
for r in range(1,5): print(r,'bare pairs: rank',2*r,'charged',cnt(bare(r)))
def iso(F,G):
    n,B,Q=F; m,C,R=G
    if n!=m: return None
    img=[]
    def rec(i,span):
        if i==n: return True
        for w in range(1,1<<m):
            if w in span or R[w]!=Q[1<<i] or any(C(w,img[j])!=B(1<<i,1<<j) for j in range(i)): continue
            img.append(w)
            if rec(i+1,span|{s^w for s in span}): return True
            img.pop()
        return False
    return img if rec(0,{0}) else None
print('three bare pairs -> one pair + two disclosures:',iso(bare(3),disclosures(2)))
print('two bare pairs -> one pair + one disclosure:',iso(bare(2),disclosures(1)))
print('five bare pairs vs one + four disclosures: charged',cnt(bare(5)),cnt(disclosures(4)))
