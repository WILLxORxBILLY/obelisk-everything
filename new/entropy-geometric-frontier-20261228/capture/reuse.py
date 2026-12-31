"""Cyclic stability, rank 270 and the price of a half-turn."""
import runpy
from pathlib import Path
R=runpy.run_path(str(Path(__file__).with_name("rig.py")))
globals().update({k:v for k,v in R.items() if not k.startswith('_')})
from math import log2,sqrt
def analyse(codes):
    D=Counter(zip(codes,h))
    counts=sorted([D[c,0],D[c,1]] for c in set(codes))
    u=sum(Q(4*p*q,(p+q)*512)for p,q in counts)
    c=sum((p+q)/512*density(Q(p-q,p+q))for p,q in counts)
    ent=sum((p+q)/512*log2(512/(p+q))for p,q in counts)
    ok=all(64*abs(p-q)==55*(p+q) for p,q in counts)
    a=Q(4,147);t=Q(36,49)+a*u
    return dict(cells=len(counts),counts=counts,U=a*u,entropy=ent,C=c*float(a),total=c*float(a)+density(sqrt(t)),optimum=ok)
# Opposite-pair cut. Fixed cells of either polarity take seven and nine mixed pairs.
L=pack([int((i%4<2)^((i%16) in (1,3))) for i in I])
ell=expand(L)
miss=[i for i in SPLIT if not ell[i]]
assert len(miss)==16 and all(sum(ell[i] for i in j)==8 for j in [PLUS,MINUS])
v=[0]*512
def assign(indices,flip=False):
    for i in indices:
        assert not ell[i]
        v[i]=v[i+256]=int(flip)
plus=[i for i in PLUS if not ell[i]]
minus=[i for i in MINUS if not ell[i]]
# Fixed positive leaf: 56 ++, 1 --, 7 mixed. Fixed negative: 0 ++, 55 --, 9 mixed.
assign(plus+minus[:1]+miss[:7])
assign(minus[1:]+miss[7:],True)
for i in J:
    if ell[i]:
        v[i]=h[i]
        v[i+256]=h[i]^1
# Reverse one split pair so the two exchanged cells have 119 and 9 too.
u0=next(i for i in SPLIT if ell[i])
v[u0]^=1;v[u0+256]^=1
V=pack(v);U=pack(v[:256]*2);top=pack([i//256 for i in I])
assert V==U^(L&top) and rank(L)==14 and rank(V)==270
for z in (U,L,top):assert trace(solve(piv,z))==z
assert rank(U)<=256 and rank(top)==257
assert table(V)==[[238,18],[18,238]]
A=analyse(list(zip(v,ell)))
assert A['optimum'] and A['cells']==4 and A['entropy']==2
assert all(v[(i+256)%512]==v[i]^ell[i] and ell[(i+256)%512]==ell[i]for i in I)
# One private tapped high comparison chooses which fixed comparison to run.
# Actual midpoint and final address data. Also capture the swap bit separately.
devices={code:device(solve(piv,code))for code in (U,U^L,L)}
for xrow in range(8):
    for i,x in enumerate(X[xrow]):
        gate=B(solve(piv,top),x)
        assert gate==i//256
        for code,key in [(U^(L if gate else 0),v[i]),(L,ell[i])]:
            capture(*devices[code],x,key,xrow,i)
# Every rank <=269 on a 512-cycle gives a difference on opposite pairs in the
# 13-dimensional prefix. All such differences are functions of i mod 16.
def bincol(j):return sum(((i&j)==j)<<i for i in range(16))
amb=[]
for j in range(14):
    amb+=[x^bincol(j) for x in (amb or [0])]
    if j==0:amb=[0,1*65535]
    assert len(amb)==1<<(j+1)
    viable=[k for k in amb if k.bit_count()==8 and 0<(k^0x3333).bit_count()<=2]
    assert bool(viable)==(j==13)
print('First possible difference rank',j+1,'candidates',len(viable),'polarity rank',rank(V))
assert rank(F)==259
D=[(F^rot(F,j)).bit_count()for j in I]
assert min(D[1:])==136 and max(D)==298
# Current older witnesses vs all subgroups, and losses of the second site alone.
def partition(code,step):
    events=[expand(rot(code,j)) for j in range(0,512,step)]
    return list(zip(*events))
def orbit(code):
    g=expand(code)
    assert analyse(g)['optimum']
    # Exact conditional variance released by a second fixed visit.
    losses=[];scores=[]
    for j in I:
        y=analyse(list(zip(g,expand(rot(code,j)))))
        loss=Q(51,7168)-y['U']
        assert (loss==0)==y['optimum']
        losses.append(loss);scores.append(y['total'])
    assert all(min(D[j],512-D[j])>72 for j in range(1,512))
    subs=[]
    for t in range(10):
        sl=512>>t
        a=analyse(partition(code,sl));a.pop('counts')
        assert not a['optimum'] or t<=1
        subs.append(a)
    assert subs[-1]['cells']==512
    print('Rank',rank(code),'safe extra lags',losses.count(0),'half loss',losses[256],'cells',[s['cells']for s in subs])
    return dict(bits=g,rank=rank(code),loss=losses,scores=scores,subs=subs)
routes=[orbit(z)for z in (pack(Z),grid(18),V)]
assert routes[1]['loss'][256]==Q(1,150528)
assert routes[2]['loss'][256]==0
assert all(a['subs'][1]['cells']==4 for a in routes)
# Enumerate all possible linear opposite masks. If a mask differs at 32 pairs
# at least 32 of 36 errors occur there, at least 16 per site on average.
spectrum=[]
for j in range(512):
    S=0
    for k0 in range(9):
        if j>>k0&1:S^=bincol(k0)
    if (S^0x3333).bit_count()*16<=36:spectrum.append(S)
assert len(spectrum)==9 and Counter(x.bit_count()for x in spectrum)=={8:1,6:4,10:4}
# Nonnegative gain on oriented stratum size n with r errors in site y.
def loss(n,r):
    u=Q(55,64)
    return n*(1-Q(2*r,n)-u)**2+(256-n)*(1-Q(2*(18-r),256-n)-u)**2
assert min(loss(128,k) for k in range(0,19,2))/256==Q(1,4096)
assert min(loss(160,k) for k in range(16,19))/256>Q(1,4096)
cases=[]
for k0 in range(0,19,2):
    g=make(18,k0)
    z=analyse(partition(g,256))
    assert z['U']==Q(51,7168)-Q(4,147)*loss(128,k0)/256
    cases.append([k0,z['U'],z['total']])
assert max(cases,key=lambda t:t[2])[0] in (8,10)
print('Nonlinear two-slot certificate',A['counts'],'| derivative cases',len(spectrum))
print('At lag 256, script + private selector released',analyse(list(zip(v,ell,expand(top))))['optimum'])
assert not analyse(list(zip(v,ell,expand(top))))['optimum']
save('reuse',dict(routes=routes,swap=ell,actors=[hex(solve(piv,u)) for u in [U,top,L,U^L]],cases=cases,distance=D))
print('PASS')
