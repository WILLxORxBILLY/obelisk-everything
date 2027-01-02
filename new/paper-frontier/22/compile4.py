"""Exact real feasibility export. No analytic cutoff or numerical solver."""
from pathlib import Path
import sys,itertools
sys.path.insert(0,str(Path(__file__).resolve().parent))
from station import *
from contextlib import redirect_stdout
import io,hashlib
r=range(4)
def matrix(f):return tuple(tuple(f(i,j)for j in r)for i in r)
one4=matrix(lambda i,j:int(i==j))
def sign(p,q,a,b):
 return (-1 if (p&2 and q&1) else 1)*(a if p&q&1 else 1)*(b if p&q&2 else 1)
def basis(a,b):
 def coeff(i,j,p,q):
    return sign(p,j,a,b)*sign(p^j,q,a,b) if p^j^q==i else 0
 return {(p,q):matrix(lambda i,j:coeff(i,j,p,q))for p in r for q in r}
def mul(x,y):return matrix(lambda i,j:sum(x[i][k]*y[k][j]for k in r))
def neg(x):return matrix(lambda i,j:-x[i][j])
def dot4(x,y):return sum(x[i][j]*y[i][j]for i in r for j in r)
def controls():
 for a,b in itertools.product([1,-1],repeat=2):
    m=basis(a,b);X=m[1,0];Y=m[2,0]
    assert mul(X,X)==(one4 if a==1 else neg(one4))
    assert mul(Y,Y)==(one4 if b==1 else neg(one4))
    for (p,q),u in m.items():
        for (h,k),v in m.items():
            assert dot4(u,v)==4*((p,q)==(h,k))
            e=m[p^h,q^k]
            assert mul(u,v)==(e if sign(p,h,a,b)*sign(k,q,a,b)==1 else neg(e))
        assert (mul(u,X)==neg(mul(X,u)))==bool(p&2)
        assert (mul(u,Y)==neg(mul(Y,u)))==bool(p&1)
        assert sum(u[i][i]for i in r)==4*(p==q==0)
 print('4 real anchor types, 1024 algebra products and orthogonality checks')
 # The complex unit-line pitfall in integer real/imaginary coordinates.
 x=(1,0,0);y=(1,1,1j)
 assert x!=y and sum(t*t for t in y)==sum(h*k for h,k in zip(x,y))==1 and y[1]
 print('independent complex unit lines at dot one')
def term(x):return '(- 1)' if x==-1 else str(x)
def add(l):
 t=[term(i)for i in l if i!=0]
 return 0 if not t else t[0] if len(t)==1 else '(+ '+' '.join(t)+')'
def rev(x):return -x if type(x)==int else '(- '+x+')'
def times(x,y):
 if x==0 or y==0:return 0
 if x==1:return y
 if y==1:return x
 if x==-1:return rev(y)
 if y==-1:return rev(x)
 return '(* '+term(x)+' '+term(y)+')'
def det(m,rows=tuple(r),cols=tuple(r)):
 if len(rows)==1:return m[rows[0]][cols[0]]
 return add(times(m[rows[0]][j],times((-1)**k,det(m,rows[1:],cols[:k]+cols[k+1:])))for k,j in enumerate(cols))
def omit(i):return tuple(h for h in r if h!=i)
def export(z,A,ix,iy,q,a,b,emit,symp=False):
 count=collections.Counter()
 emit('(set-logic QF_NRA)')
 def var():
    count['input']+=1;n='x'+str(count['input'])
    emit('(declare-const '+n+' Real)');return n
 def bind(x):
    if type(x)==int or x[0]!='(':return x
    count['gate']+=1;n='v'+str(count['gate'])
    emit('(define-fun '+n+' () Real '+x+')')
    return n
 def test(x,y):
    if x==y:return
    count['equal']+=1;emit('(assert (= '+term(x)+' '+term(y)+'))')
 def product(x,y):
    if x==one4:return y
    if y==one4:return x
    return matrix(lambda i,j:bind(add(times(x[i][k],y[k][j])for k in r)))
 def minus(m):return matrix(lambda i,j:rev(m[i][j]))
 def equal(x,y):
    for i,j in itertools.product(r,r):test(x[i][j],y[i][j])
 B0=basis(a,b)
 if symp:
    assert not q
    J=next(B0[0,h] for h in r if mul(B0[0,h],B0[0,h])==neg(one4))
 def first(k):
    if q:return matrix(lambda i,j:var())
    if k in (ix,iy):return B0[1 if k==ix else 2,0]
    def allowed(p,h):
        if k==61:return True
        return (p or h) and (p&2 or A[k] not in g[A[ix]]) and (p&1 or A[k] not in g[A[iy]])
    free=[(var(),u)for (p,h),u in B0.items()if allowed(p,h)]
    return matrix(lambda i,j:bind(add(times(v,u[i][j])for v,u in free)))
 M={}
 for i in z['tree']:M[i+1]=M[-1-i]=one4
 for k,e in enumerate(z['seeds']):
    u=first(k);d=bind(det(u));test(times(d,d),1)
    if symp:
        v=minus(product(product(J,matrix(lambda i,j:u[j][i])),J))
        equal(product(u,v),one4)
    else:
        v=matrix(lambda i,j:bind(times(d,times((-1)**(i+j),det(u,omit(j),omit(i))))))
    M[e+1]=u;M[-1-e]=v
    if not q and k<61:
        test(add(v[i][i]for i in r),0)
        if len(g[A[k]])>=47:
            sq=product(u,u)
            equal(sq,matrix(lambda i,j:sq[0][0] if i==j else 0))
 if not q:
    for k,l in C(range(61),2):
        if A[k] in g[A[l]]:
            u,v=(M[z['seeds'][h]+1]for h in (k,l))
            equal(product(u,v),minus(product(v,u)))
 assert count['input']==(1040 if q else 698)
 def word(w):
    m=one4
    for i in w:m=product(m,M[i])
    return m
 def inv(w):return [-i for i in w[::-1]]
 used=set()
 for k in sorted(range(len(z['depth'])),key=lambda h:z['depth'][h]):
    if z['depth'][k]<=0:continue
    j=z['recipe'][k];f=z['faces'][j]
    h,=[i for i,v in enumerate(f)if abs(v)==k+1]
    t=f[h+1:]+f[:h];assert j not in used
    M[f[h]]=minus(word(inv(t)));M[-f[h]]=minus(word(t))
    used.add(j)
 for j,f in enumerate(z['faces']):
    if j not in used:equal(word(f[:2]),minus(word(inv(f[2:]))))
 emit('(check-sat)')
 return dict(count)
def build(path=None):
 controls()
 with redirect_stdout(io.StringIO()):
    z,A,W,i,j=station()
    s=json.load(open('../19/loops.json'))[1]
    s1=schedule.run(1,s['tree'],s['seeds'],2)
    assert all(s1[x]==s[x] for x in ('depth','recipe','faces'))
 for q,a,b in [(0,x,y)for x,y in itertools.product([1,-1],repeat=2)]+[(1,1,1)]:
    name='q1' if q else 'q0'+''.join('P' if x>0 else 'N' for x in (a,b))
    file=(path/(name+'.smt2')).open('xb') if path else None
    digest=hashlib.sha256()
    def emit(line):
        raw=(line+'\n').encode();digest.update(raw)
        if file:file.write(raw)
    counts=export(s1 if q else z,A,i,j,q,a,b,emit)
    if file:file.close()
    print(name,counts,digest.hexdigest(),flush=True)
if __name__=='__main__':
 assert len(sys.argv)<=2
 build(Path(sys.argv[1]).resolve() if len(sys.argv)>1 else None)
