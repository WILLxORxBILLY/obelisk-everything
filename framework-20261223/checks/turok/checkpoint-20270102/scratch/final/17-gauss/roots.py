"""Real space, counted directly: configurations of 3 and of 4 roots (vectors of length^2 = 2), by all their angles.
E8+E8 against D16+.  One root is fixed (both root sets are moved into each other by symmetries), the count is then times 480."""
import numpy as np, itertools
def e8():
    R=[v for v in itertools.product((-1,0,1),repeat=8) if sum(map(abs,v))==2]
    R+=[tuple(x/2 for x in s) for s in itertools.product((-1,1),repeat=8) if s.count(-1)%2==0]; return np.array(R,float)
E=e8(); Z=np.zeros_like(E); EE=np.vstack([np.hstack([E,Z]),np.hstack([Z,E])])
D=np.array([v for v in itertools.product((-1,0,1),repeat=16) if sum(map(abs,v))==2],float) if False else None
D=[]
for i,j in itertools.combinations(range(16),2):
    for a in (-1,1):
        for b in (-1,1): v=np.zeros(16); v[i]=a; v[j]=b; D.append(v)
D=np.array(D)
for nm,R in (('E8+E8',EE),('D16+',D)): print(nm,'roots:',len(R),' all length^2 2:',np.allclose((R*R).sum(1),2))
def hist3(R):
    M=np.rint(R@R.T).astype(int)+2; i=0; H=np.zeros(5**3,np.int64)
    a=M[i]; k=(a[:,None]*25+a[None]*5+M); H+=np.bincount(k.ravel(),minlength=125); return H*len(R)
def hist4(R):
    M=np.rint(R@R.T).astype(int)+2; i=0; a=M[i]; H=np.zeros(5**6,np.int64)
    for j in range(len(R)):
        k=((((a[j]*5+a[:,None])*5+a[None])*5+M[j][:,None])*5+M[j][None])*5+M; H+=np.bincount(k.ravel(),minlength=5**6)
    return H*len(R)
h3=[hist3(R) for R in (EE,D)]; print('\nthree roots: kinds of angle pattern',(h3[0]>0).sum(),'; patterns where the counts differ:',int((h3[0]!=h3[1]).sum()))
h4=[hist4(R) for R in (EE,D)]; dif=np.nonzero(h4[0]!=h4[1])[0]; print('four roots: kinds of angle pattern',(h4[0]>0).sum(),'; patterns where the counts differ:',len(dif))
def gram(k):
    d=[];
    for _ in range(6): d.append(k%5-2); k//=5
    f,e,c,b,a,x=d; return np.array([[2,x,a,b],[x,2,c,e],[a,c,2,f],[b,e,f,2]])
seen=set()
for k in dif:
    G=gram(k); ev=np.round(np.linalg.eigvalsh(G),6); key=(tuple(sorted(np.abs(G[np.triu_indices(4,1)]))),tuple(ev))
    if key in seen: continue
    seen.add(key); print('   angles (inner products)',G[np.triu_indices(4,1)].tolist(),' rank',np.linalg.matrix_rank(G),' det %.0f'%np.linalg.det(G),'  E8+E8',h4[0][k],' D16+',h4[1][k])
    if len(seen)>=6: break
Dd=np.array([[2,-1,-1,-1],[-1,2,0,0],[-1,0,2,0],[-1,0,0,2]]); k=0
for x in (Dd[0,1],Dd[0,2],Dd[0,3],Dd[1,2],Dd[1,3],Dd[2,3]): k=k*5+x+2
print('the D4 shape (one root at an angle to three that are at right angles): E8+E8',h4[0][k],' D16+',h4[1][k])
