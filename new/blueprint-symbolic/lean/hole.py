"""Signed counts at unrestricted positive quotas on one complete component.

The guard mask has at most one initially negative actor or at most two
positive actors. All arithmetic is integral. See COUNT.md.
"""
from math import comb
from delta import delta,multinomial

def _even(h,c):
    # h is initially negative. Identify the final hole from parity.
    holes=[i for i,m in enumerate(c) if bool(m&1)!=(i==h)]
    if len(holes)!=1:return 0
    k=holes[0]
    r=sum(c)//2
    ans=0
    if h==k:
        u=[m//2 for m in c]
        ans=(-1)**u[h]*multinomial(u)
    cur={(0,0):1}
    progress=0
    for i,m in enumerate(c):
        b=int(i==h)+int(i==k)
        if m<b:return ans
        v=(m-b)//2
        if not v:continue
        nxt={}
        for d in range(v+1):
            for a in range(v+1-d):
                if d+b==0 and a:continue
                s=(-2)**a*(comb(d+b+a-1,a) if a else 1)
                residual=v-d-a
                for (D,u),w in cur.items():
                    c1=comb(D+d,d)
                    c2=comb(progress-u+residual,residual)
                    j=(D+d,u+a+d)
                    nxt[j]=nxt.get(j,0)+w*s*c1*c2
        cur={j:w for j,w in nxt.items() if w}
        progress+=v
    assert progress==r-1
    ans+=sum(comb(r,u+1)*w for (_,u),w in cur.items())
    assert ans>=0
    return ans

def _hole(h,c):
    if sum(c)%2==0:return _even(h,c)
    holes=[i for i,m in enumerate(c) if bool(m&1)!=(i==h)]
    if len(holes)!=2:return 0
    return sum(_even(h,c[:i]+(c[i]-1,)+c[i+1:]) for i in holes if c[i]>0)

def count(P,c):
    """Exact positive and negative prefixes under the stated mask constraint."""
    P=tuple(map(bool,P));c=tuple(c)
    if len(P)!=len(c) or any(i<0 for i in c):raise ValueError('bad profile')
    p=sum(P)
    if len(P)-p>1 and p>2:raise ValueError('outside one-hole reduction')
    z=delta(P,c)
    if not any(c):return 1,0
    if p==0:return 0,0
    if p==len(P) or p==1:
        # Every word has the same sign, up to the final singleton.
        # For p=1 the first hit is forced. All remaining actors then
        # request the same phase, so the suffix is pairs plus a singleton.
        total=abs(z)
    elif p==len(P)-1:total=_hole(P.index(False),c)
    else:
        i,j=[i for i,v in enumerate(P) if v]
        total=sum(_hole(d,c[:a]+(c[a]-1,)+c[a+1:]) for a,d in [(i,j),(j,i)] if c[a])
    assert total>=abs(z) and (total+z)%2==0
    return (total+z)//2,(total-z)//2

if __name__=='__main__':
    from itertools import product
    from functools import cache
    from hashlib import sha256
    if not __debug__:raise RuntimeError('Enable Python assertions')
    def baseline(P):
        @cache
        def literal(c):
            if not sum(c):return 1,0
            ans=[0,0]
            for j,v in enumerate(c):
                if v==0:continue
                allowed=P[j] ^ ((sum(c)-v)&1)
                if not allowed:continue
                a,b=literal(c[:j]+(v-1,)+c[j+1:])
                swap=sum(c[j+1:])&1
                ans[swap]+=a;ans[1-swap]+=b
            return tuple(ans)
        return literal
    for nmax,d in [(4,5),(6,2)]:
        seen=0
        for n in range(nmax+1):
            for P in product((0,1),repeat=n):
                if n-sum(P)>1 and sum(P)>2:continue
                f=baseline(P)
                for c in product(range(d+1),repeat=n):
                    got=count(P,c)
                    assert got==f(c),(P,c,got,f(c))
                    seen+=1
                f.cache_clear()
        print('Positive and negative counts matched',seen,'profiles up to',nmax,'actors and quota',d)
    P=(1,0,1,0);c=(2,2,2,2)
    assert count(P,c)==(28,16)
    print('Four paid actors, 28 positive and 16 negative')
    # All prefix signs differenced directly by the independent closed form.
    for n in (12,24,48):
        c=tuple((2,4,6)[i%3] for i in range(n))
        for p in [2,n-1]:
            positive,negative=count([i<p for i in range(n)],c)
            q=positive+negative
            assert positive>negative>0
            digest=sha256(q.to_bytes((q.bit_length()+7)//8,'big')).hexdigest()
            print('n',n,'initial positives',p,'grid',105**(n//3),'bits',q.bit_length(),'total magnitude',digest)
    try:count((1,1,1,0,0),(2,)*5)
    except ValueError:print('Out-of-class initial mask rejected')
    else:raise AssertionError('general profile silently accepted')
