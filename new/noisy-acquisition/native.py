"""Interpreter adapter, single-program replay, explicit post-read fault injection."""
from acquire import *
from source.model import cube,rows,table
from pathlib import Path
from collections import defaultdict
import subprocess,tempfile,os,json,hashlib,sys
def word(V):return '['+','.join(map(str,V))+']'
def add(V):
    if not V:return 'nil'
    if len(V)==1:return V[0]
    k=len(V)//2
    return 'other('+add(V[:k])+','+add(V[k:])+')'
def run(S):
    src=('\n'.join(S)+'\n').encode()
    with tempfile.TemporaryDirectory() as tmp:
        file=Path(tmp)/'Live.obl';file.write_bytes(src)
        p=subprocess.run([os.environ['B'],'run',file],capture_output=True,timeout=240)
        if p.returncode:raise RuntimeError((p.stderr[:370],p.stdout[:270]))
        data=json.loads(p.stdout)['payload']
        assert data['input']['source_sha256']==hashlib.sha256(src).hexdigest()
        return data['result']['values']
def public(n):return table(rows(cube) if n==8 else (36,20,11,4,2,1))
def installed(n,twin=True):
    return [(i^15 if i<16 and twin else i) for i in axes(n)]
def bind(n,twin,mode):
    B=public(n);E=axes(n);F=installed(n,twin);u=(1<<n)-1
    # Exact positive closure of both endpoint menus.
    closure=set(E)
    while True:
        after=closure|{i^j for i in closure for j in closure if dot(i,B[j])}
        if after==closure:break
        closure=after
    assert set(F)<=closure
    N=[f'{a}{i}' for a in 'abef' for i in range(n)]
    def pair(i,j):
        l,a=divmod(i,n);m,b=divmod(j,n)
        return dot(E[a],B[E[b]]) if l==m and l<2 else int({l,m}=={2,3} and a==b)
    S=['model Test {',' port '+word(N),' compare = '+word(word(pair(i,j) for j in range(4*n)) for i in range(4*n)),'}','nil = other(a0,a0)']
    def profile(bank,v):return add([bank+str(j) for j in bits(v)])
    S.append('unit = '+profile('a',B.index(u)))
    for i,a in enumerate(F):
        j=1-i if mode in ('cycle','blocked') and i<2 else i
        tag='f'+str(j)
        if mode=='cycle' and i<2:tag='other(f0,f1)'
        if mode=='shadow' and not i:tag='nil'
        S.extend([f'first{i} = other({profile("a",a)},e{i})',f'last{i} = other({profile("b",F[j])},{tag})'])
        if mode=='alias' and i==0:S.append('copy0 = other(last0,nil)')
        last='copy0' if mode=='alias' and i==0 else f'last{i}'
        S.extend([f'mid{i} = turn(first{i},unit)',f'hold{i} = turn({last},mid{i})' if mode!='skip' or i else 'hold0 = mid0'])
    S.append('receipt = '+add([f'hold{i}' for i in range(n)]))
    return S
def emit(S,n,tag,queries):
    B=public(n)
    names={};output={};byreader=defaultdict(list)
    def launch(a):
        if a not in names:
            names[a]=tag+'v'+str(a)
            S.append(names[a]+' = '+add([f'b{j}' for j in bits(B.index(a))]))
        return names[a]
    for j,(x,y,z) in enumerate(queries):
        if x is None:signal='receipt'
        else:
            if (x,y) not in output:
                k=tag+'p'+str(len(output));X=launch(x);Y=launch(y)
                U=[]
                for i in range(n):
                    d=k+'d'+str(i);b=k+'b'+str(i)
                    S.append(f'{d} = other(turn(hold{i},{X}),{X})')
                    S.append(f'{b} = other(turn({d},{Y}),{Y})')
                    U.append(b)
                S.append(k+' = '+add(U));output[x,y]=k
            signal=output[x,y]
        byreader[z].append((signal,j))
    reads={}
    for z,A in byreader.items():
        key=tag+'r'+str(z)
        S.append('case '+key+'c = '+word(v for v,_ in A))
        S.append(f'read {key} = compare({launch(z)},{key}c)')
        reads[key]=[j for _,j in A]
    return reads,len(output)
