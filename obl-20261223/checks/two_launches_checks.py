# Agent-written, 2026-12-27. Two launches meet (README, "Two launches meet"). Own code, no libraries, exact arithmetic.
# Launch A: two sites, complex amounts psiA (linked), its own i-group (i-wires 3, 4). Launch B: one site, psiB, its own i-wire 5.
# Main wires: A1 = 0, A2 = 1, B1 = 2. Y on site s is read as -J'J with the i-wire 3 + s (shared_i_checks.py).
import itertools, random
from fractions import Fraction as Fr
random.seed(271)
def sg(b): return -1 if b else 1
def J(f,w):  return {c: sg(c[w])*f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Xr(f,w): return {c: f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Zr(f,w): return {c: sg(c[w])*f[c] for c in f}
def add(f,g,s=1): return {c: f[c]+s*g[c] for c in f}
def wt(f): return sum(v*v for v in f.values())
def cases(m): return list(itertools.product((0,1),repeat=m))
def Y(f,s,base): return {c:-v for c,v in J(J(f,s),base+s).items()}
def ask(f,Q,r): return add(f,Q(f),r)
def odds(f,Q): a,b=wt(ask(f,Q,1)),wt(ask(f,Q,-1)); return Fr(a,a+b),Fr(b,a+b)
def K(p,q): return lambda f: J(J(f,p),q)
def hand(f,p,q):
    g=K(p,q)(f)
    return 'same' if g=={c:-v for c,v in f.items()} else 'opposite' if g==f else 'not settled'
def cm(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
E_=[(1,0),(0,1),(-1,0),(0,-1)]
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
def cask(psi,w,r): g=capply(psi,w); return {x:(psi[x][0]+r*g[x][0],psi[x][1]+r*g[x][1]) for x in psi}
def cwt(p): return sum(a*a+b*b for a,b in p.values())
def ccount(p,w,flip=()):
    g=capply(p,w); v=Fr(sum(p[x][0]*g[x][0]+p[x][1]*g[x][1] for x in p),cwt(p))
    return v*(-1)**sum(w[s]=='Y' for s in flip)
def rcount(F,w,base=3):
    g=dict(F)
    for s,l in reversed(list(enumerate(w))):
        if l=='X': g=Xr(g,s)
        elif l=='Z': g=Zr(g,s)
        elif l=='Y': g=Y(g,s,base)
    return Fr(sum(F[c]*g[c] for c in F),wt(F))
words=[''.join(w) for w in itertools.product('IXYZ',repeat=3)]
yn=lambda c:'yes' if c else 'no'
psiA={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(2)}
psiB={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(1)}
psi={x:cm(psiA[x[:2]],psiB[x[2:]]) for x in cases(3)}
F={c: cm(psiA[c[:2]],E_[(c[3]+c[4])%4])[0]*cm(psiB[c[2:3]],E_[c[5]%4])[0] for c in cases(6)}
print(f'before they meet: hand of the two i-wires of A: {hand(F,3,4)}; hands across, A1-B and A2-B: {hand(F,3,5)}, {hand(F,4,5)}; the meeting of A1 and B: {odds(F,K(3,5))[0]} and {odds(F,K(3,5))[1]}')
print(f'before they meet, all 64 words: every count is that of one i: {yn(all(rcount(F,w)==ccount(psi,w) for w in words))}')
# they meet through `word`: link the main wires of A1 and B by asking XX and ZZ, then ask Y Y on A1 and B
G=ask(ask(F,lambda f:Xr(Xr(f,0),2),1),lambda f:Zr(Zr(f,0),2),1)
psi2=cask(cask(psi,'XIX',1),'ZIZ',1)
YY=lambda f: Y(Y(f,0,3),2,3)
ca,cb=cwt(cask(psi2,'YIY',1)),cwt(cask(psi2,'YIY',-1))
print(f'A1 and B linked by asking XX and ZZ (kept +1); then Y Y on A1 and B: +1: {odds(G,YY)[0]}, -1: {odds(G,YY)[1]}; `word` with one i: +1: {Fr(ca,ca+cb)}, -1: {Fr(cb,ca+cb)}')
# B turned over: its amounts with the opposite i (conjugated), and its Y read with the other sign
psiO={x:cm(psiA[x[:2]],(psiB[x[2:]][0],-psiB[x[2:]][1])) for x in cases(3)}
psi2o=cask(cask(psiO,'XIX',1),'ZIZ',1)
wa,wb=cwt(psi2),cwt(psi2o)
print(f'  Y Y gives -1 with odds {Fr(wa,wa+wb)}, the weight of B as it is, and +1 with odds {Fr(wb,wa+wb)}, the weight of B turned over: {yn(odds(G,YY)==(Fr(wb,wa+wb),Fr(wa,wa+wb)))}')
okw=True
for _ in range(20):
    qA={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(2)}; qB={x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(1)}
    Fq={c: cm(qA[c[:2]],E_[(c[3]+c[4])%4])[0]*cm(qB[c[2:3]],E_[c[5]%4])[0] for c in cases(6)}
    Gq=ask(ask(Fq,lambda f:Xr(Xr(f,0),2),1),lambda f:Zr(Zr(f,0),2),1)
    p1=cask(cask({x:cm(qA[x[:2]],qB[x[2:]]) for x in cases(3)},'XIX',1),'ZIZ',1)
    p2=cask(cask({x:cm(qA[x[:2]],(qB[x[2:]][0],-qB[x[2:]][1])) for x in cases(3)},'XIX',1),'ZIZ',1)
    w1,w2=cwt(p1),cwt(p2)
    if w1+w2: okw&= odds(Gq,YY)==(Fr(w2,w1+w2),Fr(w1,w1+w2))
print(f'  the same on 20 more pairs at random: {yn(okw)}')
for r,ref,fl,nm in ((-1,psi2,(),'B as it is'),(1,psi2o,(2,),'B turned over')):
    H=ask(G,YY,r)
    ok=all(rcount(H,w)==ccount(ref,w,flip=fl) for w in words)
    print(f'  Y Y gave {r:+d}: i-wires of A: {hand(H,3,4)}; across, A1-B: {hand(H,3,5)}; A2-B, which took no part: {hand(H,4,5)}; all 64 words follow one i, with {nm}: {yn(ok)}')
# three launches, one site each, meet in a cycle: A-B, then B-C; the meeting A-C is then forced
for name,(r1,r2) in (('kept, kept',(-1,-1)),('kept, other',(-1,1))):
    ps=[{x:(random.randint(-3,3),random.randint(-3,3)) for x in cases(1)} for _ in range(3)]
    T={c: cm(ps[0][c[0:1]],E_[c[3]])[0]*cm(ps[1][c[1:2]],E_[c[4]])[0]*cm(ps[2][c[2:3]],E_[c[5]])[0] for c in cases(6)}
    T=ask(ask(T,K(3,4),r1),K(4,5),r2)
    o=odds(T,K(3,5))
    print(f'three launches, A meets B, then B meets C ({name}): the meeting of A and C: +1: {o[0]}, -1: {o[1]}; hand of A and C: {hand(T,3,5)}')
# B turned over is invisible to B alone: none of its own counts change
cb=lambda p: {x:(a,-b) for x,(a,b) in p.items()}
okB=all(ccount(p,w)==ccount(cb(p),w,flip=(0,)) for _ in range(20) for p in [{x:(random.randint(-5,5),random.randint(-5,5)) for x in cases(1)}] for w in 'IXYZ')
okA=all(ccount(p,w)==ccount(cb(p),w,flip=(0,1)) for _ in range(20) for p in [{x:(random.randint(-5,5),random.randint(-5,5)) for x in cases(2)}] for w in [''.join(v) for v in itertools.product('IXYZ',repeat=2)])
print(f'a launch turned over (amounts with the opposite i, every Y read with the other sign) changes none of its own counts: one site, 20 at random: {yn(okB)}; two linked sites, 20 at random: {yn(okA)}')
