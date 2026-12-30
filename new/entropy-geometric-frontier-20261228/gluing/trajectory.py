"""Independent tests of finite path support, uniform replication and cyclic effects."""
from pathlib import Path
from fractions import Fraction as F
from math import gcd
from collections import Counter
import os,json
os.chdir(Path(__file__).resolve().parent)
D=json.loads(Path('native.json').read_text())

# Edge labels are k-bit integers, a one denotes a negative sign.
def blocks(k,a,b):
    return [(a**(k-j.bit_count()))*((b-a)**j.bit_count()) for j in range(1<<k)]
def check(k,m,p,f):
    a,b=p.numerator,p.denominator
    v=b**k
    r=v//gcd(m,v)
    assert m*p==int(m*p) and m*r%v==0
    counts=[i*(m*r//v) for i in blocks(k,a,b)]
    assert sum(counts)==m*r and sum(counts[::2])==m*r*p
    keep=min(f*r,counts[0]);counts[0]-=keep
    for i in range(1<<(k-1)):
        assert counts[2*i]+counts[2*i+1]==counts[i]+counts[i+(1<<(k-1))]
    for h in (r-1,1):
        if 0<h<r:assert (m*h*a**k)%v
    return dict(k=k,copies=r,release=str(F(f*r-keep,r)),idle=keep)
def circuit(weights,k):
    c=weights[:];q=[0];out=[];mask=(1<<(k-1))-1
    while q:
        i=q[-1]*2
        if not c[i]:i+=1
        if c[i]:
            c[i]-=1
            q.append(i&mask)
        else:
            out.append(q.pop()&1)
    assert out[0]==out[-1] and sum(c)==0
    seq=out[:0:-1]
    count=Counter(sum(seq[(i+j)%len(seq)]<<j for j in range(k)) for i in range(len(seq)))
    assert [count[j] for j in range(1<<k)]==weights  # product weights invariant under bit reversal
    return seq
def rank(values):
    piv={}
    for w in values:
        while w:
            i=w.bit_length()
            if i not in piv:
                piv[i]=w
                break
            w^=piv[i]
    return len(piv)
rows=[]
for row in D['bins']:
    p=(1+F(row['m']))/2
    a,b=p.numerator,p.denominator
    t=[check(k,row['N'],p,row['frozen']) for k in range(2,11)]
    rows.append(t)
    print('H',row['H'],row['bin'],'positive',p,'k=4',t[2])
    for k in (2,3):
        c=blocks(k,a,b)
        c[0]=0
        circuit(c,k)
for k in range(2,10):
    seq=circuit(blocks(k,1,2),k)
    n=1<<k
    assert n==len(seq)
    w=sum(x<<j for j,x in enumerate(seq))
    cyclic=[((w<<n)|w)>>j&((1<<n)-1) for j in range(n)]
    r=rank(cyclic)
    assert n//2<r<n
    print('cyclic fair trace',n,'orbit lower bound',n//2+1,'binary shift rank',r)
# Invert the literal address chart. The first sliding coordinate is the sign.
seed=[sum(seq[(j+i)%512]<<i for i in range(9)) for j in range(512)]
assert sorted(seed)==list(range(512))
for address in range(8):
    def expand(q):
        x=(q>>1&63)|((q>>7)<<10)
        x|=((address^x^(x>>3))&7)<<6
        x|=((x.bit_count()^q)&1)<<9
        assert (x^(x>>3)^(x>>6))&7==address and (x.bit_count()^q)&1==0
        return x
    assert len({expand(q) for q in seed})==512
# A primitive order 2h vanishes iff every opposite residue sum agrees.
modes=[]
for j in range(9):
    h=1<<j
    modes.append(max(abs(sum(seq[a::2*h])-sum(seq[a+h::2*h])) for a in range(h)))
assert modes==[12,6,6,8,6,5,4,2,1]
print('Nonconstant real frequencies',sum(1<<i for i,v in enumerate(modes) if v),'residue contrasts',modes)
Path("trajectory.json").write_text(json.dumps(dict(trajectories=rows,trace=seq,seed=seed,rank=r,contrasts=modes),indent=1)+'\n')
print('Every old active address traversed. PASS')
# Closed realization of one restoring cell test. Public -1 denotes zero.
def cell(x):
    return ((x^(x>>3)^(x>>6))&7)+8*(x.bit_count()&1)
bad=[x for x in range(4096) if cell(x)!=0]
assert len(bad)==3840
for h in (1,2,4,9):
    S={}
    for i,x in enumerate(bad):
        cycle=[(x,0)]+[(-1,h*i+j) for j in range(h)]
        S.update(zip(cycle,cycle[1:]+cycle[:1]))
    assert len(S)==3840*(h+1) and set(S)==set(S.values())
    for x in range(4096):
        y=x,0
        for _ in range(h):
            y=S.get(y,y)
            assert y[0]==(-1 if cell(x) else x)
        assert S.get(y,y)==(x,0)
    print('Guard horizon',h,'hidden dimension',len({b for a,b in S if a==-1}))
print('Closed receipt cycles PASS')
