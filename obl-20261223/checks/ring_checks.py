# Agent-written, 2026-12-30. Checks for PortRing.lean (step 22's port from step 29's ends). Own code, no libraries.
# Ends: wire k has exterior end 2k and interior end 2k+1. Dictionary (50-Pairing): exterior end k = Z on wires < k, X on k;
# interior end k = Z on wires < k, J (= X and Z) on k. Wire charge: (xs, zs) bit masks. Ends charge: bit mask over 2n ends.
import itertools
pc=lambda x:bin(x).count('1')
def tB(e,f): return (pc(e)*pc(f)+pc(e&f))&1
def BB(u,v): return (pc(u[0]&v[1])+pc(u[1]&v[0]))&1
def phi(e,n):
    xs=zs=0
    for k in range(n):
        for end,isint in ((2*k,0),(2*k+1,1)):
            if e>>end&1:
                xs^=1<<k; zs^=(1<<k)-1
                if isint: zs^=1<<k
    return (xs,zs)
ok=True
for n in range(2,6):   # one wire has no ring: its only line is its own two ends
    E=range(1<<(2*n))
    ok&=all(BB(phi(e,n),phi(f,n))==tB(e,f) for e in E for f in E)
    ok&=len({phi(e,n) for e in E})==1<<(2*n)
    lines=[(1<<(2*k+1))|(1<<(2*k+2)) for k in range(n-1)]+[(1<<(2*n-1))|1]
    imgs=[phi(l,n) for l in lines]
    XX=[((1<<k)|(1<<(k+1)),0) for k in range(n-1)]
    print(n,'wires: isometry and one to one',ok,'| ring lines read as',imgs[:-1]==XX,'and last',imgs[-1]==(1|(1<<(n-1)),(1<<n)-1),
          '| all ends read as Z on every wire',phi((1<<(2*n))-1,n)==(0,(1<<n)-1))
# the port table of step 22 (Obl.lean: amount 1 where all wires agree) is fixed by Z_k Z_k+1 and by X on every wire
for n in range(2,7):
    f={c:int(len(set(c))==1) for c in itertools.product((0,1),repeat=n)}
    zz=all(all(f[c]==((-1)**(c[k]+c[k+1]))*f[c] for c in f) for k in range(n-1))
    xx=all(f[c]==f[tuple(1-b for b in c)] for c in f)
    print(n,'wires: port forces Z_k Z_k+1 and X on all wires:',zz and xx)
# the charges the port table forces are exactly the fusions of Z_k Z_k+1 and X on all wires
def act(xs,zs,f,n):
    g={}
    for c in f:
        src=tuple(c[k]^(xs>>k&1) for k in range(n)); s=(-1)**sum(src[k]&(zs>>k&1) for k in range(n)); g[c]=s*f[src]
    return g
for n in range(2,6):
    f={c:int(len(set(c))==1) for c in itertools.product((0,1),repeat=n)}
    forced={(xs,zs) for xs in range(1<<n) for zs in range(1<<n) if (lambda g:g==f or g=={c:-v for c,v in f.items()})(act(xs,zs,f,n))}
    gens=[(0,(1<<k)|(1<<(k+1))) for k in range(n-1)]+[((1<<n)-1,0)]
    sp={(0,0)}
    for gx,gz in gens: sp|={(a^gx,b^gz) for a,b in sp}
    print(n,'wires: the port table forces exactly the fusions of Z_k Z_k+1 and X on all wires:',forced==sp,len(forced))
