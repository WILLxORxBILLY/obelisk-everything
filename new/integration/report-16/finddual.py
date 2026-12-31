"""Optional dual search. The archived certificates are checked without this solver."""
from cones import *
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
def run(price):
    rows=[]
    def rec(a,b,depth):
        row,v,val=find(price,a,b)
        if v<0:
            rows.append(row);return
        if depth>=11:
            print('not certified',float(a),float(b),float(v),val,len(rows),flush=True)
            raise ValueError()
        c=(a+b)/2
        rec(a,c,depth+1);rec(c,b,depth+1)
    for a,b in [(F(9,11),F(1)),(F(1),price-F(9,11))]:rec(a,b,0)
    Path('certificates/dual.json.gz').write_bytes(gzip.compress(json.dumps(dict(price=str(price),rows=rows),separators=(',',':')).encode(),mtime=0))
    audit()
if __name__=='__main__':
    if len(sys.argv)>2:
        for a in [.91,.92,.93,.94,.89]:
            r,v,c=find(F(sys.argv[1]),F(a),F(a+.0001))
            print(round(a,3),round(float(v),7),c,flush=True)
    else:run(F(sys.argv[1]))
