"""Finite replay of crossed fusion, reference and nappe costs. Python 3.12."""
from itertools import combinations, product
from pathlib import Path
from collections import Counter
from functools import cache
import json
assert __debug__
data=json.loads(Path('../../recorder/data/machine.json').read_text())
rows=data['B']
V=range(256)
@cache
def eta(x,y):
    return ((x&y).bit_count()+sum((rows[i]&y&((1<<i)-1)).bit_count() for i in range(8) if x>>i&1))%2
@cache
def B(x,y):return eta(x,y)^eta(y,x)
def q(x):return eta(x,x)
G=[x for x in V if q(x)]
assert G==data['grades']
def span(w):
    s={0}
    for a in w:s|={x^a for x in s}
    return s
def orth(w):return {x for x in V if not any(B(a,x) for a in w)}
def planes(G):return {tuple(sorted((a,b,a^b))) for a,b in combinations(G,2) if B(a,b)}
P=sorted(planes(G))
assert len(P)==1120
A=span([1,2,6,33]); C=span([9,18,97,134])
assert orth(A)==C
first,second=[next(p[:2] for p in P if set(p)<=S) for S in (A,C)]
third=next(p[:2] for p in P if set(p)<=orth(first+second))
fourth=next(p[:2] for p in P if set(p)<=orth(first+second+third))
L=[first,second,third,fourth]
assert len(span(sum(L,())))==256
print('planes',L)
# Signed monomials (grade, sign bit).
def mul(a,b):return a[0]^b[0],a[1]^b[1]^eta(a[0],b[0])
def unit(x):return x,0
def prod(i,*ls):
    u=unit(0)
    for l in ls:u=mul(u,unit(l[i]))
    return u
D=[prod(i,first,second) for i in range(2)]
E=[prod(i,second,third) for i in range(2)]
spin=tuple(prod(i,first,second,third)[0] for i in range(2))
P0=[x for x,s in D+E]
F=span(P0)
assert all(B(x,y)==(i+j==3) for i,x in enumerate(P0) for j,y in enumerate(P0))
assert orth(F)==span(spin+fourth) and orth(P0+list(spin))==span(fourth)
print('D,E (mask,sign), spin',D,E,spin)
def pulse(a,b):
    return mul(unit(a),b) if B(a,b[0]) else b
Fodd=sorted(x for x in F if q(x))
print('fusion direct actors',Fodd)
# BFS for exact signed conjugation on the four observables, modulo scalar.
start=tuple(D+E)
done={start:[]}
queue=[start]
for current in queue:
    for a in Fodd:
        target=tuple(pulse(a,b) for b in current)
        if target not in done:
            done[target]=done[current]+[a]
            queue.append(target)
swap=tuple(E+D)
had=tuple(E[::-1]+D[::-1])
print('conjugations',len(done),'grade images',len({tuple(x for x,s in t) for t in done}))
print('direct swap',done.get(swap),'crossed Hadamard',done.get(had))
# Exact expansions in the signed group basis. A word of length n has
# denominator sqrt(2)^n, with integral coefficients beforehand.
def plus(A,Z):
    out=Counter(A);out.update(Z)
    return {k:v for k,v in out.items() if v}
def times(A,Z):
    out=Counter()
    for a,x in A.items():
        for b,y in Z.items():out[a^b]+=(-1)**eta(a,b)*x*y
    return {k:v for k,v in out.items() if v}
def mon(u):return {u[0]:(-1)**u[1]}
def product_word(w):
    a={0:1}
    for t in w:a=times({0:1,t:1},a)
    return a
def scale(k,a):return {t:k*v for t,v in a.items()}
cross=times(plus(mon(D[0]),mon(E[1])),plus(mon(D[1]),mon(E[0])))
print('crossed H',cross,'word',product_word(done[had]))
a,b=P0[0]^P0[2],P0[1]^P0[3]
direct={0:1}
for d,e in zip(D,E):
    direct=plus(direct,mon(mul(d,e)))
