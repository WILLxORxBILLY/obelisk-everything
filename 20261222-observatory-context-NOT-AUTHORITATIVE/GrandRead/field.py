"""Independent reconstruction of the November reference, using QR coordinates."""
import json,numpy as np,math
from pathlib import Path
from downloads.primary import read,d
files={p.split('/')[-1]:h for h,p in d.items()if p.startswith('obelisk_reference_implementation.zip')}
a=np.array([math.pi*math.sqrt(2)*(2*z+1)/2304 for z in range(12) for _ in range(16)])
B=np.stack([np.sqrt(a)*[abs(z-Z)<=2 and (j-J+2)%16<5 for z in range(12)for j in range(16)] for Z in (1,4,7,10)for J in (0,3,5,8,11,13)],axis=1)
B/=np.linalg.norm(B,axis=0)
Q,F=np.linalg.qr(B)
K=B.T@B
assert np.linalg.matrix_rank(K)==24 and abs(sum(a)-np.pi*np.sqrt(2))<1e-12
I=np.eye(24)
m=np.zeros(24);C=I/.75
v=1+np.arange(24)%4/8
w=np.zeros(24);q=w.copy()
errors=np.zeros(4)
P=.75*I;M=m.copy();V=C.copy()
previous=json.loads(read(next(p for p in d.values()if p.endswith('obelisk_reference/validation_results.json'))))
expected=previous['sequential_assimilation']['event_records']
assert len(expected)==96
vs_archive=np.zeros(3)
observations=[];trail=[]
for t in range(96):
 i=(7*t+3*(t//24))%24
 f=F[:,i];g=C@f;r=v[i]+f@g
 prior=[abs(f@(M-m)),abs(f@V@f+v[i]-r)]
 y=.4*math.sin(.37*t)+.2*math.cos(.11*t)+.03*(t%5-2)
 e=expected[t]
 assert e['event']==t and e['cell']==i
 vs_archive=np.maximum(vs_archive,np.abs([y-e['new_observation'],f@m-e['pre_observation_mean'],r-e['pre_observation_variance']]))
 observations.append([i,y,float(v[i])])
 m+=g*((y-f@m)/r);C-=np.outer(g,g)/r
 w[i]+=1/v[i];q[i]+=y/v[i]
 P=.75*I+(F*w)@F.T;V=np.linalg.inv(P);M=V@(F@q)
 errors=np.maximum(errors,prior+[np.linalg.norm(m-M),np.linalg.norm(C-V)])
 trail.append((Q@m).tolist())
x=B@(.1*np.sin(np.arange(24)+.2));z=B.T@x;opt=Q@M
step=.9/np.linalg.eigvalsh(P)[-1]
limit=math.ceil(math.log(1e-12/np.linalg.norm(x-opt))/math.log(1-.75*step))
energy=[];checks=np.zeros(2);relax=[]
for i in range(limit+1):
 delta=x-opt
 energy.append(.5*(.75*(delta@delta)+w@((B.T@delta)**2)))
 checks=np.maximum(checks,[np.linalg.norm(z-B.T@x),np.linalg.norm(x-B@np.linalg.solve(K,z))])
 relax.append(x.tolist())
 if i<limit:
  x+=step*(B@(q-w*(B.T@x))-.75*x)
  z+=step*(K@(q-w*z)-.75*z)
assert max(errors)<1e-11 and max(checks)<1e-10 and max(np.diff(energy))<=1e-14 and np.linalg.norm(delta)<1e-10
assert max(vs_archive)<1e-12 and previous["reciprocal_loop"]["steps"]==limit
result=dict(archive_errors=vs_archive.tolist(),files=files,observations=observations,rank=24,errors=errors.tolist(),steps=limit,step=step,return_reconstruction=checks.tolist(),max_increase=max(0.,max(np.diff(energy))),final_error=np.linalg.norm(delta))
print({k:v for k,v in result.items()if k not in ('observations','files')})
Path('field.json').write_text(json.dumps(result,indent=1))
# Fixed orthonormal axes in area-tile coordinates, derived from the first three footprints.
def project(a):
 return [[float(xi)for xi in Q[:,:3].T@v]+[np.linalg.norm(v)]for v in map(np.asarray,a)]
Path('projection.json').write_text(json.dumps([project([np.zeros(192)]+trail),project(relax)],allow_nan=False))
