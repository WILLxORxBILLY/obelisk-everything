import itertools, collections, numpy as np
rng=np.random.default_rng(7)
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
CH=[(1,0),(0,1),(1,1)]                                    # even or odd by x, by y, by x + y
can=[[c for c in CH if (c[0]*W[j][0]+c[1]*W[j][1])%2] for j in range(3)]   # what goes by turns along row j
laws=[(o,tuple(zip(c,f))) for o in itertools.permutations(range(3)) for c in itertools.product(*can) for f in itertools.product((0,1),repeat=3)]
def beat(st,l):
    o,P=l
    for j in o:
        c,f=P[j]
        for par in (f,1-f):
            at=collections.defaultdict(list)
            for x,y,i in st: at[(x,y) if (c[0]*x+c[1]*y-par)%2==0 else (x-W[j][0],y-W[j][1])].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return frozenset((x+W[i][0],y+W[i][1],i) for x,y,i in st)
def sym(k,m,u,v):
    to=[(k-i)%6 if m else (k+i)%6 for i in range(6)]; ex,ey=W[to[0]],W[to[2]]
    pt=lambda x,y:(x*ex[0]+y*ey[0]+u,x*ex[1]+y*ey[1]+v)
    def law(l):
        o,P=l; Q=[None]*3
        for j in range(3):
            q=to[j]%3; val={}
            for b in itertools.product((0,1),repeat=2):
                e=pt(*b) if to[j]<3 else pt(b[0]+W[j][0],b[1]+W[j][1]); c,f=P[j]; val[(e[0]%2,e[1]%2)]=(c[0]*b[0]+c[1]*b[1]-f)%2   # 0: goes first
            Q[q],=[(c,f) for c in can[q] for f in (0,1) if all((c[0]*x+c[1]*y-f)%2==w for (x,y),w in val.items())]
        return tuple(to[j]%3 for j in o),tuple(Q)
    return (lambda st:frozenset(pt(x,y)+(to[i],) for x,y,i in st)),law
syms=[(k,m,u,v) for m in (0,1) for k in range(6) for u in (0,1) for v in (0,1)]
cells=[(x,y,i) for x in range(6) for y in range(6) for i in range(6)]
good=0
for _ in range(3000):
    s=frozenset(cells[k] for k in rng.choice(216,int(rng.integers(20,120)),replace=False)); l=laws[int(rng.integers(len(laws)))]; g,h=sym(*syms[int(rng.integers(len(syms)))]); good+=g(beat(s,l))==beat(g(s),h(l))
print('laws',len(laws),'the law goes over as said:',good,'of 3000')
S0=[frozenset(cells[k] for k in rng.choice(216,90,replace=False)) for _ in range(40)]
print('really different laws:',len({tuple(beat(s,l) for s in S0) for l in laws}))
def orb(A,L):
    up={l:l for l in L}
    def f(a):
        while up[a]!=a:a=up[a]
        return a
    for z in A:
        h=sym(*z)[1]
        for l in L:
            q=h(l)
            if q in up: up[f(l)]=f(q)
    c=collections.defaultdict(list)
    for l in L:c[f(l)].append(l)
    return c
mine=[l for l in laws if [p[0] for p in l[1]]==[(1,0),(1,0),(0,1)]]
own=[l for l in laws if len({p[0] for p in l[1]})==3]
for nm,L in (('all',laws),('the 48 of 262',mine),('each row by another count',own)):
    for t,A in (('turned, moved',[z for z in syms if z[1]==0]),('mirrored too',syms)):
        c=orb(A,L); print(nm,len(L),t,'classes',len(c),'sizes and orders',collections.Counter((len(v),' '.join(sorted({''.join(map(str,l[0])) for l in v}))) for v in c.values()).most_common(6))
# does the body at rest care how halves are set?
body={(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)}
r=collections.Counter()
for l in laws:
    for u,v in itertools.product((0,1),repeat=2):
        b=frozenset((x+u,y+v,i) for x,y,i in body); r[(''.join(map(str,l[0])),beat(b,l)==b)]+=1
print('the body at rest:',dict(r))
