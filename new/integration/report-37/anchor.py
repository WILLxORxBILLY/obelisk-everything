from fix import *
def anchor(s):
    y=canon('dddd')
    [(K,h)]=list(addr(s,Lmaps(s)('dddd'),y,y))
    B,_=table(0)
    ix=np.unique(K)
    good=np.zeros(s.size,bool)
    good[ix]=np.diff(B[ix,502:].indptr)==0
    u=np.flatnonzero(good[K.diagonal()])
    A=K[np.ix_(u,u)]
    print(y.shape,len(u),np.sum(~good[A]))
    assert good[A].all()
    assert all(row in y[:,u].T.tolist() for row in json.load(open("certificates/fifth.json"))["rows"])
    L,_=table(1)
    H=L[A.ravel()]
    assert not H[:,300:].nnz
    for tag in ['32-8','new32-8']:
        G=mat(H,len(u),fact(L,tag))
        k=psd(G);print(tag,len(u),k)
        assert k==(40 if tag.startswith("new")else 44) and len(u)==459
    return y[:,u].T
if __name__=='__main__':anchor(Register(5))
