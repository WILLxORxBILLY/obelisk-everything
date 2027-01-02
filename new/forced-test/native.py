"""Execute the native checks, flip every judgment separately, and cross-check the returned data."""
import hashlib
from pathlib import Path
from tracecheck import *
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
def array(t):return '['+','.join(map(str,t))+']'
def vals(v,k):
    t=v[k]
    return t if isinstance(t,list)else t["values"]
def fold(mask,n):
    axes=['p'+str(i)for i in range(n) if bit(mask,i)]
    x=axes[0]
    for a in axes[1:]:x=f'other({x},{a})'
    return x
def bench(name,g,x,y,W,local):
    n=len(g);k=len(x);events=run(g,x,y,W,local,full=True)[-1]
    Z=[f'p{i}'for i in range(n)]
    L=['model '+name+' { port '+array(Z)+' compare = '+str([[bit(v,i)for i in range(n)]for v in g])+' }']
    A=[];D=[];val={}
    for s,init in [('a',x),('b',y)]:
        T=[s+str(i)for i in range(k)]
        L.extend(f'{v} = {fold(m,n)}' for v,m in zip(T,init))
        D.append(T.copy());A.append([T.copy()])
    # Each named contact reads the current operands, then updates exactly one slot.
    tests=[[],[]]
    for h,(i,j) in enumerate(W):
        for e,s in enumerate('ab'):
            T=D[e];u,v=T[i],T[j]
            tests[e].append(f'compare({u},{v})')
            T[j]=s+'s'+str(h);L.append(T[j]+f' = turn({u},{v})')
            A[e].append(T.copy())
    def read(key,expr,expect):
        L.append('read '+key+' = '+array(expr));val[key]=expect
    for e,s in enumerate('ab'):read(s+'Hit',tests[e],[1]*len(W))
    L+=['prove force('+array([0]*len(W))+',0,'+s+'Hit,1)' for s in 'ab']
    # A table distinction, distinct from the admitted record. The controls are separate harness reads.
    i,j=next((i,j)for i,j in pairs(k) if B(g,x[i],x[j])!=B(g,y[i],y[j]))
    read('secretPair',[f'compare({s}{i},{s}{j})'for s in 'ab'],[B(g,z[i],z[j])for z in (x,y)])
    for t in range(len(W)):read('record'+str(t),[v[t] for v in tests],[1,1])
    rec=['record'+str(t)for t in range(len(W))]
    L+=['refute covers('+array(rec)+',secretPair)','prove covers('+array(rec+['secretPair'])+',secretPair)']
    # Independent diagnostics with a full separating bank. No diagnostic feeds a turn.
    for side,s in enumerate('ab'):
        key='X' if not side else 'Y'
        for j in range(k):
            expr=[f'compare({p},{state[j]})'for state in A[side]for p in Z]
            expect=[B(g,b,t[key][j]) for t in events for b in units(n)]
            read(s+'Grade'+str(j),expr,expect)
            if j in local and side:
                L.append(f'prove force({array([0]*len(expr))},0,other(aGrade{j},bGrade{j}),0)')
    if local:
        exact=[(t,r)for t,edge in enumerate(W) if any(w in edge for w in local)for r in edge]
        expr=[f'compare({p},other({A[0][t+d][r]},{A[1][t+d][r]}))'for t,r in exact for d in (0,1)for p in Z]
        read('localDelta',expr,[0]*len(expr));L.append('prove force('+array([0]*len(expr))+',0,localDelta,0)')
    if k==3:
        read('oneTurn',['compare(a1,turn(a0,a2))','compare(b1,turn(b0,b2))'],[1,0])
        L+=['prove covers([oneTurn],secretPair)']
        expr=[f'compare({p},other({T[0][j]},{T[-1][j]}))'for T in A for j in range(k)for p in Z]
        read('returnDelta',expr,[0]*len(expr));L.append('prove force('+array([0]*len(expr))+',0,returnDelta,0)')
    if k==8:
        added=json.loads(Path('evidence/repair.json').read_text())
        extras=added['repair'];bv=added['answers'];more=[]
        for h,(i,j) in enumerate(extras):
            tests=[]
            for d,s in enumerate('ab'):
                u,v=D[d][i],D[d][j]
                tests.append(f'compare({u},{v})')
                D[d][j]=s+'r'+str(h)
                L.append(D[d][j]+f' = turn({u},{v})')
            read('more'+str(h),tests,[bit(b,h)for b in bv])
            more.append('more'+str(h))
        L.append('prove covers('+array(rec+more)+',secretPair)')
        L.append('prove covers(['+more[0]+'],secretPair)')
    a=verify(save(name,L))['values']
    for key,t in val.items():assert vals(a,key)==t,(name,key)
    print('Native',name,len(W),'hits per run',sum(map(len,val.values())),'read bits verified')
cert={}
with tempfile.TemporaryDirectory() as d:
    tmp=Path(d)/'trial.obl'
    for name,t in examples().items():bench(name,*t)
    Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
    print('Native reversals',sum(v['reversed'] for v in cert.values()))
