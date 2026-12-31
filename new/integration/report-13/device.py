"""Independent floating reconstruction of each certificate in the charged slots."""
import json,sys
from pathlib import Path
import numpy as np
from fancontact import *
def device():
    X=np.array([int(v)/10**76 for v in json.loads(Path('certificates/'+kind+'-contact.json').read_text())])
    P,M,B,W,C,A=evaluate(X,np,True)
    def square(H):
        s,U=np.linalg.eigh(H)
        return (U*np.sqrt(s))@U.T
    L=square(A);U=square(B);K=np.linalg.solve(L,C)@np.linalg.inv(U)
    assert np.linalg.norm(K@K.T-np.eye(a))<1e-12
    mask=[0]
    for i,(v,j) in enumerate(edges):
        assert len(mask)==j
        mask.append(mask[v]^(1<<i))
    signs=np.array([mask[v] for v in h+g])
    O=np.block([[np.zeros((a,a)),K],[K.T,np.zeros((b,b))]])
    parity=np.array([[1-2*((word&x).bit_count()%2) for x in signs] for word in range(2**n)])
    pack=[]
    for i,(s,d) in enumerate(edges):
        x=L@R[i];y=U@T[i]
        assert abs(np.linalg.norm(x)-np.linalg.norm(y))<1e-11
        psi=np.r_[x/np.linalg.norm(x),y/np.linalg.norm(y)]/np.sqrt(2)
        for bit in range(2):
            st=parity*(psi*np.r_[np.ones(a),np.full(b,1-2*bit)])
            ans=np.sum((st@O)*st,axis=1)
            truth=X[0]*(1-2*(bit^((np.arange(2**n)>>i)&1)))
            assert np.max(np.abs(ans-truth))<1e-12
        pack.append(dict(key='ABCDEFG'[s]+('ABCDEFG'[d] if d<=len(par) else str(i-len(par)+1)),psi=np.round(psi,13).tolist()))
    data=dict(slots=h+g,A=a,edges=edges,masks=signs.tolist(),K=np.round(K,13).tolist(),cases=pack)
    text=json.dumps(data,indent=1)+'\n'
    path=Path('certificates/'+kind+'-matrix.json')
    if '--write' in sys.argv:path.write_text(text)
    assert path.read_text()==text
    print(kind,'signed checks',n*2**(n+1),'tolerance 1e-12, paid slots',len(signs),flush=True)
if __name__=='__main__':device()
