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
    return t if isinstance(t,list)else t['values']
def expression(i):
    t=['p'+str(j)for j in range(i.bit_length()) if bit(i,j)]
    x=t[0] if t else 'other(p0,p0)'
    for y in t[1:]:x=f'other({x},{y})'
    return x
def bank(name,rows):
    r=len(rows);N=1<<r
    matrix=[[bit(x,i)for i in range(r)]for x in rows]
    L=['model '+name+' { port '+vec('p'+str(j) for j in range(r))+' compare = '+str(matrix)+' }']
    Q=span(rows)
    # All grades built with other. The named axis p0 is shared by the two rank-four models.
    for i in range(N):L.append('g'+str(i)+' = '+expression(i))
    L.extend(f't{i} = turn(p0,g{i})'for i in range(N))
    for j in range(r):
        w=Q.index(1<<j)
        L+=['read x'+str(j)+' = '+vec(f'compare(g{w},g{i})'for i in range(N)),
            'read y'+str(j)+' = '+vec(f'compare(g{w},t{i})'for i in range(N))]
    L+=['read nonlinear = change(x0,x1)','refute covers([x0],nonlinear)','prove covers([x0,x1],nonlinear)']
    if r==4:
        L+=['read middle = [compare(p1,p2)]','prove force([0],0,middle,'+str(bit(rows[1],2))+')']
    # The recovery decoder can only request charged named pairs. The table is for checking.
    edges=list(combinations(range(r),2))
    L+=['read test = '+vec(f'compare(p{i},p{j})'for i,j in edges)]
    R=verify(save(name,L))['values']
    log=[]
    def charged(i,j):
        x=vals(R,'test')[edges.index(tuple(sorted((i,j))))]
        log.append([i,j,x])
        return x
    v,p,last=read_named(r,charged)
    assert v==rows and log==exercise(rows)['log']
    for j in range(r):
        assert vals(R,'x'+str(j))==[bit(i,j) for i in range(N)]
        assert vals(R,'y'+str(j))==[bit(i^dot(rows[0],i),j)for i in range(N)]
    assert vals(R,'nonlinear')==[bit(i,0)*bit(i,1)for i in range(N)]
    cert[name]['charged']=log
    cert[name]['inferred']=last
    print(name,'charged',len(log),'inferred',last)
    return [vals(R,f'{s}{i}')for s in 'xy' for i in range(r)]+[vals(R,'nonlinear')]
cert={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'run.obl'
    a=verify(Path('native/Product.obl'))['values']
    assert vals(a,'C')==[0,0,1] and vals(a,'actual')==[1] and vals(a,'demanded')==[0]
    assert bank('Matching',[2,1,8,4])==bank('Path',[2,5,10,4])
    bank('Eight',[22,41,73,134,97,146,148,104])
    print('Native models',len(cert),'reversed judgments',sum(t['reversed']for t in cert.values()))
    Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
