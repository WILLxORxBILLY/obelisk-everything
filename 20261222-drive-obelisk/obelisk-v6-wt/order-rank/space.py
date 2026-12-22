"""Python 3.9+. Exact binary linear algebra. Columns and covectors are packed into integers."""
from itertools import product, combinations
from functools import reduce
import operator

def bit(i):
    return 1 << i

def ones(x):
    while x:
        h = x & -x
        yield h.bit_length()-1
        x ^= h

def xor(xs):
    return reduce(operator.xor, xs, 0)

def dot(x,y):
    return bin(x & y).count('1') & 1

def rank(cols):
    pivots={}
    for x in cols:
        while x:
            p=x.bit_length()
            if p in pivots:
                x ^= pivots[p]
            else:
                pivots[p]=x
                break
    return len(pivots)

def mates(n,pairs):
    j=[None]*n
    for a,b in pairs:
        assert j[a] is j[b] is None and a!=b
        j[a],j[b]=b,a
    assert None not in j
    return j

def perm(x,j):
    return xor(bit(j[a]) for a in ones(x))

def pair(a,b,j):
    return dot(a,perm(b,j))

def apply(cols,x):
    return xor(cols[i] for i in ones(x))

def inspect(n,J,pi,W,lab,k,s,mode):
    m=1<<s
    assert all(pi(lab[x])==x for x in range(m<<k))
    assert rank(lab)==(m+k if mode!="decoder" else 2*m+k-1)
    assert rank([pi(bit(i)) for i in range(n)])==len(W)
    rows=[xor(bit(i) for i in range(n) if pi(bit(i))&bit(r)) for r in range(len(W))]
    native=all(pair(rows[i],rows[t],J)==(W[i]==t)
               for i,t in product(range(len(W)),repeat=2))
    return native

