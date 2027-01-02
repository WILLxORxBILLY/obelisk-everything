# # auditor's file. (1) does "each pair once" fit a selection that reads only the amounts? selection: "make the meaning with fewest items"; the law hands it the oldest undone pair that makes it.
# (2) two situations with the same amounts but different undone pairs: what a rule that names the two meanings meets.
# (3) is the lower share c in D6 step 1 free of N0? least share while going oldest first.
import sys, importlib.util
from collections import Counter
sp=importlib.util.spec_from_file_location('d6','d6.py'); d6=importlib.util.module_from_spec(sp); sp.loader.exec_module(d6)
def oldest_for(W,w,ptr):
    # oldest undone pair (by its later item) that makes w; pointer moves only forward over (k,j,side)
    k,j,side=ptr.get(w,(0,0,0))
    while k<len(W.items):
        while j<=k:
            a,b=(j,k) if side==0 else (k,j); side^=1; jj=j
            if side==0: j+=1
            if W.items[a]^W.items[b]==w and W.B(W.items[a],W.items[b]) and (a,b) not in W.done: ptr[w]=(k,j,side); W.act(a,b); return True
        k+=1;j=0;side=0
    return False
for name,start,B in (('one pair {x,y}',[1,2],d6.chain(2)),('one pair 50x,1y',[1]*50+[2],d6.chain(2)),('ten',[1,2,4,8],d6.chain(4)),('two silent triangles',[1,2,4,8],d6.split)):
    W=d6.World(start,B); ptr={}; asked=refused=0
    while len(W.items)<4000:
        missing=[w for w in W.S if W.x[w]==0 and any(W.x[u] and W.x[v] for u,v in W.P[w])]     # reads the amounts only
        w=missing[0] if missing else min(W.S,key=lambda s:W.x[s])
        asked+=1
        if W.unused(w)<=0: refused+=1; break
        assert oldest_for(W,w,ptr)
    k=0                                               # every pair among the first k items done?
    while all((not B(W.items[a],W.items[k])) or ((a,k) in W.done and (k,a) in W.done) for a in range(k)): k+=1
    print(f'{name:22s} asked {asked} refused {refused}; amounts now {[W.x[w] for w in W.S]}; all pairs among the first {k} items are done')
print('{x,y} after both x,y pairs: amounts 1,1,2, undone pairs that make x+y: 0;  {x,y,x+y,x+y} at the start: amounts 1,1,2, undone: 2')
A=d6.World([1,2],d6.chain(2)); A.act(0,1); A.act(1,0); C=d6.World([1,2,3,3],d6.chain(2)); print('   computed:',[A.x[w] for w in (1,2,3)],[A.unused(w) for w in (1,2,3)],[C.x[w] for w in (1,2,3)],[C.unused(w) for w in (1,2,3)])
for name,start,B in (('one pair {x,y}',[1,2],d6.chain(2)),('one pair 30x,1y',[1]*30+[2],d6.chain(2)),('ten',[1,2,4,8],d6.chain(4)),('ten 20,1,1,1',[1]*20+[2,4,8],d6.chain(4)),('two silent triangles 2:1',[1,1,2,2,4,8],d6.split)):
    W=d6.World(start,B); low={}
    nxt=200
    while len(W.items)<60000:
        W.oldest(); N=len(W.items)
        if N>=nxt: low[N]=round(min(W.x[w] for w in W.S)/N,4); nxt*=2
    print('oldest first, least share:',name,low)
