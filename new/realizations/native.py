"""Run the four native fixtures and reverse every judgment separately."""
from witness import *
import os,hashlib,tempfile,subprocess
sha=lambda a:hashlib.sha256(a).hexdigest()
def fixture(name,L):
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
    axes=['p'+str(i)for i in range(n) if (mask>>i)&1]
    x=axes[0]
    for a in axes[1:]:x=f'other({x},{a})'
    return x
def native(name,d):
    m=len(spec[name]);n=2*m;T=B if n==8 else coord(m)
    base=E[:n]
    A=[list(T[x][y]for y in base) for x in base]
    L=['model '+name+' { port '+array('p'+str(i)for i in range(n))+' compare = '+str(A)+' }']
    Y=d['cycles'][0]['X'];supplied=hyper()if m==4 else base
    for j,x in enumerate(supplied):L.append(f'h{j} = '+fold(x,n))
    for j,r in enumerate(spec[name]):
        L.append(f'g{j*2} = h{j*2}')
        L.append(f'g{j*2+1} = '+(f'other(h{j*2+1},h{2*r})'if r>=0 else f'h{j*2+1}'))
    if m==4:
        L+=['bridge = other(g0,other(g4,g6))','via = turn(bridge,turn(g0,g1))']
        assert Q[103]==Q[112^1]==Q[22^1]==1
    checks={}
    def test(k,terms,expected):
        L.append('read '+k+' = '+array(terms))
        L.append('prove force('+array([0]*len(terms))+',0,other('+k+','+array(expected)+'),0)')
        checks[k]=expected
    marks=['g'+str(j)for j in range(n)]
    if n==8:
        test('crossBridge',[f'compare(p{j},via)'for j in range(8)],[T[a][Y[1]^102]for a in base])
        test('positiveBridge',['compare(g0,g1)','compare(bridge,turn(g0,g1))'],[1,1])
    phases=[];bits=[];z=marks;trace={}
    for t in range(3):
        J=next(c for c in d['cycles']if c['z']==[t]*m)
        for i,j in combinations(range(n),2):
            phases.append(f'compare({z[i]},{z[j]})');bits.append((J['M'][i]>>j)&1)
        w=[]
        for j in range(m):
            a,b=z[2*j:2*j+2];k=f's{t}x{j}';v='br'+k
            L+=[f'{v} = braid({a},{b})',f'{k} = turn({a},{b})']
            trace[v]=[J['X'][2*j]^J['X'][2*j+1],J['X'][2*j]]
            w+=[k,a]
        z=w
    test('allTables',phases,bits)
    test('returned',[f'compare(p{i},other({a},{b}))'for a,b in zip(marks,z)for i in range(n)],[0]*(n*n))
    # Verify powers on an independent basis and on the common probe in the paper.
    # The vector values are never fed back by the host.
    terms=[];out=[]
    for j in range(n):
        a=f'p{j}';v=base[j]
        for r in range(1,d['order']+1):
            k=f'c{j}x{r}';w=a
            for f in reversed(arranged(marks)):w=f'turn({f},{w})'
            L.append(f'{k} = '+w);a=k
            v=action(T,arranged(Y),v)
            for i,b in enumerate(base):
                terms.append(f'compare(p{i},{a})');out.append(T[b][v])
        assert v==base[j]
    test('orbit',terms,out)
    j=0 if m==3 else 3
    eye='g3' if m==3 else 'g2'
    r=(12 if m==3 else 6)%d['order'] or d['order']
    test('scalar',[f'compare({eye},p{j})',f'compare({eye},c{j}x{r})'],[0,d['bit'][12 if m==3 else 6]])
    v=verify(fixture(name,L))['values']
    assert all(vals(v,k)==w for k,w in checks.items())
    for k,w in trace.items():
        for a,e in zip(v[k],w,strict=True):assert a['answers']==[T[e][b]for b in base]
    print(name,'native scalar',v['scalar'],'powers through',d['order'],'order, grades and braids agreed')
def simple():
    L=['model Edges { port [p,q,r,s] compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]] }',
       'one = other(r,p)','two = other(s,p)',
       'read same = [compare(one,s),compare(one,two)]',
       'read extra = [compare(q,s),compare(q,two)]',
       'prove force([0,0],0,same,1)','refute covers([same],extra)','prove covers([same,extra],extra)']
    assert verify(fixture('Edges',L))['values']['extra']==[0,1]
if __name__=='__main__':
    cert={}
    with tempfile.TemporaryDirectory()as td:
        tmp=Path(td)/'control.obl'
        simple()
        for k,t in json.loads(Path('evidence/atlas.json').read_text()).items():native(k,t)
        print('Single reversed verdicts',sum(c['reversed']for c in cert.values()))
        save('native',cert)
