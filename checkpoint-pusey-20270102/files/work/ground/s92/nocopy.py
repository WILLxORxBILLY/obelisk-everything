# noCopy = fire an other pair only when its sum is not there yet. All orders, every start of up to 4 different meanings on two pairs (and 3 on three).
import itertools,sys
sys.setrecursionlimit(10000)
def B(a,b,r): return sum(((a>>2*i&1)&(b>>2*i+1&1))^((a>>2*i+1&1)&(b>>2*i&1)) for i in range(r))%2
def ends(S,r,limit):
    # returns the set of complete meaning-sets and the number of complete construction-sets reached
    S=tuple(S); out=set(); cons=set(); seen=set()
    st=[frozenset((m,('s',m)) for m in S)]
    while st:
        R=st.pop()
        if R in seen: continue
        seen.add(R)
        if len(seen)>limit: return None
        M={m for m,_ in R}; nx=[(a,b) for a in R for b in R if B(a[0],b[0],r) and (a[0]^b[0]) not in M]
        if not nx: out.add(frozenset(M)); cons.add(R); continue
        for a,b in nx: st.append(R|{(a[0]^b[0],(a[1],b[1]))})
    return out,len(cons)
def closure(S,r):
    W=set(S)
    while True:
        n={a^b for a in W for b in W if B(a,b,r)}-W
        if not n: return frozenset(W)
        W|=n
tot=bad=many=skip=0; ex=None
for r,k in((1,2),(1,3),(2,2),(2,3)):
    for S in itertools.combinations(range(1,4**r),k):
        e=ends(S,r,4000)
        if e is None: skip+=1; continue
        tot+=1; o,c=e
        if o!={closure(S,r)}: bad+=1
        if c>1: many+=1; ex=ex or (r,S,c)
print('starts',tot,'skipped',skip,'| complete meaning-set not the closure:',bad,'| starts whose constructions depend on the order:',many,'first',ex)
