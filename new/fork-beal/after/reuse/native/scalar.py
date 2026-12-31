"""Run ../acquire.recover with a one-bit answer from each new native invocation."""
import json,sys
from collections import Counter
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import check_output

root=Path(__file__).resolve().parent
sys.path[:0]=[str(root),str(root.parent)]
from routing import Board, fixtures, X, dot
from emit import Circuit
from run import trial,sha,record
from acquire import recover

def scalar_source(b,F,p,x,y,z):
    # Public requests converted to launch coordinates. All return connections
    # are fixed for this invocation sequence. The policy sees only the scalar.
    names=[f'v{i}' for i in b.indices]+['idle','a','b','d','reader']
    values=F+[0,b.inverse[x],b.inverse[y],x,b.inverse[z]]
    matrix=[[b.B(v,w) for v in values] for w in values]
    header='model Query {\n port ['+','.join(names)+']\n compare = '+json.dumps(
        matrix,separators=(',',':'))+'\n}\n'
    for i,j in enumerate(p):
        header+=f'w{i} = '+('idle' if j<0 else 'v'+str(j))+'\n'
    c=Circuit(b)
    c.lines=[]
    c.constants={b.inverse[x]:'a'}
    echo=c.call(b.inverse[x],'b','w')
    v=c.xor('a','d')
    for t in ['a','d',v]:
        echo=c.xor(echo,c.xor(c.turn(t,'b'),'b'))
    c.op('compare','reader',echo,'scalar')
    c.lines.append('case restored = ['+','.join(c.back)+']')
    for i in b.indices:
        c.op('compare',f'v{i}','restored',f'b{i}')
    return header,'\n'.join(c.lines)+'\n'

def collect(binary,b,frame,p,save=False):
    F=getattr(b,frame)
    receipts=[]
    with TemporaryDirectory() as tmp:
        def request(x,y,z):
            header,body=scalar_source(b,F,p,x,y,z)
            src=(header+body).encode()
            if save and not receipts:
                record('Query.obl',src)
            f=Path(tmp)/'Query.obl'
            f.write_bytes(src)
            out=check_output([binary,'run',f.name],cwd=tmp)
            doc=json.loads(out)['payload']
            assert doc['input']['source_sha256']==sha(src)
            v=doc['result']['values']
            assert all(v[f'b{i}']==[0]*b.n for i in b.indices)
            scalar=v['scalar']
            receipts.append(dict(ask=[x,y,z,scalar],source=sha(src),bytes=len(src),
                                 output=sha(out),body=sha(body.encode())))
            return scalar
        got,steps=recover(b.n,request)
    assert [m[:4] for a in steps for m in a['moves']]==[r['ask'] for r in receipts]
    for r in receipts:
        x,y,z,t=r['ask']
        a,y0=b.inverse[x],b.inverse[y]
        assert t==dot(z,b.echo(F,p,a,y0)^b.correction(a,y0))
    header,body=scalar_source(b,F,p,1,2,4)
    assert all(r['body']==sha(body.encode()) for r in receipts)
    ops={s:body.count(s+'(') for s in ['turn','other','compare']}
    return dict(frame=frame,route=p,got=got,receipts=receipts,ops=ops,bodyBytes=len(body))

def transcript(row):
    return [m['ask'] for m in row['receipts']]

def count_maps(b,F,questions):
    """Count every partial return function by collision join of its two halves."""
    tab=[]
    required=0
    for k,(x,y,z,t) in enumerate(questions):
        a,c=b.inverse[x],b.inverse[y]
        required|=(t^dot(z,b.correction(a,c)))<<k
    for v in F:
        line=[]
        for w in F+[0]:
            bits=0
            for k,(x,y,z,t) in enumerate(questions):
                a,c=b.inverse[x],b.inverse[y]
                bits|=dot(z,c^b.T(w,b.T(a,b.T(v,c))))<<k
            line.append(bits)
        tab.append(line)
    m=b.n//2
    left={}
    for p in product(range(-1,b.n),repeat=m):
        code=X(tab[i][j] for i,j in enumerate(p))
        left.setdefault(code,[]).append(p)
    hits=[]
    for tail in product(range(-1,b.n),repeat=m):
        code=X(tab[i+m][j] for i,j in enumerate(tail))
        hits.extend(p+tail for p in left.get(code^required,[]))
    perm=[p for p in hits if min(p)>=0 and len(set(p))==b.n]
    moves=lambda p:sum(i!=j for i,j in enumerate(p))
    out=dict(maps=(b.n+1)**b.n,passes=len(hits),perm=len(perm),
             edits=dict(sorted(Counter(map(moves,hits)).items())))
    if hits:
        out['example']=list(min(perm or hits,key=lambda p:(moves(p),p)))
    return out

def demo(binary,b):
    ok=b.indices
    body=Circuit(b).issue()
    truths={f:collect(binary,b,f,ok,f=='U' and b.n==8) for f in ('E','U')}
    assert all(t['got']==sorted(getattr(b,f)) for f,t in truths.items())
    trace={}
    for from_,to in [('E','U'),('U','E')]:
        questions=transcript(truths[to])
        q=len(questions)
        target=0 if to=='E' else 12
        extras=[(b.L(16),b.L(k),z,dot(z,target)) for k in (32,b.inverse[target]) for z in b.E]
        partial=count_maps(b,getattr(b,from_),questions)
        composite=count_maps(b,getattr(b,from_),questions+extras)
        assert composite['passes']==(0 if from_=='E' else (40 if b.n==6 else 160))
        assert composite['perm']==(14 if from_=='U' and b.n==6 else 0)
        print(b.n,from_,'to',to,'questions',q,'scalar only',partial,'joint',composite)
        trace[from_]=dict(partial=partial,composite=composite)
    p=trace['U']['composite']['example']
    forge=collect(binary,b,'U',p)
    assert forge['got']==truths['E']['got'] and transcript(forge)==transcript(truths['E'])
    assert all(r['body']==forge['receipts'][0]['body']
               for row in truths.values() for r in row['receipts'])
    control=trial(binary,b,body,'Complete','E',ok,ok,False)
    late=trial(binary,b,body,'Late swap','U',ok,p,False)
    early=trial(binary,b,body,'Stable fault','U',p,p,False)
    assert control['profiles']==late['profiles']==early['profiles']
    assert control['verdict']==late['verdict'] and early['verdict'][:2]==[0,0]
    print(b.n,'actual U switches to',p,'recovered',forge['got'],'E')
    print('Per query',forge['ops'],forge['bodyBytes'],'body bytes')
    return dict(n=b.n,good=truths,counts=trace,forged=forge,early=early,late=late)

if __name__=='__main__':
    binary=Path(sys.argv[1]).resolve()
    assert sha(binary.read_bytes())=='b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'
    runs=[demo(binary,Board(*f)) for f in fixtures]
    evidence=(json.dumps(runs,separators=(',',':'))+'\n').encode()
    record('scalar.json',evidence)
    print('PASS',sha(evidence))
