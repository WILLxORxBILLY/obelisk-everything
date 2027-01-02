import numpy as np
from collections import deque,Counter,defaultdict
from itertools import permutations
import sympy as sp
M=2*np.eye(8,dtype=np.int64)
for i,j in [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(2,7)]:M[i,j]=M[j,i]=-1
I=np.eye(8,dtype=np.int64)
phi=(1,2,7,39,29,97,148,46)
R=(22,41,73,134,97,146,148,104)
T=(23,61,91,238,103,250,252,104); S=(2,3,118,217,94,229,188,232);G=(61,42,7,10,19,34,64,128)
a=np.array([(-1,-1,-2,-1,-1,0,0,-1),(0,0,1,1,1,0,0,0),(1,1,1,1,1,1,0,1),(-2,-3,-4,-4,-3,-2,-1,-2),(1,1,2,2,1,1,1,1),(0,1,1,1,1,0,0,1),(1,2,3,2,1,1,0,1),(0,0,-1,-1,-1,-1,0,-1)],dtype=np.int64).T
b=np.array([(0,0,1,1,1,0,0,0),(1,1,1,0,0,0,0,1),(-1,-1,-1,-1,-1,0,0,-1),(1,2,2,2,1,0,0,1),(-1,-1,-1,-1,0,0,0,0),(1,1,1,1,1,1,0,0),(0,0,0,0,0,0,1,0),(0,-1,-1,0,0,0,0,0)],dtype=np.int64).T
def eq(A,B):return np.array_equal(A,B)
def key(A):return tuple(A.ravel())
def grade(x):
    v=0
    for j,xj in enumerate(x):
        if xj&1:v^=phi[j]
    return v
pcoords={grade(np.array([(v>>i)&1 for i in range(8)])):np.array([(v>>i)&1 for i in range(8)]) for v in range(256)}
def red(A):return tuple(grade(A@pcoords[1<<i]) for i in range(8))
def Q(x):
    q=x.bit_count()&1
    for i in range(8):
        if x>>i&1:q^=(x&R[i]&((1<<i)-1)).bit_count()&1
    return q
