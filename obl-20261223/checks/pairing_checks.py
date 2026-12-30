# Agent-written, 2026-12-28. Checks for "Which states are pairings" (DERIVATION step 29, obl/README.md). Own code, no libraries.
# N ends of each kind: ends 0..N-1 exterior (square +1), N..2N-1 interior (square -1); any two ends are other.
# A charge on ends is a bit mask of the ends it is on. Two charges are other when they share an odd number of ends.
# Its own change: a charge on k ends, j of them interior, squares to (-1)^(k(k-1)/2 + j).
import random, itertools
pc=lambda x:bin(x).count('1')
B=lambda a,b:pc(a&b)&1
def own(a,N): k=pc(a); return (k*(k-1)//2+pc(a>>N))&1
def span(G):
    S={0}
    for g in G: S|={x^g for x in S}
    return frozenset(S)
def full_states(N):
    P=2*N; ev=[a for a in range(1<<P) if pc(a)%2==0]; qs=[a for a in ev if a and own(a,N)==0]; out=set()
    def grow(G,S,start):
        if len(G)==N:
            if all(a in S or any(B(a,s) for s in S) for a in range(1<<P)): out.add(S)
            return
        for t in range(start,len(qs)):
            a=qs[t]
            if a not in S and not any(B(a,s) for s in S): grow(G+[a],span(G+[a]),t+1)
    grow([],frozenset({0}),0); return out
def lines(N): return [(1<<p)|(1<<q) for p in range(2*N) for q in range(p+1,2*N)]
def ask(S,c): return frozenset({x for x in S if not B(x,c)}|{x^c for x in S if not B(x,c)})
# Note: B here (an odd number of shared ends) is true otherness only when one of the two charges is on an even number of ends.
# Sections 1 and 2 count the full states whose charges are all even: those that force the fusion of all ends. Section 0
# counts all full states of questions with true otherness.
# 0. all full states of questions, with true otherness: two charges on a and b ends, sharing c, are other when a b + c is odd
Bt=lambda a,b:(pc(a)*pc(b)+pc(a&b))&1
def full_true(N):
    P=2*N; qs=[a for a in range(1,1<<P) if own(a,N)==0]; out=set()
    def grow(G,S,start):
        if len(G)==N:
            if all(a in S or any(Bt(a,s) for s in S) for a in range(1<<P)): out.add(S)
            return
        for t in range(start,len(qs)):
            a=qs[t]
            if a not in S and not any(Bt(a,s) for s in S) and all(own(a^s,N)==0 for s in S): grow(G+[a],span(G+[a]),t+1)
    grow([],frozenset({0}),0); return out
for N in (1,2,3,4):
    F=full_true(N); L=lines(N); ALL=(1<<(2*N))-1; dist={}
    for S in F: k=sum(l in S for l in L); dist[k]=dist.get(k,0)+1
    ev=[S for S in F if ALL in S]
    print(f'{N} + {N} ends, all charges: {len(F)} full states of questions; lines forced: {dict(sorted(dist.items()))};',
          f'{len(ev)} force the fusion of all ends, all their charges even:',all(all(pc(x)%2==0 for x in S) for S in ev),
          f'| the others are 2^(N-1) times as many: {len(F)-len(ev)} =',2**(N-1)*len(ev),len(F)-len(ev)==2**(N-1)*len(ev),
          '| each other one has exactly half its charges odd:',all(sum(pc(x)%2 for x in S)*2==len(S) for S in F if ALL not in S))
    askT=lambda S,c:frozenset({x for x in S if not Bt(x,c)}|{x^c for x in S if not Bt(x,c)})
    over={S:0 for S in ev}
    for T in F:
        if ALL not in T: over[askT(T,ALL)]+=1
    print(f'  over each of the {len(ev)}, asking the fusion of all ends in the others: exactly 2^(N-1) = {2**(N-1)} each:',
          all(k==2**(N-1) for k in over.values()))
# 1. the full states whose charges are all even, for 1 to 4 ends of each kind
for N in (1,2,3,4):
    F=full_states(N); L=lines(N)
    pair=[S for S in F if sum(l in S for l in L)==N]
    none=[S for S in F if not any(l in S for l in L)]
    ok=all(all(own(x,N)==0 for x in S) and len(S)==2**N for S in F)
    print(f'{N} + {N} ends, even charges: {len(F)} full states; {len(pair)} pairings; {len(none)} with no line; (by construction) all forced charges questions:',ok)
F4=full_states(4); L4=lines(4); Y1,Y2=15,240
print('4 + 4, even charges: no state is in between (lines forced: 0 or 4):',{sum(l in S for l in L4) for S in F4}=={0,4})
print('4 + 4, even charges: no line forced  <=>  the Y on the four exterior ends forced  <=>  the Y on the four interior ends forced:',
      all((not any(l in S for l in L4))==(Y1 in S)==(Y2 in S) for S in F4))
# 2. the law, on every full state of 4 + 4 ends
M=[(1<<i)|(1<<(4+i)) for i in range(4)]; G=[15,51,85,150]
PAIR=span(M); S8=span(G)
def askL(S,cs):
    for c in cs: S=ask(S,c)
    return S
print('asking the four lines i, 4+i gives that pairing, from all 30 states:',all(askL(S,M)==PAIR for S in F4))
print('asking the four questions of 50-Pairing gives the state with no line, from all 30 states:',all(askL(S,G)==S8 for S in F4))
print('asking a line keeps a pairing a pairing, every pairing and every line between unlike ends:',
      all(sum(l in ask(S,c) for l in L4)==4 for S in F4 if any(l in S for l in L4) for c in L4 if own(c,4)==0))
# 3. on real amounts: four wires, a table of 16 whole numbers (as port_checks.py)
def port(f,p,n=4):
    i=p%n; g=[0]*len(f)
    for k,v in enumerate(f):
        if v:
            s=-1 if bin(k&((1<<i)-1)).count('1')&1 else 1
            if p>=n and k>>i&1: s=-s
            g[k^(1<<i)]=s*v
    return g
def act(f,mask):
    for p in reversed([p for p in range(8) if mask>>p&1]): f=port(f,p)
    return f
dot=lambda f,g:sum(a*b for a,b in zip(f,g))
def askA(f,mask):
    g=act(f,mask); h=[a+b for a,b in zip(f,g)]
    if not any(h) or random.random()<.5:
        h2=[a-b for a,b in zip(f,g)]
        if any(h2): h=h2
    return h
forced=lambda f,m:abs(dot(f,act(f,m)))==dot(f,f)
U4=[l for l in L4 if own(l,4)==0]   # the 16 lines between unlike ends; the 12 between like ends are turns, balanced in every table
random.seed(5); okS=okP=True
for _ in range(20):
    f=[random.randint(-9,9) for _ in range(16)]
    for g in G: f=askA(f,g)
    okS&=all(forced(f,x) for x in S8) and all(dot(f,act(f,l))==0 for l in U4)
    for m in M: f=askA(f,m)
    okP&=all(forced(f,x) for x in PAIR) and dot(f,act(f,Y1))==0
print('amounts, 20 random starts: after the four questions, all 16 of the state forced and each of the 16 lines between unlike ends exactly balanced:',okS)
print('then after the four lines i, 4+i, the pairing forced and the Y exactly balanced:',okP)
