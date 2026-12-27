# Agent-written, 2026-12-27. Does one launch give one i-group? (README, "One launch and the i-group"). Own code, no libraries,
# exact arithmetic. Two sites; wires: main 1, main 2, i-wire 1, i-wire 2. Y on site s is read as -J'J (shared_i_checks.py).
import itertools, random
from fractions import Fraction as Fr
random.seed(27)
def sg(b): return -1 if b else 1
def J(f,w):  return {c: sg(c[w])*f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Xr(f,w): return {c: f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Zr(f,w): return {c: sg(c[w])*f[c] for c in f}
def add(f,g,s=1): return {c: f[c]+s*g[c] for c in f}
def wt(f): return sum(v*v for v in f.values())
def Y(f,s,n): return {c:-v for c,v in J(J(f,s),n+s).items()}
def cases(m): return list(itertools.product((0,1),repeat=m))
def ask(f,Q,r): return add(f,Q(f),r)                       # keep reply r: the part where Q = r (times 2)
def odds(f,Q): a,b=wt(ask(f,Q,1)),wt(ask(f,Q,-1)); return Fr(a,a+b),Fr(b,a+b)
XX=lambda f: Xr(Xr(f,0),1); ZZ=lambda f: Zr(Zr(f,0),1); YY=lambda f: Y(Y(f,0,2),1,2)
K=lambda f: J(J(f,2),3)                                   # the meeting of the two i-wires
def show(o): return f'+1: {o[0]}, -1: {o[1]}'
plain={c:(1 if c==(0,0,0,0) else 0) for c in cases(4)}
E_=[1,0,-1,0]                                             # Re(E^k)
group={c:(E_[(c[2]+c[3])%4] if c[:2]==(0,0) else 0) for c in cases(4)}
for name,F in (('plain launch (every wire at its first answer)',plain),('launch with the i-wires in one group',group)):
    G=ask(ask(F,XX,1),ZZ,1)
    print(f'{name}: the meeting of the i-wires before anything: {show(odds(F,K))}; main wires linked by asking XX and ZZ (kept +1); then Y Y: {show(odds(G,YY))}')
# complex amounts with one i, as `word` reads them: |00> -> ask XX, ZZ -> Y Y
def cm(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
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
psi={x:((1,0) if x==(0,0) else (0,0)) for x in cases(2)}
psi=cask(cask(psi,'XX',1),'ZZ',1); a,b=cwt(cask(psi,'YY',1)),cwt(cask(psi,'YY',-1))
print(f'complex amounts with one i (`word`): |00>, asking XX and ZZ (kept +1), then Y Y: {show((Fr(a,a+b),Fr(b,a+b)))}')
# after the plain launch asks Y Y: each reply puts the i-wires in one hand, and every later count follows that hand
G=ask(ask(plain,XX,1),ZZ,1)
def rcount(F,w):
    g=dict(F)
    for s,l in reversed(list(enumerate(w))):
        g={'I':lambda f:f,'X':lambda f:Xr(f,s),'Z':lambda f:Zr(f,s),'Y':lambda f:Y(f,s,2)}[l](g)
    return Fr(sum(F[c]*g[c] for c in F),wt(F))
words=[''.join(w) for w in itertools.product('IXYZ',repeat=2)]
ccount=lambda p,w,flip=False: Fr(sum(p[x][0]*capply(p,w)[x][0]+p[x][1]*capply(p,w)[x][1] for x in p),cwt(p))*((-1)**w[1:].count('Y') if flip else 1)
for r in (-1,1):
    H=ask(G,YY,r); same=K(H)=={c:-v for c,v in H.items()}; opp=K(H)==H
    ok_one=all(rcount(H,w)==ccount(psi,w) for w in words); ok_opp=all(rcount(H,w)==ccount(psi,w,True) for w in words)
    print(f'plain launch, linked, Y Y gave {r:+d}: i-wires now of one hand: {"same" if same else "opposite" if opp else "mixed"}; every later count is that of one i: {"yes" if ok_one else "no"}; of the opposite reading of site 2: {"yes" if ok_opp else "no"}')
# applied steps never change the weight of either hand; checked on random amounts over 200 random steps
ok=True; F={c:random.randint(-5,5) for c in cases(4)}
w0=(wt(add(F,K(F),1)),wt(add(F,K(F),-1)))
steps=[lambda f,c=c:J(f,c) for c in range(4)]+[lambda f,c=c:Xr(f,c) for c in (0,1)]+[lambda f,c=c:Zr(f,c) for c in (0,1)]+[lambda f:Y(f,0,2),lambda f:Y(f,1,2)]
for _ in range(200):
    F=random.choice(steps)(F); ok&=(wt(add(F,K(F),1)),wt(add(F,K(F),-1)))==w0
print(f'200 applied steps at random (J on any wire, X and Z on the main wires, Y on either site): the weight of each hand never changes: {"yes" if ok else "no"}')
