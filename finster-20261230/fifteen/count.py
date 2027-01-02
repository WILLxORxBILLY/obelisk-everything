"""Native counts. m things, each two other to each other. A meaning = a set S of them (sum); B(S,T)=|S||T|+|S&T| mod 2. Only 'same/other' is used."""
import itertools,sys
pc=lambda a:bin(a).count('1')
def B(a,b): return (pc(a)*pc(b)+pc(a&b))&1
def run(m):
    n=1<<m; things=[1<<i for i in range(m)]; full=n-1
    # meanings up to 'compare alike with all things'
    row={}; 
    for a in range(n): row.setdefault(tuple(B(a,t) for t in things),a)
    M=[a for a in row.values()]; 
    rad=len(M); 
    nz=[a for a in M if any(B(a,t) for t in things)]
    idx={tuple(B(a,t) for t in things):a for a in M}
    key=lambda a:idx[tuple(B(a,t) for t in things)]
    # full records: largest sets of meanings silent to each other = maximal isotropic subspaces
    recs=set()
    def grow(space):
        cand=[a for a in nz if a not in space and all(B(a,b)==0 for b in space)]
        if not cand: recs.add(frozenset(space)); return
        seen=set()
        for a in cand:
            new=frozenset(key(a^b) for b in space)|space
            if new in seen or new in memo: continue
            seen.add(new); memo.add(new); grow(new)
    memo=set(); grow(frozenset([key(0)]))
    T=set(key(t) for t in things); says=[len(T&r) for r in recs]
    short=sum(1 for a in nz if min(pc(b) for b in range(n) if key(b)==a)<=2)
    return rad,len(nz),len(recs),sum(1 for s in says if s>0),max(says),short,recs,things,key
for m in range(2,8):
    rad,nz,nr,say,mx,short,recs,things,key=run(m)
    print('m %d  meanings %d  full records %d  of these tell a direction %d (at most %d each)  meanings that are a thing or an act on two: %d of %d'%(m,nz,nr,say,mx,short,nz),flush=True)
    if m%2:
        k=(m-1)//2; print('    formula (2k+1)/(2^k+1) =',(2*k+1)/(2**k+1),' counted',say/nr)
        # orbits of full records under turns by the things and by acts on two
        gens=things+[things[i]^things[j] for i in range(m) for j in range(i)]
        t=lambda g,a:key(a^g) if B(a,g) else a
        left=set(recs); orb=[]
        while left:
            r=left.pop(); st=[r]; o={r}
            while st:
                x=st.pop()
                for g in gens:
                    y=frozenset(t(g,a) for a in x)
                    if y not in o: o.add(y); st.append(y)
            left-=o; orb.append(len(o))
        print('    kinds of full records under the turns of the directions:',sorted(orb))
