# Agent-written, 2026-12-28. The two-launch result against the record's meeting of independently continuing expressions
# (Dec 20, turns 7158 and 7204; README, "Against the record"). Own code, no libraries, exact arithmetic.
# Launch A: two sites (main 0, 1; i-wires 3, 4), linked amounts. Launch B: one site (main 2; i-wire 5). Y on site s is -J'J.
import itertools, random
from fractions import Fraction as Fr
random.seed(28)
def sg(b): return -1 if b else 1
def J(f,w):  return {c: sg(c[w])*f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Xr(f,w): return {c: f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Zr(f,w): return {c: sg(c[w])*f[c] for c in f}
def add(f,g,s=1): return {c: f[c]+s*g[c] for c in f}
def wt(f): return sum(v*v for v in f.values())
def cases(m): return list(itertools.product((0,1),repeat=m))
def ask(f,Q,r): return add(f,Q(f),r)
def odds(f,Q): a,b=wt(ask(f,Q,1)),wt(ask(f,Q,-1)); return Fr(a,a+b),Fr(b,a+b)
def K(p,q): return lambda f: J(J(f,p),q)
def cm(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
E_=[(1,0),(0,1),(-1,0),(0,-1)]
def apply_word(F,w,base):
    g=dict(F)
    for s,l in reversed(list(enumerate(w))):
        if l=='X': g=Xr(g,s)
        elif l=='Z': g=Zr(g,s)
        elif l=='Y': g={c:-v for c,v in J(J(g,s),base+s).items()}
    return g
def rcount(F,w,base=3): g=apply_word(F,w,base); return Fr(sum(F[c]*g[c] for c in F),wt(F))
yn=lambda c:'yes' if c else 'no'
A_words=[a+b+'I' for a in 'IXYZ' for b in 'IXYZ']; B_words=['II'+l for l in 'IXYZ']
def launches():
    pA={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(2)}; pB={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(1)}
    return {c: cm(pA[c[:2]],E_[(c[3]+c[4])%4])[0]*cm(pB[c[2:3]],E_[c[5]])[0] for c in cases(6)}
# 1. Two meet, two remain two: the meeting of the i-wires of A and B changes no count of A alone or of B alone, and its reply
#    is an even bit whatever their private amounts: it tells neither anything about the other
ok_alone=ok_even=True
for _ in range(20):
    F=launches(); ok_even&= odds(F,K(3,5))==(Fr(1,2),Fr(1,2))
    for r in (1,-1):
        G=ask(F,K(3,5),r); ok_alone&= all(rcount(G,w)==rcount(F,w) for w in A_words+B_words)
print(f'1. 20 pairs of launches with private amounts at random: the meeting of their i-wires is an even bit every time: {yn(ok_even)}; after either reply, all 16 counts of A alone and all 4 of B alone are as before: {yn(ok_alone)}')
# 2. Markov: the two replies leave the same A alone and the same B alone, yet the next joint question tells them apart.
#    So the hand is not in either private state: it is junction state
F=launches(); H1=ask(F,K(3,5),-1); H2=ask(F,K(3,5),1)
same_alone=all(rcount(H1,w)==rcount(H2,w) for w in A_words+B_words)
link=lambda f: ask(ask(f,lambda g:Xr(Xr(g,0),2),1),lambda g:Zr(Zr(g,0),2),1)
YY=lambda f: apply_word(f,'YIY',3)
o1,o2=odds(link(H1),YY),odds(link(H2),YY)
print(f'2. the two replies: A alone and B alone are the same in both: {yn(same_alone)}; next, link A1 and B by asking XX and ZZ, then ask Y Y: after the kept reply +1: {o1[0]}, -1: {o1[1]}; after the other reply +1: {o2[0]}, -1: {o2[1]}')
# 3. No message through the shared i: nothing A does alone changes any count of B alone, applied (J on A's wires, its
#    i-wires too; X, Z, Y on A's sites) or asked (each of A's 16 words, the replies weighed). Tested on 5 pairs of joined launches
#    at random, each before linking and after a partial link (XX only, kept +1), where B's own counts are not trivial. As a
#    control, a step on B's own main wire (X, or Z) must be caught.
steps=[lambda f,c=c:J(f,c) for c in (0,1,3,4)]+[lambda f,c=c:Xr(f,c) for c in (0,1)]+[lambda f,c=c:Zr(f,c) for c in (0,1)]+[lambda f,w=w:apply_word(f,w,3) for w in ('YII','IYI')]
ok_app=ok_ask=True; caught=0; tested=0; nontriv=0
for _ in range(5):
    Fj=ask(launches(),K(3,5),-1)
    for G in (Fj, ask(Fj,lambda g:Xr(Xr(g,0),2),1)):
        base=[rcount(G,w) for w in B_words]; tested+=1; nontriv+= any(x!=0 for x in base[1:])
        for st in steps: ok_app&= [rcount(st(G),w) for w in B_words]==base
        for wa in A_words[1:]:
            Q=lambda f,wa=wa: apply_word(f,wa,3); tot=wt(ask(G,Q,1))+wt(ask(G,Q,-1))
            avg=[sum(Fr(wt(ask(G,Q,r)),tot)*rcount(ask(G,Q,r),w) for r in (1,-1) if wt(ask(G,Q,r))) for w in B_words]
            ok_ask&= avg==base
        caught+= [rcount(Xr(G,2),w) for w in B_words]!=base or [rcount(Zr(G,2),w) for w in B_words]!=base
print(f'3. {tested} joined states ({nontriv} with B\'s own counts not trivial): no applied step of A changes a count of B alone: {yn(ok_app)}; no question A asks changes them, the replies weighed: {yn(ok_ask)}; the control step on B is caught in {caught} of {tested}')
# 4. How much junction state the shared i needs: launches meeting along a tree. Every other pair is then forced, with the hand
#    sigma_X sigma_Y: one sign per launch, up to one sign for all. N - 1 bits, however many meetings follow
for N in (4,5):
    ps=[{x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(1)} for _ in range(N)]
    T={}
    for c in cases(2*N):
        v=1
        for s in range(N): v*=cm(ps[s][c[s:s+1]],E_[c[N+s]])[0]
        T[c]=v
    order=list(range(N)); random.shuffle(order); sigma={order[0]:1}; ok=True
    for t in range(1,N):
        u=order[random.randrange(t)]; v=order[t]; r=random.choice((1,-1))
        T=ask(T,K(N+u,N+v),r); sigma[v]=sigma[u]*(-r)        # kept reply r: J J = r, so hand h = -r
    for p,q in itertools.combinations(range(N),2):
        o=odds(T,K(N+p,N+q)); h=sigma[p]*sigma[q]           # forced: J J = -h
        ok&= o==((Fr(0),Fr(1)) if h==1 else (Fr(1),Fr(0)))
    print(f'4. {N} launches meet along a tree ({N-1} meetings, replies at random): every one of the {N*(N-1)//2} pairs is then forced, with the hand sigma sigma: {yn(ok)}')
# 5. Orientation: turning every launch over at once (all amounts with the opposite i, every Y read with the other sign) changes
#    no count. The meeting fixes only the relative hand (the same both ways round, automatically: the J's commute); which way
#    is i needs a supplied orientation
def capply(psi,word):
    g=dict(psi)
    for s,l in reversed(list(enumerate(word))):
        h={}
        for x in g:
            fx=x[:s]+(1-x[s],)+x[s+1:]
            if l=='I': h[x]=g[x]
            elif l=='X': h[x]=g[fx]
            elif l=='Z': h[x]=(sg(x[s])*g[x][0], sg(x[s])*g[x][1])
            elif l=='Y': t=sg(1-x[s]); v=cm((0,1),g[fx]); h[x]=(t*v[0],t*v[1])
        g=h
    return g
def ccount(p,w,flip=False):
    g=capply(p,w); v=Fr(sum(p[x][0]*g[x][0]+p[x][1]*g[x][1] for x in p),sum(a*a+b*b for a,b in p.values()))
    return v*(-1)**w.count('Y') if flip else v
ok=True
for _ in range(10):
    p={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(3)}; pc={x:(a,-b) for x,(a,b) in p.items()}
    ok&= all(ccount(pc,w,True)==ccount(p,w) for w in [''.join(v) for v in itertools.product('IXYZ',repeat=3)])
print(f'5. three linked sites, 10 at random, all 64 words: everything turned over changes no count: {yn(ok)}')
# 6. "Two change": the meeting of the i-wires changes only the junction (1). A meeting of main wires changes each alone:
#    linking A1 and B by asking XX and ZZ, 20 pairs at random
chA=chB=0
for _ in range(20):
    F=launches(); G=link(F)
    chA+= any(rcount(G,w)!=rcount(F,w) for w in A_words); chB+= any(rcount(G,w)!=rcount(F,w) for w in B_words)
print(f'6. linking the main wires of A1 and B, 20 pairs at random: the counts of A alone changed in {chA}, of B alone in {chB}')
