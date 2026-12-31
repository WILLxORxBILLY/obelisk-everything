"""Scalar checks independent of the companion Node enumeration."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from rack import *
from collections import Counter
from math import comb
from guard import check as guard
def census(r):
    # Quotient monomial toggles via products of four-cliques, without minors.
    U=axes(r);L=range(1<<r)
    def toggle(i,j,k,l):
        return [(x,y,z) for x,y in product([i,j,k,l],repeat=2)
                for z in [i,j,k,l] if x!=y and x!=z and y!=z]
    changes=[toggle(i,j,k,r-1) for i,j,k in combinations(range(r-1),3)]
    hist=Counter();spans=Counter();leaks=0;survivors=0
    for word in range(1<<len(changes)):
        m=[[i&j for j in U] for i in U]
        for p in bits(word):
            for i,j,k in changes[p]:m[i][j]^=1<<k
        reject=0;good=[]
        for x in L:
            col=[combine(t,x) for t in m]
            k=[v^combine(col,v) for v in col]
            rk=r-len(kernel(k))
            assert rk%2==0
            if not rk:good.append(x)
            reject+=(1<<r)-(1<<(r-rk))
        if reject:
            assert reject*64>=27*(1<<(2*r)) and len(good)*16<=7*(1<<r)
            hist[str(reject)]+=1
            spans[len(good)-len(kernel(good))]+=1
        def response(x,y,z):return dot(combine([combine(t,x) for t in m],y),z)
        proof=Calibrated(r,response)
        try:
            f=proof.compile()
            assert not reject and all(combine(f,coords(f,x)&coords(f,y))==m[i][j]
                for i,x in enumerate(U) for j,y in enumerate(U))
        except Reject:assert reject
        assert len(proof.trace)==len(changes)
        trial=Calibrated(r,response,Random(word))
        try:
            g=trial.propose()
            if not reject:assert g==f
            else:survivors+=1
            trial.check_heldout(g,1)
            if reject:leaks+=1
        except Reject:assert reject
        if word in (3,7,656,800) and r>=5:
            def fn(x,y,z):return dot(combine([combine(t,x) for t in m],y),z)
            for x in L:
                for y in L:
                    u=combine([combine(t,x) for t in m],y)
                    v=combine([combine(t,x) for t in m],u)
                    value,cost=residual(r,fn,x,y)
                    assert value==u^v
                    if x not in (0,(1<<r)-1) and y not in (0,x,(1<<r)-1,x^((1<<r)-1)):assert cost<=2*r-6
    print('Exact discovery census',r,1<<len(changes),'seeded invalid proposals',survivors,'left after one held-out test',leaks)
    return dict(hist),dict(spans)
for r,w in zip([4,5,6],json.loads(Path('certification-checks.json').read_text())):
    hist,span=census(r)
    assert hist==w['hist']
    print('Rank',r,'rejected pair counts',hist,'dimensions spanned by passers',span)
def scalar(w):
    @lru_cache(None)
    def l(x):return coords(w,x)
    return lambda x,y,z:dot(l(x)&l(y),l(z))
def direction_tests(w):
    E=axes(6);fn=scalar(w)
    good=[];n=0
    for x in range(64):
        k=[residual(6,fn,x,y)[0] for y in E]
        n+=64-(1<<len(kernel(k)))
        if not any(k):good.append(x)
    return good,n
data={}
for ident,w in racks.items():
    good,n=direction_tests(w)
    assert n==(0 if ident in [0,75] else 1728) and set(axes(6))<=set(good)
    data[ident]=dict(good=good,pairs=n,slots=w,tags=tags(w))
    counts=Counter()
    class First:
        def __init__(self,j):self.j=j
        def randrange(self,a,b):
            if b==63:return self.j
            return a
    for j in range(1,63):
        recv=Receiver(6,len(w)-6,scalar(w),First(j))
        try:
            f=recv.compile()
            assert ident in (0,75) and f==w
            counts['returned']+=1
        except Reject as e:
            assert ident in (656,800)
            counts[str(e)]+=1
    print(ident,dict(counts))
    data[ident]['outcomes']=dict(counts)
# An invalid ordinary cubic outside any declared lane promise is never sent to compile.
for key,w in racks.items():
    for x in range(64):
        a=coords(w,x)
        for z in range(1<<len(w)):
            assert (combine(w,z)==x and not coords(tags(w),z))==(z==a)
    if key in (656,800):
        # Every tag family with one row misses an omission at the all-active selector.
        for h in range(256):
            assert any(combine(w,d)==0 and dot(h,d)==0 for d in range(1,256))
print('Exact tags on all four racks, all mask pairs and every one-bit competitor')
# Exhaust all binary 4x4 matrix ranks <=2; separately exercise multi-point evaluation.
for h in [1,2]:
    Q=menu(4,4,h);seen=0
    for x in range(65536):
        M=[(x>>(4*i))%16 for i in range(4)]
        if 0<4-len(kernel(M))<=h:
            seen+=1
            assert any(dot(u,coords(M,v)) for u,v in Q)
    print('4x4 rank cap',h,'panel',len(Q),'covers',seen)
rng=Random(253)
for n,h in [(6,1),(20,2),(32,1)]:
    Q=menu(n,n,h)
    for _ in range(250):
        l=[(rng.getrandbits(n),rng.getrandbits(n)) for i in range(h)]
        def read(u,v):return total(dot(x,u)*dot(y,v) for x,y in l)
        assert any(read(u,v) for u,v in Q) or not any(read(u,v) for u,v in product(axes(n),repeat=2))
    print('stress',n,h,len(Q),'pairs')
# Lift a near-square installation into fresh charts. Test yes/no with no supplied factor list.
def rotate(w,r):
    for _ in range(2*r):
        u=rng.getrandbits(r);u^=dot(u,u)
        w=[v^u*dot(u,v) for v in w]
    return w
for r in (8,16,32,64):
    f=rotate(axes(r),r);w=f+[f[0],f[0]]
    prop=Receiver(r,2,scalar(w))
    assert prop.compile(f)==sorted(f)
    discovery=Receiver(r,2,scalar(w),rng)
    assert discovery.compile()==sorted(f)
    invalid=rotate(racks[656]+axes(r)[6:],r)
    wrong=Receiver(r,2,scalar(invalid),rng)
    try:wrong.compile()
    except Reject as exc:why=str(exc)
    else:raise AssertionError('unsound')
    print('rank',r,'proposed/discovered/rejected/dense',len(prop.trace),len(discovery.trace),len(wrong.trace),why,comb(r-1,3))
assert guard(json.loads(Path('weights.json').read_text()))
def panel_cost(n):
    if n<4:return 0
    a=n//2;b=n-a
    return comb(n,2)+n*len(menu(a,b,1))+panel_cost(a)+panel_cost(b)
for r in (64,128,256):
    c=r*r+comb(r,2)+panel_cost(r)
    print('balanced full bill',r,c,'dense',comb(r-1,3))
    data['cost'+str(r)]=c
if '--write' in sys.argv:Path('atlas.json').write_text(json.dumps(data,sort_keys=False)+'\n')
assert json.loads(Path('atlas.json').read_text())==json.loads(json.dumps(data))
dev=Rack(racks[656])
p=dev.program([(17,2,32)])
assert validate(p,[(17,2,32)],dev.T,dev.route)==dev.head
for bad in [p.replace('turn(b1,','turn(b2,',1),p+'s999 = other(e,e)\n',p.replace('turn(a0,','turn(a1,',1)]:
    try:validate(bad,[(17,2,32)],dev.T,dev.route)
    except AssertionError:pass
    else:raise AssertionError('tampered source accepted')

for r in [16,32]:
    w=rotate(axes(r),r)
    trial=Calibrated(r,scalar(w),rng)
    assert trial.compile(32)==sorted(w)
    print('Calibrated only',r,'32-bit assurance calls',len(trial.trace))
