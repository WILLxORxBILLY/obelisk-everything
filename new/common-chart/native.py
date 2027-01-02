"""Emit pointwise circuits and feed each declaration to the actual Obelisk interpreter."""
from test import *
import os,subprocess,tempfile,hashlib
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
def emit(name,X,force=True):
    L=['model '+name+' { case '+str(len(X))+' }']
    for z,a in zip('abcde',P+[8]):
        L.append('read v'+z+' = '+str([par(x&a)for x in X]))
    L+=['read nil = other(va,va)',
        'read g = change(va,vb)',
        'read h = change(vc,other(vb,vd))',
        'read leftarg = other(g,other(va,ve))',
        'read rightarg = other(h,other(other(vb,vc),other(vd,ve)))',
        'read bad = other(change(leftarg,rightarg),other(vb,ve))',
        'read s = other(vb,vd)',
        'read j = change(va,s)',
        'read k = change(vc,vd)',
        'read q = other(other(vb,vc),other(j,k))',
        'read l = other(other(va,s),j)',
        'read r = other(other(vc,vd),k)',
        'read u = other(other(l,r),change(l,r))',
        'read alarm = other(q,change(other(vb,ve),other(q,u)))']
    for z,f in [('bad',cheap),('alarm',strong)]:
        u=[f(read(x,P+[8]))for x in X]
        if force:
            status=['0','1','"free"'][0 if not any(u)else 1 if all(u)else 2]
            L.append(f'prove force(nil,0,{z},{status})')
        else:
            L+=['read expected'+z+' = '+str(u),f'prove force(nil,0,other({z},expected{z}),0)']
    if force:
        L+=['prove force(u,0,ve,'+('"free"' if X==S else '0')+')']
    return verify(save(name,L))
cert={}
with tempfile.TemporaryDirectory()as td:
    tmp=Path(td)/'test.obl'
    emit('Preserved',S)
    emit('Displaced',T)
    emit('Logic',list(range(8))+list(range(32,40))+list(range(8,16))+list(range(40,48)),False)
    L=['model Clash { case 2 }','read transcript = [0,0]','read sameChart = [1,0]',
        'refute covers([transcript],sameChart)','prove force(transcript,0,sameChart,"free")']
    verify(save('Clash',L))
dump('native',cert)
print('Native models',len(cert),'judgments and reversal tests',sum(x['reversed']for x in cert.values()))
