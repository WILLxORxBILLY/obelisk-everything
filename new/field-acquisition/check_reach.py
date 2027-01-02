"""Separate projected checks and literal F18 replay for short returns."""
from random import Random
from collections import Counter
from itertools import product
import json
from five import *
from reach_game import price,attack,fast,greedy
from reachable import batch,Single,marker
from check_order import verify
rng=Random(571942)

def bit(r,x):return bin(r&x).count('1')%2

def image_size(rows):
    return len({sum(bit(r,x)<<i for i,r in enumerate(rows)) for x in range(1<<len(rows))})

def six():
    # Four-coordinate quotient. Recover each movement by brute-force
    # representation of each target difference as a subset of the edges.
    I=(1,2,4,8)
    def ok(P,N,edges):
        M=P
        coef=[next(i for i in range(16) if row(i,edges)==x^y) for x,y in zip(P,N)]
        for j,d in enumerate(edges):
            M=tuple(r^((c>>j&1)*d) for r,c in zip(M,coef))
            if image_size(M)!=16:return False
        return M==N
    count=bad=0
    for cell,o,u,v,s,t,x,y in product(range(2),repeat=8):
        if v!=u*(x^s*y) or (o and (u or v or s or not t)) or (u and t==v):continue
        if cell and u and s and y:continue
        if not cell and ((u and not s) or (s and not y)):continue
        P=(1^2*t,2^o^2*t*o,4^u^2*(v^t*u),8^2*s)
        qf=1^x^(cell*y)
        beta=u*(v if cell else t)
        gamma=cell*u*(qf^v)
        r=8^(4*cell)
        D=(4,4^r,6,5^r)
        N=(1^4*qf^6*beta^r*gamma,2,4,8)
        assert ok(P,N,D)
        count+=1
        bad+=not ok(P,(1^4*qf,2,4,8),D)
    assert bad
    return dict(projected_cases=count,fail_without_adjustment=bad)

def five():
    # Check all four columns in the active three-dimensional quotient
    # at each intermediate cut by listing images of every input.
    count=bad=0
    for u,r,x in product(range(2),repeat=3):
        if u and x and not r:continue
        beta=(u|r)^(u*x)
        def success(t):
            H=(1,2^u,4^r)
            # Coordinates C,d,R. Displacements from the reference B.
            for d,v in [(2,(x^t)+2*u+4*r),(6,t+2*u+4*r),(5,2*u+4*r)]:
                H=tuple(a^(d*(v>>i&1)) for i,a in enumerate(H))
                if image_size(H)!=8:return False
            return H==(1^2*x^4*t,2,4)
        assert success(beta)
        bad+=not success(0)
        count+=1
    return dict(projected_cases=count,fail_without_adjustment=bad)

def selectors():
    m=10
    L=list(eye(m+1))
    y=2<<m
    g=Fused(1,L[1:],L[1:],y,L)
    routes=[g.test(i,j) for i,j in g.indices()]
    assert len({tuple(r[-1]) for r in routes})==len(routes)
    count=escape=0
    for a,b in product(range(128),repeat=2):
        w=1^(a<<1)^y
        v=(b&1)^((b>>1)<<2)^y
        def passes(test):
            mode,d,h,f,*_=test
            z=f^(w if bit(1^y,f) else 0)
            if bit(2,z):z^=v
            return bit(d,z) or (mode in ('cell','sum') and bit(h,z))
        if all(map(passes,routes[1:])):
            escape+=1
            assert not passes(routes[0])
        count+=1
    assert escape
    low=Counter()
    for q in range(1,1<<m):
        F=change(eye(m+2),y,q<<1)
        w,z,seen=g.choose(F)
        assert q==seen and bit(w,1) and bit(w,y)
        for mode,d,h,f,H,D,R,edges in routes:
            u,r=bit(d,w),bit(R,w)
            x=bit(q<<1,f)^int(bool(z))
            if mode in ('cell','sum'):assert not (x and u and not r)
            elif mode=='base':assert not u or x
            else:assert not (u and x)
            low[mode]+=1
    return dict(wide=count,escape_without_anchor=escape,low=low)

def tags():
    cases=0
    for n in range(4,8):
        for t in range(1,16):
            values={encode(n+4,p,t) for p in range(1<<n)}
            assert len(values)==1<<n
            cases+=len(values)
    for v in range(10,41):
        for _ in range(8):
            msg=rng.randrange(1<<(v-4))
            t=[tag_word(v,msg,s) for s in range(1,16)]
            assert rank(t)==4 and all(untag(v,z)==msg for z in t)
    return cases

def random_dir(F,I,a,b,H):
    d=row(a^row(b,F),I)
    v=rng.getrandbits(len(F))
    return v^unit_solve([b,d],1^col([b,d],v))

def paths():
    out=[]
    for k in [1,9,10,13,21,26,32]:
        n=2*k+1
        B=list(eye(n))
        for _ in range(6*n):
            i,j=rng.sample(range(n),2)
            B[i]^=B[j]
        state=rng.getstate()
        policy=random_dir if k%2==0 else greedy
        p=attack(k,policy)
        rng.setstate(state)
        z=attack(k,policy,narrow_basis=B)
        verify(z)
        assert z['turns']==p['small']
        out.append(dict(policy=policy.__name__,**p))
    return out

def exercise():
    counts=Counter()
    for m in (10,13,15,24,32):
        A=list(eye(m+1))
        G=Fused(1,A[1:],A[1:],2<<m,A)
        indices=list(G.indices())
        # All first tests at the smallest size, long interleavings at larger sizes.
        for it in range(len(indices) if m==10 else 6):
            s=Short(1,A,A[1:],2*m+1)
            for i in range(batch(m)):
                j,h=indices[(it+i)%len(indices)] if m==10 else rng.choice(indices)
                y=(2<<(m+i))^rng.getrandbits(m+i+1)
                short=fast(m,i)
                mode=s.play(y,j,h,rng.randrange(1,1<<(len(s.W)-1)),short=short)
                counts[str(5 if short else 6)+' '+mode]+=1
            verify(s.finish())
    return counts

if __name__=='__main__':
    for m in range(10,1001):
        assert price(m)['five'][0]==sum(fast(m,i) for i in range(batch(m)))
    print(json.dumps(dict(five=five(),six=six(),selector=selectors(),codes=tags(),
                      mixed=exercise(),paths=paths()),indent=2))
