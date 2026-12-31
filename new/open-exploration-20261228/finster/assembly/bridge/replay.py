"""Independent binary-tensor, tariff, arithmetic and echo reader."""
from csv import DictReader
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import re,ast
assert __debug__
def read(n):
    with open(n+'.csv') as f:return list(DictReader(f))
def xor(a):
    v=0
    for i in a:v^=i
    return v
def units(x):return (i for i in range(x.bit_length())if x>>i&1)
def linear(M,x):return xor(M[i] for i in units(x))
def classify(n):
    E=tuple(1<<i for i in range(n))
    T=list(combinations(E[:-1],3))
    edges=list(combinations(range(n),2))
    survivors=set()
    bad=[]
    for d in range(1<<len(T)):
        # Each bit toggles all four faces of its tetrahedron with last vertex.
        M=[[int(i==j)*E[i]for i in range(n)] for j in range(n)]
        for b in units(d):
            V=T[b]+(E[-1],)
            for a,c in combinations(V,2):
                i=a.bit_length()-1;j=c.bit_length()-1
                M[i][j]^=xor(V)^a^c
                M[j][i]=M[i][j]
        if any(linear(row,v)!=v for row in M for v in row):continue
        fail={b for b,(i,j)in enumerate(edges) if any(linear(M[i],M[j][k])!=linear(M[j],M[i][k])for k in range(n))}
        if fail:
            bad.append(fail)
            continue
        atoms=[]
        for x in range(1,1<<n):
            if all(linear(r,x) in (0,x)for r in M):atoms.append(x)
        assert len(atoms)==n
        survivors.add(tuple(atoms))
    expected=[r for r in read('lifts') if int(r['rank'])==n]
    assert survivors=={tuple(map(int,r['labels'].split())) for r in expected}
    for r in expected:
        A=list(map(int,r['labels'].split()))
        v=list(map(Q,r['projective_masses'].split()))
        assert all(a>0 and a.denominator%2 and a.numerator%2 for a in v)
        assert sum(v)==n
        assert all((h.bit_count()*a.denominator-a.numerator)%4==0 for h,a in zip(A,v))
        assert int(r['unit_norm'])==all(h.bit_count()%4==1 for h in A)
        assert int(r['positive'])==(A==list(E))
    counts=[sum(all(F.intersection(p) for F in bad) for p in combinations(range(len(edges)),k))for k in range(4)]
    assert (not bad and n<6) or (n==6 and len(bad)==20 and counts==[0,0,0,255])
    print(n,len(survivors),'atom bases',len(bad),'noncommuting forms')
def tariff():
    W=[[int(j==i)*s for j in range(5)]for i in range(5)for s in (-1,1)]
    D=[[1-2*((v>>j)&1)for j in range(5)]for v in range(32)if v.bit_count()%2==0]
    for A,a,f,d,b in [(W,2,1,8,Q(7,50)),(D,Q(5,2),5,10,Q(63,200))]:
        for i,x in enumerate(A):
            for j,y in enumerate(A):
                m=Q(sum(u*v for u,v in zip(x,y)),f)
                c=Q(7,50)*(a-1)**2+max(0,(1+a*m)**2-(a-1)**2)
                assert c==d*(i==j)+b
    for i,r in enumerate(read('reflection')):
        assert int(r['column'])==i and int(r['bits'])+2**i==63
        assert [Q(r[k])for k in ['mass','norm2','min','negative_mass']]==[1,1,Q(-1,3),Q(2,3)]
    A=read('exposure')
    assert len(A)==51
    for i,r in enumerate(A):
        m,h,t,a,l=map(Q,r.values())
        assert m==t==2*i+1 and h==m*m+2 and a*(h+6*m)==h
        assert 6*h*l==4*(2*m+1)
        assert 10*t*t+14*t>=h
    print('356 ordered pair costs. All 51 signed budgets.')
def native(n,expect):
    s=Path(f'Echo{n}.obl').read_text()
    rows=ast.literal_eval(re.search(r' compare = (.*)',s)[1])
    def hit(x,y):return sum(rows[i][j] for i in units(x) for j in units(y))%2
    E=[1<<i for i in range(n)];U=[x^63 if i<6 else x for i,x in enumerate(E)]
    values={'a'+str(i):v for i,v in enumerate(E)}
    for w,a,b in re.findall(r'^(w\d+) = turn\((\w+),(\w+)\)$',s,re.M):
        assert hit(values[a],values[b])
        assert int(w[1:])==values[a]^values[b]
        values[w]=int(w[1:])
    assert all(x in values.values()for x in U)
    def closure(F):
        A=set(F)
        while True:
            H=A|{x^y for x,y in combinations(A,2) if hit(x,y)}
            if H==A:return A
            A=H
    assert closure(E)==closure(U)
    assert len(closure(E))=={6:36,8:136}[n]
    assert tuple(sum(hit(a,b)for a,b in combinations(A,2))for A in [E,U])==(7,{6:7,8:15}[n])
    for i,F in enumerate([E,U]):
        x,y=E[-1],E[-2]
        L=xor(v for v in F if hit(v,x))
        Y=xor(v for v in F if hit(v,x) and hit(v,y))
        h=Y^(x if hit(L,y) else 0)^(L if hit(x,y) else 0)
        assert h==i*expect
        assert hit(E[-3],h)==i
        for j,v in enumerate(E):assert f'read e{i}x{j} = other(compare(a{j},sum{i}),[{hit(v,h)}])' in s
    print('rank',n,'echo and positive bank verified')
for n in range(1,7):classify(n)
tariff()
native(6,51);native(8,43)
