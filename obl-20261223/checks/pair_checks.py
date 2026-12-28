# Agent-written, 2026-12-24. Checks for step 33 of DERIVATION.md. Own code, no libraries, about one second.
import random, itertools
random.seed(15); R=random.randint
par=lambda x:bin(x).count('1')&1
other=lambda c,d:par(c[0]&d[1])^par(c[1]&d[0]); add=lambda c,d:(c[0]^d[0],c[1]^d[1])
def ech(rows):
    r=0; rows=list(rows)
    while rows:
        p=rows.pop()
        if p: r+=1; lo=p&-p; rows=[x^p if x&lo else x for x in rows]
    return r
size=lambda A:ech([a[0]<<8|a[1] for a in A])                       # independent charges held
pairs=lambda A:ech([sum(other(a,b)<<j for j,b in enumerate(A)) for a in A])//2
bare=lambda A:size(A)-2*pairs(A)
N=3000; w=o=0; ch={}; up=dn=0
for _ in range(N):
    n=4; g=lambda k:[(R(0,2**n-1),R(0,2**n-1)) for _ in range(k)]; W=g(R(1,8))
    p0,s0=pairs(W),size(W); V=W[:]
    for _ in range(12):                                              # anything at all from inside: one acts on one, or on all
        a=random.choice(V)
        if R(0,1): V=[add(x,a) if other(a,x) else x for x in V]
        else:
            i=R(0,len(V)-1); V=V+[add(V[i],a) if other(a,V[i]) else V[i]]
    w+=pairs(V)==p0 and size(V)==s0
    A=g(R(1,4)); q=(pairs(A),bare(A)); D=A[:]
    for _ in range(8):                                               # an expression alone, acting on its own
        a=random.choice(D); i=R(0,len(D)-1); D[i]=add(D[i],a) if other(a,D[i]) else D[i]
    o+=(pairs(D),bare(D))==q
    b=g(1)[0]; i=R(0,len(A)-1); C=A[:]; C[i]=add(C[i],b) if other(b,C[i]) else C[i]   # one from outside acts on one of its charges
    if size(C)==size(A): k=(pairs(C)-q[0],bare(C)-q[1]); ch[k]=ch.get(k,0)+1
print('the whole: pairs and charges the same after any steps from inside:',w,'of',N)
print('one expression by its own steps: the same',o,'of',N)
print('one expression after a meeting, change in (pairs, bare ports):',dict(sorted(ch.items())))
