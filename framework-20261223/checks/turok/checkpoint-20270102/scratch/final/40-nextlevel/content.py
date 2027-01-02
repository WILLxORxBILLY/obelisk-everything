"""The twins' full three-word difference J = W3(e8+e8) - W3(d16+): counts of ordered triples of code words (zero word
included) by the 7 Venn region sizes.  Exact.  Then: its content k (gcd of all coefficients), the smallest weight of any slot
in a term of J (the argument needs every slot to have weight at least 4), and its all-weights-4 part against the block
data of section 7w."""
import numpy as np, math, itertools, io, contextlib
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return np.array(v,dtype=np.uint32)
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
e8e8=span([b<<(8*i) for i in range(2) for b in h8]); d16=span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])
V=[v for v in itertools.product((0,1),repeat=3) if any(v)]
def W3(C):
    pc=lambda x:np.bitwise_count(x).astype(np.int64); n=len(C); H={}
    for i in range(n):
        a=C[i]; b=C[:,None]; c=C[None,:]
        reg={}
        reg[(1,1,1)]=pc(a&b&c); reg[(1,1,0)]=pc(a&b&~c); reg[(1,0,1)]=pc(a&~b&c); reg[(0,1,1)]=pc(~a&b&c)
        reg[(1,0,0)]=pc(a&~b&~c&0xFFFF); reg[(0,1,0)]=pc(~a&b&~c&0xFFFF); reg[(0,0,1)]=pc(~a&~b&c&0xFFFF)
        key=np.zeros((n,n),np.int64)
        for v in V: key=key*17+np.broadcast_to(reg[v],(n,n))
        u,cnt=np.unique(key.ravel(),return_counts=True)
        for x,y in zip(u.tolist(),cnt.tolist()): H[x]=H.get(x,0)+y
    out={}
    for k,v in H.items():
        t=[]
        for _ in V: t.append(k%17); k//=17
        out[tuple(reversed(t))]=v
    return out
if __name__=='__main__':
    A=W3(e8e8); B=W3(d16); J={k:A.get(k,0)-B.get(k,0) for k in set(A)|set(B)}; J={k:v for k,v in J.items() if v}
    print('code words: %d and %d; ordered triples: %d each (sum check %s)'%(len(e8e8),len(d16),sum(A.values()),sum(A.values())==sum(B.values())==256**3))
    k=0
    for v in J.values(): k=math.gcd(k,v)
    print('terms of J: %d; content k = gcd of its coefficients: %d'%(len(J),k))
    sw=lambda m,j:sum(n for v,n in zip(V,m) if v[j])
    print('smallest slot weight in any term of J: %d; smallest weight of any nonzero combination of slots: %d'%(
       min(min(sw(m,0),sw(m,1),sw(m,2)) for m in J),
       min(sum(n for v,n in zip(V,m) if sum(a*b for a,b in zip(v,u))%2) for m in J for u in V)))
    # all-weights-4 part against block data: class (o12,o13,o23,t)
    buf=io.StringIO()
    with contextlib.redirect_stdout(buf): import blocks as bl
    tw1=bl.union([bl.B['e8'],bl.B['e8']])[2]; tw2=bl.union([bl.B['d16']])[2]
    TW={kk:tw1.get(kk,0)-tw2.get(kk,0) for kk in set(tw1)|set(tw2)}
    J4={}
    for m,v in J.items():
        if (sw(m,0),sw(m,1),sw(m,2))==(4,4,4):
            r=dict(zip(V,m)); t=r[(1,1,1)]; J4[(r[(1,1,0)]+t,r[(1,0,1)]+t,r[(0,1,1)]+t,t)]=v
    print('all-weights-4 part of J equals the weight-4 triple difference of section 7w: %s'%({a:b for a,b in TW.items() if b}==J4))
    print('gcd of the all-weights-4 part alone: %d'%math.gcd(*J4.values()))
