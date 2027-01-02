"""Execute the native checks, flip every judgment separately, and cross-check the returned data."""
import hashlib
from pathlib import Path
from study import *
import tempfile, subprocess, os
sha=lambda a:hashlib.sha256(a).hexdigest()
def save(name,L):
    file=Path('native/'+name+'.obl')
    file.write_text('\n'.join(L)+'\n')
    return file
def execute(raw,bad=False):
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode==(2 if bad else 0),(p.returncode,p.stderr[:540],p.stdout[:440])
    a=json.loads(p.stdout)['payload']
    assert a['input']['source_sha256']==sha(raw) and a['result']['all_satisfied']==(not bad)
    return a['result']
def verify(file):
    raw=file.read_bytes();lines=raw.splitlines(keepends=True)
    idx=[i for i,x in enumerate(lines) if x.startswith((b'prove ',b'refute '))]
    v=execute(raw)
    assert len(v['judgments'])==len(idx)>0
    for j,k in enumerate(idx):
        x=lines.copy()
        x[k]=(b'refute ' if x[k].startswith(b'prove ')else b'prove ')+x[k].split(b' ',1)[1]
        t=execute(b''.join(x),True)
        assert t['values']==v['values'] and [a['index']for a in t['judgments'] if not a['satisfied']]==[j]
    cert[file.stem]=dict(source=sha(raw),values=sha(json.dumps(v['values'],sort_keys=True).encode()),reversed=len(idx),judgments=v['judgments'])
    return v
def vec(t):return '['+','.join(map(str,t))+']'
def vals(v,k):
    t=v[k]
    return t if isinstance(t,list)else t["values"]
def P(x,y):return f'other(turn({x},{y}),{y})'
def head(M,name):
    return ['model '+name+' { port '+vec('p'+str(i) for i in M.E)+' compare = '+str([[M.B[i][j]for j in M.E]for i in M.E])+' }']
def read(n,x):return 'read '+n+' = '+vec(x)
def expr(M,x):
    u=['p'+str(i)for i in M.E if x&i]
    c=u[0] if u else 'other(p1,p1)'
    for a in u[1:]:c='other('+a+','+c+')'
    return c
def plus(a,b):return 'other('+a+','+b+')'
def fuse(v):
    if not v:return plus('x','x')
    return reduce(plus,v)
def check(M,name,L,outs):
    for e in M.E:
        L.append(read('w'+str(e),[f'compare(p{e},{o})'for o,z in outs]))
        expected=[M.B[e][z] for o,z in outs]
        L.append('prove force('+vec([0]*len(outs))+',0,other(w'+str(e)+','+vec(expected)+'),0)')
    v=verify(save(name,L))['values']
    for e in M.E:assert vals(v,'w'+str(e))==[M.B[e][z]for o,z in outs]
    print(name,len(outs),'grades checked at all',M.r,'basis probes')
def paired():
    M=four;L=head(M,'Pairs')
    X=[2,1,4];Y=[11,1,4]
    L+=['x = p2','xp = turn(other(p1,p8),x)','a = p1','c = p4']
    SX,SY=span(X),span(Y)
    C=span([M.read(x,X)^M.read(y,Y)for x,y in zip(X,Y)])
    results=[];costs=collections.Counter()
    for i,j in it.product(range(8),repeat=2):
        d=i^j; gates=[] if not d else [d] if C[d] else [1,1^d]
        costs[len(gates)]+=1
        def build(w):
            def term(s):return fuse([z for n,z in enumerate([w,'a','c'])if s>>n&1])
            terms=[term(i)]
            for alpha in gates:
                t=C[alpha]&-C[alpha]
                u=term(alpha)
                terms.append(P(u,term(t)))
                if M.B[SX[alpha]][SX[t]]:terms.append(u)
            out=fuse(terms)
            assert out.count('turn(')==len(gates)
            return out
        for k,w in enumerate(['x','xp']):
            o='v'+str(i)+str(j)+str(k)
            L.append(o+' = '+build(w))
            results.append((o,[SX[i],SY[j]][k]))
    assert costs=={0:8,1:48,2:8}
    check(M,'Pairs',L,results)
    print('All 64 paired responses at costs',sorted(costs.items()))
def shared():
    M=cube;L=head(M,'Shared')
    x=1;t=2
    assert M.B[t][x]
    silent=[]
    for z in M.V:
        if M.B[t][z]==0 and rank([t,*silent,z])==2+len(silent):silent.append(z)
    c=x^silent.pop()
    X=[x,c,*silent];Y=[x^t,c,*silent]
    n=len(X)
    assert rank(X)==rank(Y)==n==7
    assert [M.read(a,X)^M.read(b,Y) for a,b in zip(X,Y)]==[2,1,0,0,0,0,0]
    # Exhaust every first turn. No independent one lands inside the requested enlargement.
    S=frozenset(a|(b<<8)for a,b in zip(span(X),span(Y)))
    enlarged={w^(z<<8) for w in S for z in span(silent)}
    assert len(enlarged)==len(S)*32
    first={M.T(a&255,b&255)|(M.T(a>>8,b>>8)<<8)for a in S for b in S}
    assert not (first-S)&enlarged
    L+=['x = p1','xp = turn(p2,x)','c = '+expr(M,c)]
    for i,z in enumerate(silent):L.append('z'+str(i)+' = '+expr(M,z))
    outs=[]
    for j,v in enumerate(['x','xp']):
        start=len(L)
        def select(n,term,grade):
            L.append(n+' = '+P(term,'c'))
            if M.B[grade][c]:
                L.append(n+'a = '+plus(n,term))
                return n+'a'
            return n
        base=select('q'+str(j),v,x)
        for i,z in enumerate(silent):
            sink='s'+str(i)+str(j);a=select('q'+sink,plus(v,'z'+str(i)),x^z)
            L.append(sink+' = '+plus(a,base));outs.append((sink,j*z))
        assert sum(s.count('turn(')for s in L[start:])==6
    print('Rank eight inputs',X,Y,'all',len(S)**2,'first turns excluded from nonzero target classes')
    check(M,'Shared',L,outs)
def boundary():
    M=four;L=head(M,'Boundary')
    for x in M.V:L.append('x'+str(x)+' = '+expr(M,x))
    out=[]
    for m in range(9):
        data=trade(M,m)
        for x,y in enumerate(data['Y']):
            k='y'+str(m)+'n'+str(x)
            term='x'+str(x)
            L.append(k+' = '+(term if x==y else 'turn(p1,'+term+')'))
            out.append((k,y))
    check(M,'Boundary',L,out)
cert={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'run.obl'
    plane=verify(Path('native/Plane.obl'))['values']
    for k,v in dict(fixed=[0,0],motion=[0,1],fused=[0,1],internal=[1,1],anchor=[0,1],yDepends=[0,1,1]).items():
        assert vals(plane,k)==v
    paired();shared();boundary()
    print('Native models',len(cert),'individually reversed judgments',sum(t['reversed']for t in cert.values()))
    Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
