"""Optional dual search. The archived certificates are checked without this solver."""
from moments import *
import numpy as np, scipy.sparse as sp,clarabel
def find(price,a,b):
    g,blocks=system(price,a,b)
    rows=[];rhs=[];ii=[];jj=[];vv=[];ids={}
    def put(r,w=1,diag=True):
        j=len(rhs);rhs.append(float(r.get(ONE,0))*w)
        for k,x in r.items():
            if k:
                ii.append(j);jj.append(ids.setdefault(k,len(ids)+1));vv.append(-w*float(x))
        if diag:ii.append(j);jj.append(0);vv.append(1.)
    cones=[clarabel.NonnegativeConeT(len(g))]
    for row in g:put(row)
    for L in blocks:
        cones.append(clarabel.PSDTriangleConeT(len(L)))
        for j in range(len(L)):
            for i in range(j+1):put(L[i][j],1 if i==j else 2**.5,i==j)
    n=1+len(ids)
    st=clarabel.DefaultSettings();st.verbose=False;st.max_threads=1
    M=sp.csc_matrix((vv,(ii,jj)),shape=(len(rhs),n))
    q=np.zeros(n);q[0]=-1
    res=clarabel.DefaultSolver(sp.csc_matrix((n,n)),q,M,np.array(rhs),cones,st).solve()
    z=res.z;weights=[max(0,round(h*S)) for h in z[:len(g)]]
    cur=len(g);roots=[]
    for L in blocks:
        Z=np.zeros((len(L),len(L)))
        for j in range(len(L)):
            for i in range(j+1):
                Z[i,j]=Z[j,i]=z[cur]/(1 if i==j else 2**.5);cur+=1
        y,V=np.linalg.eigh(Z)
        roots.append(np.rint(S*V*np.sqrt(np.maximum(0,y))).astype(int).tolist())
    row=[str(a),str(b),weights,roots]
    return row,verify(price,row),res.obj_val
if __name__=='__main__':
    from finddual import find as coarse
    p=F(174,64)
    a=[F(i,1000) for i in [840,*range(860,1000,10),999]]
    nodes=[find(p,x,x)[0] for x in a]
    bounds0=[F(9,11),a[0],a[-1],F(1),p-F(9,11)]
    def spine(x,y):
        row,v,_=coarse(p,x,y)
        if v<0:return [row]
        assert y-x>F(1,2**16)
        return spine(x,(x+y)/2)+spine((x+y)/2,y)
    body=dict(low=spine(*bounds0[:2]),nodes=nodes,high=spine(*bounds0[2:4])+spine(*bounds0[3:]))
    Path('certificates/clock.json.gz').write_bytes(gzip.compress(json.dumps(body,separators=(',',':')).encode(),mtime=0))
    audit()
