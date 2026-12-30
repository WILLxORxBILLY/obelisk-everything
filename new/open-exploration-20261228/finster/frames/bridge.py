"""Generate a native proof of the star action. Read outcomes back to price both laws."""
from fractions import Fraction as F
from itertools import combinations,product
from pathlib import Path
import tempfile,sys
from native import check

V=range(1,16)
def pair(x,y): return ((((x&5)<<1)^((x&10)>>1))&y).bit_count()%2
def clique(f): return all(pair(x,y) for x,y in combinations(f,2))
frames=[f for f in combinations(V,5) if clique(f)]
assert len(frames)==6 and not any(map(clique,combinations(V,6)))
I=range(6)
edge=lambda x:tuple(i for i in I if x in frames[i])
assert sorted(map(edge,V))==list(combinations(I,2))
assert all(pair(a,b)==(len(set(edge(a))&set(edge(b)))==1) for a,b in combinations(V,2))
def move(a,i):return sum(edge(a))-i if i in edge(a) else i

def fold(op,L):
    r,*rest=L
    for x in rest:r=f'{op}({r},{x})'
    return r

def source():
    lines=['# 16 actors x 15 input profiles. Test membership after each native turn.',
           'model Frames {',' port [a,b,c,d]',
           ' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}']
    for a in range(16):
        t=fold('other',['other(a,a)']+[c for i,c in enumerate('abcd') if a>>i&1])
        lines.append(f'x{a} = {t}')
    def arr(g):return '['+','.join(str(g(a,b)) for a,b in product(range(16),V))+']'
    lines.append('case y = '+arr(lambda a,b:f'turn(x{a},x{b})'))
    lines.append('read zero = '+arr(lambda a,b:0))
    lines.append('read actor = '+arr(lambda a,b:a))
    lines.append('read start = '+arr(lambda a,b:b))
    for i in V:lines.append(f'read c{i} = compare(x{i},y)')
    for i,f in enumerate(frames):
        # degree-four elementary polynomial on the comparison bits
        t=fold('other',[fold('change',[f'c{k}' for k in J]) for J in combinations(f,4)])
        lines.append(f'read m{i} = '+t)
        lines.append(f'read target{i} = '+arr(lambda a,b:int(b in frames[move(a,i)])))
        lines.append(f'read gap{i} = other(m{i},target{i})')
    for i in I:
        # constancy, anchored by checking the value of the first row on replay
        lines.append(f'prove covers(zero,gap{i})')
        lines.append(f'refute covers(start,m{i})')
    lines+=['prove covers([m0,m1,m2,m3,m4,m5],c1)',
            'prove covers([actor,m0,m1,m2,m3,m4,m5],start)',
            'refute covers([m0,m1,m2,m3,m4,m5],start)']
    return '\n'.join(lines)+'\n'
if '--write' in sys.argv: Path('Stars.obl').write_text(source())
assert Path('Stars.obl').read_text()==source()
with tempfile.TemporaryDirectory() as tmp:
    vals=check(Path('Stars.obl'),Path(tmp))
    assert all(not any(vals[f'gap{i}']) for i in I)
    turns=[sum(x<<j for j,x in enumerate(row)) for row in zip(*(vals[f'c{i}'] for i in (2,1,8,4)))]
    assert turns==[b^(a if pair(a,b) else 0) for a,b in product(range(16),V)]
print('frames',frames)
def turned(a,b):return 0 if not b else turns[15*a+b-1]
for i,f in enumerate(frames):
    row=[0]*6; edits=[]
    for a in range(16):
        j=frames.index(tuple(sorted(turned(a,x) for x in f)))
        assert j==move(a,i)
        row[j]+=1
        edits.append(sum(turned(a,x)!=x for x in f))
    assert row==[11 if i==j else 1 for j in I]
    assert sorted(edits)==[0]+10*[2]+5*[4]
print('native rows 11,1,1,1,1,1 up to permutation; node edits 0,2,4 with counts 1,10,5')

R=frozenset([1,4,5])
planes={frozenset([a,b,a^b]) for a,b in combinations(V,2) if not pair(a,b)}
assert len(planes)==15
J=lambda U:(1+len(U&R)).bit_length()-1
rows={}
for U in planes:
    assert sorted(sum([list(edge(x)) for x in U],[]))==list(I)
    row=[0]*3
    for a in range(16):
        V1=frozenset(turned(a,x) for x in U)
        assert V1 in planes
        row[J(V1)]+=1
    assert rows.setdefault(J(U),row)==row
assert rows=={0:[10,6,0],1:[8,6,2],2:[0,12,4]}
print('intersection rows',sorted(rows.items()))
x,y,z=[F(k,8) for k in (3,-1,5)]
for i,j in product(I,repeat=2):
    for square in [1,2]:
        def paircost(a,b):
            # Already averaged over the two independent signs. 256 times physical.
            if a==b:return (8,32) if square==1 else (16,80)
            if pair(a,b):return (4,16) if square==1 else (0,16)
            return (12,16) if square==1 else (20,64)
        st=[F(sum(l),25*256) for l in zip(*(paircost(a,b) for a,b in product(frames[i],frames[j])))]
        q=int(i==j)-F(1,6)
        if square==1:assert st==[F(9,80)-F(5,4)*st[1],F(1,15)+q/100]
        else:assert st==[F(17,480)-11*q/400,F(37,240)-q/20]
print('both action tables checked on all 36 ordered frame pairs')
for weights in ([3,0,24,64],[30,67,0,0,512]):
    def ev(u):return sum(w*u**i for i,w in enumerate(weights))/sum(weights)
    assert (ev(x),ev(y))==(F(3,28),F(1,28))
    lam=ev(z)
    q=F(5,6)*lam**2
    print(weights,'lambda',lam,'EN',sum(F(w*i,sum(weights)) for i,w in enumerate(weights)),
          'projection T',F(1,15)+q/100,'word T',F(37,240)-q/20)

# Enumerate all vertices of the original cap-4 polytope.
vertices=[]
for i,j,k in combinations(range(5),3):
    a,b,c,d=x**i-x**k,x**j-x**k,y**i-y**k,y**j-y**k
    u,v=F(3,28)-x**k,F(1,28)-y**k
    assert a*d-b*c
    p,q=(d*u-b*v)/(a*d-b*c),(a*v-c*u)/(a*d-b*c)
    if min(p,q,1-p-q)<0:continue
    law={i:p,j:q,k:1-p-q}
    assert min(law.values())>0
    vertices.append(law)
    print(law,'mean',sum(n*w for n,w in law.items()),'bias',sum(z**n*w for n,w in law.items()))
assert len(vertices)==4
assert tuple(min(vertices,key=lambda law:sum(n*w for n,w in law.items())))==(0,2,3)
# Compare Shannon exactly via exp(-D*H_natural), D a common denominator.
from math import lcm,prod
winner=next(v for v in vertices if tuple(v)==(0,1,3))
for v in vertices:
    if v==winner:continue
    D=lcm(*(p.denominator for p in [*winner.values(),*v.values()]))
    def prob(law):return prod(p**int(D*p) for p in law.values())
    assert prob(winner)>prob(v)
print('strict Shannon minimum',winner)
