"""Two cells, 15 kinds.  A record: thing h, record r, and h+r, silent to each other.  A five: five kinds each two other to each other.
Which shuffles keep the comparing, and keep h, r and h+r each as it is, and keep the five as a whole?  How do they move the four ways (the five without the kind it shares with the record)?"""
import itertools,collections,numpy as np
w=lambda a,b:sum(((a>>2*i&1)*(b>>2*i+1&1)+(a>>2*i+1&1)*(b>>2*i&1)) for i in range(2))&1; V=range(1,16)
turn=lambda a,x:x^a if w(a,x) else x
fives=[f for f in itertools.combinations(V,5) if all(w(a,b) for a,b in itertools.combinations(f,2))]; lines=[(h,r) for h in V for r in V if h!=r and not w(h,r)]
T=collections.Counter()
for h,r in lines:
    for f in fives:
        sh=[x for x in f if x in (h,r,h^r)]; ways=[x for x in f if x not in sh]; assert len(sh)==1
        # all shuffles of the kinds that keep the comparing are made by turns; take the group of the turns that fix h and r and the five
        G={tuple(V)}; gens=[tuple(turn(a,x) for x in V) for a in V]; 
        ok=lambda g:g[h-1]==h and g[r-1]==r and {g[x-1] for x in f}==set(f)
        keep=[g for g in gens if ok(g)]; new=list(G)
        while new:
            g=new.pop()
            for k in keep:
                n=tuple(k[y-1] for y in g)
                if n not in G: G.add(n); new.append(n)
        orb=sorted(len({g[x-1] for g in G}) for x in ways); T[('shared kind is '+('h+r' if sh[0]==h^r else 'h' if sh[0]==h else 'r'),'turns that keep all: '+('by h and r' if {g for g in keep}>={gens[h-1],gens[r-1]} else 'other'),'each way can be changed for how many: %s'%orb)]+=1
print('fives',len(fives),' records',len(lines))
for k in sorted(T): print(*k,sep=' | ',end=' : %d\n'%T[k])
# a table of the ways kept by the two swaps (1 2) and (3 4), each way lightlike: numbers b (1 with 2), d (3 with 4), e (across)
c=collections.Counter(); r=np.random.default_rng(1)
for _ in range(20000):
    b,d,e=r.normal(size=3); g=np.array([[0,b,e,e],[b,0,e,e],[e,e,0,d],[e,e,d,0]]); ev=np.linalg.eigvalsh(g); s=tuple(sorted((int((ev>0).sum()),int((ev<0).sum())))); c[('4e^2 > bd > 0' if 4*e*e>b*d>0 else 'else',s)]+=1
print(dict(c))
