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
