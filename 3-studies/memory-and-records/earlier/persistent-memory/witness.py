"""Generate and audit exact integer witnesses. Usage: python3 -B witness.py [--write]."""
from pathlib import Path
import json,sys
from math import gcd,isqrt,prod
from itertools import combinations

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

def prime(p):
    return p>=2 and all(p%i for i in range(2,isqrt(p)+1))

def crt(ps,res):
    """Unique even representative in (0,2*product(ps)]."""
    m=2*prod(ps)
    n=sum(c*(m//p)*pow(m//p,-1,p) for p,c in zip(ps,res))%m or m
    assert n>0 and n%2==0 and all((n-c)%p==0 for p,c in zip(ps,res))
    return n

def cube():
    ps=[23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89]
    assert len(ps)==16 and all(prime(p) for p in ps)
    moduli=[(3**p-1)//2 for p in ps]
    assert all(gcd(m,n)==1 for m,n in combinations(moduli,2))
    M=100000
    assert (M+1)**3>12**3*(6*M+1)**2
    assert min(moduli)>M**2
    rows=[]
    for i,(p,m) in enumerate(zip(ps,moduli)):
        assert gcd(m,6)==1 and pow(3,p,m)==1 and 3%m!=1
        # Place the *initial* directions at distinct fractions near (2i+1)/32.
        a=(m*(2*i+1))//32
        while gcd(a,m)!=1: a+=1
        b=(pow(3,-1,m)*a)%m
        assert 0<a<m and gcd(b,m)==1 and 3*b%m==a
        rows.append(dict(start=i,word=format(i//2,'03b'),prime=p,modulus=str(m),
                         start_numerator=str(a),root_numerator=str(b),records=[]))
    hs=[]
    for j in range(3):
        n=crt(ps,[-int(row['word'][j]) for row in rows])
        hs.append(str(n))
        for row,m in zip(rows,moduli):
            a,b=map(int,(row['start_numerator'],row['root_numerator']))
            u=pow(-3,n,m)*a%m
            v=int(row['word'][j])
            assert u==(b if v else a)
            assert (3*u if v else u)%m==a
            assert (u if v else 3*u)%m!=a
            row['records'].append(str(u))
    assert len(set(hs))==3
    solutions=[]
    # Conditional on the mixed triple exclusion: for a mixed cell the
    # largest permitted size is two. The matching upper uses block sizes >=2.
    for mask in range(8):
        idx=[j for j in range(3) if mask&(4>>j)]
        cells={}
        for row in rows:
            k=''.join(row['word'][j] for j in idx)
            cells.setdefault(k,[]).append(row['start'])
        size=2**(4-len(idx))
        assert len(cells)==2**len(idx) and all(len(c)==size for c in cells.values())
        assert size>=2 and (len(cells)-1)*max(size,2)<16
        solutions.append(dict(mask=mask,cells=cells,labels=len(cells),bits=len(idx)))
    return dict(horizons=hs,starts=rows,menus=solutions)

def gcd_control():
    # A common non-singleton assignment is feasible iff one wire covers it.
    tests=0
    for m in [5,6,7,8,9,10,12,13,16,21,30,35]:
        def sig(n):
            e=pow(-3,n,2*m)
            return [sum(1<<j for j in range(m) if (sign*2*e*j+t-2*j)%(2*m)==0)
                    for sign in (1,-1) for t in (0,m)]
        def sub(c,d): return all(bin(x).count("1")<2 or any((x&y)==x for y in d) for x in c)
        for a in range(1,15):
            for b in range(a+1,16):
                s=[x&y for x in sig(a) for y in sig(b)]
                t=sig(gcd(a,b))
                assert sub(s,t) and sub(t,s)
                tests+=1
    return tests

def exceptions():
    out=[]
    for h in range(2,11):
        ps=[3,5,7,11,13,17,19,23,29,31][:h]
        ms=[(3**p-1)//2 for p in ps]
        for i,p in enumerate(ps):
            n=prod(ps)//p
            for j,m in enumerate(ms):
                u=pow(-3,n,m)
                hit=any((2*s*u+t-2)%(2*m)==0 for s in [1,-1] for t in [0,m])
                assert hit==(i!=j)
                assert (u==m-1)==(i!=j)
        for mask in range(1<<h):
            k=bin(mask).count("1")
            labels=k+int(k<h)
            assert labels<=h
        out.append(h)
    return out

def check_codes():
    nballs=0
    for d in (1,2,3,4):
        k=2**d-1
        def syndrome(i):
            v=0
            for j in range(k):
                if i>>j&1:v^=j+1
            return v
        ball={}
        for i in range(2**k):
            s=syndrome(i)
            c=i^(1<<(s-1)) if s else i
            assert syndrome(c)==0
            ball.setdefault(c,[]).append(i)
        assert len(ball)==2**(k-d)
        for c,B in ball.items():
            assert len(B)==2**d
            assert all(sum((i^c)>>j&1 for i in B)==1 for j in range(k))
            nballs+=1
    return nballs

def spot_patch():
    from fractions import Fraction as Q
    def S(a,b,v):
        if a==b:return v
        if a is None or b is None:
            return None if v is None else 2*(b if a is None else a)-v
        if v is None:return (a+b)/2
        den=2*v-a-b
        return ((a+b)*v-2*a*b)/den if den else None
    xs=[None]+[Q(i) for i in range(-6,7)]
    for a in xs:
        for b in xs:
            if a!=b:
                for v in xs:
                    assert S(a,S(v,b,a),b)==(b if v==a else v)
    return len(xs)**2*(len(xs)-1)

if __name__=='__main__':
    data=cube()
    target=Path(__file__).with_name("cube.json")
    if sys.argv[1:]==['--write']:
        with target.open('x') as f: json.dump(data,f,indent=2)
    assert json.loads(target.read_text())==data
    print("The Independent Horizons Theorem — 16 distinct primitive starts, three exact CRT times.")
    print(*data['horizons'],sep=' / ')
    print("All 48 integer records and both decision rules checked. Eight menu counts verified conditional on mixed-triple exclusion.")
    print("The Common Divisor Theorem —",gcd_control(),"pairs of finite-grid tests.")
    print("The One-Bit Horizons Theorem — exception menus checked at sizes",exceptions())
    print("The Hamming Ball Theorem —",check_codes(),"complete balls checked, plus",spot_patch(),"two-gate corrections.")

