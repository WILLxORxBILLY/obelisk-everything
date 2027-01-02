"""Rational active sets, Walsh modes and support envelope. No spectral sampling."""
from orbit import V,mat,classes
from itertools import combinations,product,permutations
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
import hashlib,json,math,sys
assert __debug__
def solve(M,b):
    a=[list(map(Q,[*row,r])) for row,r in zip(M,b)]
    for j in range(len(a)):
        i=next((i for i in range(j,len(a)) if a[i][j]),None)
        if i is None:return None
        a[j],a[i]=a[i],a[j]
        a[j]=[v/a[j][j] for v in a[j]]
        for i in range(len(a)):
            if i!=j and a[i][j]:
                a[i]=[v-a[i][j]*w for v,w in zip(a[i],a[j])]
    return tuple(r[-1] for r in a)
def chi(m,j):return (-1)**((m&j).bit_count())
def invs(z):
    return tuple(sum(x*chi(i,j) for j,x in z) for i in range(1,16))
def file(name,s):
    f=Path(name)
    if '--write' in sys.argv:f.write_text(s)
    assert f.read_text()==s

perms=[mat(p,0) for p in permutations(range(5))]
vertices=set()
cnt=0
for B,sz in classes():
    k=len(B)
    if k>6:continue
    rows=[[i>>j&1 for i in B] for j in range(5)]
    reps=set()
    for r in combinations(rows,k-1):
        for b in product((73,177),repeat=k-1):
            cnt+=1
            v=solve([[1]*k,*r],[250,*b])
            if v is None or min(v)<=0:continue
            if any(not 73<=sum(x*h for x,h in zip(v,row))<=177 for row in rows):continue
            assert sum(v)==250 and all((x*12).denominator==1 for x in v)
            reps.add(tuple((j,int(x*12)) for j,x in zip(B,v)))
    for z in reps:
        for p in perms:
            for u in V:
                vertices.add(tuple(sorted((p[j]^u,x) for j,x in z)))
assert len(vertices)==2464 and cnt==2237
d=Counter()
for z in sorted(vertices):
    assert sum(x for _,x in z)==3000
    assert all(876<=sum(x for i,x in z if i>>j&1)<=2124 for j in range(5))
    fs=invs(z)
    assert min(map(abs,fs))>0
    gap=Q(10,16*sum(Q(3000,f)**2 for f in fs))
    d[tuple(sorted(x for _,x in z)),tuple(sorted(map(abs,fs))),gap]+=1
assert min(min(k[1]) for k in d)==372 and min(k[2] for k in d)==Q(3392074374,1633665371875)
print(cnt,'systems. Vertices by size',sorted(Counter(len(z) for z in vertices).items()))
print('profile count',len({v[0] for v in d}),'Walsh types',len(d),'minimum gap',min(k[2] for k in d))
file('vertices.txt',''.join(' '.join(f'{i}:{x}' for i,x in z)+'\n' for z in sorted(vertices)))
file('profiles.tsv','n\tmasses/3000\tabsolute_modes/3000\tfacet_gap\n'+''.join(
    f'{d[z]}\t{" ".join(map(str,z[0]))}\t{" ".join(map(str,z[1]))}\t{z[2]}\n' for z in sorted(d)))
tri=((0,1248),(3,876),(29,876))
assert tri in vertices
assert sorted(invs(tri))==[-504]*4+[1248]*8+[3000]*3
def cor(u):return Q(sum(x*y for i,x in tri for j,y in tri if i^j==u),3000**2)
assert {i for i in V if cor(i)}=={0,3,29,30}
a,b,c=map(cor,(0,3,30))
assert 0<c<b<a and 10*c>Q(5,8)
x=(a-b)/(a*(a+c)-2*b*b)
y=(a+c-2*b)/(a*(a+c)-2*b*b)
assert x>0 and y>0 and (a+c)*x+b*y==2*b*x+a*y==1
cap=[Q(0),1/a,2/(a+c),2*x+y,Q(4)]
best={0:(Q(0),())}
for j in range(4):
    best={n:max((t+cap[r],s+(r,)) for k,(t,s) in best.items()
                for r in range(5) if k+r==n) for n in range(4*j+5)}
T=[Q(63,200)+10/best[k][0] for k in range(1,17)]
assert all(v>w for v,w in zip(T,T[1:])) and T[-1]==Q(47,50)
assert T[-2]-T[-1]==Q(10,16*sum(Q(3000,f)**2 for f in invs(tri)))
file('envelope.csv','packets,coset_sizes,minimum_price\n'+''.join(
    f'{k},{" ".join(map(str,best[k][1]))},{T[k-1]}\n' for k in range(1,17)))
assert [str(t) for t in T]==[r[0] for r in json.loads(Path('../atlas/data.json').read_text())['prices']]
print('Triangle capacities',*cap)
print('Triangle gap on 15 packets',T[-2]-T[-1],'16 attain',T[-1])
print('Atlas support envelope matches. Independent DP PASS')
