from reader import *
from sieve import piv
def upper(M,r):
    k=len(M)
    if r==k:return
    Z=np.hstack([M%1009,np.eye(k,dtype=int)])
    dep=[]
    for i in range(k):
        v=np.flatnonzero(Z[i,:k])
        if len(v):
            j=v[0]
            Z[i]=Z[i]*pow(int(Z[i,j]),-1,1009)%1009
            Z[i+1:]=(Z[i+1:]-Z[i+1:,j,None]*Z[i])%1009
        else:
            y=Z[i,k:]
            y=min(((y*t+504)%1009-504 for t in range(1,505)),key=lambda x:max(abs(x)))
            assert y[i]!=0 and not (M@y).any()
            dep.append(y)
    assert len(dep)+r==k
def run():
    K,_=build()
    v=[K];s={K.tobytes()};counts=[]
    for j in range(6):
        for y in v[:]:
            for a in per.values():
                m=y[np.ix_(a,a)]
                if m.tobytes()not in s:s.add(m.tobytes());v.append(m)
        counts.append(len(v))
    A=np.stack([m.ravel()for m in v]).astype(np.float64)
    assert abs(A).max()<=96
    G=(A@A.T).astype(int)
    stats=[]
    for k in counts:
        M=G[:k,:k]
        r=len(piv(M))
        S=M[1:,1:]-M[:1,1:]-M[1:,:1]+M[0,0]
        upper(M,r)
        stats.append((k,r,len(piv(S))))
    print(stats)
    Path('data/growth.json').write_text(json.dumps(stats)+'\n')
if __name__=='__main__':run()
