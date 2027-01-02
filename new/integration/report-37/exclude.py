"""Exact proof from an integer bank of nonnegative rays."""
from audit import *
def export(q,r):
    from search import problem,scale
    folder=os.environ['M']+'/'
    sol=np.load(folder+'sol%d-%d%s.npz'%(q,r,"" if r==8 else "R"))
    B,_,norm,gen=problem(q,r,(""if r==8 else "R"))
    W={k:scale(d/norm)[1]for k,d in gen()}
    i=0;out=[];P={}
    for node in sol['nodes']:
        w=int(node[0]);T=W[node]
        if w not in P:P[w]=pivots(q,r,w,B)
        a=T@sol['y'][i:i+len(T)]
        i+=len(T)
        v=[int(round(float(x)*10**18)) for x in a]
        if any(v):out.append([str(node),list(map(int,P[w][node[1:]])),v])
    assert i==len(sol['y'])
    Path('certificates/cut-%d-%d.json'%(q,r)).write_text(json.dumps(out,separators=(',',':'))+'\n')
def contract(q,r,w,terms):
    F=groups(q,r,w)
    M=[np.concatenate([v.reshape(len(v)**2,-1)for v in f.values()]).T for f in F]
    A=np.arange(labels.size).reshape(labels.shape)
    ix={str(w)+b[0]:block(A,b) for b in atoms(F)}
    coeff={}
    bound=0
    for key,indices,v in terms:
        if int(key[0])!=w:continue
        assert len(indices)==len(v) and all(type(j)==int and 0<=j<len(ix[key]) for j in indices)
        assert all(type(j)==int for j in v)
        bound+=sum(map(abs,v))**2
        addr=ix[key][np.ix_(indices,indices)]
        for j,a in enumerate(v):
            for k,b in enumerate(v):
                h=addr[j,k]
                coeff[h]=coeff.get(h,0)+a*b
    pr=2**31
    for m in M:
        bound*=int(abs(m).sum(axis=0).max())
        assert pr*int(abs(m).sum(axis=1).max())<2**53
    assert pr*int(np.bincount(labels.ravel()).max())<2**53
    t=1
    result=np.zeros(N,dtype=object)
    indices=np.array(list(coeff),dtype=np.int64)
    while t<=2*bound:
        pr=int(sy.prevprime(pr))
        y=np.zeros(labels.shape)
        y.flat[indices]=[v%pr for v in coeff.values()]
        for m in M:
            y=(y.reshape(len(m),-1).T@m.astype(float).T).reshape(y.shape[1:]+(len(m),))
            y=np.ascontiguousarray(y%pr)
        a=np.bincount(labels.ravel(),weights=y.ravel()).astype(np.int64)%pr
        result+=((((a-(result%pr).astype(np.int64))%pr)*pow(t,-1,pr))%pr).astype(object)*t
        t*=pr
    result[result>t//2]-=t
    return result
def verify(q,r,emit=False):
    rows=equations(32,8,True) if r==8 else equations()
    B=basis(rows)
    _,L=eliminate(rows)
    terms=json.loads(Path('certificates/cut-%d-%d.json'%(q,r)).read_text())
    assert all(s[0]in '012'for s,_,_ in terms)
    c=sum(contract(q,r,w,terms)for w in range(3))
    from split import components
    U=components()
    A=2*(B[U[5,5]].astype(object)-B[U[7,5]])
    if q==32:
        from split import first
        A=B[unit].astype(object)-256*B[first()[0]].astype(object)
    b=c@B.astype(object)
    p=np.flatnonzero(B[unit]); assert len(p)==1
    p=int(p[0])
    j=max((i for i in range(len(b))if i!=p),key=lambda i:abs(A[i]))
    price=F(b[j],A[j])
    b=b-price*A
    cost=b[p]/int(B[unit,p])
    rest=sum(abs(b[j]/int(B[i,j]))for j,i in enumerate(L)if j!=p)
    print('cut',q,r,len(terms),len(set(k for k,_,_ in terms)),len(c.nonzero()[0]),'cost',cost,'rest',rest,'ratio',float(rest/abs(cost)),price,float((-cost-rest)/price))
    assert price>0 and cost+rest<0
    margin={(32,9):F(2844,10000),(32,8):F(3968,10000),(32,28):F(11830,100000),(26,20):F(27,5000)**2}[(q,r)]
    assert -cost-rest>price*margin
    target=Path('data/proof-%d-%d.json'%(q,r))
    expected=json.dumps(dict(q=q,r=r,terms=len(terms),blocks=len(set(k for k,_,_ in terms)),cost=str(cost),price=str(price),tail=str(rest),row=list(c)))+'\n'
    if emit:target.write_text(expected)
    assert target.read_text()==expected
if __name__=='__main__':
    q,r=map(int,sys.argv[1:3])
    if os.getenv('ROUND'):export(q,r)
    verify(q,r,os.getenv('WRITE'))
