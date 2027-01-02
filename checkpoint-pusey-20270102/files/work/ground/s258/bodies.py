import numpy as np, itertools, collections, time
from link import W,sg,T,links,go,width,sq
rng=np.random.default_rng(7); t0=time.time(); HEX=[(0,0)]+W
def anyorder(st):          # each link once in a beat, all links near the things, in an order drawn by chance
    L={((x-W[j][0]*e,y-W[j][1]*e),j) for x,y,i in st for j in range(3) for e in (0,1)}; L=sorted(L); rng.shuffle(L); L=[((int(a[0][0]),int(a[0][1])),int(a[1])) if not isinstance(a[0],tuple) else a for a in L]
    for (p,j) in L:
        q=(p[0]+W[j][0],p[1]+W[j][1]); g=[z for z in st if (z[0],z[1]) in (p,q)]
        if g and sum(sg(z[2],j) for z in g)==0: st=(st-set(g))|{(x,y,T[j][i]) for x,y,i in g}
    return st
def moved(s,t):            # is t the state s moved on by a step? which
    a,b=min(s),min(t); d=(b[0]-a[0],b[1]-a[1]); return d if {(x+d[0],y+d[1],i) for x,y,i in s}==t else None
def body(s,law,N,far=6):
    t=s
    for n in range(N):
        t=go(law(t))
        if width(t)>far: return None
    return t
two=[(p,a,b) for p in HEX for a in range(6) for b in range(6) if a!=b]; h=[]
for p,a,b in two:
    s={(0,0,a),(*p,b)}
    if body(s,links,60): h.append((p,a,b,moved(s,go(links(go(links(s))))),all(body(s,anyorder,60) for _ in range(5))))
print('two things, ways not the same, all %d starts at one place or side by side: %d hold; after 2 beats the same, moved by the sum of the two ways: %d; with the links in any order by chance too: %d; the two ways 60 degrees apart: %d'%(len(two),len(h),sum(m==(W[a][0]+W[b][0],W[a][1]+W[b][1]) for p,a,b,m,_ in h),sum(o for *_,o in h),sum((a-b)%6 in (1,5) for p,a,b,_,_ in h)))
cells=[(x,y,i) for x,y in HEX for i in range(6)]
c=collections.Counter(); ex={}
for s in itertools.combinations(cells,3):
    if len({z[2] for z in s})==1: continue
    s=set(s); t=body(s,links,40)
    if t is None: continue
    # split into groups that touch: one body of three or a pair and one more that keeps along
    u=t; per=None
    for n in range(1,61):
        u=go(links(u)); m=moved(t,u)
        if m is not None and n%2==0: per=(n,m); break
    ok=body(t,anyorder,60) is not None; k=(per,ok); c[k]+=1; ex.setdefault(k,sorted(s))
print('three things on 7 places, not all one way: starts that hold for 40 beats, by (beats till the same again, moved by), and if also with links in any order'); 
for k,v in c.most_common(12): print('  ',k,v,ex[k])
print(sum(c.values()),'%.0fs'%(time.time()-t0))
