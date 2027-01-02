# My own recheck of the audit's counterexamples, from the definitions.
import itertools
from collections import Counter
def mul(p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+(p[1]&q[0]))&1)
def B(p,q): return (p[0]&q[1])^(p[1]&q[0])
sq={(1,0):1,(0,1):1,(1,1):-1,(0,0):1}
def tot(l):
    d=Counter()
    for p in l: d[p[:2]]+=-1 if p[2] else 1
    return d
def left(w,P,Q):
    d=Counter()
    for i,p in enumerate(P):
        for j,q in enumerate(Q):
            r=mul(p,q); d[r[:2]]+=w(p,q)*(-1 if r[2] else 1)
    return d
dot=lambda a,b:sum(sq[m]*a[m]*b[m] for m in sq)
IS,ISNT,BOTH=(1,0,0),(0,1,0),(1,1,0)
def obeys(w,items,n=3):
    wh=[c for k in range(1,n+1) for c in itertools.combinations_with_replacement(items,k)]
    return all(dot(tot(P),d)==0 and dot(tot(Q),d)==0 for P in wh for Q in wh for d in [left(w,P,Q)])
oneway=lambda p,q:int(p[:2]==(1,0) and q[:2]==(0,1))
print('"is acts on isnt, never back": obeys the lift on {is, isnt}:',obeys(oneway,[IS,ISNT]),'| once "both" occurs:',obeys(oneway,[IS,ISNT,BOTH]))
every=lambda p,q:B(p,q)
print('"every positive comparison" obeys it with all three:',obeys(every,[IS,ISNT,BOTH]))
# company-reading law: every positive comparison, but only while fewer than four items are present
items=[IS,ISNT]; sizes=[len(items)]
for _ in range(4):
    new=[mul(p,q) for p in items for q in items if B(p,q)] if len(items)<4 else []
    items=items+new; sizes.append(len(items))
print('law "only while fewer than four are present": items by round',sizes,'| total kept:',{k:v for k,v in tot(items).items() if v}=={(1,0):1,(0,1):1})
# is the lift read by XOR (as F4 wholes) met? P={is,isnt}, Q={is}: trace set read by XOR against each maker read by XOR
x=lambda l:(sum(p[0] for p in l)%2,sum(p[1] for p in l)%2)
P,Q=[IS,ISNT],[IS]; tr=[mul(p,q) for p in P for q in Q if B(p,q)]
print('XOR reading, P={is,isnt}, Q={is}: trace other to P:',B(x(tr),x(P)),' other to Q:',B(x(tr),x(Q)))
