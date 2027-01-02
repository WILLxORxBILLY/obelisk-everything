from codes import *
import random, math
from collections import Counter
random.seed(7)
T=lambda a,x: add(x,a) if B(x,a) else x
# --- 1. evaporation: random pure label groups made by turns; S(R) and who recovers the diary
def rand_state(n,rounds):
    L=[(0,1<<i) for i in range(n)]
    for _ in range(rounds):
        a=(random.getrandbits(n),random.getrandbits(n)); L=[T(a,x) for x in L]
    return L
n=16; N=200
avg=[0]*(n+1)
for _ in range(N):
    L=rand_state(n,60)
    for r in range(n+1): avg[r]+=S(L,(1<<r)-1,n)
print("mean S(first r of 16 cells):",[round(a/N,2) for a in avg])
# diary: 1 cell, encoded in n cells by random turns; region R = first r cells
rec=[0]*(n+1);rest=[0]*(n+1);both=0;split=[0]*(n+1)
for _ in range(N):
    st=[(0,1<<i) for i in range(1,n)]; X=(1,0);Z=(0,1)
    for _ in range(60):
        a=(random.getrandbits(n),random.getrandbits(n)); st=[T(a,x) for x in st]; X=T(a,X);Z=T(a,Z)
    ss=[enc(v,n) for v in st]
    for r in range(n+1):
        A=(1<<r)-1; Ac=((1<<n)-1)&~A
        def full(R):
            b=ss+[enc(v,n) for v in supported(st+[X,Z],R,n)]; return rank(b)-len(ss)
        f,g=full(A),full(Ac); assert f+g==2
        rec[r]+=f==2; rest[r]+=g==2; split[r]+=f==1
print("P(diary fully in first r cells):",[round(x/N,2) for x in rec])
print("P(diary fully in the rest)     :",[round(x/N,2) for x in rest])
print("P(one silent question each)    :",[round(x/N,2) for x in split])
# Hayden-Preskill: old hole (n cells, maximally paired with early radiation) + 1-cell diary; how many late cells k needed
hp=Counter(); m=8
for _ in range(400):
    # physical cells: hole 0..m-1 (cell 0 carries the diary), early radiation m..2m-2 paired with cells 1..m-1
    tot=2*m-1; st=[]
    for i in range(1,m):
        st+= [((1<<i)|(1<<(m+i-1)),0),(0,(1<<i)|(1<<(m+i-1)))]
    X=(1,0);Z=(0,1)
    for _ in range(40):
        a=(random.getrandbits(m),random.getrandbits(m)); st=[T(a,x) for x in st]; X=T(a,X);Z=T(a,Z)
    ss=[enc(v,tot) for v in st]
    E=((1<<(m-1))-1)<<m
    for k in range(m+1):
        R=E|((1<<k)-1)
        if rank(ss+[enc(v,tot) for v in supported(st+[X,Z],R,tot)])-len(ss)==2: hp[k]+=1; break
c=0; out=[]
for k in range(m+1): c+=hp[k]; out.append(round(c/400,3))
print("Hayden-Preskill: P(diary recoverable from early radiation + k late cells):",out," 1-2^(2-2k)-ish:",[round(max(0,1-4**(1-k)),3) for k in range(m+1)])
