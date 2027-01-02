"""Joint model, definite loop states. Graph = boundary vertices + inner vertices (hubs). Each line = 2 cells at each end (4 equal
counts, 2 bits). Boundary-boundary lines are plain pairs. A hub merges its line ends with a perfect joint on the lines present:
2 lines: a pair; 4 lines: |x,y,x+y,x+wy> over GF(4); 6 lines: two copies of the six-leg pentagon tensor. All are word states,
so entropy = rank count. Compare with 2 x (least number of lines crossing), minimised over which side each hub is on."""
import sys,itertools,random,time
sys.path.insert(0,'../checks')
from codes import *
from collections import Counter
def mul4(a,b):
    r=0
    for i in range(2):
        if b>>i&1: r^=a<<i
    return r^(7 if r&4 else 0)
def joint(nl):
    """label group on 2*nl cells; leg l = cells 2l,2l+1"""
    if nl==0: return []
    if nl==2: return [(0b0101,0),(0b1010,0),(0,0b0101),(0,0b1010)]
    if nl==4:
        w=2; C=[]
        for (x,y) in((1,0),(2,0),(0,1),(0,2)):
            v=[x,y,x^y,x^mul4(w,y)]; C.append(sum(e<<(2*i) for i,e in enumerate(v)))
        D=[z for z in range(256) if all(bin(z&c).count("1")%2==0 for c in C)]
        return [(c,0) for c in C]+[(0,z) for z in reduce_basis(D)]
    if nl==6:
        n,L=perfect6(); sp=lambda m,s:sum(1<<(2*i+s) for i in range(6) if m>>i&1)
        return [(sp(g[0],s),sp(g[1],s)) for g in L for s in(0,1)]
def loops_of(V,E):
    rows=[]                                   # solve vertex parity
    basis=kernel([sum(1<<v for v in e) for e in E],V); out=[0]
    for b in basis: out+=[o^b for o in out]
    return out
def state(nb,E,hubs,c):
    """glue all hubs for loop state c (bitmask of edges). returns cells list [(boundary vertex)] and label group"""
    cells=[];L=[];n=0                         # cells: tag = ('b',v) free or ('e',edge,cell) open inner leg
    ok=True
    for h in hubs:
        inc=[i for i,e in enumerate(E) if h in e and c>>i&1]; J=joint(len(inc))
        L+= [(a<<n,b<<n) for a,b in J]
        for i in inc:
            o=E[i][0]+E[i][1]-h
            for s in(0,1): cells.append(('b',o) if o<nb else ('e',i,s))
        n+=2*len(inc)
    # contract inner edges
    while True:
        op={}; hit=None
        for k,t in enumerate(cells):
            if t[0]=='e':
                if t in op: hit=(op[t],k); break
                op[t]=k
        if not hit: break
        p,q=hit; rows=[((g[0]>>p&1)^(g[0]>>q&1))|(((g[1]>>p&1)^(g[1]>>q&1))<<1) for g in L]; res=[]
        for cc in kernel(rows,2):
            v=(0,0)
            for k,g in enumerate(L):
                if cc>>k&1: v=add(v,g)
            res.append(v)
        keep=[k for k in range(len(cells)) if k not in(p,q)]; drop=lambda m:sum(((m>>k)&1)<<t for t,k in enumerate(keep))
        m=len(keep); L=[dec(b,m) for b in reduce_basis([enc((drop(v[0]),drop(v[1])),m) for v in res])]; cells=[cells[k] for k in keep]
    return [t[1] for t in cells],L
def least(nb,E,hubs,c,A):
    best=99
    for m in range(1<<len(hubs)):
        side=lambda v:(A>>v&1) if v<nb else (m>>hubs.index(v)&1)
        best=min(best,sum(1 for i,e in enumerate(E) if c>>i&1 and side(e[0])!=side(e[1])))
    return best
def test(name,nb,E,hubs,limit=None,budget=45):
    V=nb+len(hubs); Ls=loops_of(V,E); t0=time.time(); bad=Counter(); tot=0; full=0; rnd=random.Random(1); jump=Counter()
    todo=Ls if limit is None else rnd.sample(Ls,min(limit,len(Ls)))
    for c in todo:
        cells,L=state(nb,E,hubs,c); n=len(cells); pure=len(L)==n; full+=pure
        regs=range(1,2**(nb-1)) if limit is None else [rnd.randrange(1,2**nb-1) for _ in range(40)]
        for A in regs:
            s=S(L,sum(1<<k for k,v in enumerate(cells) if A>>v&1),n)+2*sum(1 for i,e in enumerate(E) if c>>i&1 and max(e)<nb and (A>>e[0]&1)!=(A>>e[1]&1))
            m=least(nb,E,hubs,c,A); tot+=1; bad[s-2*m]+=1
        if time.time()-t0>budget: break
    print(f"{name}: boundary {nb}, hubs {len(hubs)}, edges {len(E)}, loop states {len(Ls)} (checked {len(todo)}), (state,cut) cases {tot}: S - 2*least lines ->",dict(bad),"| joint state intact:",full,f"| {time.time()-t0:.0f}s",flush=True)
def wheel(k): return k,[(i,(i+1)%k) for i in range(k)]+[(i,k) for i in range(k)],[k]
if __name__=="__main__":
    w=sys.argv[1]
    if w=="a":
        for nl in(2,4,6):
            J=joint(nl); n=2*nl; assert all(B(a,b)==0 for a in J for b in J) and rank([enc(g,n) for g in J])==n
            print("joint of",nl,"lines: perfect on every split:",all(S(J,sum(3<<(2*i) for i in P),n)==2*min(len(P),nl-len(P)) for r in range(nl+1) for P in itertools.combinations(range(nl),r)))
        test("one hub, 4 spokes + ring",*wheel(4)); test("one hub, 6 spokes + ring",*wheel(6))
    if w=="b":
        E=[(i,(i+1)%6) for i in range(6)]+[(i,6) for i in range(3)]+[(i,7) for i in range(3,6)]+[(6,7)]; test("two hubs joined, 3 spokes each + ring",6,E,[6,7])
    if w=="c":
        E=[(i,(i+1)%12) for i in range(12)]+[(i,12+i//3) for i in range(12)]+[(12+j,16) for j in range(4)]; test("tree of five hubs, 12 boundary + ring",12,E,[12,13,14,15,16],limit=250)
    if w=="d":
        E=[(i,(i+1)%6) for i in range(6)]+[(i,6+i//2) for i in range(6)]+[(6,7),(7,8),(8,6)]; test("CONTROL: three hubs in a ring (inner loop)",6,E,[6,7,8])
