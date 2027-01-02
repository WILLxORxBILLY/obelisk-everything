"""Report 31. All words are pulled back rightmost turn first. Exact integer chart."""
from pathlib import Path
import json
from collections import Counter
import numpy as np
from itertools import combinations_with_replacement
K=json.loads(Path('../30/data/lift.json').read_text())
L=[1<<j for j in range(8)]
hist=[22,41,73,134,97,146,148,104]
def B(x,y):return sum((y&r).bit_count() for i,r in zip(L,hist) if x&i)%2
def turn(a,x):return x^(a*B(a,x))
O=sorted(map(int,K['root']))
E=sorted(map(int,K['norm4']))
n=135
roots=np.array([K['root'][str(a)] for a in O],dtype=np.int64)
forms=np.array([K['norm4'][str(x)] for x in E],dtype=np.int64)
eye=np.eye(8,dtype=np.int64)
I=np.eye(35,dtype=np.int64)
assert len(O)==120 and len(E)==135 and set(O+E)==set(range(1,256))
assert (forms@forms.transpose(0,2,1)==16*eye).all()
assert (roots@roots.T//4%2==[[B(a,b)for b in O]for a in O]).all()
C=np.array([[B(x,y) for y in E] for x in E])
R=36*np.eye(n,dtype=np.int64)-9*C+4
signs=np.array([[1-2*B(i,x)for x in E]for i in range(256)])
assert (R@R==108*R).all() and not (signs[O]@R).any()
assert (signs[E]@R==16*R).all()
# Orthogonal basis of traceless symmetric tensors, squared norms eight.
pairs=list(combinations_with_replacement(range(8),2))
raw=np.array([np.outer(eye[i],eye[j])+np.outer(eye[j],eye[i])for i,j in pairs])
basis=np.array([np.diag([(-1)**((i&j).bit_count())for i in range(8)])for j in range(1,8)]+
               [2*x for x,(i,j) in zip(raw,pairs) if i!=j])
flat=basis.reshape(35,64)
assert (flat@flat.T==8*I).all()
def exact(x,m):
    assert not (x%m).any()
    return x//m
# U_a/8 acts by tensor conjugation.
V=4*eye-roots[:,:,None]*roots[:,None,:]
U=exact((V[:,None]@basis@V[:,None]).reshape(120,35,64)@flat.T,16)
assert (U@U==64*I).all()
gates={a:U[O.index(a)]for a in L}
# D_x/128 projects on the seven diagonal directions. P_a/28 projects on the root tensor.
diag=exact(np.einsum('xai,kij,xaj->xak',forms,basis,forms),4)
D=diag.transpose(0,2,1)@diag
assert (D@D==128*D).all() and (D.sum(0)==27*128*I).all()
d=D.reshape(135,-1)
v=exact((roots[:,:,None]*roots[:,None,:]).reshape(120,64)@flat.T,4)
P=v[:,:,None]*v[:,None,:]
assert (P@P==28*P).all()
for a,M in gates.items():
    assert (M@D@M==64*D[[E.index(turn(a,x)) for x in E]]).all()
    assert (M@P@M==64*P[[O.index(turn(a,x)) for x in O]]).all()
# Distance to the fixed detector, paths in pullback order.
def paths():
    q=[1];p={1:()}
    for x in q:
        for a in L:
            y=turn(a,x)
            if y not in p:p[y]=p[x]+(a,);q.append(y)
    return p
rootpaths=paths()
h={a^1:len(w) for a,w in rootpaths.items() if a^1 in E and len(w)<=6}
parents={}
for x in sorted(h,key=h.get):
    parents[x]=(x,())
    for a in L:
        t=turn(a,x)
        if h.get(t,99)<h[x]:
            y,w=parents[t]
            parents[x]=(y,w+(a,))
            break
X=sorted([x for x in h if parents[x][0]==x],key=lambda x:(h[x],x))
assert Counter(map(h.get,X))=={2:3,4:9,6:3}
# Reynolds projection by signed components in the frame. 36 raw tensor
# coordinates are permuted with signs under a silent turn.
def seed(x,seedcode=10,par=-1):
    frame=forms[E.index(x)]
    gen=[]
    for a in L:
        if B(a,x):continue
        t=exact(frame@V[O.index(a)]@frame.T,64)
        assert (abs(t).sum(0)==1).all()
        u=(t@raw@t.T).reshape(36,64)@raw.reshape(36,64).T
        gen.append([(np.argmax(abs(z)),int(np.sign(z.sum())))for z in u])
    S=np.zeros((36,36),dtype=np.int64)
    done=set();k=0
    for i in range(36):
        for j in range(i+(par==-1),36):
            if (i,j) in done:continue
            q=[(i,j,1)];orb=set(q)
            for r,s,e in q:
                for g in gen:
                    a,b=g[r];c,f=g[s]
                    y=(a,c,e*b*f)if a<c else (c,a,par*e*b*f)
                    if y not in orb:q.append(y);orb.add(y)
            done.update((r,s) for r,s,e in q)
            if (i,j,-1) in orb:continue
            k+=1
            value=((x*173+k*97+seedcode*11)**3+(k*37+13*x)**2)%211-105
            for r,s,e in q:S[r,s]=e*value;S[s,r]=par*e*value
    J=(frame.T@raw@frame).reshape(36,64)@flat.T
    M=J.T@S@J
    M=M//np.gcd.reduce(M.ravel())
    for a,G in gates.items():
        if not B(a,x):assert (G@M@G==64*M).all()
    assert (M==par*M.T).all() and M.any()
    return M,k
def orbit(x,seedcode=10,depth=6,par=-1):
    m,k=seed(x,seedcode,par)
    scale=1<<16
    t=scale*m
    w=[(t,x,())];seen={(t.tobytes(),x)}
    for y,z,p in w:
        if len(p)>=depth-h[x]:continue
        for a,g in gates.items():
            t=exact(g@y@g,64)
            j=turn(a,z)
            key=(t.tobytes(),j)
            if key not in seen:
                seen.add(key);w.append((t,j,p+(a,)))
    return w,k
