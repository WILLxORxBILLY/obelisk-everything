from audit import *
from split import components,first
from math import lcm
def join():
    B=basis(equations(32,8,True,False))
    pivot=int(np.flatnonzero(B[unit])[0])
    B=B[:,[j for j in range(B.shape[1]) if j!=pivot]+[pivot]]
    v=np.load(os.environ['M']+'/guess.npy')/np.linalg.norm(B,axis=0)
    v=v/(B[unit]@v)
    d=10**22
    v=[F(int(round(x*d)),d)for x in v]
    v[-1]=F(1,int(B[unit,-1]))
    v=np.array(v,dtype=object)
    t=first();a=B[t].astype(object)@v
    P=B[np.r_[unit,t,components().ravel()]].astype(object)
    y=np.r_[1,a,np.outer(a,a).ravel()]
    h=sy.Matrix(np.column_stack((P,y-P@v)).tolist())
    R,ii=h.rref()
    print(ii)
    for k,i in enumerate(ii):v[i]+=F(R[k,-1])
    assert np.array_equal(P@v,y)
    v*=lcm(*(x.denominator for x in v))
    z=B.astype(object)@np.array(list(map(int,v)),dtype=object)
    Path('certificates/32-8.json').write_text(json.dumps(list(z))+'\n')
if __name__=='__main__':
    join()
    audit(32,8,emit=True)
