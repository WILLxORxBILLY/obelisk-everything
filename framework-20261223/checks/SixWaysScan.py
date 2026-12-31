"""One pair with signs has six directions (CHAIN step 226). Agent-written, Dec 31, 2026.
1. A crowd on the net of all whole sums of x and y: at a place at most one thing of each of the six kinds x, z = x + y, y, -x, -z, -y, and one nothing. Each seat is taken by chance 1/4, and all within 8 links of the middle. A beat: if just two things are at a place and their sum is one of the six, they become that one and a nothing, or the other way round; then each goes on by its own meaning. Mean of 64 x rounds runs.
   Then with one of the three taken away. By twos: x and -x are one, so any two of two kinds become the third kind, there or back by chance. No act: nothing happens at a place. No tie: at each beat all kinds go on turned by one chance angle.
2. The nets on which the whole-number turn of step 218 comes back: are the things it makes alike all round, in the second and in the fourth power?"""
import numpy as np, itertools, random
from fractions import Fraction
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
            tot=lambda: [sum(cnt(a).sum() for a in n),cnt(n[0]).sum()+cnt(n[1]).sum()-cnt(n[3]).sum()-cnt(n[4]).sum(),cnt(n[1]).sum()+cnt(n[2]).sum()-cnt(n[4]).sum()-cnt(n[5]).sum()]
            if _==0: before=tot()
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
            if _==0: after=tot(); assert before[0]==after[0] and (kind=='by twos' or before==after)      # the count is kept, and the direction, but by twos
            if kind=='no tie':
                r=int(rng.integers(6)); n[:6]=[np.roll(n[k],(D[(k+r)%6][1],D[(k+r)%6][0]),(0,1)) for k in range(6)]
            else: n[:6]=[np.roll(n[k],(D[k][1],D[k][0]),(0,1)) for k in range(6)]
            if t in acc: acc[t]+=(sum(cnt(a) for a in n)/64-1.75)/rounds
    return X,Y,acc
def show(kind,times=(60,120),L=300,rounds=5,R=8):
    X,Y,acc=gas(kind,times,L,rounds,R); r=np.hypot(X,Y); an=np.degrees(np.arctan2(Y,X))%60
    for t,a in acc.items():
        out=[]
        for nm,sel in (('along a link',(an<6)|(an>54)),('between two links',np.abs(an-30)<6)):
            pr=np.array([a[sel&(r>=d)&(r<d+4)].mean() for d in range(12,136,2)]); i=int(pr.argmax()); out.append('%s: highest %.3f at %d'%(nm,pr[i],14+2*i))
        print('  %s, beat %d:'%(kind,t),'; '.join(out),'| within 8 of the middle %.3f | root(3/7) t = %.0f'%(a[r<=8].mean(),(3/7)**.5*t))
print('1. the crowd')
for k in ('all three','by twos','no act','no tie'): show(k)
def things(A):
    n=len(A); seen={tuple(int(i==j) for i in range(n)) for j in range(n)}; todo=list(seen)
    while todo:
        v=todo.pop()
        for a in range(n):
            w=list(v); w[a]=int(sum(v[b] for b in range(n) if A[a][b])-v[a]); w=tuple(w)
            if w not in seen: seen.add(w); todo.append(w)
    return np.array(sorted(seen),dtype=object)
def net(edges,n):
    A=np.zeros((n,n),int)
    for i,j in edges: A[i,j]=A[j,i]=1
    return A
row=lambda n:net([(i,i+1) for i in range(n-1)],n); fork=lambda n:net([(i,i+1) for i in range(n-2)]+[(n-3,n-1)],n)
def arms(*k):
    e=[];m=1
    for a in k:
        p=0
        for _ in range(a): e.append((p,m)); p=m; m+=1
    return net(e,m)
