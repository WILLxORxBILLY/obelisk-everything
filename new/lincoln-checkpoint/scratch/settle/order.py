# my own check of the audit's main points. Items are listed in order of birth; each ordered pair of items performs once.
import itertools
from fractions import Fraction as F
B1=lambda u,v:int(u and v and u!=v)
def oldest_first(start,B,stop,mark):
    items=list(start); out=[]; k=1                      # take item k, let it meet every older item, both ways, oldest first
    import collections; c=collections.Counter(items); seen={}
    while k<len(items) and len(items)<stop:
        for j in range(k):
            if B(items[j],items[k]):
                for _ in (0,1): items.append(items[j]^items[k]); c[items[-1]]+=1
                key=(c[1],c[2],c[3]) 
                if key in mark: seen[key]=len(items)
        k+=1
    return c,seen
c,seen=oldest_first([1,2],B1,6000,{(1,1,2),(5,5,2),(21,21,50),(2101,2101,882)})
print('one pair, single acts oldest first, passes through:',seen)
rounds=lambda x0,x:{w:x0[w]+sum(x[u]*x[w^u] for u in x if B1(u,w)) for w in x}
x0={1:1,2:1,3:0}; x=dict(x0); r=[]
for _ in range(9): x=rounds(x0,x); r.append(round(float(F(x[3],x[1])),3))
print('rounds, share of x+y over share of x:',r)
x0={1:2,2:1,3:0}; x=dict(x0)                             # start lacks a reached meaning: worst(s) after fill
w=lambda x,s:max(F(x[a],x[a^s]) for a in x if B1(a,s)); hist=[]
for _ in range(5): x=rounds(x0,x); hist.append([str(w(x,s))[:9] if all(x.values()) else 'inf' for s in (1,2,3)])
print('start 2,1,0: worst ratio across 1, 2, 3 after each round:',hist)
