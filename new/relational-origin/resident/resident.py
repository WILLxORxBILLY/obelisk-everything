"""Compile actual repeated three-turn echoes on the four positive rank-six populations."""
from slack import B,E,P,add,apply,close,cube,dot,mul,polar,product,solve,system,target
from pathlib import Path
import sys,os,json,hashlib,subprocess,tempfile

def save(name,t):
    f=Path(name)
    if '--write' in sys.argv:f.write_text(t)
    assert f.read_text()==t
def native(t):
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/'Test.obl';f.write_text(t)
        p=subprocess.run([os.environ['B'],'run',str(f)],text=True,capture_output=True)
    if p.returncode:raise ValueError(p.returncode,p.stderr[:500],p.stdout[:300])
    z=json.loads(p.stdout)['payload']
    assert z['input']['source_sha256']==hashlib.sha256(t.encode()).hexdigest()
    return z['result']['values']
def vec(x):return '['+','.join(map(str,x))+']'
def combine(it):
    A=list(it)
    if len(A)==1:return A[0]
    if not A:return 'zero'
    h=len(A)//2
    return 'other('+combine(A[:h])+','+combine(A[h:])+')'
def head(basis,comparison):
    return ['model Echo {',' port '+vec('v'+str(i) for i in basis),
        ' compare = '+vec(vec(comparison(i,j) for j in basis) for i in basis),'}',
        'zero = other(v1,v1)']
def profile(x,E=E):return combine('v'+str(i) for i in E if x&i)
def inv(B):
    return [next(j for j in range(1<<len(B)) if apply(B,j)==1<<k) for k in range(len(B))]
def read(z,name,items,B=B):
    z.append('case '+name+' = '+vec(items))
    for i,v in enumerate(inv(B)):
        z.append('read '+name+'b'+str(i)+' = compare('+profile(v,[1<<k for k in range(len(B))])+','+name+')')
def extract(t,name,n=6):
    return [add(v<<i for i,v in enumerate(row)) for row in zip(*(t[name+'b'+str(i)] for i in range(n)),strict=True)]
def emit(z,e):
    var='t'+str(len(z));z.append(var+' = '+e);return var
def diff(u,v):return f'other(turn({u},{v}),{v})'
def test():
    ds=[0,75,656,800]
    W=[solve(system(),target(cube(d)))[0] for d in ds]
    assert all(close(F)==P for F in W)
    z=head(sorted(set(E).union(*map(set,W))),polar)
    # Probe names are not a free test of which ports are elementary.
    X=emit(z,profile(apply(inv(B),17)));Y=emit(z,profile(apply(inv(B),2)))
    w=[emit(z,profile(t)) for t in inv(B)]
    first=[];second=[];raw=[]
    for F in W:
        slots=['v'+str(v) for v in F]
        def L(y):return emit(z,combine(diff(v,y) for v in slots))
        def probe(y):
            r=emit(z,combine(f'other(turn({v},turn({X},turn({v},{y}))),{y})' for v in slots))
            raw.append(r)
            # Even length. Subtract delta_X(Ly) and L(delta_X y).
            return emit(z,combine([r,diff(X,L(y)),L(diff(X,y))]))
        a=probe(Y);first.append(a)
        # Native product output drives the new through-signal, with no lookup or reload.
        nextY=emit(z,combine(diff(v,a) for v in w))
        second.append(probe(nextY))
    read(z,'unadjusted',raw);read(z,'first',first);read(z,'second',second)
    z+=['read constant = [0,0,0,0]','read counterfeit = [0,0,1,1]',
        'read mismatch = other(firstb5,secondb5)',
        'prove force(constant,0,other(mismatch,counterfeit),0)',
        'prove covers(mismatch,counterfeit)','refute covers(constant,counterfeit)',
        'prove force(mismatch,1,counterfeit,1)','prove force(mismatch,0,counterfeit,0)']
    t='\n'.join(z)+'\n';save('Reuse.obl',t)
    result=native(t);a=extract(result,'first');b=extract(result,'second')
    assert a==[product(F,17,2) for F in W]==[0,12,36,40]
    assert b==[product(F,17,x) for F,x in zip(W,a)]==[0,12,0,0]
    assert result['mismatch']==[0,0,1,1]
    print('Native selectors 17 and target 2 | first',a,'| second',b,'| raw',extract(result,'unadjusted'))
    print('Native mismatch bit',result['mismatch'],'| actual source expressions',t.count('turn('),'turns')
if __name__=='__main__':test()