random.seed(226)
def alike(A,p):
    n=len(A); V=things(A); G=2*np.eye(n,dtype=int)-A; r=set()
    for _ in range(12):
        u=np.array([random.randint(-5,5) for _ in range(n)],object); s=u@(G@u)
        if s: r.add(Fraction(int(sum(int(x)**p for x in V@(G@u))),int(s)**(p//2)))
    return len(r)==1
print('2. nets on which the whole-number turn comes back')
for nm,A in [('row of %d'%n,row(n)) for n in range(2,8)]+[('fork of %d'%n,fork(n)) for n in range(4,8)]+[('arms 1 2 %d'%k,arms(1,2,k)) for k in (2,3,4)]:
    print('  %s: %d things in %d directions | alike all round in the second power: %s, in the fourth: %s'%(nm,len(things(A)),len(A),*('yes' if alike(A,p) else 'no' for p in (2,4))))
print('3. the same things by odd and even, another choice of start: the corners of a cube, and arms 1 2 4 (after the sixty-first Ellis run). In whole numbers with minus on every link; then with other signs on the links of the cube (after the Ellis and Maldacena sessions, step 192)')
def made(A,twos,cap=5000):
    n=len(A); seen={tuple(int(i==j) for i in range(n)) for j in range(n)}; todo=list(seen)
    while todo and len(seen)<cap:
        v=todo.pop()
        for a in range(n):
            w=list(v); w[a]=int(sum(A[a][b]*v[b] for b in range(n))-v[a]); w=tuple(x%2 for x in w) if twos else tuple(w)
            if w not in seen: seen.add(w); todo.append(w)
    return len(seen)
for nm,A in (('cube',net([(a,a^(1<<k)) for a in range(8) for k in range(3) if a<a^(1<<k)],8)),('arms 1 2 4',arms(1,2,4))):
    m=made(A,False); print('  %s: by odd and even %d things; in whole numbers %s'%(nm,made(A,True),m if m<5000 else 'more than 5000, stopped'))
links=[(a,a^(1<<k)) for a in range(8) for k in range(3) if a<a^(1<<k)]; faces=[(a,a^p,a^p^q,a^q) for p,q in ((1,2),(2,4),(1,4)) for a in range(8) if not a&p and not a&q]
at={e:i for i,e in enumerate(links)}; good=[]
for sg in itertools.product((1,-1),repeat=12):      # 1 stands for minus in the form, as in `net`
    B=np.zeros((8,8),int)
    for (i,j),x in zip(links,sg): B[i,j]=B[j,i]=x
    if np.linalg.eigvalsh(B)[-1]<2-1e-9 and np.linalg.eigvalsh(B)[0]>-2+1e-9: good.append(sg)
odd=lambda sg:all(sum(sg[at[tuple(sorted((f[i],f[(i+1)%4])))]]==-1 for i in range(4))%2 for f in faces)
B=np.zeros((8,8),int)
for (i,j),x in zip(links,good[0]): B[i,j]=B[j,i]=x
print('  the cube, 4096 ways to put signs on its links: %d in which it comes back; an odd number of pluses round every face in %d of them, and in %d of the others; things made with one such: %d'%(len(good),sum(map(odd,good)),sum(map(odd,itertools.product((1,-1),repeat=12)))-sum(map(odd,good)),made(B,False)))
print('4. all three once more, but all seats taken within 4 links of the middle only; mean of 640 runs')
show('all three',rounds=10,R=4)
print('5. small waves on an even crowd, in the mean (each seat by itself): speed in links for each beat, and damping, for a wave at 0, 15, 30, 45 degrees to a link (the Maldacena session\'s numbers, own program)')
def waves(C,act,d,ks=(.05,),angs=(0,15,30,45)):
    """small waves on an even crowd: each seat taken by chance d; mean change by the act, and its slope; then each kind goes one step on"""
    n=len(C); J=np.zeros((n,n))
    for s in itertools.product((0,1),repeat=n):
        t=act(s)
        if t==s: continue
        for j in range(n):
            w=np.prod([(d if s[i] else 1-d) if i!=j else (1 if s[i] else -1) for i in range(n)])
            for i in range(n): J[i,j]+=w*(t[i]-s[i])
    out=[]
    for a in angs:
        for k in ks:
            q=k*np.array([np.cos(np.radians(a)),np.sin(np.radians(a))]); M=np.exp(-1j*(C@q))[:,None]*(np.eye(n)+J); ev=np.linalg.eigvals(M); w=1j*np.log(ev); go=[x for x in w if abs(x.real)/k>.3 and abs(x.imag)<.05]
            g=[z for z in go if abs(abs(z.real)/k-.68)<.1]; z=min(g,key=lambda z:abs(z.imag)); out.append('%d: %.4f, %.3f'%(a,abs(z.real)/k,abs(z.imag)/k**2))
    return out
h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h),(0,0)])
def fuse(s):
    on=[i for i in range(7) if s[i]]
    if len(on)==2:
        a,b=on
        if b==6: r=((a-1)%6,(a+1)%6)
        elif (b-a) in (2,4): r=((a+1)%6 if b-a==2 else (b+1)%6,6)
        else: return s
        return tuple(int(i in r) for i in range(7))
    return s
four=np.array([(1,0),(0,1),(-1,0),(0,-1)],float)
turn=lambda s: {(1,0,1,0):(0,1,0,1),(0,1,0,1):(1,0,1,0)}.get(tuple(s),tuple(s))
print('  six ways and a nothing, seats 1/4 taken:',waves(six,fuse,.25)); print('  four ways of step 222, seats 1/4 taken:',waves(four,turn,.25))
print('6. a plain wave on a plane that gets lower as in 5, speed 0.6547, damping 0.378, from a weak heap 4 links wide: where the top of its ring is, and speed x beats (after the Maldacena session)')
k=np.linspace(0,1.5,3001)[1:]; dk=k[1]-k[0]; th=np.linspace(0,np.pi,401); J0=lambda z:np.cos(z[...,None]*np.sin(th)).mean(-1)
rs=np.arange(20,180,.5); K=np.array([J0(k*x) for x in rs])
for t in (60,120,180,240): u=(K*(k*np.exp(-k*k*(8+.378*t))*np.cos((3/7)**.5*k*t))).sum(1)*dk; print('  beat %d: top at %.1f, speed x beats %.1f'%(t,rs[u.argmax()],(3/7)**.5*t))
