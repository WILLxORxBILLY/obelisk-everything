"""Sharp size of an initial segment for generic displacement span. No random inference."""
from displace import *
def instance(d):
    # Complexified GL and rank-one columns. Only existence of one specialization matters.
    code=1729+d
    def seq(k):
        nonlocal code
        out=[]
        for _ in range(k):
            code=(48271*code)%2147483647;out.append(code%p)
        return np.array(out,dtype=np.int64)
    gates={}
    for a in L:
        while True:
            g=seq(d*d).reshape(d,d)
            if len(piv(g))==d:break
        gates[a]=(g,inv(g))
    x=seq(135*d).reshape(135,d)
    y=seq(135*d).reshape(135,d)
    z=np.sum(x*y,1)%p
    for i in np.where(z==0)[0]:
        y[i]=0;y[i,np.flatnonzero(x[i])[0]]=1
    z=np.sum(x*y,1)%p
    y=y*np.array([pow(int(t),-1,p) for t in z])[:,None]%p
    w=x[:,:,None]*y[:,None,:]%p
    assert (np.trace(w,axis1=1,axis2=2)%p==1).all()
    assert len(pivots(w.reshape(n,-1)))==135
    num=(d*d-1+134)//135
    words=[(a,)for a in L]+[(a,b)for a in L for b in L if a!=b]
    blocks=[]
    for word in words[:num]:
        X=w;ix=np.arange(n)
        for a in word:
            g,h=gates[a];X=(g@X%p)@h%p;ix=per[a][ix]
        blocks.append((X-w[ix])%p)
    rows=pivots(np.concatenate(blocks).reshape(-1,d*d))
    ranks=[sum(i<n*k for i in rows) for k in range(1,num+1)]
    assert ranks==[min(n*k,d*d-1) for k in range(1,num+1)],(d,ranks)
    return ranks
if __name__=='__main__':
    table={d:instance(d) for d in range(13,50)}
    print('Generic rank certificates',len(table),'width 49',table[49])
    Path('data/generic.json').write_text(json.dumps(table)+'\n')
