import sys; from area import *
import random
from collections import Counter
which=sys.argv[1]; rnd=random.Random(int(sys.argv[2]) if len(sys.argv)>2 else 5)
import time; T0=time.time(); BUDGET=40
def late(): return time.time()-T0>BUDGET
def words(n): return ["".join(w) for w in itertools.product("IXYZ",repeat=n) if set(w)!={"I"}]
def rand_checks(n,m):
    while True:
        cs=[]; ws=words(n); rnd.shuffle(ws)
        for w in ws:
            if all(not other(w,c) for c in cs):
                M=np.array([[1 if ch in "XY" else 0 for ch in c]+[1 if ch in "ZY" else 0 for ch in c] for c in cs+[w]])
                # GF(2) independence
                r=0;Q=M.copy()%2
                for col in range(Q.shape[1]):
                    piv=[i for i in range(r,len(Q)) if Q[i,col]]
                    if not piv: continue
                    Q[[r,piv[0]]]=Q[[piv[0],r]]
                    for i in range(len(Q)):
                        if i!=r and Q[i,col]: Q[i]^=Q[r]
                    r+=1
                if r==len(M): cs.append(w)
            if len(cs)==m: return cs
def cuts(n):
    return [c for k in range(1,n//2+1) for c in itertools.combinations(range(n),k) if k<n/2 or 0 in c]
def iso(M): 
    q,r=np.linalg.qr(M); return q
if which=="one":      # one pool (p,q), any word, any word code, any cut
    c=Counter()
    for n in(2,3,4):
        for t in range(10**6):
            if time.time()-T0>BUDGET*{2:.1,3:.35,4:1}[n]: break
            m=rnd.randint(1,n-1); cs=rand_checks(n,m); V0=word_code(n,cs)
            for a in rnd.sample(words(n),min(12,len(words(n)))):
                p,q=rnd.choice([(2,1),(1,2),(3,1),(3,2),(4,1),(5,2)]); V=iso(pool(p,q,a)@V0)
                for A in cuts(n):
                    r=analyse(V,A,n); c[(n,nonconstant(r))]+=1
                    if r["comp"]: assert r["harlow_err"]<1e-6,(cs,a,A,r)
    print("ONE pool: (cells, area not constant? None = no two-sided recovery) ->",dict(c))
if which=="two":      # two (2,1) pools
    c=Counter(); ex={}
    for n in(2,3,4):
        for t in range(10**6):
            if time.time()-T0>BUDGET*{2:.1,3:.35,4:1}[n]: break
            m=rnd.randint(1,n-1); cs=rand_checks(n,m); V0=word_code(n,cs); ws=words(n)
            for _ in range(20):
                a,b=rnd.sample(ws,2); V=iso(pool(2,1,a)@pool(2,1,b)@V0)
                for A in cuts(n):
                    r=analyse(V,A,n,check=False); nc=nonconstant(r); c[(n,nc)]+=1
                    if nc and n not in ex: ex[n]=(cs,b,a,A,[round(x[2],4) for x in r["blocks"]])
    print("TWO (2,1) pools:",dict(c)); print("  examples",ex)
if which=="two11":    # control: two turns, or a turn and a (2,1)
    for nm,(g,h) in (("two turns (1,1)",((1,1),(1,1))),("turn + (2,1)",((1,1),(2,1)))):
        c=Counter()
        for n in(4,):
            for t in range(10**6):
                if time.time()-T0>BUDGET*(1 if nm[0:4]=='turn' else .5): break
                m=rnd.randint(1,n-1); cs=rand_checks(n,m); V0=word_code(n,cs); ws=words(n)
                for _ in range(12):
                    a,b=rnd.sample(ws,2); V=iso(pool(*h,a)@pool(*g,b)@V0)
                    for A in cuts(n): c[(n,nonconstant(analyse(V,A,n,check=False)))]+=1
        print("control,",nm,":",dict(c))
if which=="targeted": # all b, z on the four-cell code: every pair (b, z b)
    n=4;A=(0,2); V0=word_code(4,["ZZII","IIZI","IIIZ"]); hit=0;tot=0;vals=Counter()
    part=int(sys.argv[2])
    for ib,b in enumerate(words(4)):
        if ib%4!=part: continue
        for a in words(4):
            if late(): break
            if a==b: continue
            V=iso(pool(2,1,a)@pool(2,1,b)@V0); r=analyse(V,A,n,check=False); tot+=1
            nc=nonconstant(r)
            if nc: hit+=1; vals[tuple(sorted(round(x[2],4) for x in r["blocks"]))]+=1
    print("all ordered pairs of words, two (2,1) pools on the copy code:",tot,"non-constant:",hit,"area values:",dict(vals))
if which=="gauss":    # pairs of counts: block + gets z1*z2, block - gets z1*conj(z2)
    out=[]
    cs=[(p,q) for p in range(1,8) for q in range(1,p+1) if math.gcd(p,q)==1]
    def fam(z): return tuple(sorted((abs(int(z.real)),abs(int(z.imag)))))
    for i,x in enumerate(cs):
        for y in cs[i:]:
            z1,z2=complex(*x),complex(*y); f,g=fam(z1*z2),fam(z1*z2.conjugate())
            if f!=g: out.append((abs(z1*z2)**2,x,y,f,g))
    out.sort(); print("smallest two-pool responses (norm, counts, block counts):"); [print("  ",o) for o in out[:6]]
    print("  any with a (1,1) in it:",any((1,1) in (o[1],o[2]) for o in out))
