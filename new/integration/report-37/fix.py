from probe import *
from audit import psd
from fractions import Fraction
from math import lcm
def fact(B,tag):
    order=np.load(m+'place.npy')
    new=tag.startswith('new')
    name=tag[3:]if new else tag
    z=json.load(open(('certificates/' if new else 'inputs/baseline/')+name+'.json'))
    U=B[order]
    j=np.flatnonzero(np.diff(U.indptr)==1)
    ix,v=np.unique(U.indices[U.indptr[j]],return_index=True)
    x=[Fraction(z[h],int(U.data[U.indptr[h]]))for h in j[v]]
    assert (ix==np.arange(len(x))).all()
    D=lcm(*(f.denominator for f in x))
    return np.array([int(f*D)for f in x],dtype=object)
def mat(K,n,a):
    b=K.tocoo();y=np.zeros(n*n,dtype=object)
    np.add.at(y,b.row,a[b.col]*b.data.astype(object))
    return y.reshape(n,n)
