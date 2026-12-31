"""Exact additive exponents. Generate the native 32-case sign test."""
from math import gcd, lcm, prod
from itertools import product, combinations
from pathlib import Path

def test(n, *ms):
    # Integer units 1/L, two-primary adapted coordinates.
    L=lcm(16,2*n,*(2*m for m in ms))
    ds=[gcd(n,m) for m in ms]
    pairs=list(combinations(range(len(ms)),2))
    gs=[gcd(ms[i],ms[j]) for i,j in pairs]
    probes=[(1,[0]*len(ms))]
    if n>=8: probes.append((3,[0]*len(ms)))
    for i,d in enumerate(ds):
        for v in ([1,-1] if d>2 else [1]):
            y=[0]*len(ms)
            y[i]=v%ms[i]
            probes.append((1,y))
    for i,j in pairs:
        y=[0]*len(ms)
        y[i]=y[j]=1
        probes.append((1,y))
    # Evaluation rows on generators F14,A27. Enumerate image by adjoining
    # one cyclic generator at a time until it intersects the previous group.
    def row(x,y):
        return [L//16,x*x*(L//(2*n))]+[a*a*(L//(2*m)) for a,m in zip(y,ms)]+[
            a*x*(L//d) for a,d in zip(y,ds)]+[y[i]*y[j]*(L//g) for (i,j),g in zip(pairs,gs)]
    group={(0,)*len(probes)}
    for gen in zip(*(row(x,y) for x,y in probes)):
        new=set()
        for k in range(1,L+1):
            z=tuple(k*a%L for a in gen)
            if z in group: break
            new.update(tuple((a+b)%L for a,b in zip(h,z)) for h in group)
        group.update(new)
    expected=(16 if n<=4 else 4*n)*prod(m*d for m,d in zip(ms,ds))*prod(gs)
    assert len(group)==expected
    binary=[v for v in group if all(2*a%L==0 for a in v)]
    assert len(binary)==2**len(probes)
    for i in range(len(probes)):
        assert tuple((L//2 if j==i else 0) for j in range(len(probes))) in binary
    print('active',n,'spectators',ms,'tests',len(probes),'image',len(group))
    return expected

def signs():
    lines=['model Patch {','  port [p, r]','  compare = [[0,1],[1,0]]','}']
    rows=[]
    for a,b,c,d,f in product(range(2),repeat=5):
        t=a^b^d
        w=b^c^f
        fact=((b^1)&t)^((b^w)&(c^w))^((w^1)&t)
        assert fact==((b^w)&(c^t^w))==((c^f)&(a^d^f))
        rows.append([a,b,c,d,f,fact,0])
    for k,col in zip('a b c d f expected zero'.split(),zip(*rows)):
        lines.append('read '+k+' = '+str(list(col)))
    lines+=['read u = other(c,f)','read v = other(other(a,d),f)',
            'read signbit = change(u,v)',
            'read one = '+str([1]*32),
            'read du = change(other(one,u),v)','read dv = change(u,other(one,v))',
            'prove force(zero, 0, other(signbit,expected), 0)',
            'refute covers([signbit], du)','refute covers([signbit], dv)',
            'prove covers([signbit,du,dv], [u,v])',
            'prove covers([u,v], [signbit,du,dv])']
    Path('Sign.obl').write_text('\n'.join(lines)+'\n')
    # All ten independent edge labels on 5 vertices
    edges=list(combinations(range(5),2))
    for bits in product(range(2),repeat=10):
        def flip(bit):
            e=dict(zip(edges,bits))
            e[1,3]^=bit
            def b(i,j,k):
                return e[i,j]^e[i,k]^e[j,k]
            return (b(0,1,3)^b(1,3,4))&(b(0,1,4)^b(1,2,3)^b(1,3,4))
        assert flip(0)==flip(1)
    print('32 radial rows and 1024 edge inputs verified')

def soft():
    # q,h integer multiples of pi/4. Store 2*cos^2.
    c=[2,1,0,1]
    for step in range(8):
        r={tuple(c[(q+i*step)%4] for i in range(8)) for q in range(8)}
        assert len(r)==(4 if step%2 else 3)
    # DFT sums for parity: count exact zeroes via full orbits on each fibre.
    for d in range(1,65):
        a=gcd(d,2)
        count=0
        for x in range(d):
            pre=[t for t in range(d) if (2*t+x)%d==0]
            if not pre: continue
            assert len(pre)==a
            for k in range(d):
                phases={(k*t)%d for t in pre}
                if len(phases)==1:
                    count+=1
                    assert k%a==0
                else: assert len(phases)==2 and max(phases)-min(phases)==d//2
        assert count==(d//a)**2
    print('8 translation steps and cyclic orders 1..64 verified')

if __name__=='__main__':
    assert __debug__
    signs()
    soft()
    cases=[(n,) for n in (2,4,8,16,32,64)]+list(product((2,4,8,16),repeat=2))
    cases.extend([(2,2,2),(4,2,4),(8,4,4),(8,2,2,2)])
    print('total distinguished signatures',sum(test(*c) for c in cases))
