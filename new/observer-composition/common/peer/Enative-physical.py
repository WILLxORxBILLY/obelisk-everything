"""All-input independent integer arithmetic for the marked profiles."""
from functools import reduce
from operator import xor
if not __debug__:raise RuntimeError('assertions required')
samples=['Lift','Direct']

def linear(A,x):return reduce(xor,(v for i,v in enumerate(A)if x>>i&1),0)
def dot(x,y):return (x&y).bit_count()%2

def audit(n,native):
    name=samples[n==8]
    B=[36,20,11,4,2,1] if n==6 else [22,41,73,134,97,146,148,104]
    A=B+([128,64,512,256] if n==6 else [])
    S=[96,80,136,308,522,521,68,131,304,651] if n==6 else B
    W=[512,832,192,73,125,948,3,515,26,164,1,236,97] if n==6 else [23,142,178,212]
    V=[43,77,113,232]
    dim=len(A); N=1<<n; M=1<<dim
    refs=[1<<i for i in range(dim)]
    frames={'e':refs[:n],'u':[14,13,11,7]+refs[4:n]}
    C=[linear(A,i)for i in range(M)]
    G=[linear(S,i)for i in range(M)]
    D=[i%N for i in G[:N]]
    F=[i//N for i in G[:N]]
    assert len(set(C))==len(set(G))==M
    assert len(set(F))==(16 if n==6 else 1)
    assert all(C[D[i]]==i for i in range(N))
    b=lambda a,x: dot(C[a],x)
    t=lambda a,x:x^(a*b(a,x))
    def word(w,x):
        for v in w:x=t(v,x)
        return x
    for W0 in ([W] if n==6 else [W,V]):
        for x,y in enumerate(G):
            assert word(W0,x)==y and word(W0[::-1],y)==x
        assert all(b(x,y)==b(G[x],G[y]) for x in refs for y in refs)
        print(name,len(W0),'actors',sum(a.bit_count()-1 for a in W0),'independent actor XORs',M,'inputs and inverses')
    erased=sum(word(W[::-1],D[x])!=x for x in range(N))
    assert erased==(60 if n==6 else 0)
    delta=lambda X,Y:b(X,Y)^b(D[X],D[Y])
    changed=sum(delta(X,Y)for X in range(N)for Y in range(N))
    assert changed==(1920 if n==6 else 0)
    print(name,erased,'erasure failures of',N,'and',changed,'altered middle comparisons of',N*N)
    if n==6:
        for e,count in [(4,1920),(6,1536),(8,0)]:
            # Shift Y's two symplectic pairs into a partially shared space.
            def shift(v):return (v%64)^((v>>6)<<(e+2))
            matrices=B+[1<<(6+(i^1))for i in range(e)]
            c=[linear(matrices,v)for v in range(1<<(6+e))]
            right=[shift(v)for v in W]
            for Y in range(N):
                y=Y
                for v in right:y^=v*dot(c[v],y)
                assert y==shift(G[Y])
                for v in right[::-1]:y^=v*dot(c[v],y)
                assert y==Y
            errors=sum(dot(c[G[X]],shift(G[Y]))^b(D[X],D[Y]) for X in range(N) for Y in range(N))
            assert errors==count
            print(e,'auxiliary coordinates, shifted right actor block,',errors,'changed pairings')
    # Compare the actual last-displacement calculation to the independent frame product.
    for tag,frame in frames.items():
        assert all(dot(v,w)==(v==w) for v in frame for w in frame)
        result=[]
        last_changes=0
        for X in range(N):
            x=G[X]
            row=[]
            for Y in range(N):
                y=G[Y]
                d=delta(X,Y)
                assert d==b(x^D[X],y^D[Y])
                raw=0; expect=0
                for v in frame:
                    f=t(v,y); m=t(x,f); h=t(v,m)
                    assert t(v,t(x,t(v,h)))==y
                    raw^=m^h
                    expect^=v*dot(v,X)*dot(v,Y)
                    old=t(v,D[Y]); previous=t(D[X],old)
                    assert b(x,f)^b(D[X],old)==d
                    flip=b(v,m)^b(v,previous)
                    assert flip==d*dot(v,X)
                    last_changes+=flip
                q=raw^Y^(X*b(x,y))
                assert q==expect
                assert raw^Y^(X*b(D[X],D[Y]))==q^(X*d)
                row.append(q)
            assert row[X]==X and all(row[z]==z for z in row)
            result.append(row)
        # Reader equality on a dual basis implies all scalar contractions.
        assert all(b(G[z],q)==dot(z,q) for z in refs[:n] for q in range(N))
        print(name,tag,N*N,'joint products, inverses, reuse and diagonal. Changed terminal hits',last_changes)
    # Recompute every profile and read of the compact native programs.
    P={f'a{i}':i for i in set(W+([] if n==6 else V))}
    for i,x in enumerate(refs):
        P['lift'+str(i)]=G[x];P['back'+str(i)]=x
        if n==8:P['second'+str(i)]=G[x];P['again'+str(i)]=x
    P['damaged']=word(W[::-1],D[1]) if n==6 else word(W[:-1],4)
    rows=(2 if n==6 else 4)*dim+2*n+2*(3+2*n)
    R=dict(allrows=[1]*rows,frame=[0,1],both=[1,1])
    for i,x in enumerate(refs):
        R['err'+str(i)]=[0]*rows
        R['fault'+str(i)]=[b(x,y)for y in (P['damaged'],1 if n==6 else G[4])]
    for tag,frame in frames.items():
        for i,v in enumerate(frame):
            armed=word([15] if n==6 else [3,252],v)
            P['site'+tag+str(i)]=P['live'+tag+str(i)]=v
            P['armed'+tag+str(i)]=armed
            assert b(v,armed)==1
    for tag,frame in frames.items():
        for i,v in enumerate(frame):
            R['hit'+tag+str(i)]=[b(v,P['armed'+f+str(i)])for f in 'eu']
    for k,xyz in enumerate([(1,4,3),(B[4],B[5],B[0 if n==6 else 6])]):
        idx=str(k)
        X,Y,Z=xyz
        x,y,z=[G[a]for a in xyz]
        for p,v in zip('xyz',xyz):
            P[p+'in'+idx]=P[p+'out'+idx]=v;P[p+idx]=G[v]
        P['base'+idx]=D[X]
        for tag,frame in frames.items():
            raw=0
            for i,v in enumerate(frame):
                lane=tag+idx+'l'+str(i)
                m=P['mid'+lane]=t(x,t(v,y))
                h=P['end'+lane]=t(v,m)
                P['undo'+lane]=t(v,t(x,t(v,h)))
                raw^=m^h
            P['sum'+tag+idx]=raw
        R['sensed'+idx]=[b(z,P['sum'+f+idx])for f in 'eu']
        for key,s in [('left',b(z,X)),('right',b(z,Y)),('paired',b(x,y)),('projected',b(D[X],y))]:
            R[key+idx]=[s]*2
        for key,c in [('correct',b(x,y)),('mixed',b(D[X],y))]:
            R[key+idx]=[r^b(z,Y)^(b(z,X)*c)for r in R['sensed'+idx]]
        assert R['correct'+idx]==[0,1]
        print(name,xyz,'correct',R['correct'+idx],'mixed',R['mixed'+idx])
    if native:
        data=native[name]
        assert {k:v for k,v in data.items()if isinstance(v,list)}==R
        def value(v):return 1<<v['id'] if v['kind']=='port' else v['coord']
        assert {k:value(v) for k,v in data.items() if isinstance(v,dict) and v['kind'] in ('port','profile')}==P
    print(len(P),'profiles',len(R),'read columns',rows,'residual vectors')

def replay(native=None):
    for n in [6,8]:audit(n,native)

if __name__=='__main__':replay()
