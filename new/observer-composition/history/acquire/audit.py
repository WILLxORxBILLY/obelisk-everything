"""Exact rank-four checks. No external dependencies, probabilities or numerical spectra."""
import json
from collections import Counter
from pathlib import Path

V = range(16)
U = range(1,16)
def hit(x,y):
    return (((x&5)<<1 | (x&10)>>1) & y).bit_count()%2

def go(x,w):
    for a in w:
        if not hit(x,a):return 0
        x ^= a
    return x

def track(x,w):
    for a in w:
        assert hit(x,a)
        x ^= a
        yield x

def span_add(S,a):
    return S | frozenset(x^a for x in S)

def bridge(x,y,k,S=frozenset([0])):
    if k==0:return [] if x==y and len(S)==16 else None
    for a in U:
        if not hit(x,a) or (a in S and (len(S)<<k)==16):continue
        t=bridge(x^a,y,k-1,span_add(S,a))
        if t is not None:return [a]+t

def panel_tests():
    paths={(x,y):bridge(x,y,4+int(x==y)) for x in U for y in U}
    assert all(p and go(x,p)==y and all(go(z,p)==0 for z in U if z!=x)
               for (x,y),p in paths.items())
    sample=[]
    def pair(x,y,d):
        if y==d and x!=d:
            return tuple(t[::-1] for t in pair(y,x,d))
        z=d if x==y==d else next(t for t in U if t!=x and not hit(t,d) and hit(t,y))
        a=next(a for a in U if hit(z,a) and hit(d,a))
        w=paths[x,z]
        v=[] if z==y else [z^y]
        return w+[a,d,a^d]+v,w+[a^d,d,a]+v

    total=0
    for x in U:
        for y in U:
            for d in U:
                w,t=pair(x,y,d)
                assert w!=t and len(w)==len(t)==8
                for z in V:
                    assert go(z,w)==go(z,t)==(y if z==x else 0)
                for a,b in list(zip(w,t))+list(zip(track(x,w),track(x,t))):
                    assert a^b in [0,d]
                    assert all(hit(p,a)==hit(p,b) for p in U if not hit(p,d))
                if x==1 and y in (1,2,4):sample.append(dict(x=x,y=y,d=d,w=w,t=t))
                total+=1
    print(total,'rank-four eight-call collisions checked against every starting target and permitted probe')
    return sample

def perp(A):
    return frozenset(x for x in V if not any(hit(x,a) for a in A))

def power_sums(T):
    n=len(T)
    G=[[sum(x*y for x,y in zip(u,v)) for v in T] for u in T]
    P=G
    out=[]
    for i in range(n):
        out.append(sum(P[j][j] for j in range(n)))
        P=[[sum(x*y for x,y in zip(u,v)) for v in G] for u in P]
    return out

def spectrum(n,m,tag):
    # Sum powers of the conjectured squared singular values using integer recurrences.
    if m==1 and tag in ('plus','minus'):
        return [(n*n if tag=='plus' else 0)**i for i in range(1,n+1)]
    a=n*n//4
    b=a//m
    if tag=='plus':
        p,q=2,a+4*b
        ans=[]
        for i in range(1,n+1):
            ans.append(q+(m-2)*b**i)
            p,q=q,(a+4*b)*q-4*b*b*p
        return ans
    if tag=='minus': return [a**i+(m-2)*b**i for i in range(1,n+1)]
    if tag=='single': return [(a+b)**i+(m-1)*b**i for i in range(1,n+1)]
    return [a**i+m*b**i for i in range(1,n+1)]

def verify_spectra():
    spaces={frozenset([0])}
    for a in U:
        spaces |= {span_add(S,a) for S in spaces}
    stats=Counter()
    panels=Counter()
    for A in spaces:
        K=perp(A)
        R=A&K
        n=len(K)
        m=n//len(R)
        typ=(len(A).bit_length()-1,len(A)!=len(R))
        panels[typ]+=1
        # Pick a maximal nondegenerate complement of R in K.
        W=next(W for W in spaces if len(W)==m and W<=K and len(W&R)==1)
        reps={}
        for x in perp(W):
            reps[frozenset(x^k for k in K)]=x
        assert len(reps)*n==16
        names=set()
        for x in reps.values():
            for y in reps.values():
                nonzero=sum(a not in perp(R) for a in (x,y))
                tag=('plus' if hit(x,y) else 'minus','single','both')[nonzero]
                T=[[hit(x^u,y^v) for v in K] for u in K]
                assert power_sums(T)==spectrum(n,m,tag)
                names.add(tag)
                stats[typ]+=1
        assert ('plus' in names)==typ[1]
        assert ('single' in names)==(len(R)>1)
    print(sum(panels.values()),'panels and',sum(stats.values()),'exact squared singular spectra checked')
    return [dict(dim=t[0],active=t[1],panels=panels[t],matrices=stats[t])
            for t in sorted(stats)]

if __name__=='__main__':
    data=dict(examples=panel_tests(),spectra=verify_spectra())
    Path('data.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
