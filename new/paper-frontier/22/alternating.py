"""Canonical form and counts on the symplectic alternative of 22.4."""
from pathlib import Path
import sys,io
from contextlib import redirect_stdout
sys.path.insert(0,str(Path(__file__).resolve().parent))
from compile4 import *
def trans(m):return matrix(lambda i,j:m[j][i])
def check():
 with redirect_stdout(io.StringIO()):z,A0,W,ix,iy=station()
 for a,b in itertools.product([1,-1],repeat=2):
    m=basis(a,b)
    skew=[h for h in r if trans(m[0,h])==neg(m[0,h])]
    J=m[0,skew[0]];assert mul(J,J)==neg(one4)
    assert len(skew)==(3 if a==b==-1 else 1)
    for h in skew:
        for k in skew:
            if h!=k:assert mul(m[0,h],m[0,k])==neg(mul(m[0,k],m[0,h]))
    def star(x):return neg(mul(mul(J,trans(x)),J))
    assert all(star(x) in (x,neg(x)) for x in m.values())
    books=[]
    for l in [None,ix,iy]:
        def ok(p,h):
            if p==h==0:return False
            return l==None or p & (2 if l==ix else 1)
        books.append([sum(bool(ok(p,h)) and star(x)==(x if s==1 else neg(x))for (p,h),x in m.items()) for s in (1,-1)])
    count=16
    for k,t in enumerate(A0):
        if k in (ix,iy):continue
        v=[u for u in (ix,iy)if t in g[A0[u]]]
        assert len(v)<=1
        dim=books[0 if not v else 1 if v[0]==ix else 2]
        count+=max(dim) if len(g[t])>=47 else sum(dim)
    print('anchor signs',a,b,'skew labels',skew,'chosen',skew[0],'dimensions',books,'worst inputs',count)
if __name__=='__main__':check()

def emit_forms():
 import hashlib
 with redirect_stdout(io.StringIO()):z,A0,W,ix,iy=station()
 for a,b in itertools.product([1,-1],repeat=2):
    name='sp'+''.join('P' if x>0 else 'N' for x in (a,b))
    digest=hashlib.sha256()
    f=(Path(sys.argv[1]).resolve()/(name+'.smt2')).open('xb') if len(sys.argv)>1 else None
    def emit(line):
        raw=(line+'\n').encode();digest.update(raw)
        if f:f.write(raw)
    counts=export(z,A0,ix,iy,0,a,b,emit,symp=True)
    if f:f.close()
    print(name,counts,digest.hexdigest())
if __name__=='__main__':emit_forms()
