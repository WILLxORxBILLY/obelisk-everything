"""Exact product, fifth-copy and negative controls. Requires kernel.py replay."""
from wires import maps,addr,Lmaps
from product import *
from split import first,components
import flint
def separate():
    s=Register(5)
    proof=json.load(open('certificates/fifth.json'))
    v,Y=np.array(proof['v'],dtype=object),np.array(proof['rows']).T
    [(K,h)]=list(addr(s,Lmaps(s)('dddd'),Y,Y))
    assert h==1 and np.array_equal(K,K.T)
    B=sparse.load_npz(m+'B0.npz')[K.ravel()]
    assert not B[:,502:].nnz
    data={}
    for tag in ['26-20','28-24']:
        a=np.array(json.load(open(m+'fix'+tag+'.json')),dtype=object)
        G=np.zeros(len(v)**2,dtype=object)
        C=B.tocoo()
        np.add.at(G,C.row,C.data.astype(object)*a[C.col])
        G=G.reshape(len(v),-1)
        assert np.array_equal(G,G.T) and (G.diagonal()>0).all()
        cost=int(v@G@v)
        print('negative fifth Gram',tag,cost)
        assert cost<0 and v[0]**2*G[0,0]>0
        data[tag]=dict(gram=G.tolist(),cost=cost)
    return dict(**proof,indices=K.tolist(),pairmaps=[maps(1,2,k) for k in [True,False]],control=data)
def disjoint():
    U=components();t=first()
    out={}
    for tag in ['26-20','28-24','32-8','joined']:
        p='inputs/baseline/'+tag+'.json' if tag!='joined' else 'certificates/32-8.json'
        z=np.array(json.load(open(p)),dtype=object)
        C=z[unit]*z[U]-np.outer(z[t],z[t])
        assert np.array_equal(C,C.T)
        rank=flint.fmpz_mat(C.tolist()).rank()
        if tag=='joined':
            assert not C.any()
            assert flint.fmpz_mat(z[U].tolist()).rank()==1
        else:assert rank>1
        print('covariance',tag,rank)
        out[tag]=dict(rank=rank,unit=z[unit],singles=z[t].tolist(),joint=z[U].tolist(),cov=C.tolist())
    return out
if __name__=='__main__':
    import sys
    stats=run()
    assert list(stats.values())==[5308,1514,322,9334]
    for k,A in [('lift',stats),('fifth',separate()),('split',disjoint())]:
        path=Path('data/'+k+'.json');s=json.dumps(A)+'\n'
        if '--write'in sys.argv:path.write_text(s)
        assert path.read_text()==s
