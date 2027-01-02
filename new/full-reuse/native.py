"""Actual interpreter plus isolated judgment reversal checks."""
from cycles import *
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
FORMS={6:(36,20,11,4,2,1),8:(22,41,73,134,97,146,148,104)}
def installed(k):
    n=int(k[-1]);V=[1<<i for i in range(n)]
    if k[0]=='U':V[:4]=[14,13,11,7]
    if n==8:V=[V[i]for i in [0,3,1,2,4,5,6,7]]
    return FORMS[n],V

plane=(2,1)
names=['p0','p1','pc']
def compare(x,y):return f'compare({x},{y})'
def read(name,L):return f'read {name} = ['+','.join(L)+']'
def checks(L,source,target,actors):
    for name,A in [('old',source),('newer',target),('given',actors)]:
        for j in range(2):L.append(read(name+str(j),[compare(x,names[j]) for x in A]))
    L.extend(['refute covers([old0,old1],newer0)','refute derive([old0,old1],newer1)',
            'prove force(old0,0,newer0,"free")','prove derive([old0,old1,given0,given1],newer0)',
            'prove derive([old0,old1,given0,given1],newer1)'])
def one():
    L=model('One',plane)+['pc = other(p0,p1)']
    A=[];V=[];W=[]
    for i,(x,y) in enumerate(product(names,repeat=2)):
        L+=[f'z{i} = turn({y},{x})',f'q{i} = braid({y},{x})',f'back{i} = turn({y},z{i})']
        A.append(x);V.append(f'z{i}');W.append(y)
    checks(L,A,V,W)
    obj=verify(save('One',L))['values']
    for i,(x,y) in enumerate(product(range(3),repeat=2)):
        assert obj[f'q{i}'][0]['answers']==obj[f'z{i}']['answers']==answers((-x-y)%3)
        assert obj[f'q{i}'][1]['answers']==answers(y) and obj[f'back{i}']['answers']==answers(x)
    L=model('Reuse',plane)+['pc = other(p0,p1)','case live = [p0,p1,pc]',
       'read oneprobe = compare(p0,live)','read exact = [0,1,2]',
       'refute reuse(live,oneprobe,[turn(p0),turn(p1)])',
       'prove reuse(live,exact,[turn(p0),turn(p1)])',
       'prove compile(live,oneprobe,[turn(p0),turn(p1)],3)',
       'prove reversible(live,exact,oneprobe,[turn(p0),turn(p1)])']
    verify(save('Reuse',L))
def answers(x):return [int(x!=0),int(x!=1)]
def script(title,s,w,m,positive):
    start=s
    L=model(title,plane)+['pc = other(p0,p1)'];V=[names[j]for j in s];values={};probes=[];trace=[]
    for r in range(m):
        trace.append(V[0]);y=run(s,w)
        for t,(i,j) in enumerate(moves(w)):
            a,b=V[i],V[j];v=f'r{r}g{t}'
            probes.append(compare(a,b))
            L.append(f'{v} = turn({a},{b})');V[j]=v
            values[v]=answers(y['states'][t+1][j])
        s=y['out']
    L.append(read('hits',probes))
    if positive:L.append('prove force(['+','.join('0'for _ in probes)+'],0,hits,1)')
    if m==12:
        for i in range(3):
            L.append(read(f'ob{i}',[compare(a,names[0]) for a in roll(trace,i)]))
            L.append(read(f'edge{i}',[compare(a,names[1]) for a in roll(trace,i)]))
        L+=['refute covers([ob0,edge0],ob1)','refute derive([ob0,edge0,ob1,edge1],ob2)']
        for r in range(2):
            L.append(read(f'end{r}',[compare(a,names[r])for a in roll(trace,3)]))
            L.append('prove derive([ob0,edge0,ob1,edge1,ob2,edge2],end'+str(r)+')')
    # Check literal return for every role, with external profile probes.
    for j in range(2):
        L.append(read(f'stop{j}',[compare(x,names[j])for x in V]))
    assert start==s
    for i in range(len(s)):
        label=next(j for j in range(len(s))if s[j]==s[i])
        if i==label:
            L.append(f'read ret{i} = [compare({V[i]},{names[s[i]]})]')
            L.append(f'prove force([0],0,ret{i},0)')
    obj=verify(save(title,L))['values']
    assert all(obj[x]['answers']==r for x,r in values.items())
    for j in range(2):assert obj[f'stop{j}']==[answers(x)[j] for x in s]
    return obj
def routed():
    for title,(s,w) in PROGRAMS.items():
        z=script(title,s,w,12,title=='Six')
        assert sum(z['hits'])==(216 if title=='Six'else 30)
    for i,(x,y,z) in enumerate((t for t in product(range(3),repeat=3)if t[2]not in t[:2])):
        script('Swap'+str(i),(x,y,z),SWAP,2,True)
def image(V,x):return reduce(xor,[a for i,a in enumerate(V)if x>>i&1],0)
def windows():
    roots=json.load(open('data/roots.json'))
    for name,M,V in [('Plane',plane,[1,2])]+[(k,*installed(k))for k in roots]:
        G=plane if name=='Plane' else json.load(open('inputs.json'))[name]['turn']['start']
        assert all(gram(M,x,y)==bit(G,i,j)for i,x in enumerate(V)for j,y in enumerate(V))
        if name=='Plane':
            paths=[]
            for x,y in product([1,2,3],repeat=2):
                z=next(a for a in [1,2,3]if a not in (x,y))
                paths.append([x,z^x,z,z^y,y])
        else:
            p=roots[name]['paths']
            paths=[next(u for u in p if u[0]==1 and u[-1]==a)for a in (1,2,4)]
        title='Two'+name
        L=model(title,M);pbits=[]
        for i,(x,a,z,b,y) in enumerate(paths):
            for letter,v in zip('xuv',(x,a,b)):L.append(f'{letter}{i} = {expr(image(V,v))}')
            L += [f'r{i} = braid(u{i},x{i})',f'z{i} = turn(u{i},x{i})',
                  f's{i} = braid(v{i},z{i})',f'y{i} = turn(v{i},z{i})',
                  f'back{i} = turn(u{i},turn(v{i},y{i}))']
            pbits.extend([compare('u'+str(i),'x'+str(i)),compare('v'+str(i),'z'+str(i))])
        L += [read('contacts',pbits),'prove force(['+','.join('0'for _ in pbits)+'],0,contacts,1)']
        obj=verify(save(title,L))['values']
        for i,(x,a,z,b,y) in enumerate(paths):
            ans=lambda v:[gram(M,image(V,v),1<<j)for j in range(len(V))]
            assert obj[f'z{i}']['answers']==obj[f'r{i}'][0]['answers']==ans(z)
            assert obj[f'y{i}']['answers']==obj[f's{i}'][0]['answers']==ans(y)
            assert obj[f'back{i}']['answers']==ans(x)
if __name__=='__main__':
    cert={}
    with tempfile.TemporaryDirectory()as folder:
        tmp=Path(folder)/'Test.obl'
        one();routed();windows()
    put('native',cert)
    print('native',len(cert),'judgments with inversions',sum(r['reversed']for r in cert.values()))
