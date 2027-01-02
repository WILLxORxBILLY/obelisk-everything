# the native asking: two turns by made things. F2 words on pairs, symplectic form
import itertools, random
def om(a,b): return bin((a[0]&b[1])^(a[1]&b[0])).count('1')&1
add=lambda a,b:(a[0]^b[0],a[1]^b[1])
def turn(y,x): return add(x,y) if om(x,y) else x
def span(S):
    B=[]
    for v in S:
        v=v[0]<<20|v[1]
        for b in B: v=min(v,v^b)
        if v: B.append(v)
    return B
def inspan(B,v):
    v=v[0]<<20|v[1]
    for b in sorted(B,reverse=True): v=min(v,v^b)
    return v==0
e=lambda i,c:((c&1)<<i,(c>>1)<<i)   # pair i, letter 1 = X, 2 = Z, 3 = both
# system pair 0; asker A: pointer pair 1 (p = Z, q = X), reference r = Z of pair 2; asker B: pairs 3, 4
h=e(0,2); x=e(0,1)
def ask(words,h,p,q,r):
    y1=q; y2=add(add(q,h),r); return [turn(y2,turn(y1,w)) for w in words]
A=(e(1,2),e(1,1),e(2,2)); B=(e(3,2),e(3,1),e(4,2)); Cc=(e(5,2),e(5,1),e(6,2))
names=dict(h=h,x=x,pA=A[0],pB=B[0],pC=Cc[0],rA=A[2],rB=B[2],rC=Cc[2])
def seq(asks):
    # carry every word through the turns; each asking uses the word as it stands by then (acts one after the other)
    m=lambda w:w; maps=[]
    for what,P in asks:
        y1,y2=P[1],add(add(P[1],what),P[2]); maps.append((y1,y2))
    # Heisenberg: the record of asking k is the pointer carried back through all turns
    def out(w):
        for y1,y2 in reversed(maps): w=turn(y1,turn(y2,w)) if False else turn(y1,turn(y2,w))
        return w
    return out
for name,asks in (('A asks h, B asks h',[(h,A),(h,B)]),('A asks h, C asks x, B asks h',[(h,A),(x,Cc),(h,B)])):
    out=seq(asks); RA,RB=out(A[0]),out(B[0]); held=[A[0],B[0],Cc[0],A[2],B[2],Cc[2]]; s=add(RA,RB); print(name,'; records silent to each other:',om(RA,RB)==0,'; the two records together are a sum of what was held:',inspan(span(held),s),'; one alone:',inspan(span(held),RA))
