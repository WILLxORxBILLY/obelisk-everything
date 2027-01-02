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
def expr(i):
    T=['p'+str(j)for j in range(i.bit_length())if i>>j&1]
    a=T[0]if T else 'other(p0,p0)'
    for b in T[1:]:a=f'other({a},{b})'
    return a
def header(name,S):
    return ['model '+name+' { port '+vec('p'+str(i)for i in range(len(S.E)))+' compare = '+vec(vec(dot(x,z) for z in S.E) for x in S.rows)+' }']
def read(tag,row):return 'read '+tag+' = '+vec(row)
def ops(L,axes,stem):
    for j,v in enumerate(axes):L.append(stem+str(j)+' = '+expr(v))
    return [stem+str(i)for i in range(len(axes))]
def chain(x,axes):
    for z in axes:x='turn('+z+','+x+')'
    return x
def transport(M,h,name):
    S=Square(M);a=h;b=M.hot(h)[0]
    L=header(name,S)
    L+=['first = '+expr(S.D[a]),'second = '+expr(S.D[b]),'c = '+expr(S.t(a,b))]
    for i,x in enumerate(S.D):L.append('v'+str(i)+' = '+expr(x))
    for k in ['first','second','c']:
        L+=[read(k+'row',(f'compare({k},v{i})'for i in M.V))]
    L+=['read product = change(firstrow,secondrow)', 'prove force('+vec([0]*len(M.V))+',0,other(product,crow),0)']
    w=ops(L,S.factors(h),'d')
    N=len(S.E)
    for i in range(N):
        L+=['short'+str(i)+' = '+chain('p'+str(i),w[:-1]),f'full{i} = turn({w[-1]},short{i})']
    for k in ['short','full']:
        for j in range(N):
            L.append(read(k+'r'+str(j),(f'compare(p{j},{k}{i})'for i in range(N))))
    # Derive a basis witness, rather than trusting equality on the marked subset.
    A,Y=S.audit(h)
    j=next(j for j in range(N) if any(S.b(S.E[j],a^b)for a,b in zip(A,Y)))
    L+=['refute force('+vec([0]*N)+',0,other(fullr'+str(j)+',shortr'+str(j)+'),0)']
    R=verify(save(name,L))['values']
    assert vals(R,'crow')==[M.B[a][x]*M.B[b][x]for x in M.V]
    for k,mat in [('short',Y),('full',A)]:
        for j,e in enumerate(S.E):assert vals(R,k+'r'+str(j))==[S.b(e,x)for x in mat]
    print(name,'product grades',len(M.V),'both maps checked on',N,'basis inputs x',N,'readers')
def fork(M,h,z,e,t,name):
    S=Square(M)
    L=header(name,S)
    L+=['tapX = '+expr(t),'seedX = '+expr(e)]
    u=ops(L,S.factors(h),'u');v=ops(L,S.factors(z),'v')
    for j in [0,1]:
        a=u if j else u[:-1]; b=v if j else v[:-1]
        L+=['f'+str(j)+' = '+chain('seedX',a+b),'g'+str(j)+' = '+chain('seedX',b+a),
            f'read r{j} = [compare(tapX,f{j}),compare(tapX,g{j})]']
    L+=['refute covers([r1],r0)','refute force([0,0],0,r0,0)','refute force([0,0],0,r0,1)']
    R=verify(save(name,L))['values']
    assert len(set(vals(R,'r1')))==1 and len(set(vals(R,'r0')))==2
    print(name,'orders: shorter',vals(R,'r0'),'coherent',vals(R,'r1'))
cert={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'run.obl'
    verify(Path('native/Split.obl'))
    transport(four,1,'SquareFour')
    transport(cube,32,'SquareEight')
    fork(four,1,5,8,128,'ForkFour')
    fork(cube,1,7,32,8192,'ForkEight')
    print('Native models',len(cert),'individually reversed judgments',sum(t['reversed']for t in cert.values()))
    Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
