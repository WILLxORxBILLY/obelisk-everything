import sys, math, time; sys.dont_write_bytecode=True
import numpy as np
rng=np.random.default_rng(342)
def told(u,v):
    """two gaps in units of their own root mean square; told u + 2 v = t. mean of u / t near 0.5, 1, 2 times the usual size of t (least squares: 0.2), and the fourth moment (3 for a bell curve)"""
    t=u+2*v; z=np.abs(t)/math.sqrt(5); o=[]
    for a in (.5,1,2): w=np.abs(z-a)<.15*a; o.append(round(float((u[w]*np.sign(t[w])).sum()/np.abs(t[w]).sum()),3) if w.sum()>50 else None)
    return o,'fourth moment',round(float((np.concatenate([u,v])**4).mean()/(np.concatenate([u,v])**2).mean()**2),2)
def model(m,kind,p=1.,n=40000):
    """m things for each place. same: neighbouring links meet in the same thing (a trace). any: any copy of each link (Ellis's first way), with as many signs"""
    out=[]
    for _ in range(0,2*n,2000):
        if kind=='same': A=[rng.choice([-1.,1.],size=(2000,m,m))*(rng.random((2000,m,m))<p) for _ in range(4)]; out.append(np.einsum('nij,nji->n',A[0]@A[1],A[2]@A[3]))
        else: out.append(np.prod([rng.choice([-1.,1.],size=(2000,m*m)).sum(1) for _ in range(4)],0))
    g=np.concatenate(out); g=g/math.sqrt((g**2).mean()); return told(g[:len(g)//2],g[len(g)//2:2*(len(g)//2)])
t0=time.time()
for m in (1,2,3,5,8,12): print('things for each place',m,'; rings',m**4,'; links meet in the same thing:',*model(m,'same'),'; any copy, as many signs:',*model(m,'any'),round(time.time()-t0,1),flush=True)
for m,k in ((8,2),(16,2),(16,4),(24,3)): print('thin: things',m,'links for each thing and neighbour',k,*model(m,'same',k/m,20000),round(time.time()-t0,1),flush=True)
