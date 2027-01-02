"""Check the loop network in real cells, from words and pools only: triangle, 12 cells, using area.py-style matrices applied to vectors."""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS","1")
from glue import *
n=12
def act(s,v):
    """apply a word (string, may contain I X Y Z) to a tensor v of shape (2,)*n + (r,)"""
    for i,c in enumerate(s):
        if c=="I": continue
        v=np.moveaxis(v,i,0)
        if c=="X": v=v[::-1].copy()
        elif c=="Z": v=v.copy(); v[1]*=-1
        else: v=np.stack([-1j*v[1],1j*v[0]])
        v=np.moveaxis(v,0,i)
    return v
# piece e uses cells 4e..4e+3 = (z copy, z copy, chi, chi) ; ends (0,2) and (1,3)
E=[(0,1),(1,2),(2,0)]
def w(d): return "".join(d.get(i,"I") for i in range(n))
checks=[w({4*e:"Z",4*e+1:"Z"}) for e in range(3)]+[w({4*e+2:"Z"}) for e in range(3)]+[w({4*e+3:"Z"}) for e in range(3)]
for v in range(3): checks.append(w({4*e+s:"Z" for e in range(3) for s in(0,1) if E[e][s]==v}))
rng=np.random.default_rng(0); x=rng.normal(size=(2,)*n+(4,)).astype(complex)
for c in checks: x=(x+act(c,x))/2
q,s,_=np.linalg.svd(x.reshape(2**n,4),full_matrices=False); k=(s>1e-8).sum(); V=q[:,:k].reshape((2,)*n+(k,)); print("word code from",len(checks),"checks: logical dimension",k)
for e in range(3):
    b=w({4*e+2:"X",4*e+3:"Y"}); zb=w({4*e:"Z",4*e+2:"X",4*e+3:"Y"})
    V=(2*V+1j*act(b,V))/5**.5              # pool 2 + J
    V=(2*V-1j*act(zb,V))/5**.5             # pool 2 - zJ : a line (z=-1) gets 3+4i, an empty edge gets 5
print("still an isometry:",np.allclose(np.einsum('ak,al->kl',V.reshape(-1,k).conj(),V.reshape(-1,k)),np.eye(k)))
A0=H([.36,.64])
for v in range(3):
    a=[4*e+s+2*t for e in range(3) for s in(0,1) for t in(0,1) if E[e][s]==v]; b=[i for i in range(n) if i not in a]
    T=V.transpose(a+b+[n]).reshape(2**len(a),2**len(b),k); r=analyse(T,rng)
    print("cut off vertex",v,": two-sided recovery",r is not None,"; area/0.9427 by block",[round(x[3]/A0,6) for x in r[0]],"; Harlow error %.0e"%r[1])
