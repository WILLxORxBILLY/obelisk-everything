# Record line {h, r, h+r} against the six sets of five each two other in the 15-point two-cell place (symplectic F2^4).
import itertools
V=[v for v in range(1,16)]
def om(a,b):  # symplectic form on F2^4, pairs (bits 0,1) and (2,3)
    return ((a&1)*((b>>1)&1) ^ ((a>>1)&1)*(b&1) ^ ((a>>2)&1)*((b>>3)&1) ^ ((a>>3)&1)*((b>>2)&1))
fives=[S for S in itertools.combinations(V,5) if all(om(a,b) for a,b in itertools.combinations(S,2))]
lines=[(h,r) for h in V for r in V if h<r and om(h,r)==0]
from collections import Counter
rec=Counter(); single=Counter(); singlers=Counter()
for S in fives:
    for h,r in lines:
        L={h,r,h^r}; m=L&set(S)
        if len(m)!=1: rec['meets %d'%len(m)]+=1; continue
        hh=m.pop(); four=[e for e in S if e!=hh]
        for x in L-{hh}:
            k=sum(om(e,x) for e in four); rec['split %d+%d'%(k,4-k)]+=1
    for hh in S:
        four=[e for e in S if e!=hh]
        for v in V:
            k=sum(om(e,v) for e in four)
            if k in (1,3):
                single['other to h' if om(v,hh) else 'silent to h']+=1
                odd=[e for e in four if om(e,v)!=(k==3)]
                singlers['v is the lone one or lone+h' if v in (odd[0],odd[0]^hh) else 'other']+=1
print(len(fives),'sets of five;',dict(rec)); print('1+3 splits by a single v:',dict(single),dict(singlers))
# OUTPUT (as printed):
# 6 sets of five; {'split 2+2': 540}
# 1+3 splits by a single v: {'other to h': 240} {'v is the lone one or lone+h': 240}
