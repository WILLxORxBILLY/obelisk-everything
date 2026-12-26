# Agent-written, 2026-12-26. The shared i (README, "The shared i"). Own code, no libraries, exact integer arithmetic.
# Complex amounts psi on n sites, read by words of I, X, Y, Z (Y = i X Z, one i for all sites, as in `word`).
# Real amounts: the n main wires plus i-wires; a case is (x, u). Encoding: F(x, u) = Re(psi(x) E^k), k the sum of the
# hands of the i-wires that say yes: the i-wires form one group (GroupsAll.lean). A word is read on F with X and Z as they are
# and Y on site s as -J'J: the quarter turn of site s's i-wire times that of its main wire.
import itertools, random
random.seed(26)
def cm(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
def ipow(k): return [(1,0),(0,1),(-1,0),(0,-1)][k%4]
def sg(b): return -1 if b else 1
def J(f,w):  return {c: sg(c[w])*f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Xr(f,w): return {c: f[c[:w]+(1-c[w],)+c[w+1:]] for c in f}
def Zr(f,w): return {c: sg(c[w])*f[c] for c in f}
def neg(f): return {c:-v for c,v in f.items()}
def encode(psi,n,hands):
    return {x+u: cm(psi[x], ipow(sum(h*b for h,b in zip(hands,u))))[0] for x in psi for u in itertools.product((0,1),repeat=len(hands))}
def read_real(F,word,iwire):
    g=dict(F)
    for s,l in reversed(list(enumerate(word))):
        if l=='X': g=Xr(g,s)
        elif l=='Z': g=Zr(g,s)
        elif l=='Y': g=neg(J(J(g,s),iwire(s)))
    return sum(F[c]*g[c] for c in F)
def apply_complex(psi,word,flip=()):
    g=dict(psi)
    for s,l in reversed(list(enumerate(word))):
        h={}
        for x in g:
            fx=x[:s]+(1-x[s],)+x[s+1:]
            if l=='I': h[x]=g[x]
            elif l=='X': h[x]=g[fx]
            elif l=='Z': h[x]=(sg(x[s])*g[x][0], sg(x[s])*g[x][1])
            elif l=='Y':  # (Y g)(x) = i (-1)^(not x_s) g(flip x)
                t=sg(1-x[s]); v=cm((0,1),g[fx]); h[x]=(t*v[0],t*v[1])
                if s in flip: h[x]=(-h[x][0],-h[x][1])
        g=h
    tot=sum(psi[x][0]*g[x][0]+psi[x][1]*g[x][1] for x in psi)   # Re <psi| w psi>
    return tot
def rand_psi(n): return {x:(random.randint(-4,4),random.randint(-4,4)) for x in itertools.product((0,1),repeat=n)}
def words(n): return [''.join(w) for w in itertools.product('IXYZ',repeat=n)]
yn=lambda c:'yes' if c else 'no'
for n in (1,2,3):
    okA=okB=True
    for _ in range(4):
        psi=rand_psi(n)
        FA=encode(psi,n,[1]); FB=encode(psi,n,[1]*n)
        for w in words(n):
            c=apply_complex(psi,w)
            okA&= read_real(FA,w,lambda s:n)==c
            okB&= read_real(FB,w,lambda s:n+s)==2**(n-1)*c
    print(f'{n} site(s), 4 states at random, all {4**n} words: one i-wire for all gives every count exactly: {yn(okA)}; each site its own i-wire, all in one group of the same hand, gives every count times {2**(n-1)}: {yn(okB)}')
# opposite hand on site 2: counts are those with site 2's Y read with the other sign
for name,psi in (('linked',{(0,0):(1,0),(0,1):(0,0),(1,0):(0,0),(1,1):(0,1)}),('random',rand_psi(2))):
    F=encode(psi,2,[1,-1]); same=diff=0; ok=True
    for w in words(2):
        r=read_real(F,w,lambda s:2+s); c=apply_complex(psi,w); cf=apply_complex(psi,w,flip=(1,))
        ok&= r==2*cf; diff+= (cf!=c)
    print(f'two sites, {name} amounts, i-wires of opposite hands: every count is the one with the Y of site 2 read with the other sign: {yn(ok)}; words whose count differs from one shared i: {diff} of 16')
# unmet: product amounts, each site encoded alone with its own i-wire (no group): every count is exact
ok=True
for _ in range(6):
    p1=rand_psi(1); p2=rand_psi(1); psi={x+y:cm(p1[x],p2[y]) for x in p1 for y in p2}
    F1=encode(p1,1,[1]); F2=encode(p2,1,[1])
    F={(x[0],y[0],x[1],y[1]):F1[x]*F2[y] for x in F1 for y in F2}   # case order: main1, main2, i1, i2
    for w in words(2): ok&= read_real(F,w,lambda s:2+s)==apply_complex(psi,w)
print(f'two sites not linked, each with its own i-wire that never met the other: every count is exact: {yn(ok)}')
