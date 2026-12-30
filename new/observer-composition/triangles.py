"""All orientation choices, all fixed menus, and a depth-four adaptive tree."""
from itertools import combinations,product
from collections import Counter
from pathlib import Path
import json

V=range(5)
E=list(combinations(V,2))
def triple(e):return [i for i in V if i not in e]
def sign(t,i):return 1 if i in t else -1
pairs=list(combinations(range(6),2))
def tables(bits):return [[*e,5] if b else triple(e) for e,b in zip(E,bits)]
def valid(bits):
    faces=tables(bits)
    return all(sum(sign(t,i) for t in faces)==0 for i in range(6))
D=[]
for bits in product((0,1),repeat=10):
    assert valid(bits)==all(sum(b for e,b in zip(E,bits) if i in e)==2 for i in V)
    if not valid(bits):continue
    faces=tables(bits)
    assert all(sum(i in t and j in t for t in faces)==2 for i,j in pairs)
    assert all(sum(sign(t,i)*sign(t,j) for t in faces)==-2 for i,j in pairs)
    for e,b in zip(E,bits):
        i,j,k=triple(e)
        assert sum(sign(t,i)*sign(t,j)*sign(t,k) for t in faces)==4*(1-2*b)
    D.append(bits)
assert len(D)==12
def independent(J):
    # Solve the unmeasured incidence columns over the rationals.
    from sympy import Matrix
    A=Matrix([[int(i in e) for k,e in enumerate(E) if k not in J] for i in V])
    return A.rank()==10-len(J)
def separates(J):return len({tuple(d[i] for i in J) for d in D})==len(D)
counts={}
for k in [4,5]:
    menus=list(combinations(range(10),k))
    counts[k]=sum(map(separates,menus))
    if k==5:assert all(separates(J)==independent(J) for J in menus)
assert counts=={4:0,5:162}
def identify(S,remaining):
    if len(S)==1:return S[0]
    if len(S)>2**remaining:return None
    for i in range(10):
        children=[[d for d in S if D[d][i]==b] for b in [0,1]]
        if not all(children):continue
        tree=[identify(x,remaining-1) for x in children]
        if None not in tree:return {'triple':triple(E[i]),'positive':tree[0],'negative':tree[1]}
tree=identify(list(range(12)),4)
for d in range(12):
    q=tree;depth=0
    while isinstance(q,dict):
        i,j,k=q['triple']
        val=sum(sign(t,i)*sign(t,j)*sign(t,k) for t in tables(D[d]))
        assert val in (4,-4)
        q=q['positive' if val>0 else 'negative'];depth+=1
    assert q==d and depth<=4
# Every vertex can fix five variables to their box bounds and solve the rest.
from sympy import Matrix,ones
A=Matrix([[int(i in e) for e in E] for i in V])
verts=Counter()
bounds=list(product((0,1),repeat=5))
for J in combinations(range(10),5):
    sub=A[:,J]
    if sub.det()==0:continue
    K=[i for i in range(10) if i not in J]
    B=Matrix(bounds).T
    values=sub.inv()*(2*ones(5,32)-A[:,K]*B)
    for k,box in enumerate(bounds):
        b=list(values[:,k])
        if all(0<=u<=1 for u in b):
            assert all(u in (0,1) for u in b)
            point=dict(zip(J+tuple(K),b+list(box)))
            verts[tuple(int(point[i]) for i in range(10))]+=1
assert set(verts)==set(D)
out=dict(edges=E,orientations=D,faces=[tables(d) for d in D],fixed=counts,tree=tree)
Path('evidence/triangles.json').write_text(json.dumps(out,indent=1)+'\n')
print('1024 choices, 12 fair. Distinguishing menus of 4 and 5:',counts)
print('All 12 leaves of the adaptive tree reached in at most four observations.')
