from machine import *
def bit(M,i,j):return M[i]>>j&1
import subprocess,tempfile,os,hashlib
from functools import reduce
from pathlib import Path
sha=lambda a:hashlib.sha256(a).hexdigest()
def model(title,M):
    return ['model '+title+' {',' port ['+','.join('p'+str(i) for i in range(len(M)))+']',
            ' compare = '+str([[bit(M,i,j) for j in range(len(M))] for i in range(len(M))]),'}']
def expr(v):
    return reduce(lambda x,y:f'other({x},{y})',[f'p{i}'for i in range(v.bit_length())if v>>i&1]) if v else 'other(p0,p0)'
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
M=[2,5,10,4]
def verify_outputs(name,L,tgt,rows=M,extras=[]):
    # Difference readings are checks only. Do not feed them back.
    for i,(w,p) in enumerate(tgt):
        L.append(f'dif{i} = other({w},{p})')
    row=[f'compare(dif{i},p{j})'for i in range(len(tgt))for j in range(len(rows))]
    L+=['read bad = ['+','.join(row)+']','prove force(['+','.join('0'for _ in row)+'],0,bad,0)']+extras
    v=verify(save(name,L))['values']
    assert all(not any(v[f'dif{i}']['answers'])for i in range(len(tgt)))
def gate(name,rows,w):
    L=model(name,rows)+['third = turn(p0,p1)']
    syms=['p0','p1','third'];tg=[]
    for i,(x,y) in enumerate(product(syms,repeat=2)):
        z=y
        for j,a in enumerate(w):
            r=f'r{i}v{j}'
            L.append(f't{r} = turn({x if a<0 else "p"+str(a)},{z})')
            z='t'+r
        tg.append((z,syms[run(flip,syms.index(x)+1,syms.index(y)+1)-1]))
    verify_outputs(name,L,tg,rows)
def controller():
    for k,v in bank['banks'].items():
        r=bank['rows']
        def b(x,y):return sum((z&y).bit_count()for i,z in enumerate(r)if x>>i&1)%2
        rows=[sum(b(x,y)<<i for i,y in enumerate(v['roots']))for x in v['roots']]
        gate('Flip'+k,rows,v['control'])
    # 0 vs nonzero alone cannot force the three-valued action. Read its two response bits.
    L=model('Tag',M)+['third = turn(p0,p1)']
    tg=[]
    for j,x in enumerate(['p0','p1','third']):
        v='p0'
        for i,a in enumerate(flip):
            u=f'fl{j}v{i}'
            L.append(f'{u} = turn({x if a==0 else "p"+str(a.bit_length()-1)},{v})')
            v=u
        tg.append((v,'p1' if not j else 'p0'))
    verify_outputs('Tag',L,tg,extras=['read eq = [compare(p0,p0),compare(p1,p0),compare(third,p0)]',
        'read cls = [compare(p0,p1),compare(p1,p1),compare(third,p1)]',
        'refute covers([eq],cls)','refute covers([cls],eq)','prove force(eq,1,cls,"free")'])
def blueprint():
    p=json.loads(Path('evidence/pack.json').read_text())
    # Representative straight-line tests, with both members of the collision
    for k in (1,645,1023):
        label='Pack'+str(k)
        L=model(label,M)
        names={str(z):'p'+str(i)for i,z in enumerate(base)}
        names.update({'x'+str(j):'p'+str(1-(k>>j&1))for j in range(10)})
        vals=['p1']*9;n=0
        for j,w in p['schedule']:
            names.update(s=vals[5],tmp=vals[8])
            for a in w:
                n+=1
                L.append(f'g{n} = turn({names[a]},{vals[j]})')
                vals[j]='g'+str(n)
        expected=p['answers'][k]
        verify_outputs(label,L,[(z,'p'+str(1-(expected>>j&1)))for j,z in enumerate(vals)])
bank=json.loads(Path('evidence/banks.json').read_text())
cert={}
with tempfile.TemporaryDirectory()as td:
    tmp=Path(td)/'experiment.obl'
    controller();blueprint()
emit('native',cert)
print('Pinned interpreter',len(cert),'models. Judgments individually reversed',sum(x['reversed']for x in cert.values()))
