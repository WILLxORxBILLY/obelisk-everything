import numpy as np, sys, time
rng=np.random.default_rng(226); full=np.uint64(0xFFFFFFFFFFFFFFFF)
bits=lambda sh: rng.integers(0,2**64,sh,dtype=np.uint64)
cnt=lambda a: np.bitwise_count(a).astype(float)
D=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]      # x, z = x + y, y, -x, -z, -y : each is the sum of its two neighbours
def gas(kind,times,L,rounds,R=8):
    T=max(times); c=np.arange(L)-L//2; J,I=np.meshgrid(c,c,indexing='ij'); X=I-J/2; Y=J*3**.5/2; heap=X*X+Y*Y<=R*R; acc={t:np.zeros((L,L)) for t in times}
    for _ in range(rounds):
        n=[bits((L,L))&bits((L,L)) for _ in range(7)]
        for a in n: a[heap]=full
        for t in range(1,T+1):
            if kind!='no act':
                none=[~a for a in n]; h=[]
                for i in range(6):
                    a,b,m=(i-1)%6,(i+1)%6,i; rest=full
                    for k in range(6):
                        if k not in (a,b,m): rest=rest&none[k]
                    p=n[a]&n[b]&none[m]&none[6]&rest; q=none[a]&none[b]&n[m]&n[6]&rest; h.append((p,q,a,b,m))
                if kind!='by twos':
                    for p,q,a,b,m in h: g=p|q; n[a]=n[a]^g; n[b]=n[b]^g; n[m]=n[m]^g; n[6]=n[6]^g
                else:      # x and -x are one: any two of two kinds become the third kind, there or back by chance, and back
                    P=[n[0]|n[3],n[2]|n[5],n[1]|n[4]]; one=lambda u,v:(u^v)
                    s=[(0,3),(2,5),(1,4)]; o=[one(n[u],n[v]) for u,v in s]; z=[~(n[u]|n[v]) for u,v in s]
                    new=[a.copy() for a in n]; r=bits((3,L,L))
                    for k in range(3):
                        a,b=(k+1)%3,(k+2)%3; p=o[a]&o[b]&z[k]&none[6]; q=z[a]&z[b]&o[k]&n[6]
                        for w in (a,b):
                            u,v=s[w]; new[u]=(new[u]&~p)|(q&r[w]); new[v]=(new[v]&~p)|(q&~r[w])
                        u,v=s[k]; new[u]=(new[u]&~q)|(p&r[k]); new[v]=(new[v]&~q)|(p&~r[k]); new[6]=(new[6]&~q)|p
                    n=new
            if kind=='no tie':
                r=int(rng.integers(6)); n[:6]=[np.roll(n[k],(D[(k+r)%6][1],D[(k+r)%6][0]),(0,1)) for k in range(6)]
            else: n[:6]=[np.roll(n[k],(D[k][1],D[k][0]),(0,1)) for k in range(6)]
            if t in acc: acc[t]+=(sum(cnt(a) for a in n)/64-1.75)/rounds
    return X,Y,acc
def show(kind,times=(60,120),L=300,rounds=20):
    t0=time.time(); X,Y,acc=gas(kind,times,L,rounds); r=np.hypot(X,Y); an=np.degrees(np.arctan2(Y,X))%60
    for t,a in acc.items():
        out=[]
        for nm,sel in (('along a link',(an<6)|(an>54)),('between two links',np.abs(an-30)<6)):
            pr=np.array([a[sel&(r>=d)&(r<d+4)].mean() for d in range(12,136,2)]); i=int(pr.argmax()); out.append('%s: highest %.3f at %d'%(nm,pr[i],14+2*i))
        print('%s, beat %d:'%(kind,t),'; '.join(out),'| within 8 of the middle %.3f | 0.655 t = %.0f, t = %d'%(a[r<=8].mean(),.6547*t,t),'| %.0fs'%(time.time()-t0),flush=True)
for k in ('all three','by twos','no act','no tie'): show(k)
