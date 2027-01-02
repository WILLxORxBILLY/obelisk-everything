import sys, math, time, textwrap; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q, BehindScan as H
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep330/BendScan.py').read(); i=src.index('def by_lot():'); j=src.index("    print('1. by lot",i); body=src[i:j]; exec(textwrap.dedent(body[body.index('\n')+1:]))
exec(open('tied.py').read().split('def model')[0].split("rng=np.random.default_rng(342)")[1]); t0=time.time(); I2=np.array([O[a]*O[b]>0 for a,b in pick])
ten=[(i,j,t) for (i,j),t in idm.items() if t<ends[4]]; ii=np.array([x[0] for x in ten]); jj=np.array([x[1] for x in ten]); tt=np.array([x[2] for x in ten])
for n in (12,13,14,15):
    s=[]; anyc=[]
    for _ in range(700):
        h=lot(n); w=h[tt].astype(float); Z=np.zeros((N2,N2)); np.add.at(Z,(ii,jj),w); np.add.at(Z,(jj,ii),-w)
        s.append([four(Z,np.nonzero(c)[0],sq) for c in I2])
    s=np.array(s); rms=np.sqrt((s**2).mean(0)); ok=rms>.5; u=s[:,ok]/rms[ok]; k=u.shape[1]; pr=[(a,b) for a in range(k) for b in range(k) if a!=b]; pr=[pr[q] for q in rng.choice(len(pr),size=min(400,len(pr)),replace=False)]
    a=np.concatenate([u[:,x] for x,_ in pr]); b=np.concatenate([u[:,y] for _,y in pr]); print('pasts at depth',n,'; links',k,'; mean square',round(float((s[:,ok]**2).mean()),1),*told(a,b),'; mean product of two bends',round(float((a*b).mean()),3),round(time.time()-t0,1),flush=True)
