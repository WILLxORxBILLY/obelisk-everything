"""Positive 50-dimensional realization with nonstationary blind displacement."""
from chart import *
from fractions import Fraction as F
def build():
    X=np.arange(n*n).reshape(n,n)
    for _ in range(32):
        X=np.minimum.reduce([X]+[X[np.ix_(per[a],per[a])]for a in L if a not in (32,64)])
    H=R@(X==137)@R
    V=516*np.eye(n,dtype=int)-1-3*C
    K=189*4320*H-(R*(V@H.diagonal())[None,:])@R
    assert K.any()
    K//=np.gcd.reduce(K.ravel())
    assert (K.T==K).all() and not K.diagonal().any() and (R@K==108*K).all()
    assert all((K[np.ix_(per[a],per[a])]==K).all()for a in L if a not in (32,64))
    W=np.stack([x.ravel()for x in [K]+[K[np.ix_(per[a],per[a])]for a in (32,64)]])
    def det(A):return sum(int(A[0,i])*(int(A[1,(i+1)%3])*int(A[2,(i+2)%3])-int(A[1,(i+2)%3])*int(A[2,(i+1)%3]))for i in range(3))
    assert abs(K).max()<100000 and det(W@W.T)>0
    assert all(not np.array_equal(R[0],R[0,v])for i,v in per.items()if i in (32,64))
    return K,V
def run():
    K,V=build()
    change=40*K[np.ix_(per[32],per[32])]+5*K
    assert int((change*change).sum())==(69120*35//32)**2
    # H/43200000 is the initial internal experiment. Z/(5*189*9999) inverts it.
    H=9999*R**2+32
    Z=50000*V-7
    den=5*189*9999
    assert (H@Z==(43200000*den)*np.eye(n,dtype=int)).all()
    B0=np.array([[1,1],[104,119],[120,105]])
    a=B0[:,(signs[1]+1)//2];z=a@Z
    assert (z.sum(0)==225*den).all()
    margins=[]
    for i in range(3):
        lb=F(4*int(z[i].min()),250*225*den)+F(int(Z.min())*int(a[i].max())*135,5*50*225*den)
        assert lb>0
        margins.append(str(lb))
    table=3*(a.sum(1)//135)[:,None]+40*(B0-(a.sum(1)//135)[:,None])
    assert table.min()>0 and (table.sum(0)==675).all()
    for j in range(3):
        second=B0[j,(signs[O]+1)//2]
        assert (table[j,(signs[O]+1)//2]@(4*32+R**2)==5*4320*3*second).all()
    norm=int(abs(K).sum(0).max())
    assert not (Z==V).all()
    print("Rank 2 and 3 continuing devices, private matrix scale",norm,"branch floors",margins)
    Path('data/reader.json').write_text(json.dumps(dict(scale=norm,K=K.tolist(),floors=margins,second=table.tolist()),separators=(',',':'))+'\n')
if __name__=='__main__':run()
