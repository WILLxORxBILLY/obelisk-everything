"""Prime witnesses for the forced part of an arbitrary physical pair effect."""
from solver import *
from itertools import product
p=1009
def modinverse(G):
    n=len(G)
    q=np.column_stack([G%p,np.eye(n,dtype=np.int64)])
    for j in range(n):
        k=j+np.flatnonzero(q[j:,j])[0]
        q[[k,j]]=q[[j,k]]
        q[j]=q[j]*pow(int(q[j,j]),-1,p)%p
        a=q[:,j].copy();a[j]=0
        q=(q-a[:,None]*q[j])%p
    assert (G@q[:,n:]%p==np.eye(n)).all()
    return q[:,n:]
# Eliminate in row panels of at most 32. Inputs, products, sums below 2^53.
def pivots(Y):
    z=np.ascontiguousarray(Y%p,dtype=np.float64)
    assert z.size<4000000
    j=0;lead=[]
    for a in range(0,len(z),32):
        t=min(a+32,len(z))
        for k in range(a,t):
            h=np.flatnonzero(z[k])
            if not len(h):continue
            i=int(h[0])
            z[[j,k]]=z[[k,j]]
            z[j]=z[j]*pow(int(z[j,i]),-1,p)%p
            z[j+1:t]=(z[j+1:t]-z[j+1:t,i,None]*z[j])%p
            z[:j]=(z[:j]-z[:j,i,None]*z[j])%p
            lead.append(i);j+=1
        if t<len(z):
            z[t:]=(z[t:]-z[t:,lead]@z[:j])%p
    assert len(set(lead))==j
    return lead
def invert():
    m,ids,meta,den=allrows()
    mult=np.array([[pow(int(t),-1,p)for t in row]for row in den])
    M=m*mult.repeat(1225,axis=1)%p
    A=(M@M.T)%p;T=4*R[ids]*pow(27,-1,p)%p
    z=(T.T@modinverse(A)%p)@M%p
    assert (M@z.T%p==T).all()
    assert not (d@z[:,:1225].T%p).any()
    assert not (signs[O]@z%p).any() and not (z.sum(0)%p).any()
    # The upper and lower triangle coordinates are disjoint.
    return z
def compress(m):
    a=m.reshape(-1,35,35)
    return a.reshape(-1,1225)
def tomography(Z,words):
    basis=pivots(R)
    assert len(basis)==50
    y=(Z[basis,:1225]+Z[basis,1225:]).reshape(-1,35,35)%p
    rank=[];v=[]
    for w in words:
        G=I
        for a in w:G=(gates[a]@G)%p
        v.extend(compress((G@y@G.T)%p))
    # Use a precompiled field of exact integer entries.
    Y=np.array(v,dtype=np.int64)
    return len(pivots(Y))
if __name__=='__main__':
    Z=invert()
    words=json.loads(Path("data/words.json").read_text())
    assert len(words)==23 and all(len(w)<=4 for w in words)
    rank=tomography(Z,words)
    print('prime',p,'input rank 50, 23 prefixes give',rank)
    assert rank==1105
    # Pull back one more legal positive prefix on the forced effect.
    m,_,_,den=allrows()
    a=m[0,:1225]*pow(int(den[0,0]),-1,p)+m[0,1225:]*pow(int(den[0,1]),-1,p)
    M=a.reshape(35,35)%p
    f=6
    trace=[f]
    for j in [64,32,4,2,1]:
        f=turn(j,f)
        trace.append(f)
        M=(gates[j]@M@gates[j])%p*pow(64,-1,p)%p
    actual=(Z[:,:1225]+Z[:,1225:])@M.ravel()%p
    wanted=4*R[E.index(f)]*pow(27,-1,p)%p
    assert E[0]==6 and f==96 and actual[0]==188 and wanted[0]==748
    print('Seventh turn. Pullback',trace,'forced residue',actual[0],'required',wanted[0])
