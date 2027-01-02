from relink import *
neg=lambda i:(i+3)%6
def draw(ms,rng,still=None):          # a string that gives off no light: no way of the one half is the opposite of one of the other
    while True:
        m=rng.choice(ms)
        SB=[i for i in range(6) if rng.random()<.5]; SA=[i for i in range(6) if neg(i) not in SB]
        if not SA or not SB: continue
        for _ in range(60):
            B=[rng.choice(SB) for _ in range(m)]; A=[rng.choice(SA) for _ in range(m)]
            f=lambda D:(sum(W[i][0] for i in D),sum(W[i][1] for i in D)); a,b=f(A),f(B)
            if (a[0]+b[0],a[1]+b[1])==(0,0) and (still is None or (b==(0,0))==still): return [W[i] for i in A],[W[i] for i in B],b
def light(a):
    seed,mode=a; rng=random.Random(seed); A,B,K=draw((2,3,4,6),rng); w=W[rng.randrange(6)]; s=Net(); s.add(A,B,(0,0)); f0=s.loops(); T=14; P=f0[0][1]
    s.add([(-w[0],-w[1])],[w],(rng.randrange(-3,4)-w[0]*T+0,rng.randrange(-3,4)-w[1]*T)); acts=0
    for t in range(2*T+30): s.beat(); acts+=s.relink(mode=='both')
    l=s.loops(); return acts,f0,w,l
def two(a):
    seed,mode=a; rng=random.Random(seed); A,B,K=draw((2,3,4),rng,True); C,D,Q=draw((3,4,5,6,7),rng,False); s=Net(); s.add(A,B,(0,0)); m=len(C); T=2*m
    s.add(C,D,(-2*Q[0]*-1+rng.randrange(-3,4),-2*Q[1]*-1+rng.randrange(-3,4))); f=s.loops(); acts=0
    for t in range(70): s.beat(); acts+=s.relink(mode=='both')
    l=s.loops(); return acts,f,l,seed
if __name__=='__main__':
    for mode in ('both','active'):
        with Pool() as pool: R=pool.map(light,[(k,mode) for k in range(12000)],300)
        hit=[r for r in R if r[0]]; same=0; other=0; held=0; ex=None
        for a,f,w,l in hit:
            L=[P for n,P in l if n==2]; ok=all(P in ((2*w[0],2*w[1]),(-2*w[0],-2*w[1])) for P in L); same+=ok; other+=not ok; held+=len(L)==0
            if not ok: ex=ex or (f,w,l)
        print(mode,'light at strings that give off none: hits',len(hit),'; all light after it goes along the way of the light that came:',same,'(of these no light free at the end:',held,'); other light:',other,ex,flush=True)
        with Pool() as pool: R=pool.map(two,[(k,mode) for k in range(24000)],300)
        hit=[r for r in R if r[0]]; c=collections.Counter(); ex={}
        for a,f,l,k in hit:
            still=[z for z in f if z[1]==(0,0)][0]; M2=still[0]**2; push=[z for z in l if z[1]!=(0,0) and z[0]**2-sq(*z[1])==M2]; pre=[z for z in f if z[1]!=(0,0) and z[0]**2-sq(*z[1])==M2]
            k2='same loops' if l==f else 'M of the still one, now moving' if len(push)>len(pre) and still not in l else 'other'; c[k2]+=1; ex.setdefault(k2,(f,l,k))
        print(mode,'a still and a moving string: hits',len(hit),dict(c)); print({k:v for k,v in ex.items() if k!='same loops'})
