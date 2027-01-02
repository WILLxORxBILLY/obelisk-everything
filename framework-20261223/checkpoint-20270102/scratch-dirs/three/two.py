import itertools
def dig(u,i): return u>>(2*i)&3
def B(r,u,v): return sum(1 for i in range(r) if dig(u,i) and dig(v,i) and dig(u,i)!=dig(v,i))%2
def q(r,u): return sum(1 for i in range(r) if dig(u,i))%2
def turn(r,a,x): return x^a if B(r,a,x) else x
r=2; N=16
L=[u for u in range(N) if all(dig(u,i) in (0,1) for i in range(r))]; Ls=set(L); P=[u for u in L if q(r,u)]
ch=[a for a in range(1,N) if q(r,a)]
found=None
for k in range(1,6):
    for w in itertools.product(ch,repeat=k):
        def f(x):
            for a in w: x=turn(r,a,x)
            return x
        if {f(x) for x in L}==Ls and f(P[0])==P[1]: found=w; break
    if found: break
print('r=2 places',P,'swap by charged turns:',found)
# uncharged joint item on two planes: start j., x., .j, .x and xx; does firing make jj, an item other to both places?
start=[2,1,8,4,5]
made=set(start); fr=list(start)
while fr:
    nf=[]
    for u in list(made):
        for v in fr:
            if B(r,u,v) and (u^v) not in made: made.add(u^v); nf.append(u^v)
    fr=nf
jj=2+8
print('made',len(made),'jj made:',jj in made,'jj charged:',q(r,jj),'jj other to places:',[B(r,jj,p) for p in P])
# with a charged start only (no joint item): is anything uncharged made?
start=[2,1,8,4]; made=set(start); fr=list(start)
while fr:
    nf=[]
    for u in list(made):
        for v in fr:
            if B(r,u,v) and (u^v) not in made: made.add(u^v); nf.append(u^v)
    fr=nf
print('charged start: uncharged made?', any(q(r,u)==0 for u in made))
