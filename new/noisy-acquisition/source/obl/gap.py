"""Independent exact audit. No sampling probabilities are estimated."""
import sys, json
from collections import Counter
from fractions import Fraction
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from acquire import Rows, units, dot, total, calibrated, comb
from compiler import product_table

def apply(A,w):return total(row for i,row in enumerate(A) if w>>i&1)
def rank(rows):
    E=Rows()
    for row in rows:E.add(row)
    return len(E.p)
def enc(cols,r):return total(v<<r*i for i,v in enumerate(cols))

def audit(r,d,detail=False):
    T=product_table(r,d)
    size=1<<r
    K=[]
    for x in range(size):
        M=[apply(row,x) for row in T]
        K.append([apply(M,u)^u for u in M])
    k=[rank(L) for L in K]
    assert all(not apply(L,x) and not apply(L,size-1) and not t%2 for x,(L,t) in enumerate(zip(K,k)))
    p=[enc(L,r) for L in K]
    good=[x for x in range(size) if not k[x]]
    tk=[rank([p[x]^p[x^y]^p[y] for y in units(r)]) for x in range(size)]
    h=tk.count(0)
    N,m=size//h,len(good)//h
    dist=[sum(1 for y in good if not k[x^y])//h for x in range(size)]
    assert sum(dist)==m*m*h
    for x in range(size):
        if not tk[x]:assert not k[x] and dist[x]==m
        elif not k[x]:assert tk[x]>=2 and dist[x]*4<=N
        elif dist[x]:assert tk[x]>k[x]>=2 and dist[x]*8<=N
    reject=sum(size-(size>>v) for v in k)
    if reject:
        assert N>=16 and 8*m*m<=8*m+2*N*(m-1)+N*(N-m)
        assert 16*m<=7*N and 64*reject>=27*size**2
        assert (N==16)==(64*reject==27*size**2)
        if N>16:assert 256*reject>=111*size**2
    if not detail:return reject,N
    out=dict(r=r,mask=d,good=good,N=N,m=m,rank=k,T=tk,pairs=dist,miss=reject,
             independent=(size-2)*(size-4),
             cells=[''.join(str(int(bool(apply(L,y)))) for y in range(size)) for L in K])
    assert sum(s.count('1') for s in out['cells'])==reject
    return out

def short(r,C,x,y):
    """Two reconstructions using just fresh scalar replies and derived inner products."""
    u=(1<<r)-1
    asks=[]
    def query(a,b):
        eq=Rows()
        eq.add(u,dot(x,a))
        eq.add(x,dot(x,a))
        eq.add(a,dot(x,a))
        if b is not None:eq.add(b,dot(a,a))
        for e in units(r):
            if e not in eq.p:
                asks.append([x,a,e,C(x,a,e)])
                eq.add(e,asks[-1][-1])
        return eq.solve()
    w=query(y,None)
    if w in [0,x]:v=w
    elif w in [u,x^u]:v=x if w==u else 0
    elif w in [y,x^y,u^y,x^u^y]:
        t=w^y
        v=w^{0:0,x:x,u:x,x^u:0}[t]
    else:v=query(w,y)
    return w,v,asks

def main():
    hist=[]
    for r in range(4,7):
        counts=Counter(audit(r,w) for w in range(1<<comb(r-1,3)))
        hist.append([[q,n,c] for (q,n),c in sorted(counts.items())])
        print('rank',r,'reject pairs/index/count',hist[-1])
    data=[]
    for r,w in [(5,3),(6,3),(6,72),(6,31),(6,731),(6,0)]:
        a=audit(r,w,True)
        u=(1<<r)-1
        C=calibrated(r,w)
        rows={(x,y):sum(i for i in units(r) if C(x,y,i)) for x in units(r) for y in units(r)}
        T=product_table(r,w)
        assert all(T[x.bit_length()-1][y.bit_length()-1]==z for (x,y),z in rows.items())
        def make(x,y):return total(v for (i,j),v in rows.items() if x&i and y&j)
        cost=Counter();bad=0
        for x in range(1,u):
            for y in range(1,u):
                if y in [x,x^u]:continue
                z,v,t=short(r,C,x,y)
                assert z==make(x,y) and v==make(x,z) and len(t)<=2*r-7
                bad+=z!=v
                cost[len(t)]+=1
        assert bad==a['miss']
        a['costs']=cost
        print(r,w,'conditioned',Fraction(bad,a['independent']),cost)
        data.append(a)
    p=Path(__file__).with_name('gap.json')
    s=json.dumps(dict(hist=hist,data=data),separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
    print('PASS exact collision counts, centre classification, short and full tests')
if __name__=='__main__':main()
