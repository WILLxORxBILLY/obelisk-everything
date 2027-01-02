"""The missing fourth comparison, and a real change of grade frame on the source."""
import numpy as np
from itertools import product
from bridge import run,save,write
from orbit import B,q,G,basis
def col(xs):return '['+','.join(map(str,xs))+']'
# All affine choices f(w)=t+l(w) on the zero-polar local plane.
vals=[[v^((w&l).bit_count()%2) for v,l in product(range(2),range(4))]for w in range(4)]
assert all((a^b^c^d)==0 for a,b,c,d in zip(*vals))
src=['model Fourth { case 8 }']
src+=['read '+a+' = '+col(b)for a,b in zip('tabc',vals)]
src+=['read guess = other(other(a,b),c)','prove covers([a,b,c],t)']
src+=['refute covers(['+u+','+v+'],t)'for u,v in ('ab','bc','ca')]
src+=['read pack = '+col(i+2*j+4*k for i,j,k in zip(*vals[1:]))]
src+=['prove force(pack,'+str(i)+',t,'+str(i.bit_count()%2)+')' for i in range(8)]
def fixture(name,rows):
 txt='\n'.join(rows)+'\n';save(name+'.obl',txt)
 return run(name,txt,True)[1]
aff=fixture('Fourth',src)
# Hyperbolic basis of the actual source, loaded from orbit.py
(x,z),(y,t),(_,c),(_,d)=basis
a=x^z;b=x^y^t
assert q[a]==q[b]==B(a,b)==1
def slot(u,v):
 return a*(u&1)^b*(u>>1)^c*(v&1)^d*(v>>1)
pairs=[(slot(u,v),slot(v,u))for u,v in product(range(4),repeat=2)]
assert len(set(i for i,j in pairs))==len(set(j for i,j in pairs))==16
assert all((q[i],q[j])==(int(k>=4),int(k%4>0)) for k,(i,j)in enumerate(pairs))
assert all(pairs[r^s]==(i^k,j^l)for r,(i,j)in enumerate(pairs)for s,(k,l)in enumerate(pairs))
def symp(r,s):return B(pairs[r][0],pairs[s][0])^B(pairs[r][1],pairs[s][1])
assert [[symp(r,s)for s in [1,2,4,8]]for r in [1,2,4,8]]==[[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]
# Actual 256 x 256 basis change over Gaussian integers. Diagonalize Z1,Z2
# represented as i times skew signed permutations and flip by X1,X2.
I=np.eye(256,dtype=complex)
def word(k):
 i,j=pairs[k]
 return (1j**(q[i]+q[j]))*np.kron(G[i],G[j])
X,Z,U,T=map(word,(1,2,4,8))
pr=(I+Z)@(I+T)
assert np.array_equal(pr@pr,4*pr)
inds=[];seen=set()
for i in range(256):
 if i not in seen:
  nz=set(np.nonzero(pr[:,i])[0].tolist())
  assert len(nz)==4 and not seen&nz
  inds.append(i);seen|=nz
L=pr[:,inds]
W=np.column_stack([L,X@L,U@L,X@U@L])
assert np.array_equal(W.conj().T@W,4*I)
for k in range(16):
 w=W.conj().T@word(k)@W
 assert np.array_equal(np.kron(w[::64,::64],np.eye(64)),w)
 assert np.count_nonzero(w[::64,::64])==4
def gram(i,j):
 state=W.conj().T@np.kron(i,j)
 f=state.reshape(4,64)
 return f@f.conj().T
Y=np.eye(16,dtype=int)
for i,j in [(Y[0],Y[1]),(Y[1]+Y[2],Y[4]-Y[3]),(np.arange(16),np.arange(16)[::-1])]:
 assert np.array_equal(gram(i,j),np.dot(i,i)*np.dot(j,j)*np.eye(4))
# Negative control. Delete the radical attachments. All marginal tests still
# pass, but each slot now has three distinct nonidentity words in its algebra
# as a list (two binary generators).
local=[(slot(u,0),slot(v,0))for u,v in product(range(4),repeat=2)]
def count(P):
 assert all(q[i] or q[j] for i,j in P[1:])
 return [sum(z[l]==0 for z in P[1:])for l in (1,0)]
assert count(local)==[3,3] and count(pairs)==[0,0]
ar,br=zip(*[(q[i],q[j]) for i,j in pairs])
src=['model Joint { case 16 }','read a = '+col(ar),'read b = '+col(br),
     'read hit = other(other(a,b),change(a,b))','read z = '+col([0]+[1]*15),
     'prove covers([hit],z)','refute covers([a],z)','refute covers([b],z)',
     'prove force(hit,0,z,0)','prove force(hit,1,z,1)']
geo=fixture('Joint',src)
bounds=[]
for m in range(16,65):
 r=(256+m-1)//m
 s=[(i,j)for i in range(1,m//8+1) for j in range(1,m//8+1) if i+j>=r]
 if m<=32:assert s==([(4,4)] if m==32 else [])
 bounds.append(dict(Q=m,r=r,cap=m*(64+m),mixed=s))
assert min(d['Q']for d in bounds if d['cap']>=4096)==40
write('price',dict(affine=aff,joint=geo,tuples=vals,labels=pairs,local=local,
        hyperbolic=basis,seed=inds,bounds=bounds))
print('Exact Gaussian integer intertwiner, 16 labels. Local word counts',count(local),'->',count(pairs))
print('At Q=32 mixed sectors',bounds[16]['mixed'],'double-skew capacity',bounds[16]['cap'],'of 4096')
