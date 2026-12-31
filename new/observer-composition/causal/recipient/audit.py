"""Full literal F18 replay over a column of simultaneous trials.
The verifier's elimination code and Pfaffian are never used by the expected-value oracle.
"""
from native import *
import numpy as np
from functools import cache

@cache
def panel(n,x,y):
    z=0
    for j,(a,b) in enumerate(edges(n)):
        z|=(((x>>a&y>>b)^(x>>b&y>>a))&1)<<j
    return z
def B(n,h,x,y):return (h&panel(n,x,y)).bit_count()&1
@cache
def laws(n):
    # Test determinant by direct binary independence.
    rows=[]
    for k in range(1<<len(edges(n))):
        c=[0]*n
        for i,(u,v) in enumerate(edges(n)):
            if k>>i&1:
                c[u]^=1<<v;c[v]^=1<<u
        S=[0]
        for v in c:S+=list(map(v.__xor__,S))
        if len(set(S))==1<<n:rows.append(k)
    assert len(rows)==(28 if n==4 else 13888)
    return rows
def direct(n,R):
    return [h for h in laws(n) if all(B(n,h,u,v) for u,v in R)]

def patterns():
    root=HERE.parents[1]/'internal/mixed'
    tables=[json.loads((root/f).read_text()) for f in ['tree.json','other.json']]
    ext={(int(sign=='minus'),tuple(map(tuple,C))):tuple(map(tuple,X)) for sign,h,C,X in json.loads((root/'patches.json').read_text())}
    out={h:set() for h in laws(4)}
    for h in out:
        for q in range(16):
            def Q(u):
                p=(q&u).bit_count()
                for j,(x,y) in enumerate(edges(4)):p+=h>>j&u>>x&u>>y&1
                return p&1
            sg=int(sum(map(Q,range(16)))==10);k=0;C=[]
            while k>=0:
                u,v,l,r=tables[sg][k]
                y=B(4,h,u,v) if v>0 else Q(u)^((v<0)*Q(1))
                if y and v>0:C.append((u,v))
                k=r if y else l
            assert k==-1 and len(C)==4
            out[h].add(tuple(C)+ext[sg,tuple(sorted(C))])
    assert sum(map(len,out.values()))==115
    return out
def transcripts(n):
    if n==4:
        for h,q,l in json.loads((HERE.parents[1]/'internal/game/traces.json').read_text()):
            yield h,tuple((u,v) for k,u,v,b in l if v and b)
        return
    local=patterns()
    for h in laws(6):
        A=[2,4,8,16,32];c=next(v for v in A if B(6,h,1,v));A.remove(c)
        F=[v^B(6,h,c,v)^(c*B(6,h,1,v)) for v in A]
        g=sum(B(6,h,F[u],F[v])<<j for j,(u,v) in enumerate(edges(4)))
        image=[0]
        for v in F+[1,c]:image+=list(map(v.__xor__,image))
        for L in sorted(local[g]):
            yield h,((1,c),)+tuple((image[u],image[v]) for u,v in L)

def word_audit():
    K={}
    for r,w in WORDS.items():
        peak=0
        histories=[]
        for a,b,y in itertools.product([1,2],[1,2],[1,2] if r=='C' else [1]):
            def f(x,c):
                t=a if c=='x' else b if c=='y' else int(c)
                return x^(t*B(4,33,t,x))
            p=[y]
            for c in w:p.append(f(p[-1],c))
            t=dict(N=2-a,X=(a-1)^(b-1),A=(a-1)&(b-1),C=a-1)[r]
            assert p[-1]==1+((y-1)^t)
            assert reduce(f,w[::-1],p[-1])==y
            histories.append(p)
        K[r]=max(len(set(row)) for row in zip(*histories))
    return K

def vectors(L,k):
    b=(k+7)//8
    M=np.frombuffer(b''.join(x.to_bytes(b,'little') for x in L),dtype=np.uint8).reshape(-1,b)
    v=np.packbits(np.unpackbits(M,axis=1,bitorder='little')[:,:k],axis=0,bitorder='little')
    return [int.from_bytes(row,'little') for row in v.T.copy()]
