# 1. make the .obl test from real worlds.  2. what is the finest reading of the counts that IS a state?  (all worlds up to N things)
import itertools,collections,sys
m={'x':1,'y':2}
def mk(u,v):
    t=(u,v); m[t]=m[u]^m[v]; return t
start=frozenset('xy'); N=8; level=[start]; worlds={start}; nxt={}
while level:
    new=set()
    for S in level:
        for u in S:
            for v in S:
                if m[u]!=m[v]:
                    T=S|{mk(u,v)}; nxt[(S,u,v)]=T
                    if len(T)<N and T not in worlds: worlds.add(T); new.add(T)
    level=list(new)
cnt=lambda S:tuple(sum(m[t]==k for t in S) for k in (1,2,3))
par={}
def find(a):
    par.setdefault(a,a)
    while par[a]!=a: par[a]=par[par[a]]; a=par[a]
    return a
ch=True; rounds=0
while ch:
    ch=False; rounds+=1; g={}
    for (S,u,v),T in nxt.items():
        k=(find(cnt(S)),u,v); c=find(cnt(T))
        if k in g:
            a=find(g[k])
            if a!=c: par[a]=c; ch=True
        else: g[k]=c
cl=collections.defaultdict(set)
for S in worlds: cl[find(cnt(S))].add(cnt(S))
cap=lambda c:(min(c[0],2),min(c[1],2),min(c[2],1))
print('worlds with fewer than',N,'things:',len(worlds),'| different counts:',len({cnt(S) for S in worlds}),'| classes left when it has to be a state:',len(cl))
print('each class is exactly "which are present, and is there a made one among the x and y":',all(len({cap(c) for c in v})==1 for v in cl.values()) and len({cap(next(iter(v))) for v in cl.values()})==len(cl))
W=[start,start|{mk('x','y')},start|{mk('y','x')},start|{('x','y'),('y','x')}]; after=[S|{('x','y')} for S in W]
z=lambda S:sum(m[t]==3 for t in S); b=lambda l:'['+', '.join('bit(%d)'%int(i) for i in l)+']'
open('which.obl','w').write('''# Written by which.py from the four worlds {x,y}, {x,y,[x,y]}, {x,y,[y,x]}, {x,y,[x,y],[y,x]}. The act is x with y. F15: a reading is a state only if it covers itself after the act.
model Pair {
  port [x, y]
  compare = [[0, 1], [1, 0]]
}
read which_now   = %s
read which_after = %s
read odd_now     = %s
read odd_after   = %s
read made_xy     = %s
prove covers(which_now, which_after)
refute covers(odd_now, odd_after)
prove force(odd_now, 1, odd_after, "free")
# the least that repairs it is a derivation: was [x, y] itself made?
prove covers([odd_now, made_xy], odd_after)
refute covers(which_now, made_xy)
'''%(b([z(S)>0 for S in W]),b([z(S)>0 for S in after]),b([z(S)%2 for S in W]),b([z(S)%2 for S in after]),b([('x','y') in S for S in W])))
