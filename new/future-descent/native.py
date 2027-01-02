"""Actual interpreter plus isolated judgment reversal checks."""
from core import *
from operator import xor
import os,tempfile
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
plane=(2,1)
names=['p0','p1','pc']
def compare(x,y):return f'compare({x},{y})'
def read(name,L):return f'read {name} = ['+','.join(L)+']'
def force(q,n,b):
    return 'prove force(['+','.join('0' for _ in range(n))+f'],0,{q},{b})'
def start(title):
    return model(title,plane)+['pc = other(p0,p1)']
def release(title,L,outputs):
    # Two independent probes distinguish every plane profile including zero.
    expected=[compare(a,names[j])for a,j in outputs]
    L.extend([read('match',expected),force('match',len(outputs),0)])
    o=verify(save(title,L))['values']
    for a,j in outputs:
        if a not in names: assert o[a]['answers']==[int(j!=0),int(j!=1)]
    return o
def clock(title,rows,word):
    L=start(title);out=[];hits=[]
    states=ten if word==p10 else four
    for r,x in enumerate(rows):
        v=[names[j] for j in states[x]]
        for k,(i,j)in enumerate(word):
            t=f'd{r}t{k}';hits.append(compare(v[i],v[j]))
            L.append(f'{t} = turn({v[i]},{v[j]})');v[j]=t
        out+=list(zip(v,states[shift(x)]))
    L.append(read('hits',hits))
    if word==p10:L.append(force('hits',len(hits),1))
    o=release(title,L,out)
    for r,x in enumerate(rows):
        S,h=run(states[x],word)
        for k,(_,j) in enumerate(word):
            assert o[f'd{r}t{k}']['answers']==[int(S[k+1][j]!=i)for i in range(2)]
            assert o['hits'][r*len(word)+k]==h[k]
def loader():
    book=json.loads(Path('evidence/compiler.json').read_text())
    title='Loader';L=start(title);out=[];pred=[[],[]];ref=[[],[]]
    for i,x in enumerate(H):
        a,b,c=map(names.__getitem__,x[:3])
        L.extend([f'f{i} = turn(p0,turn(p1,{a}))',f'g{i} = turn({b},{c})'])
        pred[0].append(compare(a,c));pred[1].append(compare(a,b if a==c else f'g{i}'))
        ref[0].append(int(a!=c));ref[1].append(int(a!=(b if a==c else names[(-x[1]-x[2])%3])))
        chart=book[str([[1,72],[160,278]][ref[0][-1]][ref[1][-1]])]
        v=[a,f'f{i}',b,c]
        for k,(u,j) in enumerate(chart['nodes']):
            t=f'r{i}n{k}';L.append(f'{t} = turn({v[u]},{v[j]})');v.append(t)
        out.extend(zip([v[j]for j in chart['out']],ten[x]))
    L.extend(read('pick'+str(j),y)for j,y in enumerate(pred))
    o=release(title,L,out)
    assert [o['pick'+str(j)] for j in range(2)]==ref
def close():
    # Native fourth letter with two named references. No affine chart supplied as a lookup.
    title='Repair';L=start(title);out=[]
    for i,x in enumerate(H):
        a,b,c=map(names.__getitem__,x[:3])
        t=f'fix{i}';L.append(f'{t} = turn(p1,turn(p0,turn({b},turn({a},{c}))))');out.append((t,x[3]))
    for j in range(4):
        for k in range(2):L.append(read(f't{j}p{k}',[compare(names[x[j]]if j<3 else f'fix{i}',names[k])for i,x in enumerate(H)]))
    R=[f't{j}p{k}'for j in range(3)for k in range(2)]
    for k in range(2):L.append('prove derive(['+','.join(R)+f'],t3p{k})')
    for j in range(6):
        L.append('refute covers(['+','.join(R[:j]+R[j+1:])+f'],{R[j]})')
    L+=['refute covers([t0p0,t0p1,t1p0,t1p1],t3p0)','prove force(t0p1,0,t3p0,"free")']
    release(title,L,out)
    # Independent first banks advance and combine on the quoted boundary.
    for q in range(3):
        title=f'Join{q}';L=start(title);out=[]
        for r,(x,y)in enumerate(product(H[9*q:9*q+9],H)):
            z=turn(x,y)
            for j in range(4):
                t=f'c{r}f{j}'
                L.append(f'{t} = turn({names[x[j]]},{names[y[j]]})')
                out.append((t,z[j]))
        release(title,L,out)
if __name__=='__main__':
    cert={}
    with tempfile.TemporaryDirectory()as folder:
        tmp=Path(folder)/'Test.obl'
        close();loader();clock('Ordinary',H,p4)
        for i in range(3):clock(f'Positive{i}',H[9*i:9*i+9],p10)
        f=Path('native/Positive0.obl')
        raw=f.read_bytes()
        orig=raw.splitlines()[5]
        assert b'd0t0' in orig
        bad=execute(raw.replace(orig,b'd0t0 = turn(p0,p0)',1),True)
        assert not bad['all_satisfied']
    Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
    print('native',len(cert),'inversions',sum(v['reversed']for v in cert.values()),'and one silent substitution rejected')
