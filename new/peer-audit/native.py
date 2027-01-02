"""Execute the native checks, flip every judgment separately, and cross-check the returned data."""
import hashlib
from pathlib import Path
from audit import *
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
def header(name,M):
    return ['model '+name+' { port '+vec('p'+str(i)for i in range(len(M)))+' compare = '+str([[hit(x,i) for i in range(len(M))]for x in M])+' }']
def fold(X,m):
    r=[x for i,x in enumerate(X)if hit(m,i)]
    assert len(r)
    out=r[0]
    for x in r[1:]:out=f'other({out},{x})'
    return out
def bench(name,rows):
    B=(22,41,73,134,97,146,148,104)
    L=header(name,B)
    init=[unit(i) for i in range(8)]if name=='E' else [14,13,11,7,16,32,64,128]
    X=['g'+str(i) for i in range(8)]
    for a,m in zip(X,init):L.append(a+' = '+fold(['p'+str(j)for j in range(8)],m))
    data={n:[] for n in ['left','right','rawLeft','rawRight']}
    expected={n:[]for n in data}
    for h,r in enumerate(x for x in rows if x['name']==name):
        i,j=r['actor'],r['target']
        Y=X.copy();Y[j]='h'+str(h)
        L.append(Y[j]+' = turn('+X[i]+','+X[j]+')')
        for d in r['readers']:
            w=d['w']
            if d['cost']==0:a,b=0,unit(d['path'][0])
            else:a,b=d['actor'],d['probe']
            for S,M,k in [(X,r['M'],'left'),(Y,r['N'],'right')]:
                p=fold(S,b)
                if a:p='turn('+fold(S,a)+','+p+')'
                data[k].append('compare('+S[w]+','+p+')')
                expected[k].append(fired(M,w,a,b))
                n='raw'+k.capitalize()
                for u,x in enumerate(S):
                    data[n].append('compare('+S[w]+','+x+')')
                    expected[n].append(hit(M[w],u))
    for k in data:L.append('read '+k+' = '+vec(data[k]))
    L+=['read flipped = other(left,right)','prove force('+vec([0]*len(data['left']))+',0,flipped,1)']
    v=verify(save(name,L))['values']
    for k in data:assert vals(v,k)==expected[k]
    print('Native',name,len(data['left']),'terminal probe pairs and',len(data['rawLeft']),'direct comparison pairs')
def split():
    # The last two labelled inputs are compared both before and after replacing d by c.
    L=header('Split',(2,1,8,4))
    L+=['q = other(p1,p2)',
        'read own = [compare(p0,p1),compare(p0,p1)]',
        'read internal = [compare(p2,p3),compare(p2,p2)]',
        'read plain = [compare(p0,turn(p2,p3)),compare(p0,turn(p2,p2))]',
        'read joint = [compare(p0,turn(q,p3)),compare(p0,turn(q,p2))]',
        'refute covers([own,plain],internal)','prove covers([joint],internal)',
        'prove force([0,0],0,other(internal,joint),0)']
    v=verify(save('Split',L))['values']
    assert vals(v,'joint')==[1,0] and vals(v,'plain')==[0,0]
def menu():
    L=['model Menu { port [x,y,z,t] compare = [[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]] }',
        'v = turn(y,x)']
    M=(2,5,10,4)
    rows=[]
    for X,key,A in [(['x','y','z','t'],'a',M),(['v','y','z','t'],'b',move(M,1,0))]:
        x,y,z,t=X
        tests=[x,z,'turn(z,'+x+')','turn('+x+',z)']
        matrix=[]
        for i,p in enumerate(tests):
            values=['compare('+fold(X,m)+','+p+')'for m in range(1,16)]
            L.append('read '+key+str(i)+' = '+vec(values))
            u=[1,4,1^(4 if hit(A[0],2) else 0),4^(1 if hit(A[0],2) else 0)][i]
            matrix.append([dot(row(A,m),u)for m in range(1,16)])
        rows.append(matrix)
    for i,(a,b) in enumerate(zip(*rows)):
        diff=[r^s for r,s in zip(a,b)]
        L+=['read d'+str(i)+' = other(a'+str(i)+',b'+str(i)+')',
            'prove force('+vec([0]*15)+',0,other(d'+str(i)+','+vec(diff)+'),0)']
    v=verify(save('Menu',L))['values']
    for k,nums in zip('ab',rows):
        for i,expected in enumerate(nums):
            assert vals(v,k+str(i))==expected
    c=[vals(v,'d'+str(i)) for i in range(4)]
    assert all(any(a) for a in zip(*c))
    assert all(not all(any(a) for a in zip(*(c[:i]+c[i+1:])))for i in range(4))
    assert [c[2][i-1]for i in (2,8,10)]==[1,1,0] and c[3][9]==1
cert={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'test.obl'
    v=verify(Path('native/Path.obl'))['values']
    for k,a in dict(before=[1,0,1,0],after=[1,0,1,0],peerDelta=[0,0,0,0],changeInside=[0,1],sent=[1,0],remote=[0,1],restored=[1,1]).items():
        assert vals(v,k)==a
    split()
    menu()
    for n in ('E','U'):bench(n,json.loads(Path('evidence/audit.json').read_text())['banks'])
    print('Native controls',len(cert),'reversed judgments',sum(t['reversed'] for t in cert.values()))
    savecert=Path('evidence/native.json')
    savecert.write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
