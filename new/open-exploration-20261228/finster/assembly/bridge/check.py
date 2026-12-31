"""Exact enumeration and native echo regression. Run with B set. --write generates the ledgers."""
from fractions import Fraction as Q
from itertools import combinations
from functools import reduce
from operator import xor
import csv,io,sys,tempfile
from pathlib import Path
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
assert __debug__
def store(file,s):
    if '--write' in sys.argv: Path(file).write_text(s)
    assert Path(file).read_text()==s
def ledger(name,rows):
    f=io.StringIO()
    csv.writer(f,lineterminator='\n').writerows(rows)
    store(name+'.csv',f.getvalue())
def par(n):return n.bit_count()%2
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def bits(x,n):return [(x>>i)&1 for i in range(n)]
def binary(v):
    assert all(x.denominator%2 for x in v)
    return sum(x.numerator%2<<j for j,x in enumerate(v))
def frames(n,F=()):
    if len(F)==n:
        yield F
        return
    for x in range(1+max(F,default=0),1<<n):
        if par(x) and all(not par(x&y) for y in F):yield from frames(n,F+(x,))
def projective(F):
    orth=[]
    for x in F:
        v=[Q(t) for t in bits(x,len(F))]
        for w in orth:
            c=dot(w,v)/dot(w,w)
            v=[a-c*b for a,b in zip(v,w)]
        orth.append(v)
    return [[a*sum(v)/dot(v,v) for a in v] for v in orth]
def iso(F):
    F=list(F);n=len(F)
    T=[[Q(i==j) for j in range(n)] for i in range(n)]
    fixed=0
    for x in F:
        ones=[i for i,t in enumerate(bits(x,n)) if t]
        # F is modified in place as each previous transvection is applied.
        assert len(ones)%4==1
        if len(ones)==1:
            fixed|=x
            continue
        j=next(i for i in range(n) if not ((fixed|x)>>i&1))
        fixed|=1<<j
        w=x^(1<<j)
        u=bits(w,n);m=sum(u)//2
        for i in ones[:m]:u[i]=-1
        assert sum(u)==0 and m%2
        F[:]=[y^w if par(w&y) else y for y in F]
        T=[[a-Q(dot(v,u),m)*b for a,b in zip(v,u)]for v in T]
    assert all(y.bit_count()==1 for y in F)
    return [[v[y.bit_length()-1] for v in T] for y in F]
def audit(F,A):
    assert tuple(map(binary,A))==tuple(F)
    assert all(sum(row)==1 for row in zip(*A))
    assert all(dot(v,w)==0 for v,w in combinations(A,2))
    assert all(dot(v,v)==sum(v)>0 for v in A)
def layers():
    rows=[['rank','labels','unit_norm','positive','projective_masses']]
    for n in range(1,7):
        c=u=p=0
        for F in frames(n):
            c+=1
            P=projective(F)
            audit(F,P)
            isom=all(x.bit_count()%4==1 for x in F)
            if isom:
                A=iso(F)
                audit(F,A)
                assert all(sum(v)==1 for v in A)
                u+=1
            pos=all(min(v)>=0 for v in P)
            assert pos==all(x.bit_count()==1 for x in F)
            p+=pos
            rows.append([n,' '.join(map(str,F)),int(isom),int(pos),' '.join(str(sum(v))for v in P)])
        print('rank',n,'reusable',c,'isometric',u,'positive',p)
        assert (c,u,p)==([(1,1,1)]*3+[(2,1,1),(6,1,1),(32,2,1)])[n-1]
    ledger('lifts',rows)
