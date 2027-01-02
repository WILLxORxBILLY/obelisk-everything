"""Parse generated equations and compare every edge and non-pivot face at one
fixed evaluation per system. Modular equality checks code, never feasibility."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import compile4 as c
from contextlib import redirect_stdout
import io,random
P=1000003
def read(path):
 env={};tests=[]
 rng=random.Random(177)
 def val(x):
    if x in env:return env[x]
    return int(x)
 def ev(l):
    a=[]
    for x in l:
        if x!=')':a.append(x);continue
        z=[]
        while a[-1]!='(':z.append(a.pop())
        a.pop();op=z.pop();u=[v if type(v)==int else val(v) for v in z[::-1]]
        if op=='+':v=sum(u)
        elif op=='*':v=u[0]*u[1]
        elif op=='-':v=-u[0]
        else:assert op=='=';v=u[0]-u[1]
        a.append(v%P)
    assert len(a)==1
    return a[0] if type(a[0])==int else val(a[0])
 for line in path.open():
    words=line.strip()[1:-1].replace('(',' ( ').replace(')',' ) ').split()
    op=words[0]
    if op=='declare-const':env[words[1]]=rng.randrange(P)
    elif op=='define-fun':
        assert words[2:5]==['(',')','Real']
        env[words[1]]=ev(words[5:])
    elif op=='assert':tests.append(ev(words[1:]))
    else:assert op in ('check-sat','set-logic')
 assert any(tests)
 return env,tests
def check(path,z,A,i,j,q,a,b,symp=False):
 env,tests=read(path)
 orig=c.export
 def run():
    # Instrument only for the names of gates at assigned edges.
    got={}
    def trace(frame,event,arg):
        if frame.f_code is orig.__code__ and event=='return':got.update(frame.f_locals['M'])
    sys.setprofile(trace)
    try:orig(z,A,i,j,q,a,b,lambda _:None,symp=symp)
    finally:sys.setprofile(None)
    return got
 refs=run()
 def decode(x):
    if type(x)==int:return x%P
    if x.startswith('(- '):return -decode(x[3:-1])%P
    return env[x] if x in env else int(x)%P
 mat={k:c.matrix(lambda i,j:decode(u[i][j]))for k,u in refs.items()}
 def flip(x):return c.matrix(lambda i,j:-x[i][j]%P)
 def mm(x,y):return c.matrix(lambda i,j:sum(x[i][k]*y[k][j]for k in c.r)%P)
 def prod(w):
    v=c.one4
    for h in w:v=mm(v,mat[h])
    return v
 if symp:
    basis=c.basis(a,b)
    J=next(basis[0,h] for h in c.r if c.mul(basis[0,h],basis[0,h])==c.neg(c.one4))
 for e in z['seeds']:
    if symp:
        trans=c.matrix(lambda i,j:mat[e+1][j][i])
        assert mm(trans,J)==mm(J,mat[-e-1])
        continue
    v=mm(mat[e+1],mat[-e-1])
    assert v[0][0] and v==c.matrix(lambda i,j:v[0][0] if i==j else 0)
 used=set()
 for k,n in enumerate(z['depth']):
    if n<=0:continue
    idx=z['recipe'][k];used.add(idx);f=z['faces'][idx]
    pos=next(t for t,u in enumerate(f)if abs(u)==k+1)
    rest=f[pos+1:]+f[:pos]
    assert mat[-f[pos]]==flip(prod(rest))
    assert mat[f[pos]]==flip(prod([-h for h in rest[::-1]]))
 r=[]
 for h,f in enumerate(z['faces']):
    if h not in used:
        x=prod(f[:2]);y=prod([-f[3],-f[2]])
        r.extend((u+v)%P for l,m in zip(x,y)for u,v in zip(l,m))
 # Equal symbolic entries can be dropped by the exporter. At this assignment
 # all remaining scalar outputs are tested as a suffix, omitting zeros.
 want=[x for x in r if x];got=[x for x in tests if x]
 assert got[-len(want):]==want
 print(path.stem,len(mat),len(used),len(r),len(want))
if __name__=='__main__':
 folder=Path(sys.argv[1]).resolve()
 with redirect_stdout(io.StringIO()):
    z,A,W,i,j=c.station()
 s=c.json.load(open('../19/loops.json'))[1]
 symp=sys.argv[2:]==['--alternating']
 for q,a,b in [(0,x,y)for x,y in c.itertools.product([1,-1],repeat=2)]+([] if symp else [(1,1,1)]):
    name='q1' if q else 'q0'+''.join('P' if x>0 else 'N' for x in (a,b))
    if symp:name='sp'+name[2:]
    check(folder/(name+'.smt2'),s if q else z,A,i,j,q,a,b,symp)
