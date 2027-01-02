# makeall48.py -- all that can be made, a start of places in three directions without end: things of depth n drawn nearly evenly (both makers from depth n-1, from a pool). Count of start things and size from the own middle.
import numpy as np, sys
rng=np.random.default_rng(int(sys.argv[1])); K=int(sys.argv[2]); W=int(sys.argv[3]) if len(sys.argv)>3 else 1   # W=1: each (u, v, shift) alike; 0: each pair (u, v) alike, then a shift by lot
S=1<<10; enc=lambda a:((a[...,0]+512)<<20)|((a[...,1]+512)<<10)|(a[...,2]+512)
D6=np.array([(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)])
def odd(a):
    u,c=np.unique(enc(a),return_counts=True); u=u[c&1==1]; return np.stack([(u>>20)-512,((u>>10)&1023)-512,(u&1023)-512],-1)
def uni(a): u=np.unique(enc(a)); return np.stack([(u>>20)-512,((u>>10)&1023)-512,(u&1023)-512],-1)
pool=[(np.zeros((1,3),int),np.zeros((1,3),int))]*K; last=None
for n in range(1,8):
    new=[]; top=0; cand=[]
    while len(new)<K:
        u,v=pool[rng.integers(K)],pool[rng.integers(K)]
        I=odd((u[0][:,None]+D6[None]).reshape(-1,3)); T=odd((I[:,None]-v[0][None]).reshape(-1,3)) if len(I) else I      # shifts of v at which the two are other
        if not len(T): continue
        if W:
            if len(T)>top: top=len(T)*1.1; 
            if rng.random()>len(T)/top: continue
        t=T[rng.integers(len(T))]; new.append((odd(np.concatenate([u[0],v[0]+t])),uni(np.concatenate([u[1],v[1]+t]))))
    pool=new; c=np.mean([len(p) for _,p in pool]); g=np.mean([np.sqrt(p.var(0).sum()) for _,p in pool])
    print(f'depth {n} | start things {c:6.1f} | size from own middle {g:5.2f}'+(f' | D {np.log(c/last[0])/np.log(g/last[1]):.2f}' if last else ''),flush=True); last=(c,g)
