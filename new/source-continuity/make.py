"""Deterministic trace construction and a separate audit of the native braid engine."""
import json,os,subprocess,hashlib,math,tempfile,re
from pathlib import Path
from collections import Counter,defaultdict,deque
from itertools import combinations,product
from functools import reduce
from operator import xor
B={2:[2,1],4:[2,1,8,4],6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def dot(v,w):return (v&w).bit_count()%2
def hit(M,a,b):return dot(reduce(xor,(v for i,v in enumerate(M) if a>>i&1),0),b)
def step(V,i):
    u,v=V[i:i+2]
    return V[:i]+(v^u,u)+V[i+2:]
def sw(s,i):return s[:i]+(s[i+1],s[i])+s[i+2:]
def gram(M,F):return [sum(hit(M,a,b)<<j for j,b in enumerate(F)) for a in F]
def trace(M,F,w):
    U=F;L=tuple(range(len(F)));T=[]
    for i in [None,*w]:
        if i is not None:
            assert hit(M,*U[i:i+2])==1
            U=step(U,i);L=sw(L,i)
        T.append(dict(g=list(U),p=list(L),B=gram(M,U)))
    return T
def makeModel(title,M):
    return ['model '+title+' {',' port ['+','.join('p'+str(i) for i in range(len(M)))+']',
      ' compare = '+str([[v>>i&1 for i in range(len(M))] for v in M]),'}']
def fixture(title,M,F,words):
    src=makeModel(title,M)
    for a in F:
        k=['p'+str(i) for i in range(len(M)) if a>>i&1]
        src.append('v%d = '%a+reduce(lambda a,b:f'other({a},{b})',k))
    src.append('start = ['+','.join(f'v{a}' for a in F)+']')
    checks=[];want=[];rows=[]
    for h,w in enumerate(words):
        T=trace(M,F,w)
        assert T[-1]['g']==list(F)
        row=[f'v{a}' for a in F];old='start'
        for j,i in enumerate(w):
            tag=f'z{h}t{j}'
            src.append(f'{tag} = braid({old},[{i}])')
            old=tag
            l,r=row[i:i+2]
            checks.append(f'compare({l},{r})');want.append(1)
            src.append(f'm{tag} = produce({l},{r})')
            row[i:i+2]=[f'm{tag}',l]
        for i,a in enumerate(F):
            for k in range(len(M)):
                checks.append(f'compare({row[i]},p{k})');want.append(hit(M,a,1<<k))
        rows.append(dict(word=w,trace=T))
    for i in range(0,len(checks),192):
        C=checks[i:i+192];d=want[i:i+192]
        src+=[f'read batch{i} = ['+','.join(C)+']',f'prove force({[0]*len(d)},0,other(batch{i},{d}),0)']
    if title=='Twins':
        # The side field is the permutation of the literal word, never a hidden output of braid.
        src+=['read record = [0,0]','read exchange = [1,0]','refute covers(record,exchange)','prove covers(exchange,exchange)']
    Path('native/'+title+'.obl').write_text('\n'.join(src)+'\n')
    return dict(title=title,M=M,F=F,checks=len(want),rows=rows)
def activate(M,F):
    n=len(F);R={F:()};Q=[F];openings={}
    for x in Q:
        for i in range(n-1):
            if hit(M,*x[i:i+2]):
                openings.setdefault(i,R[x])
                t=step(x,i)
                if t not in R:R[t]=R[x]+(i,);Q.append(t)
        if len(openings)==n-1:break
    assert len(openings)==n-1
    # Every inverse on grades takes two pulses. Their carrier parity is even,
    # so this is NOT the inverse on paths. Use five per inverse in the joint lift.
    words=[w+(i,)*3+tuple(j for j in w[::-1] for _ in range(5)) for i,w in sorted(openings.items())]
    generators=[tuple(trace(M,F,w)[-1]['p']) for w in words]
    assert all(sum(i!=v for i,v in enumerate(p))==2 for p in generators)
    ident=tuple(range(n));grp={ident};queue=[ident]
    for g in queue:
        for t in generators:
            p=tuple(g[j] for j in t)
            if p not in grp:grp.add(p);queue.append(p)
    assert len(grp)==math.factorial(n)
    return words,len(grp)
def run(f,path,expected):
    raw=f.read_bytes()
    lines=raw.splitlines(keepends=True)
    idx=[i for i,a in enumerate(lines) if re.match(b'^(prove|refute) ',a)]
    sha=lambda x:hashlib.sha256(x).hexdigest()
    assert idx
    meta=dict(source=sha(raw),reversed=len(idx))
    for j in range(-1,len(idx)):
        u=lines.copy()
        if j>=0:
            i=idx[j];k=u[i]
            u[i]=(b'refute ' if k.startswith(b'prove ') else b'prove ')+k.split(b' ',1)[1]
        d=b''.join(u);path.write_bytes(d)
        p=subprocess.run([os.environ['B'],'run',path],capture_output=True)
        assert p.returncode==(0 if j<0 else 2),(f,j,p.stderr[:400])
        z=json.loads(p.stdout)['payload'];v=z['result']
        assert z['input']['source_sha256']==sha(d) and v['all_satisfied']==(j<0)
        assert len(v['judgments'])==len(idx) and [a['index']for a in v['judgments'] if not a['satisfied']]==([] if j<0 else [j])
        sh=sha(json.dumps(v['values'],sort_keys=True).encode())
        if j==-1:
            meta.update(values=sh,judgments=v['judgments'])
            vals=v['values']
        assert meta['values']==sh
    def coords(t):return [q['coord'] if q['kind']=='profile' else 1<<q['id'] for q in vals[t]]
    if f.stem=='Plane':
        assert [coords(k) for k in 'opening first second third fourth fifth sixth'.split()]==[[1,2],[3,1],[2,3]]*2+[[1,2]]
        assert vals['hit']==[1]*3
    if f.stem=='Lift':
        assert [coords('q'+str(i))[:2] for i in range(7)]==[[1,2],[3,1],[2,3]]*2+[[1,2]]
        assert [coords('q'+str(i))[2:] for i in range(7)]==[[4,8],[8,4]]*3+[[4,8]]
        assert meta['judgments'][2]['evidence']['collision']==[0,3]
    if f.stem=='Tariff':
        T=trace(B[4],(1,2,6),[0,1,1,1,0,0])
        for j in range(1,7):
            assert coords('s'+str(j))==T[j]['g']
            if j in (1,2,6):
                for k in ['left','right']:assert coords(k+str(j))==T[j]['g']
        assert T[-1]['g']==[1,2,6]
    if f.stem in expected:
        model=expected[f.stem]
        for h,row in enumerate(model['rows']):
            for j,entry in enumerate(row['trace'][1:]):
                # Verify physical comparison rows independently of the engine's internal coordinates.
                ans=[v['answers']for v in vals[f'z{h}t{j}']]
                assert ans==[[hit(model['M'],a,1<<k) for k in range(len(model['M']))]for a in entry['g']]
    return meta
def main():
    allmodels={'Twins':fixture('Twins',B[4],(1,2,4,8),[(0,0,0),(2,2,2)])}
    assert all(t['B']==B[4] for l in allmodels['Twins']['rows']for t in l['trace'])
    for n in (6,8):
        for u in (0,1):
            name='EU'[u]+str(n);F=tuple(1<<i for i in range(n))
            if u:F=(14,13,11,7)+F[4:]
            words,g=activate(B[n],F)
            allmodels[name]=fixture(name,B[n],F,words)
            allmodels[name]['order']=g
            print(name,'loop lengths',list(map(len,words)),'permutations',g)
    with tempfile.TemporaryDirectory() as td:
        meta={f.stem:run(f,Path(td)/'Test.obl',allmodels)for f in sorted(Path('native').glob('*.obl'))}
    print('native files',len(meta),'reversed judgments',sum(x['reversed'] for x in meta.values()))
    Path('data/native.json').write_text(json.dumps(meta,indent=1)+'\n')
    Path('data/paths.json').write_text(json.dumps(allmodels,separators=(',',':'))+'\n')
if __name__=='__main__':main()
