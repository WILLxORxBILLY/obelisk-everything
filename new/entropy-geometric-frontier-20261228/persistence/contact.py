"""Finite audits of the contact proof. A false low-memory candidate and
an oriented single-incidence example requiring the delayed contrast.
"""
import sys
from itertools import product, combinations, permutations
if not __debug__:raise RuntimeError("Use assertions")

def bit(row,v,w,subset):
    i,u=row
    return int(i in subset or (i==v and u!=w))

def stat(trace,v,w,subset,d):
    r=[bit(t,v,w,subset) for t in trace]
    return sum(x*r[(i+1)%len(r)]*(1 if d is None else r[(i+d)%len(r)])
               for i,x in enumerate(r))

def difference(trace,v,u,w,S,d):
    return stat(trace,v,u,S,d)-stat(trace,v,w,S,d)

def single():
    # v=8, f=0, other profile=9, seven far names. Each of u,w touches f
    # once, on opposite ends. All two-consecutive contrasts vanish.
    z=[(8,0),(0,0),(8,1),(7,0),(9,0)]
    for i in range(1,7):
        z.extend([(i,0),(9,0)])
    z.append((7,0))
    assert all(difference(z,8,0,1,S,None)==0 for S in combinations(range(8),3))
    cases=nonzero=0
    for f0,g,g0 in permutations(range(1,7),3):
        base=next(j for j in range(1,7) if j not in (f0,g,g0))
        for d in range(len(z)):
            def val(i,j):return difference(z,8,0,1,[base,i,j],d)
            contrast=val(0,g)-val(f0,g)-val(0,g0)+val(f0,g0)
            def F(t):return int(z[t%len(z)][0]==g)-int(z[t%len(z)][0]==g0)
            assert contrast==F(1+d)-F(d)
            cases+=1
            nonzero+=int(contrast!=0)
    assert nonzero>0
    print('single-edge experiment, delayed contrasts',cases,'nonzero',nonzero)

def controlled_tests():
    # Exact 294-name, 512-rank, K=256 ring of the execution study.
    from pathlib import Path
    from runpy import run_path
    m=run_path(str(Path(__file__).resolve().parent.parent/'execution'/'ring.py'))
    z=[]
    i,u,k=286,0,0
    for _ in range(150528):
        z.append((i,u))
        a,k=m['choose'](i,k)
        i,u=m['press'](i,u,a)
    assert (i,u,k)==(286,0,0)
    # Compare the notch at adjacent ranks with the same seven chosen flats.
    S=[0,2,3,4,5,6,7]
    q=[stat(z,286,u,S,None) for u in (0,1)]
    assert abs(q[0]-q[1])==1
    print('execution ring, pair scores at excluded ranks 0 and 1',q)

def algebra():
    # Point checks of the terms in the finite differences used in the proof.
    # u,w are the two signed words, r another at v, o an unselected state.
    states='uwrofbghj'
    def sample(t,w,a,b):
        return int(t in ('u','w','r') and t!=w or t=='j' or
                   t==('f' if a else 'b') or t==('g' if b else 'h'))
    count=0
    for i,j,k in product(states,repeat=3):
        if (i in 'fbghj' and j in 'fbghj' and i!=j or
            (i in 'uw' and j in 'bgh') or (j in 'uw' and i in 'bgh')):continue
        def test(w):
            return sum((-1)**(a+b)*sample(i,w,a,b)*sample(j,w,a,b)*sample(k,w,a,b)
                       for a,b in product(range(2),repeat=2))
        def touched(w):return int(set((i,j))=={'f',w})
        assert test('u')-test('w')==(touched('w')-touched('u'))*((k=='g')-(k=='h'))
        count+=1
    print('local triples tested',count)

print('Python',sys.version.split()[0])
algebra()
single()
controlled_tests()
print('PASS')
