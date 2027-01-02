"""Mixed six-cell controls. All tests refer to attainable labels, or to the named linear identities."""
from itertools import combinations, product
from collections import Counter
import sys,os
from pathlib import Path
sys.path[:0]=[os.getcwd(),str(Path('../../closure21').resolve())]
from native import array,run,save
G=(0,1,2,4,8,15)
V=range(16)
D=lambda x:x.bit_count()*(x.bit_count()-1)//2%2
B=lambda x,y:D(x)^D(y)^D(x^y)
assert tuple(x for x in V if not D(x))==G
planes=sorted({tuple(sorted((0,i,j,i^j)))for i,j in combinations(range(1,16),2)})
good=[P for P in planes if B(P[1],P[2])]
aniso=[P for P in good if sum(D(x) for x in P)==3]
def perp(P):return tuple(y for y in V if not any(B(x,y)for x in P))
assert len(good)==20 and len(aniso)==10
for P in aniso:
    assert {x^y for x in G for y in P}==set(V)
for x in V:
    assert (len({D(x^y)for y in G})==1)==(x==0)
for P in good:
    Q=perp(P);assert Q in good
    for a,b in combinations(P[1:],2):
        assert B(a,b)
        assert any(D(a^b^c)==0 and D(a)^D(b)^D(c)==1 for c in Q)
print('planes',len(planes),'symplectic',len(good),'anisotropic',len(aniso))
# Rank-four generic representatives. An alternating 5 by 5 matrix is a ten-bit word.
pairs=list(combinations(range(5),2))
fours=list(combinations(range(5),4))
def rank(w):
    V={}
    for x in w:
        while x and x.bit_length()in V:x^=V[x.bit_length()]
        if x:V[x.bit_length()]=x
    return len(V)
def rows(m):
    return [sum(1<<(a^b^i)for j,(a,b)in enumerate(pairs)if i in (a,b)and (m>>j)&1) for i in range(5)]
def prod(m):
    return [sum(1<<pairs.index(tuple(sorted(set(t)-set(q)))) for j,q in enumerate(pairs)if set(q)<=set(t)and m>>j&1)for t in fours]
def comp(m,n):
    return not any((x&n).bit_count()%2 for x in prodtab[m])
prodtab=[prod(m)for m in range(1024)]
piv=[m for m in range(1024)if rank(rows(m))==4]
num=0
for m,n in product(piv,repeat=2):
    if not comp(m,n):continue
    assert rank(rows(m)+rows(n))==4
    num+=1
print('rank-four ordered pairs',len(piv)**2,'zero exterior product',num,'disjoint radicals with zero product',0)
# Intersections of quotient presentations.
def scan(K,d):
    c=Counter(min((x+16*y)^k for k in K) for x,y in product(G,repeat=2))
    R={min(z^k for k in K)for z in range(256)}
    assert len(R)==2**(8-d)
    # A linear complement is obtained by eliminating leading kernel bits.
    assert all(not (z & (1<<(k.bit_length()-1))) for z in R for k in K if k)
    w={x for x in R if c[x]%2}
    assert w!=set(c)
    return c,R,w
line=Counter()
for u,v in product(range(1,16),repeat=2):
    c,R,w=scan([0,u+16*v],1)
    for a in R:
        m=sum((i^a)in w for i in w)
        assert m
        line[m]+=1
print('line quotients',225,'overlap histogram on all shifts',sorted(line.items()))
two=Counter()
for P,Q in product(planes,repeat=2):
    for a,b in product(Q[1:],repeat=2):
        if a==b:continue
        K=[0,P[1]+16*a,P[2]+16*b,P[3]+16*(a^b)]
        c,R,w=scan(K,2)
        assert sum(v*(v-1) for v in c.values())==12
        assert sum(v==3 for v in c.values())<=1
        two[(len(c),len(w))]+=1
print('plane quotients',sum(two.values()),'attained and odd support',sorted(two.items()))
# Native positive and negative control. Two corrected sites can be orthogonal.
# A third forced into a repeated plane gives a split at an actual six-label sum.
P=good[0];Q=perp(P)
def labels(W):return (0,0)+W
X=list(product(labels(P),labels(P),labels(Q)))
A=[a^b for a,_,b in X];Z=[a^aa^b for a,aa,b in X]
F=[D(a)^D(b)for a,_,b in X];H=[D(a)^D(aa)^D(b)for a,aa,b in X]
assert all(D(z)==f for z,f in zip(A,F))
bad=[i for i,z in enumerate(Z) if z in G and H[i]]
assert bad and all(sum(map(D,labels(W)))%2 for W in (P,Q))
lines=['model Residue { case '+str(len(X))+' }','read unit = '+array([1]*len(X))]
for i,x in enumerate(zip(*X)):
    for j in range(4):lines.append(f'read x{i}_{j} = '+array([u>>j&1 for u in x]))
    lines.append(f'read f{i} = '+array([D(t)for t in x]))
for j in range(4):
    lines+=[f'read p{j} = other(x0_{j},x2_{j})',f'read z{j} = other(p{j},x1_{j})']
lines+=[
        'read pairF = other(f0,f2)','read allF = other(pairF,f1)',
        'read okPair = '+array([int(t in G)for t in A]),
        'read okAll = '+array([int(t in G)for t in Z]),
        'prove covers([p0,p1,p2,p3],pairF)','prove force(okPair,1,pairF,0)',
        'refute covers([z0,z1,z2,z3],allF)','prove force(okAll,1,allF,"free")']
values,receipt=run(Path(sys.argv[1]),'Residue','\n'.join(lines)+'\n')
assert values['pairF']==F and values['allF']==H
for j in range(4):
    assert values[f'p{j}']==[t>>j&1 for t in A] and values[f'z{j}']==[t>>j&1 for t in Z]
print('triples',len(X),'bad sums inside Γ',len(bad),'first triple and sum',X[bad[0]],Z[bad[0]])
save('cases.json',dict(planes=good,aniso=aniso,rank4=[len(piv),num],line=sorted(line.items()),
                       plane=sorted(two.items()),rows=X,bad=bad,native=receipt))
