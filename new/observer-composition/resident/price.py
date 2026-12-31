"""Write-pickup panels. Enumerate all distributions on the six anchors."""
from itertools import product
from collections import Counter
from pathlib import Path
import json
P=lambda x:x.bit_count()&1
def dual(t,x):return x^(15 if t and P(x&15) else 0)
def pair(n):
    if n==6:return [36,20,11,4,2,1],[53,58,19],[63,63,22]
    return [22,41,73,134,97,146,148,104],[218,229,211,92],[255,255,255,113]
def ambient(n):
    B,*_=pair(n)
    return {sum(P(x&b)<<i for i,b in enumerate(B)):x for x in range(1<<n)}
def frames(n,t):return [dual(t,1<<i) for i in range(n)]
def codes(n,t,ys):return [sum((P(v&y)<<k) for k,y in enumerate(ys)) for v in frames(n,t)]
def word(n,t,f):
    B,ys,xs=pair(n)
    for y,x in zip(ys,xs):
        z=0
        for v,j in zip(frames(n,t),f):
            if j<n and P(v&y):
                w=dual(t,1<<j)
                if P(w&x):z^=w
        yield z
def packed(n,v):return sum(x<<(i*n) for i,x in enumerate(v))
def distribution(n,t):
    d=Counter([0])
    for i in range(n):
        f=[n]*n;c=[]
        for j in range(n+1):
            f[i]=j
            c.append(packed(n,word(n,t,f)))
        d2=Counter()
        for u,v in d.items():
            for z in c:d2[u^z]+=v
        d=d2
    return d
def rooted(n,t):
    B,ys,xs=pair(n)
    u=codes(n,t,ys[:-1])
    assert 0 not in u and max(Counter(u).values())<=2
    y=codes(n,t,ys)
    assert len(set(y))==n
    V=[[i for i,a in enumerate(u) if a==k] for k in u]
    R=[]
    for f in product(*V):
        if len(set(f))==n:R.append((f,list(word(n,t,f))))
    assert len(set(a[-1] for _,a in R))==len(R)==8
    return dict(codes=y,early=u,returns=R)
def subspaces(w):
    # Branch on least nonzero element and take other coset minima.
    yield (0,)
    for j in sorted(w):
        for v in subspaces({k for k in w if k>j and (k^j)>k and (k^j) in w}):
            yield v+tuple(k^j for k in v)
def dimension(s):return len(s).bit_length()-1
def project(v,qs):
    return sum(P(v&q)<<i for i,q in enumerate(qs))
READ=[[1,4,10,32],[7,8,32],[1,2,4,16]]
def compressed(w):return [project(x,qs) for x,qs in zip(w,READ)]
def price():
    vs=[distribution(6,t) for t in (0,1)]
    good=[list(word(6,t,range(6))) for t in (0,1)]
    bad={x^packed(6,g) for v in vs for g in good for x in v if x!=packed(6,g)}
    for t,d in enumerate(vs):
        assert sum(d.values())==7**6
        assert d[packed(6,good[t])]==1 and not d[packed(6,good[1-t])]
        c=Counter()
        for w,k in d.items():c[tuple(compressed([w>>i&63 for i in (0,6,12)]))]+=k
        assert c[tuple(compressed(good[t]))]==1 and not c[tuple(compressed(good[1-t]))]
    hist=Counter()
    for v in subspaces({k for k in range(1,64) if k not in bad}):
        ok={k for k in range(1,64) if all(a+(k<<6) not in bad for a in v)}
        for u in subspaces(ok):
            hist[dimension(v)+dimension(u)]+=1
    assert max(hist)==5
    cm=[compressed(g) for g in good]
    print('Per-call kernels by total nullity (first two)',dict(hist),'words',list(map(len,vs)),'codes',cm)
    return dict(words=good,compressed=cm,readers=READ,kernels=hist,distinct=list(map(len,vs)))
def main():
    data={}
    for n in (6,8):
        A=ambient(n)
        d=[rooted(n,t) for t in (0,1)]
        for t,w in enumerate(d):
            assert w['returns'][0][0]==tuple(range(n))
            assert w['returns'][0][1] not in [v for _,v in d[1-t]['returns']]
        data[n]=dict(rows=pair(n),launches=[[A[x],A[y]] for x,y in zip(*pair(n)[1:][::-1])],twins=d)
        print(n,'prefix leaves',len(d[0]['returns']),'joint optimum',n.bit_length(),data[n]['launches'])
    data['tariff']=price()
    Path('price.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
if __name__=='__main__':main()