def B(x,y):return Q(x^y)^Q(x)^Q(y)
assert len(pcoords)==256
for x in pcoords: assert int(pcoords[x]@M@pcoords[x]//2)&1==Q(x)
assert eq(a.T@M@a,M) and eq(b.T@M@b,M) and red(a)==T and red(b)==G and red(a@a@b)==S
def group(gs):
    todo=deque([I]);seen={key(I)}
    while todo:
        z=todo.popleft()
        for g in gs:
            n=g@z;k=key(n)
            if k not in seen:seen.add(k);todo.append(n)
    return seen
assert len(group([a,b]))==24 and len(group([a,-b]))==48
c=a@b@a@a;d=b@c;Z=b@b
assert eq(a@a@a,I) and eq(Z@Z,I) and not eq(Z,I) and not eq(Z,-I)
assert eq(c@c,Z) and eq(d@d,Z) and eq(b@c,Z@c@b) and eq(a@c@a@a,d) and np.trace(Z)==0
assert eq((2*a+I+b+c+d)@(I-Z),np.zeros_like(I))
v=np.column_stack([I[:,0],b@I[:,0],c@I[:,0],d@I[:,0]])
assert eq(Z@v,-v) and eq(v.T@M@v,2*np.eye(4,dtype=np.int64))
# All E8 roots via simple reflections; each charged residue has one ± pair.
def refl(r):return I-np.outer(r,r@M)
simple=[refl(I[:,i]) for i in range(8)]
roots={tuple(I[:,i]) for i in range(8)};todo=deque(roots)
while todo:
    r=np.array(todo.popleft())
    for g in simple:
        x=tuple(g@r)
        if x not in roots:roots.add(x);todo.append(x)
assert len(roots)==240
bygrade=defaultdict(list)
for r in roots:bygrade[grade(r)].append(r)
assert len(bygrade)==120 and all(Q(x) and len(rs)==2 and np.array_equal(np.array(rs[0]),-np.array(rs[1])) for x,rs in bygrade.items())
refs={x:refl(np.array(rs[0])) for x,rs in bygrade.items()}
def word(w):
    P=I
    for k in w:P=refs[k]@P
    return P
orig=word([1<<i for i in range(8)])
assert red(orig)==T and (eq(orig,a) or eq(orig,-a))
print('literal original T sign', '+' if eq(orig,a) else '-')
# Exact greedy rank-reducing E8 factorization for both signs of both maps.
def factor(A):
    W=[];X=A.copy()
    for k in range(8):
        old=sp.Matrix(I-X).rank()
        for v,g in sorted(refs.items()):
            Y=g@X
            if sp.Matrix(I-Y).rank()==old-1:
                W.append(v);X=Y;break
        else:raise AssertionError('no rank reduction')
    W=W[::-1];assert eq(X,I) and eq(word(W),A)
    return W
for name,A in [('a',a),('-a',-a),('S+',a@a@b),('S-',-a@a@b),('-I',-I)]:
    w=factor(A);print(name,w,'native residue',red(A))
# Classify literal permutations: for fixed compatible residue, compare order of integral lift.
signs=Counter();relations=defaultdict(Counter)
for w in permutations(1<<i for i in range(8)):
    P=word(w);U=red(P)
    # Check T^3=I modulo 2 with full P (no false positives).
    if not eq((P@P@P)%2,I):continue
    if not np.all(np.bitwise_and(P@P+P+I,1)==0):continue
    sign= '+' if eq(P@P@P,I) else '-'
    assert eq(P@P@P,I) or eq(P@P@P,-I)
    signs[sign]+=1;relations[U][sign]+=1
print('direct port word signs',dict(signs),'maps',len(relations),'mixed maps',sum(len(c)>1 for c in relations.values()))
assert sum(signs.values())==7296 and len(relations)==38
from itertools import combinations
P=np.column_stack([np.array(bygrade[1<<i][0]) for i in range(8)])
D=sp.Matrix(P);print('original root basis det',D.det())
Pinv=np.array(D.inv()).astype(np.int64)
C=np.column_stack([Pinv@np.array(bygrade[x][0]) for x in sorted(bygrade)])
for k in (1,2,3):
    mx=0;count=0
    # exact integer minors through k≤2; 3 can be huge, skip enumeration there.
    if k==3:break
    for rs in combinations(range(8),k):
        if k==1:
            vals=np.abs(C[rs[0],:]);mx=max(mx,int(vals.max()));count+=int(np.count_nonzero(vals==9))
        else:
            U=C[rs[0],:];V=C[rs[1],:]
            vals=np.abs(U[:,None]*V[None,:]-V[:,None]*U[None,:]);mx=max(mx,int(vals.max()));count+=int(np.count_nonzero(vals==9))
    print('replacement count',k,'max determinant',mx,'count |det|9',count)
for name,A in [('a',a),('-a',-a),('S+',a@a@b),('S-',-a@a@b)]:
    w=factor(A);mat=np.column_stack([np.array(bygrade[x][0]) for x in w])
    print(name,'root basis index',abs(sp.Matrix(mat).det()),'overlap original',len(set(w)&{1<<i for i in range(8)}))
mx=0;count=0
for rs in combinations(range(8),3):
    U,V,W=C[list(rs),:]
    # determinant of three selected columns via cross product of first two
    X=V[:,None]*W[None,:]-W[:,None]*V[None,:]
    Y=W[:,None]*U[None,:]-U[:,None]*W[None,:]
    Z0=U[:,None]*V[None,:]-V[:,None]*U[None,:]
    val=np.abs(X[:,:,None]*U[None,None,:]+Y[:,:,None]*V[None,None,:]+Z0[:,:,None]*W[None,None,:])
    mx=max(mx,int(val.max()));count+=int(np.count_nonzero(val==9))
print('replacement count 3 max determinant',mx,'count |det|9',count)
