from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from plant import *
from random import Random
from itertools import combinations
def plain(f,x,y,z):return total(dot(v,x)*dot(v,y)*dot(v,z) for v in f)
rng=Random(7409)
for n in [*range(1,41),64,108,225]:
    c=axis(n)
    assert c.stop*64>=c.N
    for _ in range(5):
        x=rng.randrange(1<<n)
        w=c.encode(x)
        assert w==pack(dot(u,x) for u in c.rows)
        for i in rng.sample(range(c.N),c.stop-1):w^=1<<i
        assert c.decode(w)==x,n
print('43 axis lengths with independent row checks and corruption controls')
# All unordered orthogonal frames at six. Choose in increasing mask order.
def frames(r,chosen=()):
    if len(chosen)==r:yield list(chosen);return
    for u in range((chosen[-1]+1) if chosen else 1,1<<r):
        if dot(u,u) and not any(dot(u,v) for v in chosen):yield from frames(r,chosen+(u,))
six=list(frames(6))
assert len(six)==32
for f in six:
    plant=Rig(f);corrupt=Faults('burst',rng)
    assert wiring(6,plant.pair,corrupt,400)
    assert recover(6,plant.scalar,rng,corrupt,400)==f
    for _ in range(8):
        x,y,z=[rng.randrange(64) for i in range(3)]
        assert plant.scalar(x,y,z)==plain(f,x,y,z)
    for i in range(6):
        w=f[:];w[i]=0
        bad=Rig(f,w)
        assert not wiring(6,bad.pair,corrupt,400)
print('32 frames, 256 independent turn identities and 192 bypass rejections')
# Exhaustive linear challenge for every order-four return matrix, columns arbitrary.
f=axes(4)
for w in product(range(16),repeat=4):
    # For this chart D e_i = e_i + w_i B(w_i,t). No truth used by wiring().
    assert all(u==v*dot(15,v) for u,v in zip(f,w))==(list(w)==f)
print('65536 four-lane fixed profile lists, algebraic paired test')
# A held-out frame and a switched source. Honest pilot followed by the wrong frame passes.
a=axes(6);b=sorted(change(a,15));clone=Rig(b);quiet=Faults('clean',rng)
assert wiring(6,Rig(a).pair,quiet)
assert recover(6,clone.scalar,rng,quiet)==b!=a
assert wiring(6,Rig(a,[0]*6).pair,Faults('erase',rng))
print('negative controls: transient replacement invisible to prior pilot, unlimited erasure fools zero check')
results=[]
for r in (8,16,24,32):
    f=draw(r,rng)
    for style in ('burst','bsc'):
        # Identical selector stream across the two noise experiments.
        plant=Rig(f);fault=Faults(style,Random(500+r))
        ok=wiring(r,plant.pair,fault)
        found=recover(r,plant.scalar,Random(920+r),fault)
        print(r,style,ok,found==f,plant.n,fault.log,flush=True)
        assert ok and found==f
        results.append(dict(r=r,mode=style,echoes=plant.n,batches=fault.log))
out=Path('runs.json')
if '--write' in sys.argv:out.write_text(json.dumps(results)+'\n')
assert results==json.loads(out.read_text())
from static import check
check()
from guard import check as guard
weights=json.loads(Path('weights.json').read_text())
assert guard(weights)
weights[0]=[[0.,0.],[0.,0.]]
assert not guard(weights)
# Derived factor counts and tighter per-projection costs, independent rational recurrence.
from fractions import Fraction as Q
from math import comb,factorial
E=[Q(0)]*4;D=E[:]
for s in range(4,41):
    for t,h in [(E,1),(D,2)]:
        t.append(comb(s-h,2)+sum(Q(comb(s,i),2**s-2)*(t[i]+t[s-i]) for i in range(1,s)))
    assert D[s]<E[s]<=s*(s-1)
    M=Q(2**comb(s,2),factorial(s))*prod(1-Q(1,4**i) for i in range(1,(s-1)//2+1))
    assert M.denominator==1 and (s!=6 or M==32)
print('At rank 40 expected noiseless calls',float(E[-1]),'and with selector radical',float(D[-1]))
# Rank 80 exercises k=2 in the accelerated schedule. Algebraic scalar provider,
# no lane timing or interpreter claims. Cache chart changes, release only one bit.
from functools import lru_cache
g=draw(80,Random(88))
@lru_cache(None)
def tr(x):return coords(g,x)
def scalar(x,y,z):return (tr(x)&tr(y)&tr(z)).bit_count()%2
damage=Faults('burst',Random(490))
assert schedule(80)==[1,1,2]
assert recover(80,scalar,Random(649),damage)==g
print('Rank 80 accelerated schedule 1,1,2 then terminal',damage.log)
class AllZero:
    def getrandbits(self,r):return 0
# The recovery trial must flag on an oversized prefix instead of making a guess.
assert recover(80,scalar,AllZero(),Faults('clean',rng)) is None
print('Oversized prefix flagged on deliberately degenerate selectors')
assert global_floor(3)==8*64**3
q=iter([0]*4+[1]*200)
amp=Amplify(lambda: next(q),.01)
assert amp()==1 and amp.count%2==1
