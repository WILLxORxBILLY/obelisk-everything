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
def times(v):
 a,*r=v
 for b in r:a='change('+a+','+b+')'
 return a
def runChart(M,h,name,mix):
 C=chart(M,h);P=C['pairs'];m=len(P)
 masks=aliases(M)['masks'] if mix else [1<<i for i in range(m)]
 L=header(M,name)
 for x,y in P:
    L.extend([f'g{x} = '+grade(x),f'g{y} = turn(x{h},g{x})'])
 for j,t in enumerate([C['p']]+C['q']):
    L.append('b'+str(j)+' = '+grade(t))
 single=[int(i.bit_count()==1) for i in masks]
 def cases(z):return vec([z]*len(masks))
 if mix:
    L.append('read single = '+vec(single))
    for i in range(m):L.append('read m'+str(i)+' = '+vec((s>>i)&1 for s in masks))
    for i,t in enumerate(P):
        for a,x in enumerate(t):
            for j in range(M.r-1):
                L.append(f'read w{i}s{a}b{j} = '+cases(comp('b'+str(j),'g'+str(x))))
 else:
    for a in [0,1]:
        for j in range(M.r-1):
            L.append(f'read s{a}b{j} = '+vec(comp('b'+str(j),'g'+str(t[a]))for t in P))
 tests={}
 for k in (range(m) if mix else [0]+[1<<j for j in range(M.r-2)]+[m-1]):
    def delta(pre):
        def side(a):return times([pre+'s'+str(a)+'b'+str(j) for j in range(M.r-1) if j==0 or (k>>(j-1))&1])
        return fold([side(0),side(1)])
    target=sum(1<<i for i in range(m) if i&k==k)
    tests[k]=[dot(s,target)for s in masks]
    expression=fold(['change(m'+str(i)+','+delta('w'+str(i))+')' for i in range(m)]) if mix else delta('')
    L.append(f'read d{k} = '+expression)
    L.append(f'prove force({cases(0)},0,other(d{k},'+vec(tests[k])+'),0)')
 if mix:
    L+=['refute covers([d0,d1,d2],single)','prove covers([d1,d2,d3],single)',
        'prove force(d0,1,single,"free")','read joint = change(d1,d2)',
        'refute covers([joint],d3)','prove covers([other(joint,d3)],single)']
    L+=["read alternate = other(d3,d2)","read adapt = other(d3,change(d1,d2))","prove force(adapt,0,single,1)","prove force(adapt,1,single,0)"]
    # d3 = L(p q1 q2), joint = L(p q1) L(p q2)
    assert [1^x^y*z for x,y,z in zip(tests[3],tests[1],tests[2])]==single
 else:
    bits=['d'+str(1<<j)for j in range(M.r-2)]
    L+=['prove covers('+vec(bits)+',d'+str(m-1)+')','refute covers('+vec(bits[:-1])+',d'+str(m-1)+')']
 v=verify(save(name,L))['values']
 for k,z in tests.items():assert vals(v,'d'+str(k))==z
 if mix:
    assert [1^vals(v,'alternate' if a else 'd3')[i]for i,a in enumerate(vals(v,'d1'))]==single
 print(name,len(masks),'cases. Exact comparison and change columns reproduced.')
cert={}
with tempfile.TemporaryDirectory()as d:
 tmp=Path(d)/'run.obl'
 pl=verify(Path('native/Plane.obl'))['values']
 assert vals(pl,'pre')==[0,1] and vals(pl,'post')==[1,0]
 runChart(four,1,'Aliases',True)
 runChart(cube,32,'Historical',False)
 print('Native models',len(cert),'reversed judgments',sum(t['reversed']for t in cert.values()))
 Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
