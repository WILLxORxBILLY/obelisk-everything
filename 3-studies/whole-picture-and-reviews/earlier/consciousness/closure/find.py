import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'participation'))
from study import qs,moves, p, past, d, name
from collections import defaultdict
def walks(a,n):
 def loop(x,h,w):
    if len(w)==n:
        if x==a and len(set(w))==5:yield w,h
        return
    if h.count(x)>=2 or sum(2 if i not in w else w.count(i)%2 for i in qs)>n-len(w):return
    for q,y in moves[x]:
        yield from loop(y,h+[x],w+q)
 yield from loop(a,[],'')
def possible(n):
 for a in range(1,16):
    data=defaultdict(list)
    for w,h in walks(a,n):data[''.join(str(p[x]) for x in h)].append((w,h))
    for v,g in walks(a^d,n):
        s=''.join(str(p[x]) for x in g)
        for w,h in data[s]:
            if past[a]==0:yield s,((w,h),(v,g))
            else:yield s,((v,g),(w,h))
def table(u,t):
 D={}
 for w,h in u:
    for i,x in enumerate(h):
        key=(x,int(t[i]))
        if D.setdefault(key,w[i])!=w[i]:return
 return D
