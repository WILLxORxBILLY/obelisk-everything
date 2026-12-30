# Agent-written, 2026-12-30. Checks for step 29's "What Y costs" (SpentLines.lean). Own code, no libraries, a few seconds.
# 6 + 6 ends: exterior 0..5, interior 6..11. Side 1: 0, 1 (Y-ends), 2, 3 (spent ends), 6, 7. Side 2: 4, 5, 8, 9, 10, 11.
# A charge is a bit mask of ends; true otherness: on a and b ends sharing c, other when a b + c is odd.
import random
random.seed(29)
pc=lambda x:bin(x).count('1')
other=lambda a,b:(pc(a)*pc(b)+pc(a&b))&1
INT=sum(1<<i for i in range(6,12))
own=lambda a:(pc(a)*(pc(a)-1)//2+pc(a&INT))&1
def span(G):
    S={0}
    for g in G: S|={x^g for x in S}
    return frozenset(S)
def ask(S,c):
    if c in S: return S
    keep=[x for x in S if not other(x,c)]; return span(keep+[c])
def full(S): return all((x in S)==all(not other(x,s) for s in S) for x in range(1<<12))
ch=lambda *e:sum(1<<i for i in e)
Y,A,B,L1,L2=ch(0,1,4,5),ch(0,1,2,3),ch(4,5,8,9),ch(2,8),ch(3,9); side1=ch(0,1,2,3,6,7)
turn=lambda t,S:frozenset(x^t if other(t,x) else x for x in S)
S0=span([ch(0,6),ch(1,7),ch(4,10),ch(5,11),L1,L2])
print('example: S0 full',full(S0),'| all five questions',[own(x) for x in (Y,A,B,L1,L2)]==[0]*5,'| Y free',Y not in S0)
D,X=ask(S0,Y),ask(ask(S0,A),B)
print('protocol forces Y:',Y in X,'| protocol = direct turned by A + L1:',X==turn(A^L1,D),
      '| asking L1 again gives the direct state:',ask(X,L1)==D)
ts=[t for t in range(1,1<<12) if turn(t,D)==X]
print('turns that take direct to protocol:',len(ts),'| on one side only:',sum(1 for t in ts if t&~side1==0 or t&side1==0))
def links(S): loc=[x for x in S if x&~side1==0]; return 3-(len(loc).bit_length()-1)
print('links across (in pairs of ends): before',links(S0),'| direct',links(D),'| protocol',links(X))
# more starts: random full states that force both lines and leave Y free
ok=n=0
for _ in range(300):
    S=S0
    for _ in range(4):
        c=random.randrange(1,1<<12)
        if own(c)==0 and not other(c,L1) and not other(c,L2): S=ask(S,c)
    if Y in S or L1 not in S or L2 not in S: continue
    n+=1; D,X=ask(S,Y),ask(ask(S,A),B)
    ok+=Y in X and X==turn(A^L1,D) and ask(X,L1)==D
print('random starts with both lines forced and Y free:',ok,'of',n,'agree')
# own steps from the protocol's state: questions and turns on one side's ends (Links.lean)
turnS=lambda t,S:frozenset(x^t if other(t,x) else x for x in S)
D,X=ask(S0,Y),ask(ask(S0,A),B); side2=4095-side1
loc=lambda S:sum(1 for x in S if x&~side1==0)
print('local charges on side 1: protocol',loc(X),'| direct',loc(D))
def sub(side): return sum(1<<i for i in range(12) if side>>i&1 and random.random()<.5)
for parity in ('even','any'):
    drops=reached=0
    for _ in range(2000):
        S=X
        for _ in range(6):
            c=sub(random.choice((side1,side2)))
            if not c or (parity=='even' and pc(c)%2): continue
            S2=ask(S,c) if own(c)==0 else turnS(c,S)
            drops+=loc(S2)<loc(S); S=S2
        reached+=S==D
    print(f'2000 random runs of own steps on {parity} numbers of ends: local charges dropped {drops} times; reached the direct state {reached} times')
u,v=ch(0,1,3),ch(8)
print('odd own turns: u on side 1, v on side 2, u + v = A + L1:',u^v==A^L1,'| both turns:',own(u)==own(v)==1,
      '| turn by u, v, u from the protocol gives the direct state:',turnS(u,turnS(v,turnS(u,X)))==D)
