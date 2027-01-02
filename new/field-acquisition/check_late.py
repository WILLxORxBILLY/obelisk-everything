from late import *
from check_order import verify
from copy import deepcopy
from collections import Counter
import json

def sample(slot=11,ambient=20,wide=False):
    n=slot+ambient+1
    U=list(eye(ambient+1))[1:]
    s=Late(1,[1]+U,U[:slot],n)
    s.play(1<<(ambient+1),0,0,1,entrance=True)
    pool=s.clear+U[slot:]
    s.reload(pool,slot-1)
    return s

def basic():
    counts=Counter()
    for inside,inner in [(True,True),(True,False),(False,False)]:
        s=sample()
        a=s.S[0] if inside else s.A[-1]
        for r in (1,2,3,4,5,6):
            y=1<<(21+r)
            chart=Chart(s.b,s.old,s.A,s.S,y,a,inner,16)
            lifts=chart.lifts(s.S if inner else s.A)
            assert lifts
            for spec in chart.tests(lifts):
                u=deepcopy(s)
                u.test_late(chart,spec)
                verify(u.end())
                counts[str((inside,inner,spec[0]))]+=1
    return dict(counts)


def random_paths():
    rng=Random(104)
    seen=Counter()
    for case in range(18):
        s=sample(18,42)
        n=s.n
        for step in range(7):
            U=intersect(s.A,s.start_old)
            V=intersect(s.S,U)
            y=1<<(len(s.old))
            y^=row(rng.getrandbits(len(s.old)),s.old)
            if step==4:
                # A prior test with a genuine old marker.
                d=next(x for x in U if rank(s.S+[x])>len(s.S))
                if case%2:d=V[0]
                f=unit_solve([s.b,y,d],4)
                z=kill(U,f)[0]
                s.prior(y,d,f,z)
                seen['prior']+=1
                continue
            inner=(case+step)%4==0 and len(V)>=sum(shape(len(s.S)))+4
            if inner or (case+step)%2:a=rng.choice(V)
            else:a=next(x for x in U if rank(s.S+[x])>len(s.S))
            for trial in range(200):
                g=Chart(s.b,s.old,s.A,s.S,y,a,inner,rng.getrandbits(48))
                lifts=g.lifts(V if inner else U)
                if lifts:break
            else:raise AssertionError('sample rank')
            spec=rng.choice(list(g.tests(lifts)))
            seen[('in' if inner else 'out')+' '+spec[0]]+=1
            s.test_late(g,spec)
            if step==3:
                pad(s,len(s.S)+1)
                s.reload(s.A,n-len(s.old))
        verify(s.end())
    return dict(seen)

def probe():
    # Adversarial deletion: no pivot restriction on a lift at q=a.
    # Its unintended projection can make the first cut singular.
    s=sample()
    a=s.S[0]
    ch=Chart(s.b,s.old,s.A,s.S,1<<22,a,False,16)
    lifts=ch.lifts(s.A)
    P,z,w,Q=ch.choose(s.frames[-1],s.inverse)
    assert Q==a
    s.move(P,s.b^ch.y)
    s.move(P^z,a)
    for flip in (0,1):
        d=lifts[0]^(a if flip else 0)
        f=ch.branch(('base',0,0,d,0))[2]
        assert ch.project(d)==1 and dot(d,f)
        assert dot(d,col(s.inverse,f))==1-flip
    # Exhaust the two extension flags, row/column choices and q bits.
    checked=0
    for m in (10,11):
        for inner,inside in [(1,1),(0,1),(0,0)]:
            s=sample(m+1,24)
            a=s.S[0] if inside else s.A[-1]
            chart=Chart(s.b,s.old,s.A,s.S,1<<26,a,inner,278)
            lifts=chart.lifts(s.S if inner else s.A)
            tests=list(chart.tests(lifts))
            L,J=chart.L,chart.J
            assert len({tuple(chart.branch(t)[-1]) for t in tests})==len(tests)
            # Reconstruct every branch ID from its two initial suffix edges.
            for spec in tests:
                mode,i,j,d,g=spec
                if 0<=i<L:assert chart.project(d)==1<<i
                if i==L:assert chart.project(d)==(1<<L)-1
                if mode=='cell':assert chart.project(g)==1<<(L+j)
            # Independently enumerate every projected pair at the wide fork.
            # Once base and anchor constraints on v are imposed, d0 and
            # sum tests eliminate all entries.
            for u in range(1<<L):
                for gu in range(1<<J):
                    for gv in range(1<<J):
                        if not u.bit_count()%2:continue
                        assert any(not (1^dot(1<<j,gu^gv)) for j in range(J)) or not dot((1<<J)-1,gu^gv)
                        checked+=1
    return checked

if __name__=='__main__':
    print(json.dumps(dict(entrances=basic(),mixed=random_paths(),projected=probe(),
        bills=[bill(k) for k in (100,1000,10000,1000000,10**12)]),indent=2))
