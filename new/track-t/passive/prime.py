"""Construct the last eleven directions in arena amount coordinates."""
import json,sys,hashlib
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from arena import H,exact,s

n=11
h=H.Cone3D(n)
L,R=exact(h)
N=L.rows
U=R
A=R
for j in range(1,n+2):
    U=U*L
    A=A.col_join(U[:-1,:])
i=0
B=A.col_join((U*L)[i,:])
targets=s.zeros(N-n,n).col_join(s.eye(n))
C,d=B.to_DM().solve_den(targets.to_DM().convert_to(B.to_DM().domain))
X=C.to_Matrix()/s.Rational(d)
assert B*X==targets
# Independent replay from link currents and half contributions.
def observe(Z):
    out=s.zeros(n,n)
    for u,(_,a,b) in enumerate(h.sites):
        for k in (a,b):out[k,:]+=Z[u,:]/2
    return out
def advance(Z):
    Y=s.zeros(N,n)
    idx={v:k for k,v in enumerate(h.sites)}
    for (a,b),f in h.links.items():
        v=f*(Z[idx[a],:]/h.vol[a]-Z[idx[b],:]/h.vol[b])
        Y[idx[b],:]+=v
        Y[idx[a],:]-=v
    return Y
Z=X
for j in range(n+3):
    y=observe(Z)
    if j<=n:assert y==s.zeros(n,n)
    elif j==n+1:
        assert y[:-1,:]==s.eye(n)[:-1,:] and y[-1,:]==s.Matrix([[-1]*(n-1)+[0]])
    else:assert y[i,:]==s.eye(n)[-1,:]
    Z=advance(Z)
# Any subset of the 11 directions can be added, with one scale.
scale=1+max(sum(abs(v) for v in row) for row in X.tolist())
assert s.ones(1,N)*X==s.zeros(1,n)
# The native table uses the background and each single direction.
def field(name,row):return 'read '+name+' = ['+','.join(map(str,row))+']'
names=['b'+str(j) for j in range(n-1)]
cols=['early']+names
text=['model PrimeEleven { case ['+','.join('s'+str(j) for j in range(n+1))+'] }',field('early',[0]*(n+1))]
for j,name in enumerate(names+['last']):
    text.append(field(name,[0]+list(map(int,(B[-n+j,:]*X)))))
text.append(field('identity',range(n+1)))
def covers(fields):return 'covers(['+','.join(fields)+'],identity)'
text+=['refute '+covers(cols),'prove '+covers(cols+['last'])]
for j in range(n-1):
    text.append('refute '+covers([x for x in cols if x!=names[j]]+['last']))
text+=['prove force(['+','.join(cols)+'],0,last,"free")']
(here/'prime.obl').write_text('\n'.join(text)+'\n')
(here/'prime_data.json').write_text(json.dumps(dict(n=n,bin=i,scale=str(scale),sites=h.sites,
    direction_sha256=[hashlib.sha256(('\n'.join(map(str,x))+'\n').encode()).hexdigest() for x in X.T.tolist()],
    selected=(B[-n:,:]*X).tolist()),default=int,indent=1)+'\n')
print('11 directions checked by raw links, order 12 and order 13, final bin',i)
