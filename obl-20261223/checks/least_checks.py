# Agent-written, 2026-12-30. Checks for Least.lean: the standard way to carry a free question whole, with one full link and
# four messages, meets every hypothesis of free_needs_two_bits, so the bound of four messages is met exactly. Own code.
from fractions import Fraction as Fr
import itertools
B=(0,1)
bell={0:{(0,0):1,(1,1):1},1:{(0,0):1,(1,1):-1},2:{(0,1):1,(1,0):1},3:{(0,1):1,(1,0):-1}}
bv=lambda x,k:bell[x].get(k,0)
# side 1: its wire q and its end a of the link; side 2: its end b of the link and the wire R it shares with q
A=list(itertools.product(B,B)); Bc=list(itertools.product(B,B))
link={(a,b):int(a==b) for a in B for b in B}
def start(x):   # side 1 puts charge x on q: (q,R) in Bell state x, link (a,b) in Bell state 0
    return {(q,a,b,R):bv(x,(q,R))*link[(a,b)] for q in B for a in B for b in B for R in B}
# side 1 reads (q,a) in the Bell basis: message m; the map L m on side 1's cases (projection, halved), kappa = 1/2... use exact
def L(m,a1,a2): return Fr(bv(m,a1)*bv(m,a2),2)
ok=True
for x in range(4):
    f=start(x)
    for m in range(4):
        Lf={(al,bl):sum(L(m,al,a2)*f[a2+bl] for a2 in A) for al in A for bl in Bc}
        # side 2 then holds Bell state x on (b,R), changed by a fixed charge that depends on m only
        # find the table on (b,R) for this m and the weight on side 1's cases
        vec={bl:sum(Lf[(al,bl)] for al in A if bv(m,al)!=0) for bl in Bc}
        # carry: Lf(al,bl) = c(al) * E_m(bell x)(bl) with E_m a fixed signed relabelling of (b,R) by m's charge on b
        def Em(h):
            sx,sz={0:(0,0),1:(0,1),2:(1,0),3:(1,1)}[m]
            return {(b,R):(-1 if (sz and (b^sx)) else 1)*h.get((b^sx,R),0) for (b,R) in Bc}
        tgt=Em(bell[x])
        c={al:None for al in A}; good=True
        for al in A:
            ratios={Lf[(al,bl)]/tgt[bl] for bl in Bc if tgt[bl]!=0}
            zeros=all(Lf[(al,bl)]==0 for bl in Bc if tgt[bl]==0)
            good&=len(ratios)<=1 and zeros
        ok&=good
# side 1's maps keep the weight: sum over m of |L m g|^2 = kappa |g|^2 for any g (kappa = 1/2... checked numerically)
import random
kap=set()
for _ in range(50):
    g={a:Fr(random.randint(-5,5)) for a in A}
    if all(v==0 for v in g.values()): continue
    lhs=sum(sum(L(m,a,a2)*g[a2] for a2 in A)**2 for m in range(4) for a in A); kap.add(lhs/sum(v*v for v in g.values()))
print('four messages carry a free question whole, in the form free_needs_two_bits assumes:',ok,'| side 1 keeps the weight, kappa =',kap)
# The link bound (link_needed): side 1's wire q starts fully linked with a reference R' that side 1 keeps; one full link (a,b)
# is shared. After side 1 reads (q,a) in the four-charge basis, every branch is a full link between side 1 and side 2 times
# anything: as a table from side 1's cases (q,R',a) to side 2's case b, its two columns are at right angles with one size.
ok2=True
for m in range(4):
    F0={(q,r,a,b):int(q==r)*link[(a,b)] for q in B for r in B for a in B for b in B}
    G={(q,r,a,b):sum(L(m,(q,a),(q2,a2))*F0[(q2,r,a2,b)] for q2 in B for a2 in B) for q in B for r in B for a in B for b in B}
    col=lambda b:[G[(q,r,a,b)] for q in B for r in B for a in B]
    c0,c1=col(0),col(1)
    ok2&=sum(x*y for x,y in zip(c0,c1))==0 and sum(x*x for x in c0)==sum(x*x for x in c1)!=0
print('one full link and four messages leave a full link times anything in every branch:',ok2)
