"""The register's own turn, in balance, as the only act of a crowd (CHAIN step 230). Agent-written, Dec 31, 2026.
Seats at a place: one for each of the six things of one pair with signs, in the ring x, z = x + y, y, -x, -z, -y. Kinds: x, z, y by odd and even.
1. The turn by a thing w, v becomes v - (v|w) w, for all others of w at its place at one beat, on all 64 states: when are they in balance? The act is that turn, if just one kind can do it. 2. Small waves on an even crowd, in the mean. 3. Crowds: each seat taken by chance 1/2, all within a few links of the middle; act, then each thing goes on by its own meaning; mean of 320 or 640 runs."""
import numpy as np, itertools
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
h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)])
print('1. and 2.')
def refl(w): # turn by kind w: swaps the other two kinds; x -> x + y = z by y, y -> y + x = z by x, x -> x - z = -y by z
    m={0:{2:1,1:2,5:4,4:5},1:{0:5,5:0,2:3,3:2},2:{0:1,1:0,3:4,4:3}}[w]; return m
vec=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
G=np.array([[2,-1],[-1,2]])
for w in range(3):
    for i in range(6):
        if i%3!=w: 
            v=vec[i]-(vec[i]@G@vec[w])*vec[w]; assert (vec[refl(w)[i]]==v).all(),(w,i)
print('  the three turns are v - (v|w) w: checked')
def options(s):
    out=[]
    for w in range(3):
        if s[w] or s[w+3]:
            m=refl(w); t=list(s)
            for i in range(6):
                if i%3!=w: t[m[i]]=s[i]
            if sum((vec[i]@G@vec[w]) for i in range(6) if s[i] and i%3!=w)==0 and tuple(t)!=s: out.append((w,tuple(t)))
    return out
cnt={}
for s in itertools.product((0,1),repeat=6):
    o=options(s); k=tuple(s[i]+s[i+3] for i in range(3)); cnt.setdefault((tuple(sorted(k)),len(o)),0); cnt[(tuple(sorted(k)),len(o))]+=1
print('  numbers of each kind (sorted), how many turners have balanced others and change something: states',cnt)
def act(s):
    o=options(s); return o[0][1] if len(o)==1 else s
assert all(act(act(s))==s for s in itertools.product((0,1),repeat=6)); print('  its own way back: yes')
A=[]
for s in itertools.product((0,1),repeat=6):
    t=act(s)
    if t!=s: A.append([a-b for a,b in zip(t,s)])
print('  kept amounts at a place:',6-np.linalg.matrix_rank(np.array(A)))
for d in (.5,.25): print('  small waves, seats',d,'taken:',waves(six,act,d))
print('3. crowds')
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
    X,Y,acc=gas(kind,times,L,rounds,R); r=np.hypot(X,Y); an=np.degrees(np.arctan2(Y,X))%60
    for t,a in acc.items():
        out=[]
        for nm,sel in (('along a link',(an<6)|(an>54)),('between two links',np.abs(an-30)<6)):
            pr=np.array([a[sel&(r>=d)&(r<d+4)].mean() for d in range(12,136,2)]); i=int(pr.argmax()); out.append('%s: highest %.3f at %d'%(nm,pr[i],14+2*i))
        print('  %s, all seats taken within %d links, beat %d:'%({'balanced':'the turn in balance','any':'the turn whether in balance or not','none':'no act'}[kind],R,t),'; '.join(out),'| within 8 of the middle %.3f | t / root 2 = %.0f'%(a[r<=8].mean(),t/2**.5))
show('balanced'); show('balanced',R=4,rounds=10); show('any'); show('none')
