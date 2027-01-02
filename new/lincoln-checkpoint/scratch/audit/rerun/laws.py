import itertools, random
from collections import Counter
from fractions import Fraction as F
def pc(v): return bin(v).count('1')&1
def mul(p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+pc(p[1]&q[0]))&1)
def B(p,q): return pc(p[0]&q[1])^pc(p[1]&q[0])
def tot(c):
    n=Counter()
    for (x,z,s),k in c.items(): n[(x,z)]+= -k if s else k
    return {k:v for k,v in n.items() if v}
M=[(1,0),(0,1),(1,1)]; P=[(a,b) for a in M for b in M]
# every law w(u,v) in {0,1,2} traces for each ordered pair of meanings on one pair: 3^9 laws
def ok(w,starts):
    for st in starts:
        d=Counter()
        for p in st:
            for q in st:
                r=mul(p,q); d[r[:2]]+=w[(p[:2],q[:2])]*(-1 if r[2] else 1)
        if any(d.values()): return False
    return True
W=[m+(s,) for m in M for s in (0,1)]
starts=[(p,) for p in W]+list(itertools.combinations(W,2)); more=[random.Random(3).choices(W,k=5) for _ in range(60)]
keep=[]
for t in itertools.product((0,1,2),repeat=9):
    w=dict(zip(P,t))
    if ok(w,starts): keep.append(w)
assert all(ok(w,more) for w in keep)
sym=[w for w in keep if len({w[p] for p in P if B(p[0],p[1])})==1]
print('laws tried 19683 | keep the total:',len(keep),'| of these, name-independent:',len(sym),[sorted({(B(*p),w[p]) for p in P}) for w in sym])
# the four laws the audit left open when the constant 1 is allowed
four={'nothing':lambda b:0,'every positive':lambda b:b,'every silent':lambda b:1-b,'everything':lambda b:1}
for r in (1,2):
    G=[(x,z,s) for x in range(2**r) for z in range(2**r) for s in (0,1)]; rnd=random.Random(5)
    for name,f in four.items():
        bad=0
        for _ in range(200):
            st=rnd.choices(G,k=rnd.randint(1,5)); d=Counter()
            for p in st:
                for q in st:
                    e=mul(p,q); d[e[:2]]+=f(B(p,q))*(-1 if e[2] else 1)
            bad+=any(d.values())
        print(f' {r} pair(s), law "{name}": total changed in {bad} of 200 starts')
# what the run looks like: count grows, total fixed, sharpness falls, signs become fair
def run(start,n):
    cur=Counter(start); out=[]
    for _ in range(n):
        N=sum(cur.values()); t=tot(cur); out.append((N,sum(v*v for v in t.values()),F(sum(v*v for v in t.values()),N*N)))
        new=Counter(start)
        for p,k in cur.items():
            for q,l in cur.items():
                if B(p,q): new[mul(p,q)]+=k*l
        last=cur; cur=new
    return out,last
out,last=run({(1,0,0):1,(0,1,0):1,(1,1,0):1},5)
print('one of each | items N:',[o[0] for o in out],'| total squared:',[o[1] for o in out],'| sharpness:',[f'{float(o[2]):.3g}' for o in out])
n=[last[(1,1,s)] for s in (0,1)]; print('share of + among copies of "both" at round 4:',float(F(n[0],sum(n))))
rnd=random.Random(9); up=0; tried=0
for _ in range(300):
    r=rnd.choice((1,2)); st=Counter((rnd.randrange(2**r),rnd.randrange(2**r),rnd.randrange(2)) for _ in range(rnd.randint(2,5)))
    if not any(B(p,q) for p in st for q in st): continue
    o,_=run(st,4); tried+=1
    up+=any(o[i+1][2]>o[i][2] or (o[i][2]>0 and o[i+1][2]==o[i][2]) or o[i+1][0]<=o[i][0] for i in range(3))
print(f'random starts with a positive pair: {tried}; sharpness failed to fall, or count failed to grow, in {up}')
# two wholes: hide the insides, keep the totals
def onto(P,Q):
    d=Counter()
    for p in P:
        for q in Q:
            if B(p,q): e=mul(p,q); d[e[:2]]+=-1 if e[2] else 1
    return {k:v for k,v in d.items() if v}
diff=0
for _ in range(300):
    r=rnd.choice((1,2,3)); g=lambda:(rnd.randrange(2**r),rnd.randrange(2**r),rnd.randrange(2))
    P1=[g() for _ in range(5)]; Q1=[g() for _ in range(5)]
    P2=list(P1); Q2=list(Q1)
    for L in (P2,Q2):
        for _ in range(4): a=g(); L+= [a,(a[0],a[1],1-a[2])]
    diff+= onto(P1,Q1)!=onto(P2,Q2)
print('same totals, different insides, what one leaves on the other differed in',diff,'of 300 (one to three pairs)')