direct=plus(direct,scale(-1,mon(mul(mul(D[0],E[0]),mul(D[1],E[1])))))
print('direct F',direct)
for u in sorted(G):
    if B(u,a) or B(u,b):continue
    w=[u,u^a,u^b,u^a^b]
    rep=product_word(w)
    if rep==scale(2,direct) or rep==scale(-2,direct):
        print('direct return',w,'sign',rep[0]//2,'preserves spin',u in orth(spin))
        if u in orth(spin):break
w=[142,168,197,227]
tau=[0,1,0,0]
allowed=[x for x in V if x in orth(spin)]
possible=[[x for x in allowed if all(B(a,x)==(int(i==j)^tau[i]) for i,a in enumerate(w))] for j in range(4)]
print('duals',possible)
def sign(i,j):return B(i,j)^q(i)^q(j)
sol=[]
for vs in product(*possible):
    if vs[0]^vs[1]^vs[2]^vs[3]!=104:continue
    if not all(sign(vs[i],vs[j])==int((i,j)==(0,1)) for i,j in combinations(range(4),2)):continue
    sol.append(vs)
print('solutions',len(sol),sol[:3])
def tagged(vs,frame):
    out={0:1}
    for x,c,t in zip(w,vs,tau):
        out=times({0:1,x:(-1)**(frame*t)},out)
        out=times({c:(-1)**(frame*q(c))},out)
        frame^=1
    return out
for vs in sol[:1]:
    for f in (0,1):
        p=tagged(vs,f)
        h=104^f*168
        print(vs,'t',f,'out',p,'repair',h,'result',times({h:1},p))
assert had in done and len(done[had])==6 and product_word(done[had])==scale(4,cross)
assert all(tuple(a for a,s in v)!=tuple(x for x,s in swap) for v in done)
assert len(visible:={tuple(x for x,s in t) for t in done})==36
assert all(B(x,y)==0 for x,y in combinations(w,2))
assert w[0]^w[1]^w[2]^w[3]==0 and len(span(w))==8
assert product_word(w)==scale(2,direct) and times(direct,direct)=={0:4}
for z,z1 in zip(start,swap):
    assert times(direct,mon(z))==times(mon(z1),direct)
assert set(w)<=orth(spin)
assert all(q(y)==1 for y in orth(P0+list(spin)) if y)
assert all(q(h)==1 for h in allowed if all(B(x,h) for x in w))
assert sol[0]==(31,75,185,133)
for i,v in enumerate(sol[0]):
    for j,x in enumerate(w):
        assert (B(v,x)^tau[j])==int(i==j)
    for f in (0,1):
        AA=[times({v:(-1)**(n*q(v))},{0:1,w[i]:(-1)**(tau[i]*n)}) for n in (f,f^1)]
        assert times(*AA)=={0:2}
for f in (0,1):
    assert times({104^168*f:1},tagged(sol[0],f))==scale(2,direct)
print('exact complementary return, real involutions and both frame repairs PASS')
# All 27 possible nappes for the diagonal spin and their label displacements.
r0=[r for r in sorted(allowed) if r and not q(r)]
def displacement(r,x):return B(x[0][0],r)+2*B(x[1][0],r)
counts=Counter((displacement(r,D),displacement(r,E)) for r in r0)
assert len(r0)==27 and counts[0,0]==0
assert all(counts[i,j]==(0 if i==j==0 else 1 if not i*j or i==j else 3)
           for i,j in product(range(4),repeat=2))
print('nappe displacement multiplicities',[[counts[i,j] for j in range(4)] for i in range(4)])
# Exact ordered sharp pointer return. X and Z on two independent answer bits.
def dot(x,y):return (x&y).bit_count()%2
F4=[[(-1)**dot(i,j) for j in range(4)] for i in range(4)]
assert all(sum(F4[i][k]*F4[k][j] for k in range(4))==4*(i==j)
           for i,j in product(range(4),repeat=2))
def part(n):
    if n:
        for a in part(n-1):
            for i in range(max(a,default=-1)+2):yield a+(i,)
    else:yield ()
parts=Counter(sum(n*n for n in Counter(a).values()) for a in part(4))
assert parts=={16:1,10:4,8:3,6:6,4:1}
print('return numerator /16 vs partition count',dict(sorted(parts.items())))
# Phase-controlled oracle on Q eigenspaces. Exact Walsh expansion of two calls.
for r in [x for x in V if x and not q(x)]:
    assert any(B(r,g) for g in G)
    for s,t,k in product(range(2),repeat=3):
        poss={}
        for i,j in product(range(2),repeat=2):
            n=sum((-1)**(p*(s^k*t^i)+m*(s^(k^1)*t^j)) for p,m in product(range(2),repeat=2))
            if n:poss[i^(k*(i^j)),i^j]=n
        assert poss=={(s,t):4}
print('135 x 4 central choices x both eigenbits, positive sign retained PASS')
# Comparison characters. Six supplied charged readers project along Q1.
six=[]
for g in G:
    if g in orth(first) and g not in span(six):six.append(g)
    if len(six)==6:break
assert len(six)==6 and orth(six)==span(first)
print('weak panel',six)
strong=set()
sectors=set()
c=0
for L in P:
    for r in orth(L):
        if r and not q(r):
            strong.update(r^x for x in (0,*L))
            sectors.add(tuple(sorted(span([*L,r]))))
            assert any(B(r,g) for g in six)
            c+=1
assert strong==set(range(1,256)) and c==30240 and len(sectors)==7560
assert orth([1<<i for i in range(8)])=={0}
print('all sections',c,'distinct sectors',len(sectors),'strong forbidden differences',len(strong))
assert all(B(y,v)==B(v,y) for v in V for y in V)
