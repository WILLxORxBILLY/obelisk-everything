"""Native discovery. The learner sees a single compare bit at the end of each assay."""
from cold import *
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


def bank(key,F,start,mode):
    n=len(start); kind='Seek' if mode=='turn' else 'Scan'
    L=model(kind+key,F)+[f'h{i} = {expr(v)}'for i,v in enumerate(start)]
    cur=[f'h{i}'for i in range(n)];w=[];reads=[];bits=[]
    def act(i,j):
        t=len(w);w.append([i,j])
        if mode=='braid':L.append(f'pair{t} = braid({cur[i]},{cur[j]})')
        L.append(f'z{t} = turn({cur[i]},{cur[j]})')
        if mode=='turn':cur[j]=f'z{t}'
        else:cur[i],cur[j]=f'z{t}',cur[i]
    def read(label):
        k=len(bits);L.append(f'v{k} = compare({cur[0]},{cur[1]})')
        if mode=='turn':
            raw=('\n'.join(L)+'\n').encode()
            b=execute(raw)['values'][f'v{k}']
            reads.append(dict(step=len(w),source=sha(raw),bit=b))
            bits.append(b);return b
        bits.append(None)
    if mode=='turn':
        answer,depth,found=discover(n,act,read,T[n-2],READ[n-2])
    else:
        path=plan(n);read('entry')
        for i,j in path:act(i,j);read('next')
        raw=('\n'.join(L)+'\n').encode()
        val=execute(raw)['values']
        bits=[val[f'v{i}']for i in range(len(bits))]
        reads.append(dict(step=len(w),source=sha(raw),bits=bits))
        answer=decode(n,bits)
        for i,j in reversed(path):act(j,i)
    control=json.loads(Path('data/traces.json').read_text())[key][mode]
    assert list(answer)==control['answer'] and w==control['word']
    assert bits==[p['bit'] for p in control['trace']]
    # These checks are additional audit outputs, excluded from learner access.
    final=[B(F,v,1<<l) for v in start for l in range(n)]
    outputs=[f'v{i}'for i in range(len(bits))]+[f'compare({a},p{l})' for a in cur for l in range(n)]
    L+=['read results = ['+','.join(outputs)+']',f'prove force({[0]*len(outputs)},0,other(results,{bits+final}),0)']
    vals=verify(save(kind+key,L))['values']
    A=list(start)
    def check(v,m):assert v['answers']==[B(F,m,1<<l)for l in range(n)]
    for t,(i,j)in enumerate(w):
        if B(F,A[i],A[j]):A[j]^=A[i]
        check(vals[f'z{t}'],A[j])
        if mode=='braid':
            A[i],A[j]=A[j],A[i]
            p,q=vals[f'pair{t}'];check(p,A[i]);check(q,A[j])
    assert A==list(start)
    cert[kind+key]['assays']=reads
    print(kind+key,'bits',len(bits),'actions incl undo',len(w),'assay launches',len(reads),'assay prefix actions',sum(x['step']for x in reads))

def separation():
    # Two cold inputs with 59 identical zero samples. Compute the left
    # displacement once since the two inputs have the same M,a.
    k=6
    m,x,y=json.loads(Path('data/cert.json').read_text())[-1]['witness'][-1]
    # Two possible right roles. Only the first has nonzero attachments.
    G=input_table(k,m,x,y)+(0,)
    L=model('Omission',G)+['z0 = p0']
    for t,i in enumerate(T[k],1):L.append(f'z{t} = turn(p{i+2},z{t-1})')
    def pair(t):return f'[compare(z{t},p1),compare(z{t},p8)]'
    L+=['read prefix = ['+','.join(map(pair,READ[k][:-1]))+']',
        'read last = '+pair(READ[k][-1]),'read linked = [1,0]',
        'refute derive(prefix,linked)','prove derive([last],linked)',
        'prove force([0,0],0,linked,"free")','refute covers([0,0],linked)']
    r=verify(save('Omission',L))['values']
    assert r['prefix']==[[0,0]]*59 and r['last']==[1,0]
    L=model('Exchange',graph(3,[(1,2)]))+[
        'read values0 = [compare(p0,p1),compare(turn(p2,p0),p1)]',
        'pair = braid(p2,p0)','read values1 = [compare(p0,p1),compare(p2,p1)]',
        'refute covers(values0,values1)','prove force(values0,0,values1,"free")']
    r=verify(save('Exchange',L))['values']
    assert r['pair'][1]['answers']==[0,1,0]
    L=model('Individuals',graph(3,[(0,2),(1,2)]))+[
        'read ports0 = [p0,p1]','read replies = [compare(p0,p2),compare(p1,p2)]',
        'read retained = [1,0]','refute covers(replies,retained)',
        'prove force(replies,1,retained,"free")','refute derive([replies],retained)']
    r=verify(save('Individuals',L))['values']
    assert [u['id'] for u in r['ports0']]==[0,1] and r['replies']==[1,1]

cert={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'trial.obl'
    separation()
    for key,(F,P) in fixtures().items():
        for mode in ['turn','braid']:bank(key,F,P,mode)
print('native files',len(cert),'individual judgment reversals',sum(a['reversed']for a in cert.values()))
write('native',cert)
