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
def fold(xs):
 a,*r=xs
 for b in r:a='other('+a+','+b+')'
 return a
def grade(x):
 return fold(['x'+str(i)for i in cube.E if x&i]) if x else 'other(x1,x1)'
def vals(v,k):
 t=v[k];return t if isinstance(t,list)else t['values']
def header(M,name):
 return [f'model {name} {{ port '+vec('x'+str(i) for i in M.E)+' compare = '+str([[M.B[i][j]for j in M.E]for i in M.E])+' }']
def comp(a,b):return f'compare({a},{b})'
def split(M,h,name):
 C=chart(M,h);L=header(M,name)
 for x in M.V:L+=[f'g{x} = '+grade(x),f't{x} = turn(x{h},g{x})']
 def read(tag,z,T='g'):
    L.append('read '+tag+' = '+vec(comp('g'+str(z),T+str(x))for x in M.V))
 read('p',C['p']);read('post',C['p'],'t');read('hot',h)
 L+=['read w = other(p,post)']
 words=['w']
 for j,z in enumerate(C['q']+[C['p']]):
    q='p' if j==M.r-2 else 'q'+str(j)
    if q!='p':read(q,z)
    for w in words:L+=[f'read {w}i = change({w},{q})',f'read {w}o = other({w},{w}i)']
    words=[w+t for w in words for t in 'oi']
 assert sum(s.count('change(')for s in L)==2**(M.r-1)-1
 zeros=vec([0]*len(M.V))
 L.append(f'prove force({zeros},0,other(w,hot),0)')
 L.append(f'refute covers([w],{words[0]})')
 L.append(f'refute covers([{words[0][:-1]}],{words[0]})')
 L.append(f'prove covers([{words[0][:-1]},p],{words[0]})')
 R=verify(save(name,L))['values']
 for k in words:
    i=sum((v=='i')<<j for j,v in enumerate(k[1:-1]))
    x=C['pairs'][i][int(k[-1]=='i')]
    y=M.T(h,x)
    assert vals(R,k)==[int(v==x)for v in M.V]
    assert vals(R,k[:-1])==[int(v in (x,y))for v in M.V]
 print(name,len(words),'singleton columns verified on all',len(M.V),'grades')
cert={}
with tempfile.TemporaryDirectory()as d:
 tmp=Path(d)/'run.obl'
 verify(Path('native/Names.obl'))
 for m,h,n in [(small,1,'Plane'),(four,1,'Duo'),(cube,32,'Bank')]:split(m,h,n)
 print('Native models',len(cert),'reversed judgments',sum(t['reversed']for t in cert.values()))
 Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