def test(d,k):
    s=d-k
    m=bit(s)
    half=bit(k)-1
    W=mates(d,[(i,i+k) for i in range(k)]+[(i,i+1) for i in range(2*k,d,2)])
    # In transformed coordinates the first s coordinates of Y are the bits of b.
    rem=[b for b in range(m) if b==0 or b&(b-1)]
    e=[b | (bit(s+rem.index(b)) if b in rem else 0) for b in range(m)]
    assert rank(e)==m
    dual=[xor(bit(s+i) for i,a in enumerate(rem) if a&b) ^ b if b not in rem
          else bit(s+rem.index(b)) for b in range(m)]
    assert all(dot(dual[b],e[c])==(b==c) for b,c in product(range(m),repeat=2))
    Y=mates(m,[(i,s+i) for i in range(k)]+[(i,i+1) for i in range(k,s,2)]
            +[(i,i+1) for i in range(d,m,2)])
    U=[(i,i+k) for i in range(k)]
    generators=list(product(range(k),range(m)))
    counts=[]
    for mode in ['compact']+(['global','decoder'] if k>=2 else []):
        if mode=='compact':
            n=2*k+m
            J=mates(n,U+[(2*k+i,2*k+v) for i,v in enumerate(Y) if i<v])
            lab=[(x&half) | (e[x>>k]<<(2*k)) for x in range(1<<d)]
            def pi(x):
                return (x & (bit(2*k)-1)) ^ (((x>>(2*k))&(m-1))<<k)
            def gate(r,b,x):
                # Rank-one command, with quadratic diagonal correction
                # for the polarization of row r.
                h=dual[b]
                t=x>>(k+r)&1
                q=xor((h>>Y[i])&1 for i in ones(h) if i<Y[i])
                return x ^ ((dot(h,x>>(2*k)) ^ (t&q))<<r) ^ (t*perm(h,Y)<<(2*k))
        elif mode=='global':
            n=2*k+2*m
            J=mates(n,U+[(2*k+i,2*k+m+i) for i in range(m)])
            lab=[(x&half) | (e[x>>k]<<(2*k)) for x in range(1<<d)]
            def pi(x):
                ans=(x&(bit(2*k)-1)) ^ (((x>>(2*k))&(m-1))<<k)
                for t in range(k,s,2):
                    ans ^= ((x>>(2*k+m+t))&1)<<(k+t+1)
                return ans
            def gate(r,b,x):
                return x ^ (dot(dual[b],x>>(2*k))<<r) ^ ((((x>>(k+r))&1)*dual[b])<<(2*k+m))
        else:
            p=m+k-1
            n=2*p
            J=mates(n,[(i,i+p) for i in range(p)])
            lab=[bit(x>>k) ^ ((x&1)<<(p+(x>>k))) ^ (((x&half)>>1)<<(p+m)) for x in range(1<<d)]
            def pi(x):
                return xor(b<<k for b in ones(x&(bit(m)-1))) ^ dot(x>>p,bit(m)-1) ^ ((x>>(p+m))<<1)
            def gate(r,b,x):
                if r==0:
                    return x ^ (((x>>b)&1)<<(p+b))
                j=m+r-1
                return x ^ (((x>>b)&1)<<(p+j)) ^ (((x>>j)&1)<<(p+b))
        assert inspect(n,J,pi,W,lab,k,s,mode)==(mode!='decoder')
        flips={}
        for r,b in generators:
            g=[gate(r,b,bit(i)) for i in range(n)]
            # T^T Omega T = Omega, T^2 = I.
            delta=[i for i,v in enumerate(g) if v!=bit(i)]
            for i in delta:
                assert apply(g,g[i])==bit(i)
                dualcol=perm(g[i],J)
                assert all(dot(dualcol,v)==(j==J[i]) for j,v in enumerate(g))
            for x,h in enumerate(lab):
                assert apply(g,h)==lab[x ^ ((x>>k==b)<<r)]
            flips[(r,b)]=g,delta
        residual=set()
        for (r,b),(t,c) in combinations(generators,2):
            g,aa=flips[r,b]
            h,bb=flips[t,c]
            commutes=True
            for i in set(aa+bb):
                assert i<n
                gh,hg=apply(g,h[i]),apply(h,g[i])
                if gh!=hg:
                    assert mode=='compact' and r!=t and pair(dual[b],dual[c],Y)
                    assert i in (k+r,k+t) and gh^hg==bit(r+t+k-i)
                    commutes=False
            assert commutes==(mode!='compact' or r==t or not pair(dual[b],dual[c],Y))
            if not commutes:
                residual.add((r,t))
        assert len(residual)==(k*(k-1)//2 if mode=='compact' else 0)
        counts.append('%s %d cells, %d commutator bits'%(mode,n//2,len(residual)))
        if (d,k)==(4,2) and mode=='compact':
            # Exact closure on the ambient space, with multiplicities on labels.
            ident=tuple(bit(i) for i in range(n))
            seen={ident}
            queue=[ident]
            hist={}
            for z in queue:
                key=tuple(apply(z,h) for h in lab)
                hist[key]=hist.get(key,0)+1
                for g,_ in flips.values():
                    nxt=tuple(apply(g,a) for a in z)
                    if nxt not in seen:
                        queue.append(nxt)
                        seen.add(nxt)
            assert len(seen)==512 and len(hist)==256 and set(hist.values())=={2}
            print('d=4 k=2   compact closure 512 maps, 256 distinct address actions, 2 lifts each')
            # Trace coordinate used in the visual. Choose two dual basis rows of Y.
            for b,c in product(range(m),repeat=2):
                if not pair(dual[b],dual[c],Y):
                    continue
                v=bit(k)
                coords=[]
                for f in [None,(0,b),(1,c),(0,b),(1,c)]:
                    if f:
                        v=gate(*f,v)
                    coords.append(v)
                assert coords[-1]^coords[0]==2
                print('selected fibers',b,c,'probe states in packed coordinates',coords)
                break
    print('d=%d k=%d fibers=%d   '%(d,k,m)+' | '.join(counts))

def joint(d):
    n=bit(d)
    J=[i^1 for i in range(d)]
    P=[xor(bit(y) for y in range(n) if pair(x,y,J)) for x in range(n)]
    K=[(bit(n)-1)^bit(i)^v for i,v in enumerate(P)]
    assert rank(K)==n
    assert all(apply(K,x)==bit(i) for i,x in enumerate(K))
    # All transpositions for d<=6, and each direction at origin otherwise.
    count=0
    for a,b in (combinations(range(n),2) if d<=6 else [(0,i) for i in range(1,n)]):
        mask=bit(a)^bit(b)
        ell=P[a^b]
        def moved(x):
            return x^(a^b) if x==a or x==b else x
        def defect(x):
            y=moved(x)
            return P[x]^P[y]^(mask if dot(P[y],mask) else 0)
        assert rank([mask,ell])==2
        assert all(defect(x)==((ell if mask>>x&1 else 0)^(mask if ell>>x&1 else 0))
                   for x in range(n))
        count+=1
    print('d=%d joint %d cells, K^2=I, %d single swap defects checked'%(d,(d+n)//2,count))

if __name__=='__main__':
    for d in (4,6,8):
        for k in range(1,d//2+1):
            test(d,k)
        joint(d)

