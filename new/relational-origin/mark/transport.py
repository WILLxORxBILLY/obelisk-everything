"""Replay actual peer words, each Gate by F18, on every input and its inverse."""
from native_mark import *
sets={6:[[512,832,192,73,125,948,3,515,26,164,1,236,97]],8:[[23,142,178,212],[43,77,113,232]]}
def installation(n,actors):
    B,E,U=bank(n);D=inv(B);q=1<<n
    if n==6:
        J=B+[128,64,512,256]
        G=[96,80,136,308,522,521,68,131,304,651]
        residual=[1,1,2,4,8,8]
    else:J=B;G=D;residual=[0]*8
    N=len(J);A=[1<<i for i in range(N)]
    pol=lambda x,y:dot(apply(J,x),y)
    defect=[add(1<<i for i,t in enumerate(E)if pol(v,t)^pol(D[j],D[i])) for j,v in enumerate(E)]
    assert rank(defect)==N-n and all(pol(x,y)==pol(apply(G,x),apply(G,y))for x in A for y in A)
    assert all(apply(G,x)==apply(D,x)^(apply(residual,x)<<n) for x in range(q))
    if n==6:assert defect==[4,4,3,48,8,8] and D==[32,16,8,52,10,9]
    else:assert D==J and all(not pol(v,w)for v in actors for w in actors)
    def follow(x,seq):
        path=[x]
        for v in seq:path.append(path[-1]^(v*pol(v,path[-1])))
        return path
    paths=[follow(x,actors)for x in range(1<<N)]
    back=[follow(p[-1],actors[::-1]) for p in paths]
    assert all(p==u[::-1]and p[-1]==apply(G,p[0])for p,u in zip(paths,back))
    lost=sum(follow(apply(D,x),actors[::-1])[-1]!=x for x in range(q))
    assert lost==q-(q>>(N-n))
    header=head(A,pol);z=header[:]
    put=lambda e:emit(z,e)
    W=[put(profile(v,A))for v in actors]
    def wire(x,w):
        for v in w:x='turn('+v+','+x+')'
        return put(x)
    # Native all-input evaluations, with the actual forward result as the inverse input.
    vals=[wire(profile(x,A),W) for x in range(1<<N)]
    undo=[wire(v,W[::-1])for v in vals]
    read(z,'forward',vals,J);read(z,'restored',undo,J)
    z+=['prove covers(forwardb0,forwardb0)','refute covers(forwardb0,forwardb1)']
    # Reproducibly build the full native batch in memory, archive the compact basis fixture below.
    res=native('\n'.join(z)+'\n')
    assert extract(res,'forward',N)==[p[-1]for p in paths]
    assert extract(res,'restored',N)==list(range(1<<N))
    z=z[:len(header)+len(W)]
    v=[wire(profile(x,A),W)for x in A]
    read(z,'map',v,J);read(z,'undo',[wire(t,W[::-1]) for t in v],J)
    terms=[];bad=[];aux=[]
    for F in [E,U]:
        for x,y,t in [(1,2,4),(1,1,1),(7,39,11),(0,7,4)]:
            X,Y,T=[wire(profile(h,A),W) for h in (x,y,t)]
            S=put(combine(diff(put(diff(profile(v,A),X)),Y)for v in F))
            # Auxiliary parts remain attached to transported operands. The resident signal has none.
            P=put(diff(T,S))
            terms.append(P)
            aux.extend(wire(j,W[::-1]) for j in (X,Y,T))
            bad.append(apply(G,t) if dot(t,product(F,x,y)) else 0)
    read(z,'coupled',terms,J);read(z,'retained',aux,J)
    corrupt=[wire(profile(apply(D,x),A),W[::-1])for x in range(q)]
    read(z,'clear',corrupt,J)
    z+=['prove covers(mapb0,mapb0)','refute covers(undob0,undob1)']
    res=store('Wire'+str(n)+'x'+str(actors[0]),z)
    assert extract(res,'map',N)==G and extract(res,'undo',N)==A
    assert extract(res,'coupled',N)==bad and bool(bad[0])!=bool(bad[4])
    assert extract(res,'retained',N)==[1,2,4,1,1,1,7,39,11,0,7,4]*2
    assert sum(y!=x for x,y in enumerate(extract(res,'clear',N)))==lost
    active=Counter(sum(x!=y for x,y in zip(p,p[1:]))for p in paths[:q])
    print(n,actors,'basis XORs separately',sum(v.bit_count()-1 for v in actors),'defect',defect,'native forwards and inverses',len(paths),'active initialized',dict(sorted(active.items())),'failed clear',lost,'twin signal',bad)
    return dict(J=J,actors=actors,D=D,G=G,defect=defect,active=active,lost=lost,paths=paths)
if __name__=='__main__':
    save('wires.json',json.dumps({n:[installation(n,a)for a in A]for n,A in sets.items()},separators=(',',':'))+'\n')
