"""Verify the frozen F18 streams. No program, encoder or compiler imports."""
import json,sys
from pathlib import Path
from itertools import combinations,product
from math import prod
F=json.loads(Path("streams.json").read_text())
L=json.loads(Path("ledger.json").read_text())
def run(w,t,x,y):
    vals=[t]
    for c in w:
        a={'3':3,'5':5,'8':8,'x':x,'y':y}[c]
        hit=sum(((t>>i)&1)*((a>>(i^1))&1) for i in range(4))%2
        t^=a*hit
        vals.append(t)
    return vals
def apply(k,x,y):
    return {'3':1,'x35x5x':1-x,'3x5y585x5y385':x&y,'35x85yx5x85yx3':x^y,'x358x5x5x853x3':x}[k]
effects={}
def word_audit():
    for k in ['3','x35x5x','3x5y585x5y385','35x85yx5x85yx3','x358x5x5x853x3']:
        update=k in ('3','x358x5x5x853x3')
        rows=[]
        for x,y,t in product(range(2),repeat=3):
            if t and not update:continue
            v=run(k,t+1,x+1,y+1)
            assert v[-1]==1+(t^apply(k,x,y))
            assert run(k[::-1],v[-1],x+1,y+1)==v[::-1]
            rows.append(v)
        assert max(len(set(u)) for u in zip(*rows))<=3
        effects[k]=(k,0)
        effects[k[::-1]]=(k,0 if update else -1)
def population(n):
    # Bit planes over all alternating arrays. Exclude every possible radical point.
    edges=list(combinations(range(n),2));N=len(edges);M=1<<N
    total=(1<<M)-1
    h=[(total//(1+(1<<2**i)))<<2**i for i in range(N)]
    Q=[];nd=total
    for x in range(1<<n):
        row=[0]*n;z=0
        for (i,j),a in zip(edges,h):
            if x>>i&1:row[j]^=a
            if x>>j&1:row[i]^=a
            if (x>>i)&(x>>j)&1:z^=a
        seen=0
        for a in row:seen|=a
        if x:nd&=seen
        Q.append(z)
    assert nd.bit_count()==prod((2**(2*i-1)-1)*2**(2*i-2) for i in range(1,n//2+1))
    rows=[]
    minus=((1<<n)-(1<<(n//2)))//2
    for q in range(1<<n):
        # Count the weight of the actual role function at each polar law.
        cnt=[0]*(n+1)
        for x,z in enumerate(Q):
            v=total^z if (q&x).bit_count()%2 else z
            i=0
            while v:cnt[i],v=cnt[i]^v,cnt[i]&v;i+=1
        ok=nd
        for j,b in enumerate(cnt):ok&=b if minus>>j&1 else ~b
        bits=ok.to_bytes(M//8,'little')
        rows.extend((q<<N)|a for a in range(M) if bits[a>>3]>>(a&7)&1)
    size=len(rows);assert size in (280,499968)
    return size,[int(''.join('1' if x>>i&1 else '0' for x in rows),2) for i in range(N+n)]
def add(a,b):
    c=a.copy()
    for k,z in b.items():
        r=c.get(k,0)^z
        if r:c[k]=r
        else:c.pop(k,None)
    return c
def mul(a,b):
    c={}
    for i,x in a.items():
        for j,y in b.items():
            t=x&y
            if t:c[i|j]=c.get(i|j,0)^t
    return {k:v for k,v in c.items() if v}
def fold(a):
    v={}
    for x in a:v=add(v,x)
    return v
def check(n):
    data=F[str(n)];bill=L[str(n)]
    extra=json.loads(Path("lift.json").read_text())[str(n)]
    data["lift"]=extra["seq"];bill["lift"]=extra["ledger"]
    N=n*(n-1)//2;d={4:9,6:19}[n]
    size,cols=population(n)
    assert (size-1).bit_length()==d
    U={0:(1<<size)-1};var=lambda x:{1<<x:U[0]}
    raw=[{0:z} if z else {} for z in cols]
    edges=list(combinations(range(n),2))
    def replay(mode,input):
        spec=bill[mode];ops=data[mode]
        r=input+[{}]*(spec['slots']-len(input))
        assert sum(len(o[-1]) for o in ops)==spec['turns']
        assert len(input)==spec['exposed']
        for j,(t,i,k,w) in enumerate(ops):
            assert 0<=t<len(r)
            assert all(0<=p<len(r) and p!=t if a in w else p==-1 for p,a in [(i,'x'),(k,'y')])
            x=r[i];y=r[k]
            op,rev=effects[w]
            if op=='3':r[t]=add(r[t],U);continue
            if op=='x358x5x5x853x3':r[t]=add(r[t],x);continue
            if op=='x35x5x':b=add(x,U)
            elif op=='35x85yx5x85yx3':b=add(x,y)
            else:b=mul(x,y)
            assert r[t]==(b if rev else {}),(n,mode,j)
            r[t]={} if rev else b
        assert not any(r[len(input):])
        return r[:len(input)]
    assert data['pack']+data['unpack']==data['install']
    installed=replay('install',[{}]*d+raw)
    assert not any(installed[d:])
    code=installed[:d]
    assert replay('unpack',code+[{}]*(N+n))==code+raw
    x=[var(i) for i in range(n)];status=[var(n),var(n+1)]
    qx=fold([mul(v,z) for v,z in zip(x,raw[N:])]+
            [mul(z,mul(x[i],x[j])) for z,(i,j) in zip(raw,edges)])
    escapes=0
    if n==6:
        union=0
        for r in code[9:12]:union|=r.get(0,0)
        escapes=size-union.bit_count()
        assert escapes==13888*4
    origin=code[:N-1]+[{}]*(d-N+1)
    if n==6:
        # In an escape word the original three-bit law row is in the odd-axis tag positions.
        for i in range(3):origin[9+i]=add(code[9+i],mul({0:union^U[0]},code[14+i]))
    zerochart=replay('unpack',origin+[{}]*(N+n))[d:]
    assert zerochart[:N]==raw[:N]
    for a in range(1<<n):
        ac=[U if a>>i&1 else {} for i in range(n)]
        row=[{} for _ in range(n)]
        qa=fold(raw[N+i] for i in range(n) if ac[i])
        for z,(i,j) in zip(raw,edges):
            if ac[i]:row[j]=add(row[j],z)
            if ac[j]:row[i]=add(row[i],z)
            if ac[i] and ac[j]:qa=add(qa,z)
        b=fold(mul(l,v) for l,v in zip(row,x))
        fresh=add(U,qa)
        q2=[add(q,mul(fresh,l)) for q,l in zip(raw[N:],row)]
        q0a=add(qa,fold(add(raw[N+i],zerochart[N+i]) for i in range(n) if ac[i]))
        movedTag=add(var(n+2),mul(fresh,add(U,q0a)))
        newcode=replay('pack',[{}]*d+raw[:N]+q2)[:d]
        expected=newcode+ac+[add(v,b) if u else v for v,u in zip(x,ac)]+[add(status[0],b),add(status[1],qx)]
        assert replay('serve',code+ac+x+status)==expected
        assert replay('lift',code+ac+x+status+[var(n+2)])==expected+[movedTag]
    print('verified all literal code streams',n,size,'pairs',escapes,'escape rows',size*(1<<(2*n+2)),'service inputs',size*(1<<(2*n+3)),'with reader bit',flush=True)
if __name__=='__main__':
    word_audit()
    for n in (4,6):check(n)
