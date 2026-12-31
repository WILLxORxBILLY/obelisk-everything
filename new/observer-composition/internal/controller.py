"""One static F18 net. All control from earlier replies. No runtime table or supplied flags."""
from pivot import *
from route.switch import route,read,normalize
from pair import width,code,pairs
import struct,hashlib,json
from collections import Counter
here=Path(__file__).resolve().parent
def records(n):
    buf=(here.parent/'receipt/law'/f'paths{n}.bin').read_bytes()
    return list(struct.iter_unpack('<HHB%ds'%(3*n*(n-2)),buf))
def column(X):return int(''.join('1' if x else '0' for x in reversed(X)),2)
def packed(ops):return b''.join(struct.pack('<HH',*op) for op in ops)
def digest(ops):return hashlib.sha256(packed(ops)).hexdigest()
def machine(n,short=False):
    b,r,plan,h,cert=build(n)
    trials=records(n);q=(len(pairs(n))-1 if short else len(r));M=(1<<len(trials))-1
    replies=[column([s[3*i+2]&1 for _,_,_,s in trials]) for i in range(q)]
    # Columns prune unreachable labels and merge already available equal signals offline.
    S=[];ops=[];undo=[];bill=Counter();phases=[];tests=[]
    def slot(name):S.append(name);return len(S)-1
    def bank(name,L):return [slot(name+str(i)) for i in range(L)]
    def issue(k,v):
        ops.extend(v);bill[k]+=len(v)
    def borrow(k,g):
        issue(k,g);undo.extend(g)
    one,two,three,five,eight=[slot('p'+str(i)) for i in (1,2,3,5,8)]
    left,right=bank('bus',2)
    def word(t,x,y,w):
        A={'1':one,'2':two,'3':three,'5':five,'8':eight,'x':x,'y':y}
        return [(A[j],t) for j in w]
    def cp(t,x):return word(t,x,None,'x35x5x3')
    hooks={u:slot('hook'+str(u)) for u in range(1,1<<n)}
    mixed={u:slot('mix'+str(u)) for u in hooks}
    role={v:slot('role'+str(v)) for i in range(n) for v in [2<<i,(2<<i)+1]}
    ref=slot('ref')
    evidence=[bank('q%d_'%i,2*n+2) for i in range(q)]
    qr=bank('label',n)
    raw=bank('raw',len(h)+n)
    C=bank('key',width(n))
    def checkpoint(name,**more):phases.append(dict(name=name,end=len(ops),**more))
    idx={};where={0:one,M:two};values={one:0,two:M}
    def evalw(v):
        if isinstance(v,int):return [one,two][v]
        i=v.i
        if i in idx:return idx[i]
        assert i>=len(r),('early read',i)
        _,*pins,k=b.ops[i-len(r)]
        T=[evalw(Wire(b,p)) for p in pins]
        u=values[T[0]]
        z=(M^u) if k=='N' else (u^values[T[1]]) if k=='X' else (u&values[T[1]])
        if z not in where:
            t=slot('gate'+str(i))
            g=word(t,T[0],T[-1],spell(b.ops[i-len(r)]))
            borrow('decision',g)
            where[z]=t;values[t]=z
        idx[i]=where[z]
        return idx[i]
    def selector(vec):
        leaves={0:1}
        for j,x in enumerate(vec):
            leaves={a+(k<<j):p&(x^(1-k)) for a,p in leaves.items() for k in (0,1) if not isinstance(p,int) or p}
        out={};allseen=0
        for a,v in leaves.items():
            t=evalw(v)
            if t==one:continue
            assert a and not values[t]&allseen
            allseen|=values[t];out[a]=t
        assert allseen==M
        return out
    single=slot('single')
    def safe_route(d,bank,to):
        if two in d.values():
            assert len(d)==1
            return [(three,single)]+route({next(iter(d)):single},bank,to,one)+[(three,single)]
        return route(d,bank,to,one)
    def sense(X,Y,answer):
        issue('forward routing',X+Y)
        tests.append(len(ops))
        issue('contact',[(left,right)])
        issue('rail read',read(left,right,answer,one,two,False)[1:])
        issue('normalization',normalize(right,answer,two,three,five,eight))
    for i,(request,record) in enumerate(zip(plan,evidence)):
        start=len(ops);address=request[:-1];u,v=address[:n],address[n:]
        A=[evalw(x) for x in address]
        allow=evalw(request[-1])
        U=selector(u);V=selector(v)
        for k,t in enumerate(A):
            issue('receipt labels',cp(record[k],t))
        reply=record[-2]
        X=safe_route(U,mixed,left);Y=safe_route(V,hooks,right)
        sense(X,Y,reply)
        idx[i]=reply;values[reply]=replies[i];where.setdefault(replies[i],reply)
        issue('eligibility',word(record[-1],reply,allow,'3x5y585x5y385'))
        Z=selector(add(v,scale(r[i],u)))
        issue('reverse routing',safe_route(Z,hooks,right)[::-1]+X[::-1])
        checkpoint('B'+str(i+1),u=list(U),v=list(V),z=list(Z),turns=len(ops)-start)
    for j in range(len(h)):issue('write B',cp(raw[j],evalw(h[j])))
    issue('decision inverse',undo[::-1])
    checkpoint('law')
    firstQ=len(ops)
    scratch=slot('negative')
    for j,a in enumerate(qr):
        x=2<<j
        X=safe_route({1:two},{1:ref},left)
        Y=safe_route({x:two},role,right)
        sense(X,Y,a)
        neg=word(scratch,a,None,'x35x5x')
        issue('role complement',neg)
        issue('reverse routing',route({x:scratch,x+1:a},role,right,one)[::-1]+X[::-1])
        issue('role complement',neg[::-1])
        issue('write Q',cp(raw[len(h)+j],a))
        checkpoint('Q'+str(j+1))
    install=len(ops)
    streams=json.loads((here/'code/streams.json').read_text())[str(n)]
    size=json.loads((here/'code/ledger.json').read_text())[str(n)]
    shared=bank('processor',max(size[k]['slots'] for k in ['serve','install']))
    def attach(k,s):
        perm=s+shared[:size[k]['slots']-len(s)]
        for t,x,y,w in streams[k]:
            issue(k,word(perm[t],perm[x] if x!=-1 else None,perm[y] if y!=-1 else None,w))
    attach('install',C+raw)
    checkpoint('installed')
    stop=len(ops)
    incoming=[bank('act%d_'%j,n) for j in range(2)]
    returned=[bank('undo%d_'%j,n) for j in range(2)]
    target=bank('target',n)
    flags=bank('flag',8)
    J=slot('middle')
    release=None
    for i,a in enumerate(incoming+returned):
        if i>=2:
            issue('recover actors',word(a[0],J,None,'x35x5x' if i==2 else 'x35x5x3')+
                 word(a[2],J,None,'x35x5x3' if i==2 else 'x35x5x'))
        attach('serve',C+a+target+flags[2*i:2*i+2])
        if i==0:issue('capture',cp(J,target[0]))
        if i==1:release=len(ops)
        checkpoint(['middle','outer','undo0','undo1'][i])
    issue('clear mark',cp(J,returned[1][0])[::-1])
    checkpoint('done')
    assert all(x not in incoming[0]+incoming[1] and y not in incoming[0]+incoming[1] for x,y in ops[release:])
    assert all(a!=t and a is not None and t>=5 for a,t in ops) and len(S)<65536
    assert sum(bill.values())==len(ops)
    return dict(n=n,short=short,names=S,ops=ops,phases=phases,tests=tests,evidence=evidence,roles=qr,raw=raw,
       C=C,ins=incoming,out=returned,x=target,F=flags,J=J,firstQ=firstQ,install=install,stop=stop,
       slots=len(S),acquireSlots=incoming[0][0],bill=bill,turns=len(ops),sha=digest(ops))
if __name__=='__main__':
    for n in [4,6]:
        d=machine(n)
        print(n,d['firstQ'],d['turns'],d['slots'],d['bill'])
