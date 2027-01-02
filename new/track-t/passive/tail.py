"""Full-history Smith tail on odd sizes. Independent comparison at three readings."""
from residual import make, np, val
from wedge import slow,smith
from impulse import wanted

def witness(n):
    from slowbasis import advanced
    S,T=advanced(n)
    for k in range(8,n,8):
        z=np.zeros(n,dtype='int64')
        u=list(map(int,{1:"21311000",3:"20033310",5:"03111002",7:"00011312"}[n%8]))
        z[k-4:k+4]=u[:len(z[k-4:k+4])]
        y=np.zeros_like(z)
        y[[k-1,k-5 if n%8<4 else k+3]]=2
        assert not np.any((S[:,n:]@z-S[:,:n]@y)%4)
        assert not np.any((T[:,n:]@z-T[:,:n]@y)%4)
        target=np.zeros((n-1)//8,dtype='int64')
        target[k//8-1]=2
        assert np.array_equal(np.diff(S[:,n:]@z)[7::8]%4,target)

def check(n):
    s=n.bit_length()-1
    b=max(1, ((n-1)&-(n-1)).bit_length()-2)
    q=s+9
    L,B,D,U,v,_=make(n,q)
    cuts=np.vstack([np.diff(B,axis=0),B[-1:]])
    values=[val(z) for z in cuts@v]
    assert min(values[:-1])>=b
    assert not np.any((cuts@U)[:-1]%2)
    e=[(k&-k).bit_length()-1 for k in range(1,n+1)]
    S,G=slow(n,q+1)
    m=2**q
    hot=int(np.flatnonzero(wanted(n))[0])
    A=np.vstack([S,(S@G%m)[:-1],(S[hot:hot+1]@G%m)@G%m])
    vs=smith(A,m)
    assert len(vs)==2*n and s+4<=max(vs)<=s+6
    for j in range(6,q):
        box=[max(0,4+r-j) for r in e]
        extra=max([0,6+b-j]+[6+b+r-u-j-t for r,u,t in zip(e,values,box)])
        assert sum(box)+extra==sum(max(0,t-j) for t in vs),(n,j,vs,extra)
    return [t for t in vs if t>=6]

if __name__=='__main__':
    for n in range(9,115,2):witness(n)
    from wedge import here,json
    data={}
    for n in list(range(9,42,2))+[49,65,81,97,129]:
        data[n]=check(n)
        print(n,data[n],flush=True)
    (here/'tail.json').write_text(json.dumps(data,indent=1)+'\n')
