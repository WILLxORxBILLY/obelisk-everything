# which small heaps hold together whatever order the rows (and halves) come in? For N things in a small patch: follow every choice of order for T beats; keep a heap if it never gets wider than R.
from body import *
import sys
orders=[(o,p) for o in itertools.permutations(range(3)) for p in ((0,1),(1,0))]
def width(S):
    P=[p for p,_ in S]; f=lambda p:(p[0],p[1],p[0]+p[1]); return max(max(f(p)[i] for p in P)-min(f(p)[i] for p in P) for i in range(3))
def par(S):   # shape and even/odd of its corner
    s,m=shape(S); return (s,(m[0]%2,m[1]%2))
def back(sp): s,(a,b)=sp; return {((p[0]+a,p[1]+b),k) for p,k in s}
memo={}
def nxt(sp,os):
    k=(sp,len(os))
    if k not in memo: memo[k]={par(beat(back(sp),o,q)) for o,q in os}
    return memo[k]
def holds(sp,os,R,T):   # does every way of choosing stay within R?
    front={sp}; seen={sp}
    for _ in range(T):
        new=set()
        for s in front:
            for n in nxt(s,os):
                if width(n[0])>R: return False
                if n not in seen: seen.add(n); new.add(n)
        front=new
        if not front: return True
    return None
N=int(sys.argv[1]); R=int(sys.argv[2]); side=int(sys.argv[3]); mode=sys.argv[4]
os_=orders if mode=="any" else [(tuple(map(int,mode)),(0,1))]
places=[(i,j) for i in range(side) for j in range(side)]; seats=[(p,k) for p in places for k in range(6)]
seen=set(); found=[]; unsure=0
for c in itertools.combinations(seats,N):
    s,m=shape(set(c))
    if m!=min(places) and False: continue
    for a in (0,1):
        for b in (0,1):
            sp=(s,(a,b))
            if sp in seen: continue
            seen.add(sp); h=holds(sp,os_,R,40)
            if h: found.append(sp)
            elif h is None: unsure+=1
def drift(sp): # sum of ways
    x=sum(mv[k][0] for _,k in sp[0]); y=sum(mv[k][1] for _,k in sp[0]); return ((x*x+x*y+y*y)**.5)/N
sp=sorted({(round(drift(f),3)) for f in found}); print(f"N={N} patch {side}x{side} width<={R} order {mode}: heaps tried {len(seen)}, hold {len(found)}, unsure {unsure}; speeds {sp[:8]}",flush=True)
for f in sorted(found,key=drift)[:2]: print("   ",sorted(f[0]),f[1])
