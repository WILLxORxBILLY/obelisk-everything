"""Independent integer operator checks on finite jets and the native parity test.
There is no choice of numerical tolerance or random input."""
from itertools import product,combinations
from pathlib import Path
from test_radial import jets,generate
from pivot import coefficient

def jumps(bits):
    b=(0,*bits,0)
    return tuple(c*(a-d) for a,c,d in zip(b,b[1:],b[2:]))

def program():
    def seq(s):return '['+','.join(map(str,s))+']'
    def expr(s):return s[0] if len(s)==1 else 'other('+s[0]+','+expr(s[1:])+')'
    P='ABCDEFGHIJKL'
    rows=list(product(range(2),repeat=6))
    lines=['# A set bit marks a vacuum. Both endpoints are active.',
           '# Each jump is the parity of the incident edge products.',
           'model Bracket {',' port '+seq(P),
           ' compare = '+seq(seq(int(i^j==1) for j in range(12)) for i in range(12)),
           '}','base = '+expr(P[1::2])]
    for k,bits in enumerate(rows):
        x=[p for p,b in zip(P[::2],bits) if b]
        lines.append('m'+str(k)+' = '+('other(base,'+expr(x)+')' if x else 'base'))
    lines+=['case strings = '+seq('m'+str(k) for k in range(64))]
    ids=['b'+str(i) for i in range(6)]
    edges=['e'+str(i) for i in range(7)]
    tests=['j'+str(i) for i in range(6)]
    lines+=['read '+x+' = compare('+p+',strings)' for x,p in zip(ids,P[1::2])]
    lines+=['read bits = '+seq(ids),'read e0 = other(b0,b0)','read e6 = e0']
    lines+=['read '+edges[i+1]+' = change('+ids[i]+','+ids[i+1]+')' for i in range(5)]
    lines+=['read '+x+' = other('+edges[i]+','+edges[i+1]+')' for i,x in enumerate(tests)]
    lines+=['read jumps = '+seq(tests),
            'read hit = '+seq(int(not any(x*y for x,y in zip(b,b[1:]))) for b in rows)]
    lines+=['refute derive('+seq(c)+',hit)' for c in combinations(tests,4)]
    lines+=['prove derive('+seq(c)+',hit)' for c in combinations(tests,5)]
    turns=seq('turn('+k+')' for k in P[::2])
    lines+=['refute reuse(strings,jumps,'+turns+')','prove reuse(strings,bits,'+turns+')',
            'prove compile(strings,hit,'+turns+',64)','refute compile(strings,hit,'+turns+',63)']
    return '\n'.join(lines)+'\n'

def check_mode(bits,n):
    # Matrix columns on every monomial input of degree <= n. Compute
    # Z_a in the extracted grade by Laurent differentiation and A via interval sums.
    d=len(bits)
    T=list(jets(d,n))
    ids={m:i for i,m in enumerate(T)}
    b=(0,*bits,0)
    A=[generate(bits,n,grade=l)[0] for l in range(4)]
    def z(l,a,v):
        out=[0]*len(T)
        for r,m in enumerate(T):
            if not v[r]:continue
            prev=l
            for j,f in enumerate((*m,0)):
                if sum(m)+j*a>n:break
                q=tuple(x+a for x in m[:j])+m[j:]
                out[ids[q]]+=v[r]*(5*(f-prev)+1+b[j+1]-b[j]+a-1)
                prev=f
        return out
    def apply(l,i,v):
        return [sum(c*v[j] for j,c in row.items())+(10*l-2*b[i]*b[i+1])*v[k]
                for k,row in enumerate(A[l][i])]
    def coord(i,v):
        return [v[ids[tuple(x-1 for x in m[:i])+m[i:]]] if all(m[:i]) else 0 for m in T]
    def two(v):return [a+2*b for a,b in zip(z(1,1,z(0,1,v)),z(0,2,v))]
    def three(v):return [a+b for a,b in zip(z(1,2,z(0,1,v)),z(0,3,v))]
    for k in range(len(T)):
        v=[int(k==j) for j in range(len(T))]
        u,w=two(v),three(v)
        for i in range(d+1):
            a=apply(0,i,v)
            # Full off-shell identities, including terms annihilated on solutions.
            diff=[x-20*y-z0 for x,y,z0 in zip(apply(2,i,u),u,two(a))]
            # (Z1-10M)^2 + 2*(Z2-20M²) = Q-20M Z1+110M²
            assert diff==[-20*x+110*y for x,y in zip(coord(i,z(0,1,a)),coord(i,coord(i,a)))]
            # (Z2-20M²)(Z1-10M) + Z3-30M³
            diff=[x-30*y-30*t-z0 for x,y,t,z0 in zip(apply(3,i,w),w,coord(i,u),three(a))]
            assert diff==[-10*x-20*y+220*z0 for x,y,z0 in zip(coord(i,z(0,2,a)),
                         coord(i,coord(i,z(0,1,a))),coord(i,coord(i,coord(i,a))))]
    if not any(jumps(bits)):
        v=[coefficient(frozenset(i for i,b in enumerate(bits) if b),m) for m in T]
        assert not any(two(v)) and not any(three(v))
    return len(T)*(d+1)

if __name__=='__main__':
    assert program()==Path('Bracket.obl').read_text()
    cnt=sum(check_mode(w,3) for w in product(range(2),repeat=4))
    print('Two full origin identities on',cnt,'site/word/column inputs, including illegal labels.')
    words=list(product(range(2),repeat=6))
    assert len(set(map(jumps,words)))>1
    assert all(not any(jumps(w)) for w in words if not any(a*b for a,b in zip(w,w[1:])))