def unpack(values,reads):
    out=[None]*sum(map(len,reads.values()))
    for name,J in reads.items():
        for j,b in zip(J,values[name],strict=True):out[j]=b
    assert None not in out
    return out
def release(S,n):
    # Reverse the acquisition after all uses. Test every coordinate of both data banks and tag banks.
    for i in range(n):
        S.append(f'undo{i} = other(unit,turn(first{i},turn(last{i},hold{i})))')
    S.append('case clean = '+word([f'undo{i}' for i in range(n)]))
    for i in range(4*n):
        S.append(f'read clean{i} = compare({"abef"[i//n]}{i%n},clean)')
def receipt(n,T,ask):
    d=distance(n);rep=ceildiv(2*T+1,d);U=(1<<n)-1
    Z=[z for z in enc(axes(n)) for _ in range(rep)]
    return sum(b^dot(U,z) for b,z in zip(ask('bind',[(None,None,z) for z in Z]),Z,strict=True))<=T
def stage(n,twin,mode,T,damage,noisy=True):
    S=bind(n,twin,mode);full=S.copy();log=[];frames=[];history=[];trace=[]
    def ask(kind,Q):
        stage='q'+str(len(log))
        part=S.copy();reads,m=emit(part,n,stage,Q)
        v=unpack(run(part),reads)
        full.extend(part[len(S):])
        history.append((reads,v,Q))
        hits=[j for i,j in damage if i==len(log)]
        if kind=='split' and len(log)==1 and n==6 and twin:
            # Replace a whole valid coded split by the public axis product.
            hits=[i for i,(x,y,z) in enumerate(Q) if dot(x&y,z)!=v[i]]
            assert len(hits)==40
        for j in hits:v[j]^=1
        log.append(dict(kind=kind,bits=len(Q),pairs=m,flips=hits,rawsum=sum(v)))
        for j in hits:v[j]^=1
        return [a^(i in hits) for i,a in enumerate(v)]
    ok=receipt(n,T,ask)
    if ok and mode=='honest':
        rng=Random(n+52)
        pred=acquire(n,T,ask,rng,trace) if noisy else fast(n,lambda Q:ask('pivot',Q),rng,trace)
        assert pred==sorted(installed(n,twin))
        if twin and n==6:assert trace[1]['move']=='pop'
        frames.append(pred)
        release(full,n)
    assert sum(len(b["flips"]) for b in log)<=T
    assert ok==(mode in ('alias','cycle','honest'))
    # A second pass executes every adaptively chosen triple in ONE immutable program.
    v=run(full)
    # Independent evaluation only after the controller has terminated.
    W=installed(n,twin)
    if mode in ('skip','shadow'):W=W[1:]
    if mode=='blocked':W=W[2:]
    for reads,raw,Q in history:
        assert unpack(v,reads)==raw
        oracle=[dot(total(W),z) if x is None else
                (coord(W,x)&coord(W,y)&coord(W,z)).bit_count()%2 for x,y,z in Q]
        assert oracle==raw
    if frames:assert all(v[f'clean{i}']==[0]*n for i in range(4*n))
    artifact=('\n'.join(full)+'\n').encode()
    path=Path('native')/f'R{n}{"U" if twin else "E"}{mode}.obl'
    if '--write' in sys.argv:path.write_bytes(artifact)
    assert artifact==path.read_bytes()
    turns=artifact.count(b'turn(')
    assert turns==2*n-int(mode=='skip')+2*n*sum(t['pairs'] for t in log)+bool(frames)*2*n
    print(path.name,'pass',ok,'reads',sum(t['bits'] for t in log),'turns',turns,'delivered',frames,flush=True)
    return dict(n=n,twin=twin,mode=mode,T=T,accept=ok,output=frames,turns=turns,batches=log,
                sha256=hashlib.sha256(artifact).hexdigest(),trace=trace)
if __name__=='__main__':
    runs=[]
    for n in [6,8]:
        for m in ['honest','skip','blocked','shadow','cycle','alias']:
            runs.append(stage(n,True,m,41 if m=='honest' and n==6 else 2,[(0,0),(1,3)] if m=='honest' else [(0,0),(0,1)]))
        runs.append(stage(n,False,'honest',0,[],False))
    path=Path('data/native.json')
    buf=json.dumps(runs,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(buf)
    assert buf==path.read_text()
