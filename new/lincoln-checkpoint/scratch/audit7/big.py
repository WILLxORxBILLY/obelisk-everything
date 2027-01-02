# three pairs and more start items than needed: for each thing y an element of the word group that changes y's answer and fixes every other thing.
# Elements are kept as tables; the word is kept as a recipe and expanded at the end for a direct run.
from flip import *; from all4 import bad
import time
class G:
    __slots__=('t','r','n')
    def __init__(s,t,r,n): s.t,s.r,s.n=t,r,n
def expand(r):
    k=r[0]
    if k=='w': return list(r[1])
    if k=='*': return expand(r[1])+expand(r[2])
    if k=='i': return expand(r[1])[::-1]
    if k=='^': return expand(r[1])*r[2]
class Big(Flip):
    def mul(s,a,b): return G(s.then(a.t,b.t),('*',a.r,b.r),a.n+b.n)
    def inv(s,a):
        t=np.empty_like(a.t); np.put_along_axis(t,a.t,s.idn,axis=1); return G(t,('i',a.r),a.n)
    def pw(s,a,e):
        t=s.idn; b=a.t; x=e
        while x:
            if x&1: t=s.then(t,b)
            b=s.then(b,b); x>>=1
        return G(t,('^',a.r,e),a.n*e)
    def rw(s,l): w=[s.r.randrange(s.n+1) for _ in range(l)]; return G(s.el(w),('w',w),l)
    def supp(s,a): return frozenset(np.flatnonzero(((a.t!=s.idn)&s.mask).any(axis=1)).tolist())
    def prep(s):
        s.mask=np.zeros((s.m,s.N),bool)
        for k in range(s.m):                       # what y's copy can become (its orbit) and the sums of those
            orb={s.Y[k]}; fr=[s.Y[k]]
            while fr:
                x=fr.pop()
                for g in s.gen:
                    z=int(g[k][x])
                    if z not in orb: orb.add(z); fr.append(z)
            sp={0}
            for v in orb:
                if v not in sp: sp|={u^v for u in sp}
            s.mask[k][sorted(sp)]=True
    def orders(s,a):
        o=np.zeros(s.m,int); c=a.t; i=1
        while (o==0).any():
            ok=((c==s.idn)|~s.mask).all(axis=1)&(o==0); o[ok]=i; c=s.then(c,a.t); i+=1
        return o
    def isolate2(s,k,limit=60):
        t0=time.time(); pool=[]
        while time.time()-t0<limit:
            a=s.rw(2*s.r.randint(3,9)); o=s.orders(a)
            for p in (7,5,3):
                if o[k]%p==0:
                    e=1
                    for x in set(o.tolist()):
                        while x%p==0: x//=p
                        e=math.lcm(e,x)
                    b=s.pw(a,e); S=s.supp(b)
                    if k in S: pool.append((len(S),b.n,len(pool),b,S))
            pool.sort(key=lambda x:x[:3]); pool=pool[:12]
            if not pool: continue
            if pool[0][0]==1: return pool[0][3]
            for _ in range(12):
                x=s.r.choice(pool); y=s.r.choice(pool); v=s.rw(s.r.randint(0,6)); h=s.mul(s.mul(s.inv(v),y[3]),v) if s.r.random()<.7 else s.rw(s.r.randint(1,2))
                g=x[3]; c=s.mul(s.mul(s.inv(g),s.inv(h)),s.mul(g,h)); S=s.supp(c)
                if k in S and len(S)<max(x[0],2): pool.append((len(S),c.n,s.r.random(),c,S))
                if S==frozenset([k]): return c
        return None
    def flip2(s,k):
        e=s.isolate2(k)
        if e is None: return None
        y=s.Y[k]
        for l in range(60):
            for _ in range(30):
                v=s.rw(l); w=s.mul(s.mul(s.inv(v),e),v)
                if l>4: u=s.rw(l); w=s.mul(w,s.mul(s.mul(s.inv(u),e),u))   # some elements have B(x,gx)=0 for all x; products of two conjugates do not
                if (w.t[k][y]^y)>>s.n&1: return w
        return None
if __name__=='__main__':
    P='abcdefgh'; name=sys.argv[1]; lo,hi=int(sys.argv[2]),int(sys.argv[3])
    ST={'chain6':(6,[(i,i+1) for i in range(5)]),'E6':(6,[(0,1),(1,2),(2,3),(3,4),(2,5)]),'K6':(6,list(itertools.combinations(range(6),2))),
        'chain5':(5,[(i,i+1) for i in range(4)]),'chain4+dup':(5,[(0,1),(1,2),(2,3),(1,4),(4,3)]),'K5':(5,list(itertools.combinations(range(5),2))),
        'chain4+pair':(6,[(0,1),(1,2),(2,3),(4,5)]),'chain4+single':(5,[(0,1),(1,2),(2,3)]),'chain7':(7,[(i,i+1) for i in range(6)]),'chain8':(8,[(i,i+1) for i in range(7)])}
    n,E=ST[name]; f=Big(n,E); f.prep(); b=bad(n,E,f.Y); rest=[k for k,y in enumerate(f.Y) if not any(y in t for t in b)]
    t0=time.time(); done=0; fail=[]; ln=[]; rawok=0; rawn=0
    for k in rest[lo:hi]:
        if time.time()-t0>50: break
        w=f.flip2(k)
        if w is None: fail.append(f.Y[k]); continue
        assert f.supp(w)==frozenset([k]); done+=1; ln.append(w.n)
        if w.n<40000 and rawn<2:
            st=f.S.start()
            for l in expand(w.r): st=f.S.step(st,l)
            a=f.S.ask(st); rawn+=1; rawok+=all(x==(1 if j==k else 0) for j,x in enumerate(a)) and all(st[j]==f.S.Y[j] for j in range(f.m) if j!=k)
    print(name,'rank',rank(f.S.adj),'things',f.m,'blocked triples',len(b),'| own flip built for',done,'of',len(rest[lo:hi]),'| failed',fail,'| word lengths',min(ln,default=0),max(ln,default=0),'| expanded and run directly',rawok,'of',rawn,'|',round(time.time()-t0),'s')
