import sys,os
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
exec(Path(str(Path(__file__).resolve().parent)+'/verify.py').read_text().split('upper=')[0])
def mat(x):return np.array(x.tolist(),dtype=np.int64)
G=(D@K.T)*(pow(3840,-1,p))%p
u=ones*pow(120,-1,p)%p
ct=(I-u)%p
def traj(V,r):
 J=[ct.copy(),0*I,0*I]
 for n in range(r):
    J=[sum(jac(V[i])@J[k-i]for i in range(k+1))%p for k in range(3)]
    V=[sum(V[i]@V[k-i][ids] for i in range(k+1))%p for k in range(3)]
 scale=pow(pow(3*pow(5,-1,p),r,p),-1,p)
 return [(K@x%p)*scale%p for x in V],[(K@x%p)*scale%p for x in J]
for r in [1,2,3,6]:
 X=pow(3*pow(5,-1,p),r,p)
 Y=pow(5*pow(6,-1,p),r,p)
 m=mat(test(X,Y))
 for i,z in enumerate(samples[:5]):
    L=m[:15]
    v=(ct@z-G@(L@z))%p
    (a,b,c),R=traj([u,v,ones*0],r)
    assert not np.any(a) and not np.any(b)
    w=-G@c%p
    f,J=traj([u,v,w],r)
    assert not np.any(f)
    assert np.all((J[0]-m[:15])%p==0)
    assert np.all((J[1]-m[15+i*30:30+i*30])%p==0)
    assert np.all((J[2]-c[:,None]-m[30+i*30:45+i*30])%p==0)
 print('OK',r)
