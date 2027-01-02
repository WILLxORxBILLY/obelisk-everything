"""Build a calibrated swap on the native chart and test the twisted response."""
from collections import Counter
from itertools import product,combinations
from functools import cache

def check(LA,LC,G,A,B,eta0,words,base,step,orth,hp,probe,out,json):
    def basis(L):
        a,b=next((x,y) for x in G if x in L for y in G if y in L and B(x,y))
        return (a,b,*hp(sorted(L.intersection(orth(a,b)))))
    axis=basis(LA)+basis(LC)
    old=[0]
    for v in axis:old += [x^v for x in old]
    assert len(set(old))==256
    chart=[old.index(x) for x in range(256)]
    def swap(x):return (x&256)|((x&15)<<4)|((x&240)>>4)
    def e(x,y):return (x&y&3)|((x&1 & (y>>1))<<2)|(((x>>2)&(y>>3)&1)<<3)
    def E(x,y):return (e(x,y).bit_count()+e(x>>4,y>>4).bit_count())%2
    tau=[sum(eta0[old[i]][old[j]]^E(i,j) for i,j in combinations(A,2) if x&i and x&j)&1 for x in range(256)]
    assert all(eta0[old[x]][old[y]]^E(x,y)==tau[x]^tau[y]^tau[x^y] for x,y in product(range(256),repeat=2))
    def desired(i):
        x=chart[i&255];v=swap(x)
        return old[v]^((tau[x]^tau[v]^(i>>8))<<8)
    w=words[base[::-1]][:]
    def act(g):
        for a in w:
            x=g&255
            if B(x,a):g^=a^(eta0[a][x]<<8)
        return g
    for x in base[0]+base[1]:
        y=act(x)&255;z=desired(x)&255
        if y!=z:
            assert (y^z) in G
            w.append(y^z)
    assert all(act(x)&255==desired(x)&255 for x in range(256))
    k=next(k for k in range(256) if all(B(k,desired(x)&255)==(act(x)^desired(x))>>8 for x in A))
    selected=next((L for L in ([[]]+[[x] for x in G]+[[x,y] for x,y in combinations(G,2)]) if
                   (0 if not L else L[0] if len(L)==1 else L[0]^L[1])==k),None)
    for x in selected:w.extend([x,x])
    assert all(act(i)==desired(i) and act(act(i))==i for i in range(512))
    d={0:1}
    for a in w+w:
        u=Counter(d)
        for x,n in d.items():u[a^x]+=n*(-1)**eta0[a][x]
        d={x:c for x,c in u.items() if c}
    assert set(d)=={0} and abs(d[0])==1<<len(w)
    sign=d[0]//(1<<len(w))
    # The scalar multiplier cochain is written in quarter units throughout.
    def mul(x,y):return x^y^(E(x,y)<<8)
    def cross(x,y):return sum(((x>>j)&1)*(y>>(j+1)).bit_count() for j in range(3))&1
    def left(x):return (x&3)|((x&1)<<2)|((x&4)<<1)
    def right(x):return (x&3)|((x&2)<<1)|(x&8)
    triples=[(i,i,i) for i in range(4)]+[(i,j,j) for i,j in ((0,2),(0,3),(1,2),(1,3),(2,3))]+[(0,1,2),(0,1,3)]
    @cache
    def f(x,y,z):
        lin=(left(x)&left(y)&right(z)).bit_count()
        D=(e(x,z)&e(y,y)).bit_count()^cross(e(x^y,z),e(x,y))^cross(e(x,y^z),e(y,z))
        P=sum((x>>i)&(y>>j)&(z>>k)&1 for i,j,k in triples)
        return (lin+2*(D+P))%4
    @cache
    def N(a,b,c):
        Y=lambda x,y:e(x>>4,y>>4).bit_count()&1
        X=lambda x,y:e(x,y).bit_count()&1
        U=X(a^b,c)*Y(a,b)^X(a,b^c)*Y(b,c)
        return (f(a&15,b&15,c&15)-f(a>>4&15,b>>4&15,c>>4&15)+2*(U+(a>>8)*E(b,c)))%4
    def D(a,b):return (2*e(a,b).bit_count()*e(a>>4,b>>4).bit_count())%4
    def ext(x,y):return mul(x&511,swap(y&511) if x>>9 else y&511)^((x^y)&512)
    def phi(x,y,z,correct=True):
        a=x&511;b=swap(y&511) if x>>9 else y&511;c=swap(z&511) if (x^y)>>9 else z&511
        return (N(a,b,c)+correct*(x>>9)*D(b,c))%4
    def delta(i,j,k,l,correct):
        def p(x,y,z):return phi(x,y,z,correct)
        return ((-1)**(i>>9)*p(j,k,l)-p(ext(i,j),k,l)+p(i,ext(j,k),l)-p(i,j,ext(k,l))+p(i,j,k))%4
    for x in range(16):
        q=E(x,x)
        assert f(x,x,x)==q+2*int(bool(x) and not q)
    assert all(N(x,x,x)==2*int(old[x&255] in base[0]+base[1]) for x in range(512) if not E(x,x))
    def cv(g):return chart[g&255]+(((g>>8)^tau[chart[g&255]])<<8)
    val=[]
    for L in (LA,LC):
        val.append(sorted({probe(a,b,lambda i,j,k:N(cv(i),cv(j),cv(k))) for a in G if a in L for b in G if b in L and B(a,b)}))
    assert val in ([[1],[3]],[[3],[1]])
    samples=[0]+[1<<i for i in range(10)]+[17,34,68,136,255,273,546,819,1023]
    assert all(delta(*t,True)==0 for t in product(samples,repeat=4))
    first=next(t for t in product(samples,repeat=4) if delta(*t,False))
    obj=dict(axes=axis,word=w,correction=k,helpers=selected,square_sign=sign,quarters=val,
        samples=samples,tests=len(samples)**4,failed=first,raw=delta(*first,False),corrected=delta(*first,True))
    out('exchange.json',json.dumps(obj,indent=1)+'\n')