def batch(g,case):
    x,y,H,valid,hit=zip(*case);s=len(x);M=(1<<s)-1
    def column(z):return z^M,z,0,0
    def bank(v):return list(map(column,vectors(v,g.pins)))+[column(0)]*(g.size-g.pins)
    R=bank(x);end=bank(y)
    fixed={i:tuple(M*(i>>j&1) for j in range(4)) for i in [3,5,8]}
    legal=vectors(valid,1)[0];accept=vectors(hit,1)[0]
    expected=vectors(H,len(edges(g.n)))
    def act(z):
        a,t=z;u,v,r,s=R[a] if a>=0 else fixed[-a]
        x,y,h,k=R[t];e=(u&y)^(v&x)^(r&k)^(s&h)
        R[t]=x^(u&e),y^(v&e),h^(r&e),k^(s&e)
    for i,z in enumerate(g.ops,1):
        act(z)
        if i==g.checked:
            assert R[g.valid.i]==column(legal) and R[g.s.i]==column(accept)
            for k,p in zip(g.law,expected):
                a,b,c,d=R[k.i]
                assert a^b==M and c==d==0 and not ((p^b)&legal)
        if i==g.contact:assert R[g.site]==(accept,M,0,0)
    assert R==end
    for z in reversed(g.ops):act(z)
    assert R==bank(x)
    return s
def check(n):
    g=Graph(n);h,R=fixture(n);A=tape(n,R);m=manifest(n)
    prefix=R[:1 if n==4 else 5]
    assert direct(n,R)==[h]
    rivals=direct(n,prefix);fail=[k for k in rivals if not B(n,k,2,1<<(n-2))]
    assert (len(rivals),len(fail),fail[0])==((16,6,22) if n==4 else (424,192,4882))
    # Nonunique despite full row rank and all positive.
    def independent(L):
        Y=[0]
        for u,v in L:Y+=list(map(panel(n,u,v).__xor__,Y))
        return len(set(Y))==1<<len(L)
    for pair in itertools.combinations(range(1,1<<n),2):
        if not B(n,h,*pair):continue
        weak=R[:-1]+[pair]
        if independent(weak) and len(direct(n,weak))>1:break
    else:raise AssertionError()
    trials=[]
    def add(ledger,wire,a,v,b,r,y,law):
        ok=int(law is not None);hit=B(n,law,a,v) if ok else 0
        trials.append((call(g,ledger,wire,a,v,b,r,y),call(g,ledger,wire,a,v,b,r^ok,y^(b&hit)),law or 0,ok,hit))
    for a,v,b,r,y in itertools.product(range(1<<n),range(1<<n),range(2),range(2),range(2)):
        add(A,A,a,v,b,r,y,h)
    requestTrials=len(trials)
    # Any single-bit difference in the untrusted packet, synchronized omissions,
    # an underdetermined but genuinely positive independent family and duplicates.
    for j in range(g.w):add(A,A^(1<<j),2,1<<(n-2),1,1,1,None)
    for j in range(m):
        k=(2*n+2)*j
        for mask in [(1<<(2*n+2))-1,1<<(2*n),1<<(2*n+1)]:
            p=A&~(mask<<k)
            add(p,p,2,1<<(n-2),1,0,0,None)
    for record in [weak,R[:-1]+R[:1]]:
        p=tape(n,record);add(p,p,2,1<<(n-2),1,0,0,None)
    total=batch(g,trials);attacks=total-requestTrials
    trials=[];unique=set();seen=set()
    for j,(k,labels) in enumerate(transcripts(n)):
        assert all(B(n,k,u,v) for u,v in labels)
        seen.add(k);unique.add(labels)
        p=tape(n,labels)
        add(p,p,(17*j)&((1<<n)-1),(27*j+3)&((1<<n)-1),j&1,j>>1&1,j>>2&1,k)
    assert len(seen)==len(laws(n))
    if n==6:assert len(unique)==len(trials)==57040
    replay=batch(g,trials)
    records={}
    for kind in ['hit','cold','omit','swap','collude','repeat','prior','miss']:
        x,y,H,ok,hit=fixture_call(g,kind)
        result,c,site,checkpoint=run_slots(g,x)
        assert result==[1+v for v in bits(y,g.size)]
        assert not ok or H==checkpoint[0]
        records[kind]=dict(openLaw=checkpoint[0] if ok else None,valid=ok,hit=hit,
                           private=x>>g.private&1,statusBefore=x>>g.status&1,outputBefore=x>>g.out&1,
                           statusAfter=y>>g.status&1,outputAfter=y>>g.out&1,site=site,
                           effective=c,silent=len(g.ops)-c)
    w=word_audit();assert max(w.values())==3
    data=dict(g.ledger(),proof=R,truth=h,prefix=prefix,rivals=len(rivals),misses=len(fail),firstMiss=fail[0],
              weak=weak,weakRivals=len(direct(n,weak)),submissions=replay,distinct=len(unique),laws=len(seen),
              actorTrials=requestTrials,attacks=attacks,wordPeak=w,cases=records)
    print('Recipients verified',n,data['turns'],'turns and reverse. Full proof runs',replay,'commands',requestTrials,'negative',attacks,flush=True)
    return data
if __name__=='__main__':
    Path('ledger.json').write_text(json.dumps({n:check(n) for n in [4,6]},indent=2)+'\n')
