"""Binary final challenges. No calls to candidate enumeration in the decoder."""
from audit import *
from peer_codes import axis

def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        a=(a<<1)^(0x11b if a&128 else 0)
        b>>=1
    return c
def line(r):
    assert 1<=r<=42
    # 8x8 component queries per evaluating point. The 3rd field component is binary encoded.
    for t in range(6*r):
        a=[1]
        for _ in range(1,r):a.append(mul(t,a[-1]))
        X=[sum(((v>>j)&1)<<i for i,v in enumerate(a))for j in range(8)]
        Y=[sum(((mul(v,v)>>j)&1)<<i for i,v in enumerate(a))for j in range(8)]
        yield [(x,y)for x in X for y in Y]
def witness(w,x,y):
    return (dot(w,x)&dot(w,y))^dot(w,x&y)
def rivals(r):
    return [w for w in range(1,1<<r) if w.bit_count()>=3 and dot(w,w)]
def short(r):
    assert 4<=r<=12
    # Finite rank, disjoint x,y from public seed. Repetitions are actual separate calls.
    from random import Random
    g=Random(19+r);W=rivals(r)
    rows=[];cost=[0]*len(W)
    cap=max(3,r//2)
    while min(cost)<cap:
        opts=[]
        for _ in range(40):
            x=g.randrange(1,1<<r);y=g.randrange(1,1<<r)&~x
            hit=[witness(w,x,y)for w in W]
            opts.append((sum(max(cap-k,0)*h for k,h in zip(cost,hit)),x,y,hit))
        _,x,y,hit=max(opts)
        if _==0:
            w=next(w for w,k in zip(W,cost)if k<cap)
            x=w&-w;y=(w^x)&-(w^x);hit=[witness(w,x,y)for w in W]
        rows.append((x,y));cost=[k+h for k,h in zip(cost,hit)]
    z=axis(r).rows
    dz=min(sum(dot(w,c)for c in z) for w in range(1,1<<r))
    return dict(r=r,pairs=rows,z=z,d1=min(cost),d2=dz,d=min(cost)*dz,
                q=len(rows)*len(z),hits=cost)
def seal(F,plan,ask,repeat=1):
    mismatches=0
    for x,y in plan['pairs']:
        a,b=mix(F,x),mix(F,y)
        for z in plan['z']:
            c=mix(F,z);pred=dot(x&y,z)
            for _ in range(repeat):mismatches+=ask(a,b,c)^pred
    return mismatches
def audit():
    for a in range(1,256):
        assert len({mul(a,b)for b in range(256)})==256
    trials=[]
    for r in [4,6,8,10,12]:
        p=short(r)
        curves=list(line(r));mins=6*r
        for w in rivals(r):
            count=0
            for t,pm in enumerate(curves):
                xs=[];a=1
                for i in range(r):
                    if w>>i&1:xs.append(a)
                    a=mul(t,a)
                u=add(xs)
                v=mul(u,mul(u,u))^add(mul(x,mul(x,x)) for x in xs)
                if v:
                    assert any(witness(w,x,y) for x,y in pm)
                    count+=1
            mins=min(mins,count)
        assert mins>=6*r-3*(r-1)
        p.update(lineMin=mins,lineBound=6*r-3*(r-1))
        trials.append(p)
        print('seal',r,'queries',p['q'],'distance >=',p['d'],'line',mins)
    p=trials[1];F=list(frames(6))
    table=[[seal(X,p,lambda x,y,z:cubic(Y,x,y,z)) for Y in F]for X in F]
    for i,row in enumerate(table):
        assert row[i]==0 and all(t>=p['d']for j,t in enumerate(row)if j!=i)
    save('seal',dict(plan=trials,distance=table))
    print('Rank six actual directed minimum',min(t for row in table for t in row if t))
if __name__=='__main__':audit()
