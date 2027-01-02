"""Faster triple counts: hardware popcount (numpy bitwise_count), and a small key (w bits, overlaps 0..8) counted with bincount."""
import numpy as np, time
def classes(W):
    W=np.asarray(W,dtype=np.uint64); w=np.bitwise_count(W).astype(np.int64); wb=(w==8).astype(np.int64)
    O=np.bitwise_count(W[:,None]&W[None]).astype(np.int64); H=np.zeros(2*2*2*9*9*9*9,np.int64)
    base=(wb[None,:]*2+wb[:,None]*0)  # placeholder
    for i in range(len(W)):
        T=np.bitwise_count((W[i]&W)[:,None]&W[None]).astype(np.int64)
        k=((((((wb[i]*2+wb[:,None])*2+wb[None])*9+O[i][:,None])*9+O[i][None])*9+O)*9+T)
        H+=np.bincount(k.ravel(),minlength=len(H))
    out={}
    for key in np.nonzero(H)[0].tolist():
        k=key; t=k%9; k//=9; o23=k%9; k//=9; o13=k%9; k//=9; o12=k%9; k//=9; b3=k%2; k//=2; b2=k%2; b1=k//2
        out[(4+4*b1,4+4*b2,4+4*b3,o12,o13,o23,t)]=int(H[key])
    return out
if __name__=='__main__':
    import json; from gf import words, triple_classes
    M=json.load(open('match48.json')); W=words(M['d6^4 e7^2'],48)
    t0=time.time(); a=classes(W); t1=time.time(); b=triple_classes(W); t2=time.time()
    print('fast %.1f s, old %.1f s, same: %s'%(t1-t0,t2-t1,a==b))
