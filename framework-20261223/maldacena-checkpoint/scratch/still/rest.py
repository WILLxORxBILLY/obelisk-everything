# bodies at rest: heaps whose ways add up to nothing, that stay within R for every order of rows and halves
from hold_core import *
N=int(sys.argv[1]); box=int(sys.argv[2]); bh=int(sys.argv[3]); R=int(sys.argv[4]); mode=sys.argv[5]; part=int(sys.argv[6]); of=int(sys.argv[7])
os_=orders if mode=="any" else [(tuple(map(int,mode)),(0,1))]
seats=[((i,j),k) for i in range(box) for j in range(bh) for k in range(6)]; tried=0; good=set(); unsure=0
def slow(c):
    x=sum(mv[k][0] for _,k in c); y=sum(mv[k][1] for _,k in c); return x==0==y
for n,c in enumerate(itertools.combinations(seats,N)):
    if n%of!=part or not slow(c): continue
    if min(p[0] for p,_ in c)!=0 or min(p[1] for p,_ in c)!=0: continue
    for a in (0,1):
        for b in (0,1):
            s0={((p[0]+a,p[1]+b),k) for p,k in c}; tried+=1; ok=True
            for o,q in (os_[:1]+os_[-1:]+os_[4:5]):    # quick look first
                s=s0
                for _ in range(7):
                    s=beat(s,o,q)
                    if width(s)>R: ok=False; break
                if not ok: break
            if not ok: continue
            h=holds(par(s0),os_,R,60)
            if h: good.add(par(s0))
            elif h is None: unsure+=1
print(f"at rest, N={N} patch {box}x{bh} width<={R} order {mode} part {part}/{of}: tried {tried}, hold {len(good)}, unsure {unsure}",*[sorted(g[0]) for g in list(good)[:1]],flush=True)
