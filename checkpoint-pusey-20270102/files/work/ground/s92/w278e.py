def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
p='checks/EvenlyScan.py'; s=open(p,encoding='utf8').read()
s=r(s,"And which of the 48 laws (6 orders of the rows, 8 ways to say which half goes first) are one law, turned, mirrored or moved?","And which laws are one law, turned, mirrored or moved? A law: one of 6 orders of the rows; on each row one of two ways to count its links even and odd (by x, by y or by x + y, what goes by turns along the row), and which of them go first: 384. How a law goes over is worked out link by link, and tried on 1,000 crowds. Does the body at rest care how the halves are set?")
i=s.index("def joined(mirror):"); j=s.index("n1=0\nfor _ in range(2000):")
s=s[:i]+'''CH=[(1,0),(0,1),(1,1)]; can=[[c for c in CH if (c[0]*W[j][0]+c[1]*W[j][1])%2] for j in range(3)]; laws=[(o,tuple(zip(c,f))) for o in itertools.permutations(range(3)) for c in itertools.product(*can) for f in H]
def by(st,l):
    for j in l[0]:
        c,f=l[1][j]
        for par in (f,1-f):
            at=collections.defaultdict(list)
            for x,y,i in st: at[(x,y) if (c[0]*x+c[1]*y-par)%2==0 else (x-W[j][0],y-W[j][1])].append((x,y,i))
            st={(x,y,int(T[j][i])) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return frozenset((x+W[i][0],y+W[i][1],i) for x,y,i in st)
def over(k,m,u,v):
    to=[(k-i)%6 if m else (k+i)%6 for i in range(6)]; ex,ey=W[to[0]],W[to[2]]; pt=lambda x,y:(x*ex[0]+y*ey[0]+u,x*ex[1]+y*ey[1]+v)
    def law(l):
        Q=[None]*3
        for j in range(3):
            q=to[j]%3; c,f=l[1][j]; val={}
            for b in itertools.product((0,1),repeat=2): e=pt(*b) if to[j]<3 else pt(b[0]+W[j][0],b[1]+W[j][1]); val[e[0]%2,e[1]%2]=(c[0]*b[0]+c[1]*b[1]-f)%2
            Q[q],=[(c,f) for c in can[q] for f in (0,1) if all((c[0]*x+c[1]*y-f)%2==w for (x,y),w in val.items())]
        return tuple(to[j]%3 for j in l[0]),tuple(Q)
    return (lambda st:frozenset(pt(x,y)+(to[i],) for x,y,i in st)),law
syms=[(k,m,u,v) for m in (0,1) for k in range(6) for u in (0,1) for v in (0,1)]; ok=0; big=[(x,y,i) for x in range(6) for y in range(6) for i in range(6)]
for _ in range(1000):
    a=frozenset(big[k] for k in rng.choice(216,int(rng.integers(20,120)),replace=False)); l=laws[int(rng.integers(384))]; g,h=over(*syms[int(rng.integers(48))]); ok+=g(by(a,l))==by(g(a),h(l))
def classes(mirror):
    up={l:l for l in laws}
    def f(a):
        while up[a]!=a: a=up[a]
        return a
    for z in syms:
        if z[1]<=mirror:
            h=over(*z)[1]
            for l in laws: up[f(l)]=f(h(l))
    c=collections.defaultdict(set)
    for l in laws: c[f(l)].add('%d%d%d'%l[0])
    return len(c),sorted({' '.join(sorted(v)) for v in c.values()})
print('7. %d laws; a law goes over as worked out in %d of 1000 crowds; turned and moved, classes and the orders in them: %s; mirrored too: %s'%(len(laws),ok,classes(0),classes(1)))
body={(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)}; still=collections.Counter()
for l in laws:
    for u,v in itertools.product((0,1),repeat=2): b=frozenset((x+u,y+v,i) for x,y,i in body); still['%d%d%d'%l[0]]+=by(b,l)==b
print('7. the body at rest of step 262, on four places and with all 64 ways to set the halves, stands still in so many of 256:',dict(still))
'''+s[j:]
s=r(s,"H=list(itertools.product((0,1),repeat=3)); laws=[(o,F) for o in itertools.permutations(range(3)) for F in H]; out=[]","H=list(itertools.product((0,1),repeat=3)); out=[]")
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
i=c.index("They are one law all the same, but turned by 60 degrees."); j=c.index("    - *In the bare register it is another matter,*",i)
c=c[:i]+'''They are one law all the same, but in another way: turned by 60 degrees, if the halves of the rows are turned along. A mirror joins the two hands. So of the six orders one yes or no is left, the hand, as the Lincoln session says.
      - *But the halves are put in as well.* Each row can be cut into even and odd links in two ways, and either half can go first. With the six orders that makes 384 laws. Turned and moved, 28 are left, 14 of each hand; with mirrors 14. So which half goes first is not always just a name there, as it was in step 238. The body at rest does not mind: it stands still for the order 0 1 2 with all 64 ways to set the halves, and for no other order. [how each law goes over is worked out link by link and tried on 1,000 crowds, same scan] (My first count, 24 and 24, was wrong. It was taken from four crowds, too few to tell the laws apart.)
'''+c[j:]
rep("(What such waiting gives: step 274. That turned and moved the laws of one hand are one law, so that just this one yes or no is put in: step 278.)","(What such waiting gives: step 274. That of the six orders only the hand is put in, and that the halves are put in besides: step 278.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read(); t=r(t,"kinds of tie orders on small nets, and the 48 laws of step 262 (by runs)","kinds of tie orders on small nets, and the 384 laws of step 262 with all ways to set the halves"); open('STATUS.tsv','w',encoding='utf8').write(t)
