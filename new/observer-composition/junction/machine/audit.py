"""Compare every tap with Joint.obl and check destructive request service."""
from lower import *
from parallel import execute,columns,codes
from itertools import permutations
from tempfile import TemporaryDirectory
import os,subprocess,sys
def raw(x):
    w=[0,1]+[x>>i&1 for i in range(63)]
    for b,i,j in G:w.append(w[i]&w[j] if b else w[i]^w[j])
    return sum(w[j]<<i for i,j in enumerate(O.values()))
def pack(q,a,pop):
    return q+(a<<56)+(pop<<62)
def expected(x,r,n):
    if not r&1:return x
    q=r>>1&((1<<56)-1)
    a=r>>57&63
    pop=(x>>62 if n==63 else int(x>>56==0))
    return q+((a if pop else 0)<<56)+(((pop^1) if n==63 else 0)<<62)+(1<<n)
def records():
    inputs=[];cases=[]
    for op in ['push','pop']:
        for line in (PEER/'evidence'/(op+'.jsonl')).read_text().splitlines():
            d=json.loads(line)
            assert hashlib.sha256(b'read w'+TEXT.split(b'read w',1)[1]).hexdigest()==d['body']
            for u,v in zip(d['inputs'],d['outputs'],strict=True):
                inputs.append(rawpins(u));cases.append(v)
    assert len(inputs)==260
    return inputs,cases
def original(inputs):
    pins=TEXT.decode().splitlines()[1:66]
    bind=['model Joint { case ['+','.join('z'+str(i) for i in range(len(inputs)))+'] }']
    for i,p in enumerate(pins):
        col=[str(i if i<2 else x>>(i-2)&1) for x in inputs]
        bind.append('read '+p.split()[1]+' = ['+','.join(col)+']')
    blob=('\n'.join(bind)+'\nread w').encode()+TEXT.split(b'read w',1)[1]
    with TemporaryDirectory() as d:
        path=Path(d)/'Joint.obl'
        path.write_bytes(blob)
        result=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']
    assert result['input']['source_sha256']==hashlib.sha256(blob).hexdigest()
    V=result['result']['values']
    return [sum(V[k][i]<<j for j,k in enumerate(O)) for i in range(len(inputs))]
def routing():
    for n in range(3,8):
        for m in [1,2,3]:
            for op in permutations(range(n),m):
                z=list(range(n))
                r,c=route(op)
                assert all(abs(c[0]-i)==1 for i in c[1:])
                for u,v in r:
                    assert abs(u-v)==1
                    z[u],z[v]=z[v],z[u]
                assert tuple(z[i] for i in c)==op
                for u,v in reversed(r):z[u],z[v]=z[v],z[u]
                assert z==list(range(n))
    print('Nearest-neighbor moves and exact undo through seven positions',flush=True)
def trace():
    def start(x,a):
        r=raw(x+(a<<56))
        assert r&1
        return r>>1&((1<<56)-1)
    paths=[]
    for a,b in [(1,4),(4,1)]:
        t=start(0,a);q=start(t,b)
        assert raw(pack(q,5,0))&1==0
        steps=[0,t,q]
        for c in [1,4,4,4,4,4,4,4]:steps.append(start(steps[-1],c))
        assert raw(pack(steps[-1],a,0))&1==0
        for i in range(10,0,-1):
            y=expected(pack(steps[i],0,1),raw(pack(steps[i],0,1)),63)
            assert y&((1<<56)-1)==steps[i-1]
            assert y>>56&63==[a,b,1,4,4,4,4,4,4,4][i-1]
        paths.append([str(k) for k in steps])
    return paths
if __name__=='__main__':
    routing();paths=trace();print(paths,flush=True)
    x,cases=records()
    x+=[pack(q,a,a==0) for q in (0,69353063684157,3448637544685005, M-1) for a in range(64)]
    print('Running unmodified body with',len(x),'lanes',flush=True)
    r=original(x)
    for y,z in zip(cases,r):
        if y is None:assert not z&1
        else:assert z&1 and z>>1&((1<<56)-1)==y['code'] and z>>57&63==y['actor']
    for mode in ['taps','raw','edge']:
        b=62 if mode=='edge' else 63
        pairs=[]
        for v,z in zip(x,r,strict=True):
            if mode=='edge':
                if v>>62!=int(v>>56&63==0):continue
                v%=1<<62
            pairs.append((v,v+(z<<63) if mode=='taps' else expected(v,z,b)))
        w=schedule(mode);I,Y=zip(*pairs)
        n=build(mode)[0]
        for t in (T,FAST):
            a=execute(w,columns(I,b),n,len(I),t)
            stop=871 if mode=='taps' else b+1
            assert not any(a[stop:]) and codes(a[:stop],len(I))==list(Y)
        print(mode,len(I),'inputs, fast and narrow F18 passed, all scratch restored',flush=True)
    (HERE/'traces.json').write_text(json.dumps(paths,indent=2)+'\n')
