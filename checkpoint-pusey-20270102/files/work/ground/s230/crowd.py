import numpy as np, time
rng=np.random.default_rng(230); full=np.uint64(0xFFFFFFFFFFFFFFFF)
bits=lambda sh: rng.integers(0,2**64,sh,dtype=np.uint64)
cnt=lambda a: np.bitwise_count(a).astype(float)
D=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; SW={0:((1,2),(4,5)),1:((0,5),(2,3)),2:((0,1),(3,4))}
def gas(kind,times,L,rounds,R=8):
    T=max(times); c=np.arange(L)-L//2; J,I=np.meshgrid(c,c,indexing='ij'); X=I-J/2; Y=J*3**.5/2; heap=X*X+Y*Y<=R*R; acc={t:np.zeros((L,L)) for t in times}
    for rd in range(rounds):
        n=[bits((L,L)) for _ in range(6)]
        for a in n: a[heap]=full
        for t in range(1,T+1):
            tot=lambda: [sum(cnt(a).sum() for a in n)]+[sum(D[i][q]*cnt(n[i]).sum() for i in range(6)) for q in (0,1)]
            if rd==0: before=tot()
            if kind=='balanced':
                two=[n[i]&n[i+3] for i in range(3)]; one=[n[i]^n[i+3] for i in range(3)]; none=[~(n[i]|n[i+3]) for i in range(3)]; g=[np.zeros((L,L),np.uint64) for _ in range(3)]
                for w in range(3):
                    a,b=(w+1)%3,(w+2)%3; m=one[w]&((two[a]&none[b])|(two[b]&none[a])); g[a]|=m; g[b]|=m
                for i in range(6): n[i]=n[i]^g[i%3]
            if kind=='any':
                r1,r2=bits((2,L,L)); pick=[r1&r2,r1&~r2,~r1&r2]
                there=[n[i]|n[i+3] for i in range(3)]
                m=[pick[w]&there[w] for w in range(3)]
                for w in range(3):
                    for a,b in SW[w]: d=(n[a]^n[b])&m[w]; n[a]=n[a]^d; n[b]=n[b]^d
            if rd==0: after=tot(); assert before[0]==after[0] and (kind=='any' or before==after)
            n=[np.roll(n[k],(D[k][1],D[k][0]),(0,1)) for k in range(6)]
            if t in acc: acc[t]+=(sum(cnt(a) for a in n)/64-3)/rounds
    return X,Y,acc
def show(kind,times=(60,120),L=300,rounds=5,R=8):
    t0=time.time(); X,Y,acc=gas(kind,times,L,rounds,R); r=np.hypot(X,Y); an=np.degrees(np.arctan2(Y,X))%60
    for t,a in acc.items():
        out=[]
        for nm,sel in (('along a link',(an<6)|(an>54)),('between two links',np.abs(an-30)<6)):
            pr=np.array([a[sel&(r>=d)&(r<d+4)].mean() for d in range(12,136,2)]); i=int(pr.argmax()); out.append('%s: highest %.3f at %d'%(nm,pr[i],14+2*i))
        print('  %s, beat %d:'%(kind,t),'; '.join(out),'| within 8 of the middle %.3f | t / root 2 = %.0f'%(a[r<=8].mean(),t/2**.5),'| %.0fs'%(time.time()-t0),flush=True)
show('balanced'); show('balanced',R=4,rounds=10); show('any'); show('none')