def price():
    U=[1,1,1,-1,-1,-1]
    A=[[int(i==j)-Q(a*b,3) for i,a in enumerate(U)] for j,b in enumerate(U)]
    audit([63^(1<<i) for i in range(6)],A)
    for m in (0,2):
        B=[[*v]+[0]*m for v in A]+[bits(1<<(j+6),6+m)for j in range(m)]
        for a,b in [(8,Q(7,50)),(10,Q(63,200))]:
            assert all(a*dot(u,v)+b*sum(u)*sum(v)==a*(i==j)+b for i,u in enumerate(B) for j,v in enumerate(B))
    assert all(min(Q(1,9)+a/3 for a in v)==0 for v in A)
    ledger('reflection',[['column','mass','norm2','min','negative_mass','bits']]+[[i,sum(v),dot(v,v),min(v),-sum(a for a in v if a<0),binary(v)] for i,v in enumerate(A)])
    budget=[['m','denominator','negative_numerator','alpha','total_negative_uniform']]
    for j in range(1,102,2):
        h=j*j+2
        u=[j,-j,1,1,-1,-1]
        R=[[int(i==k)-Q(u[i]*u[k],h)for k in range(6)] for i in range(6)]
        audit([63^(1<<i) for i in range(6)],R)
        eta=-min(map(min,R))
        assert h*eta==j and h<=10*j*j+14*j
        alpha=1/(1+6*eta)
        assert min((1-alpha)/6+alpha*v for col in R for v in col)==0
        deficit=sum(-v for col in R for v in col if v<0)/6
        budget.append([j,h,j,alpha,deficit])
    ledger('exposure',budget)
    print('Both tariffs, ranks six and eight. Sharp centered radius 1/3.')
def cov(x,b):return sum(par(r&x)<<i for i,r in enumerate(b))
def bank(F,b):
    l=list(F);p={}
    for x in l:
        a=cov(x,b)
        for y in l:
            if x^y not in l and par(a&y):
                p[x^y]=x,y
                l.append(x^y)
    return set(l),p
cases=[([14,13,19,35,4,8],51),([14,49,65,1,130,2,4,16],43)]
def experiment(b,target):
    n=len(b)
    E=[1<<i for i in range(n)]
    U=[x^63 if x<64 else x for x in E]
    W,P=bank(E,b)
    assert W==bank(U,b)[0] and len(W)=={6:36,8:136}[n]
    assert {cov(x,b) for x in range(1<<n)}==set(range(1<<n))
    edges=lambda F:sum(par(cov(x,b)&y) for x,y in combinations(F,2))
    assert edges(E)==7 and edges(U)=={6:7,8:15}[n]
    def T(v,x):return x^v if par(cov(v,b)&x) else x
    def echo(F,x,y):return reduce(xor,[T(v,T(x,T(v,y)))^y for v in F])
    def lin(F,x):return reduce(xor,[T(v,x)^x for v in F])
    assert all(lin(E,x)==lin(U,x)==cov(x,b) for x in range(1<<n))
    x,y,z=E[-1:-4:-1]
    assert [echo(f,x,y)for f in (E,U)]==[0,target] and par(cov(z,b)&target)
    print('rank',n,'edges',edges(E),edges(U),'bank',len(W),'echo',x,y,z,'outputs',0,target)
    return native(b,E,U,P,x,y,z,target)
def native(b,E,U,P,x,y,z,target):
    n=len(b)
    names={x:f'a{i}' for i,x in enumerate(E)}
    lines=['model Echo {',' port ['+','.join(names.values())+']',' compare = '+str([bits(x,n)for x in b]).replace(' ',''),'}']
    def expr(w):
        if w in names:return names[w]
        i,j=P[w]
        l=expr(i);r=expr(j)
        names[w]=f'w{w}'
        lines.append(f'w{w} = turn({l},{r})')
        return names[w]
    for v in U:expr(v)
    lines.append("read zero = [0]")
    for t,F in enumerate((E,U)):
        for i,v in enumerate(F):
            a=names[v];d=names[x];c=names[y]
            lines.append(f'h{t}x{i} = other(turn({a},turn({d},turn({a},{c}))),{c})')
        tot=reduce(lambda u,v:f'other({u},{v})',[f'h{t}x{i}'for i in range(n)])
        lines.append(f'case sum{t} = [{tot}]')
        # Check the complete released profile, and thus the scalar at z as well.
        for i,v in enumerate(E):
            bit=par(cov(v,b)&(target if t else 0))
            lines.append(f'read e{t}x{i} = other(compare({names[v]},sum{t}),[{bit}])')
            lines.append(f'prove force(zero,0,e{t}x{i},0)')
    name=Path(f'Echo{n}.obl')
    store(name,'\n'.join(lines)+'\n')
    return name
if __name__=='__main__':
    layers()
    price()
    for b,h in cases:
        name=experiment(b,h)
        with tempfile.TemporaryDirectory() as d: check(name,Path(d))
