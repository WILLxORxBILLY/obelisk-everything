from itertools import product,permutations,combinations
from fractions import Fraction as Q
assert __debug__
I=range(5)
pairs=list(combinations(I,2))
S=list(product([1,-1],repeat=5))
W=[tuple(s*int(k==i) for k in I) for i in I for s in [1,-1]]
E=[v for v in S if sum(v)%4==1]
assert len(E)==16
chars=[tuple(v[i] for v in E) for i in I]+[tuple(v[i]*v[j] for v in E) for i,j in pairs]
assert len(set(chars))==15 and all(sum(v)==0 for v in chars)
assert [i for i,v in enumerate(chars) if all(u==1 for u,e in zip(v,E) if e[0]==1)]==[0]
orbits=[set() for _ in I];n=0
for p in permutations(I):
    parity=(-1)**sum(p[i]>p[j] for i,j in pairs)
    for s in S:
        if (-1)**s.count(-1)!=parity:continue
        n+=1
        for j in I:orbits[j].add(tuple(s[k]*int(p[k]<=j) for k in I))
assert n==1920 and orbits[0]==set(W) and orbits[-1]==set(S)
print('G order',n,'equal-magnitude supports',list(map(len,orbits)),'distinct characters',len(set(chars)))
def cost(A,B):
    T=R=0
    for a,b in product(A,B):
        x=(1+2*sum(a[i]*b[i] for i in I))**2
        d=(2*sum(k*k for k in a)-1)*(2*sum(k*k for k in b)-1)
        T+=max(x,d);R+=max(d,2*x-d)
    return Q(R-T,64*len(A)*len(B)),Q(T,16*len(A)*len(B))
v=[cost(W,W),cost(W,S),cost(S,S)]
print('Exact pairs',v)
def coeff(a,b,c):return a,2*(b-a),a-2*b+c
A,B=[coeff(*z) for z in zip(*v)]
assert A==(Q(1,80),-Q(1,40),Q(41,1280))
assert B==(Q(9,80),Q(9,10),Q(1321,320))
assert [640*x for x in (A[1],2*A[2],B[1],2*B[2])]==[-16,41,576,5284]
g=(A[2]+B[2]/36)/B[1]**2
assert g==Q(4225,23328) and g-Q(128725,781488)==Q(25625,1562976)
print('Tangent ratio verified. Curvature',g,'symmetry penalty',g-Q(128725,781488))
