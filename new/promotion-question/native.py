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
def allMasks():
    L=head(small,'Gate')
    L+=[f'x{i} = '+expr(small,i) for i in small.V]
    rows=list(it.product(small.V,repeat=3))
    for i,(x,y,z)in enumerate(rows):
        L+=[f'u{i} = '+P(f'x{x}',f'x{y}'), f'v{i} = '+P(f'other(x{y},x{z})',f'u{i}'),
            f'm{i} = other('+P(f'other(x{z},v{i})',f'u{i}')+f',v{i})']
    for e in small.E:
        L+=[read('r'+str(e),(f'compare(p{e},m{i})'for i in range(len(rows))))]
        expected=[small.B[x][y]*small.B[e][z] for x,y,z in rows]
        L+=['prove force('+vec([0]*len(rows))+',0,other(r'+str(e)+','+vec(expected)+'),0)']
    assert sum(s.count('turn(')for s in L)==3*len(rows)
    verify(save('Gate',L))
    print('Gate: every ordered triple on the plane, both coordinates')
def live(M,name):
    f=demo(M,1,2);t=f['t']
    L=head(M,name)+['axis = '+expr(M,t)]
    for i in M.V:
        L+=[f'x{i} = '+expr(M,i),f'v{i} = '+P(f'x{i}','p1'),f'w{i} = '+P(f'v{i}','p2'),
            f'y{i} = other(x{i},'+P('axis',f'w{i}')+')',f'c{i} = '+P('p2',f'v{i}'),
            f's{i} = turn(c{i},p1)', f'd{i} = turn(c{i},s{i})']
    L+=[read('p',(f'compare(p1,x{i})' for i in M.V)),read('q',(f'compare(p2,x{i})' for i in M.V)),
        'read both = change(p,q)',read('local',(f'compare(c{i},x{i})' for i in M.V)),
        read('acted',(f'compare(p1,s{i})' for i in M.V)),read('ice',(f'compare(c3,x{i})'for i in M.V))]
    zero=vec([0]*len(M.V))
    L+=['prove force('+zero+',0,other(both,local),0)','prove force('+zero+',0,other(both,acted),0)','refute covers([ice],both)']
    for ch in ['y','d','c']:
        for e in M.E:L.append(read(ch+'r'+str(e),(f'compare(p{e},{ch}{i})'for i in M.V)))
    R=verify(save(name,L))['values']
    assert vals(R,'both')==f['f']
    for ch,values in [('y',f['g']),('d',[1]*len(M.V)),('c',f['c'])]:
        for e in M.E:assert vals(R,ch+'r'+str(e))==[M.B[e][i]for i in values]
    print(name,'output, signal and restored target checked on',len(M.V),'inputs')
cert={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'run.obl'
    plane=verify(Path('native/Plane.obl'))['values']
    assert vals(plane,'live')==[0,0,0,1] and vals(plane,'frozen')==[0,1,0,1]
    allMasks()
    live(four,'RankFour')
    live(cube,'RankEight')
    print('Native models',len(cert),'individually reversed judgments',sum(t['reversed']for t in cert.values()))
    Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
