import sys, itertools, math, time, numpy as np; sys.dont_write_bytecode=True; t0=time.time(); what=sys.argv[1]
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/p366/ten.py').read(); exec(src[src.index('def laws(d):'):src.index('for d in (2,3,4): V,pairs')])
if what=='five':
    V,pairs,no,key,R=laws(5); n=len(no); p=32749; rng=np.random.default_rng(5); C=np.zeros((n+30,n),np.int64)
    for i in range(0,len(R),4000): C=(C+rng.integers(0,p,(n+30,len(R[i:i+4000])))@(R[i:i+4000]%p))%p
    r=rank_mod(C,p); print('5 directions: numbers to choose',n,', rank',r,', laws left',n-r,round(time.time()-t0,1))
if what=='slices':
    # the one law of three directions, in whole numbers, laid into the ten families of flat slices of the net of four
    V3,p3,no3,key3,R3=laws(3); u,s,vt=np.linalg.svd(R3.astype(float)); v=vt[-1]; v/=abs(v[abs(v)>1e-9]).min(); w=np.round(v).astype(np.int64); print('the law of three directions in whole numbers:',sorted(set(w.tolist())),'; exact:',not (R3@w).any())
    V,pairs,no,key,R=laws(4); L=[]
    for kind in [('0',i,None) for i in range(4)]+[('=',i,j) for i in range(4) for j in range(i+1,4)]:
        def up(x):
            x=list(x)
            if kind[0]=='0': x.insert(kind[1],0); return tuple(x)
            i,j=kind[1:]; return tuple(x[:j]+[x[i]]+x[j:])
        q=np.zeros(len(no),np.int64); ok=True
        for a,b,o in p3:
            t=(V.index(up(V3[a])),V.index(up(V3[b])),up(o)); ok&=t in pairs; q[no[key(*t)]]=w[no3[key3(a,b,o)]]
        L.append(q); ok&=not (R@q).any(); print('  slice',kind,'is a law, exactly:',ok)
    print('the ten are independent, exact rank',rank_mod(np.array(L)),round(time.time()-t0,1))
if what=='irregular':
    sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p358'); from net import cubes6, cubes5
    for name,T,s,jit in (('cut in six, points moved',cubes6(3),(3,3,3),.08),('cut in five, points moved',cubes5(4),(4,4,4),.08)):
        rng=np.random.default_rng(7); wr=lambda p:tuple(int(x)%k for x,k in zip(p,s)); P={}; pos={}
        for t in T:
            for p in t: 
                if wr(p) not in P: P[wr(p)]=len(P); pos[wr(p)]=rng.normal(size=3)*jit
        X=lambda p:np.array(p,float)+pos[wr(p)]; E={}; vec=[]; no={}
        for t in T:
            e=[]
            for i,j in itertools.combinations(range(4),2):
                a,b=t[i],t[j]; d=tuple(np.subtract(b,a)); k=min((P[wr(a)],P[wr(b)],d),(P[wr(b)],P[wr(a)],tuple(-x for x in d)))
                if k not in E: E[k]=len(E); A,B=(a,b) if k[0]==P[wr(a)] and k[2]==d else (b,a); vec.append((k[0],k[1],X(B)-X(A)))
                e.append(E[k])
            for a,b in itertools.product(e,e): no.setdefault((min(a,b),max(a,b)),len(no))
        R={}
        for (a,b),j in no.items():
            for x,y in {(a,b),(b,a)}:
                f,g,v=vec[y]
                for i in range(3): r=R.setdefault((x,g,i),{}); r[j]=r.get(j,0)+v[i]; r=R.setdefault((x,f,i),{}); r[j]=r.get(j,0)-v[i]
        Q=np.zeros((len(no),len(no)))
        for r in R.values(): j=np.fromiter(r,int); x=np.fromiter(r.values(),float); Q[np.ix_(j,j)]+=np.outer(x,x)
        ev=np.linalg.eigvalsh(Q); print('three directions,',name,': points',len(P),'links',len(E),', numbers to choose',len(no),', laws left',int((ev<1e-9*ev[-1]).sum()),'; smallest',[float('%.1e'%x) for x in ev[:3]],round(time.time()-t0,1),flush=True)
