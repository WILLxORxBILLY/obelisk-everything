from solver import *
from pathlib import Path
def build(q,r,w,B,base):
    F=groups(q,r,w)
    H=pivots(q,r,w,B)
    meta=[]
    A=np.arange(labels.size).reshape(labels.shape)
    for b in atoms(F):
        k=b[0]
        if k not in H:continue
        t=block(A,b)[np.ix_(H[k],H[k])]
        meta.append((k,len(t),t.ravel()))
    indices=np.concatenate([i for k,l,i in meta])
    M=np.empty((B.shape[1],len(indices)))
    a=time.time()
    for j,z in enumerate(B.T):
        M[j]=raw(F,z[labels]).ravel()[indices]
        if (j+1)%50==0:print('build',q,r,w,j+1,round(time.time()-a,2),flush=True)
    blk={};i=0
    for k,l,t in meta:
        d=M[:,i:i+l*l].T.reshape(l,l,-1)
        i+=l*l
        if d.any():blk[str(w)+k]=d
    np.savez(base+'-%d'%w,**blk)
if __name__=='__main__':
    q,r,w=map(int,sys.argv[1:4]);base=os.environ['M']+'/f%d-%d'%(q,r)
    args=() if 'raw' in sys.argv else (q,r,q*r==128,q==r)
    B=basis(equations(*args))
    if 'raw' in sys.argv:base+='R'
    print(base,w,B.shape)
    build(q,r,w,B.astype(float),base)
