"""Construct two incompatible productive futures or certify the unique ring.
Bits index actors starting at zero. Works directly on comparison rows."""
from itertools import combinations,permutations
from collections import Counter,deque
from functools import reduce
from operator import xor

def bits(x):
    while x:
        y=x&-x
        yield y.bit_length()-1
        x^=y

def q(H,x):
    return (x.bit_count()+sum((x&H[i]&((1<<i)-1)).bit_count()for i in bits(x)))%2

def graphs(n=7):
    # Last column is fixed by even degrees. Quotient by all label permutations.
    pairs=list(combinations(range(n-1),2));seen=set()
    for a in range(1<<len(pairs)):
        if a.bit_count()%2!=n%2:continue
        g=[0]*n
        for j in bits(a):
            u,v=pairs[j];g[u]^=1<<v;g[v]^=1<<u
        for i in range(n-1):
            if g[i].bit_count()%2:g[i]^=1<<(n-1);g[-1]^=1<<i
        if tuple(g)in seen:continue
        images={0}
        for x in g[:-1]:images|={v^x for v in images}
        if len(images)!=1<<(n-1):continue
        before=len(seen)
        for p in permutations(range(n)):
            seen.add(tuple(sum(1<<j for j,x in enumerate(p)if g[i]>>x&1)for i in p))
        yield g,sum(q(g,m)for m in range(1<<(n-1))),len(seen)-before

def product(H,w):
    # Normal form g0 ... gs-1 with each exponent reduced modulo two.
    m=e=0
    for i in w:
        e^=((H[i]&(m>>(i+1)<<(i+1))).bit_count()+(m>>i&1))%2
        m^=1<<i
    return m,e

def path(H,h,w):
    z=[h]
    for i in w:
        assert z[-1]>>i&1
        z.append(z[-1]^H[i])
    return z

def fork(H,h):
    # Two hot non-neighbors commute.
    for a,b in combinations(bits(h),2):
        if not (H[a]>>b&1):return [a,b]*2
    # Shortest hot-hot detour through cold interior, ignoring the direct hot edge.
    for a in bits(h):
        todo=deque([[a,i]for i in bits(H[a]&~h)])
        seen=H[a]&~h
        while todo:
            p=todo.popleft();u=p[-1]
            end=H[u]&h&~(1<<a)
            if end:
                w=p+[next(bits(end))]
                return w*2 if len(w)<len(H) else w
            for i in bits(H[u]&~(seen|h)):
                todo.append(p+[i]);seen|=1<<i
    return []

def certificates(H,h,closing=0):
    """Each certificate is (prefix, repeatable cycle), closing is the sign bit
    of the product of all actors in index order."""
    if not h:return []
    n=len(H);full=(1<<n)-1
    def check(pre,w):
        z=path(H,h,pre+w)
        assert len(set(z[:-1]))==len(z)-1 and z[-1]==z[len(pre)]
        m,e=product(H,w)
        assert (m,e)in [(0,0),(full,closing)]
        return pre,w
    def both(pre,w):
        a=path(H,h,pre)
        b=path(H,a[-1],w)[:-1]
        t=next(i for i,v in enumerate(a)if v in b)
        u=b.index(a[t]);r=w[u:]+w[:u]
        return [check(pre[:t],r),check(pre[:t],r[::-1])]
    w=fork(H,h)
    if w:
        if len(w)==n and product(H,w)[0]==full:
            assert all(v.bit_count()==2 for v in H)
            return [check([],w if product(H,w)[1]==closing else w[::-1])]
        return both([],w)
    out=[]
    for first in list(bits(h))[:2]:
        pre=[first];x=h^H[first]
        while not (w:=fork(H,x)):
            i=next(bits(x&~(1<<pre[-1])))
            x^=H[i];pre.append(i)
            assert len(pre)<n
        pair=both(pre,w)
        if not pair[0][0]:return pair
        out.append(pair[0])
    assert len({(a+b)[0]for a,b in out})==2
    return out

def verify():
    for n in (3,5,7):
        totals=Counter();maxlen=0
        for H,t,size in graphs(n):
            totals['types']+=1;totals['labeled']+=size
            for h in range(1,1<<n):
                if h.bit_count()%2:continue
                for sign in (0,1):
                    c=certificates(H,h,sign)
                    d={ (a+b)[0]for a,b in c}
                    unique=all(v.bit_count()==2 for v in H)and h.bit_count()==2 and bool(H[next(bits(h))]&h)
                    assert len(d)==2-int(unique)
                    totals['unique' if unique else 'ambiguous']+=1
                    maxlen=max(maxlen,max(len(a+b)for a,b in c))
            print('H',H,'charge-one',t,'labeled',size)
        print('actors',n,sorted(totals.items()),'max certificate',maxlen)
if __name__=='__main__':verify()
