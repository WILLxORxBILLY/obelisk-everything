"""Independent high block certificate from unprojected v6 links."""
from carry import H,np,here,json,decompose
from wedge import smith


def check():
    d = json.loads((here/'fold_data.json').read_text())
    n = d['n']
    h = H.Cone3D(n)
    assert list(map(list,h.sites)) == d['sites']
    idx = {s:i for i,s in enumerate(h.sites)}
    N = len(idx)
    C = np.zeros((N,N),dtype='int64')
    Y = np.zeros((n,N),dtype='int64')
    for (u,v),f in h.links.items():
        for i,j in [(u,v),(v,u)]:
            b = f/h.vol[i]
            C[idx[i],idx[j]] = b.numerator*pow(b.denominator,-1,128)%128
    C -= np.diag(C.sum(axis=1))
    for (_,i,j),k in idx.items():
        Y[i,k] = Y[j,k] = 2*i+1
    rows = []
    for t in range(n+1):
        Y = Y@C%128
        if t>=1:
            rows.append(Y[:-1])
    A = np.vstack(rows)
    J,_,_ = decompose(A%2)
    cols = np.flatnonzero(J.any(axis=1))
    assert len(cols)==n*(n-1)-n//2
    Z = np.column_stack([np.array(d['input_density'])[:,:-1],d['last_column_mod128']])
    M = np.column_stack((A[:,cols],A@Z))%128
    v = smith(M,128)
    assert v==[0]*len(cols)+[5]*7+[6]
    print('Direct restricted determinant', M.shape, 'valuation',sum(v))
    print('Ordinary unit columns',len(cols),'nonunit factors',v[len(cols):])


if __name__=='__main__':
    check()
