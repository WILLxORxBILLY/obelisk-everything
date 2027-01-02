"""Physical route extension. Replay from the original eight columns plus one calibrated port."""
from fractions import Fraction
from random import Random
import sys
from bank import here, q, B, axes, actors, eta
from occurrence import rpc

assert __debug__

def B10(x,y):
    return B(x&255,y&255)^((x>>8)&(y>>9)&1)^((x>>9)&(y>>8)&1)

def eta10(x,y):
    return eta(x&255,y&255)^((x>>9)&(y>>8)&1)

def q10(x):
    return eta10(x,x)

A = axes+[256,512]
seeds = axes+[768,257]
V = range(1024)
Q = [x for x in V if q10(x)]
S = [x for x in V if x and not q10(x)]
words = [[927,332,684,990,969,283,793,651,76],[838,309,488,675,523,788,192,304]]

def trial(rng):
    """Private grade mask, chronological list of positive rotations. Supply SystemRandom in use."""
    base=[6,33,9,18,105,106,151,255,256,512]
    image=[]
    rest=S
    for left,right in [(527,256),(135,64),(35,16),(9,4),(2,1)]:
        assert len(rest)==left
        u=rng.choice(rest)
        partners=[v for v in rest if B10(u,v)]
        assert len(partners)==right
        v=rng.choice(partners)
        image += [u,v]
        rest=[x for x in rest if not B10(x,u) and not B10(x,v)]
    change={0:0}
    for x,y in zip(base,image):
        change.update({a^x:b^y for a,b in change.items()})
    assert len(change)==len(set(change.values()))==1024
    assert all(q10(x)==q10(change[x]) for x in V)
    return rng.choice(V),[change[x] for x in rng.choice(words)]

def make(seeds=seeds,Q=Q,S=S,words=words):
    # The extra port pair measures X,Z on the path. The old bank is embedded verbatim as profiles.
    matrix=[[B10(x,y) for y in A] for x in A]
    src=['model Route {','port ['+', '.join(f'p{x}' for x in A)+']',
         'compare = '+str(matrix),'}','g0 = other(p1, p1)']
    src.extend(f'g{x} = other(p{x}, g0)' for x in A)
    if seeds[-1]==257:
        src+=['g768 = other(g256, g512)','g257 = other(g256, g1)']
    else:
        assert seeds[-2:]==[262,518]
        src[-2:]=['g262 = other(p256, other(g2, g4))','g518 = other(p512, other(g2, g4))']
    live=set(seeds)
    queue=seeds.copy()
    for x in queue:
        for a in seeds:
            if B10(a,x) and x^a not in live:
                src.append(f'g{x^a} = produce(g{x}, g{a})')
                live.add(x^a)
                queue.append(x^a)
    assert sorted(live)==Q
    for x in S:
        a=next(a for a in Q if x^a in live)
        if x not in A:
            src.append(f'g{x} = other(g{a}, g{x^a})')
    src.append('case domain = ['+', '.join(f'g{x}' for x in V)+']')
    src.extend(f'read b{x} = compare(g{x}, domain)' for x in A)
    moves='['+', '.join(f'turn(g{x})' for x in seeds)+']'
    src.append('whole = compile(domain, b1, '+moves+')')
    src.append('prove reversible(domain, whole, b1, '+moves+')')
    for i,w in enumerate(words):
        seq='['+', '.join(f'turn(g{x})' for x in w)+']'
        src.append(f'rot{i} = compile(domain, b1, {moves[:-1]}, {seq[1:]})')
    return '\n'.join(src)+'\n'

def verify_pairs(Ts,Q=Q,S=S):
    # Traverse all ordered pairs of a common type, using only compiled turns.
    for sector in (Q,S):
        sizes={}
        remaining={1024*x+y for x in sector for y in sector}
        while remaining:
            root=min(remaining)
            remaining.remove(root)
            u,v=divmod(root,1024)
            key='same' if u==v else 'hit' if B10(u,v) else 'silent'
            assert key not in sizes
            n=orbit(remaining,root,Ts)
            assert n%len(sector)==0
            sizes[key]=n//len(sector)
        print('native pair degrees',len(sector),sizes)
        hit=sum(B10(sector[0],x) for x in sector)
        assert sizes==dict(same=1,hit=hit,silent=len(sector)-hit-1)

def orbit(remaining,root,Ts):
    queue=[root]
    for pair in queue:
        x,y=divmod(pair,1024)
        for t in Ts:
            z=t[x]*1024+t[y]
            if z in remaining:
                remaining.remove(z)
                queue.append(z)
    return len(queue)

def check(exe):
    path=here/'bracket.obl'
    assert path.read_text()==make()
    values=rpc(exe,path)['values']
    t=values['whole']
    assert t['is_reversible'] and t['class_of']==list(V)
    assert Q[:120]==actors and len(Q)==496 and len(S)==527
    for a in A:
        assert values['b'+str(a)]==[B10(a,x) for x in V]
    for v,T in zip(seeds,t['transitions'],strict=True):
        assert T==[x^v if B10(x,v) else x for x in V]
    assert {x^y for x in Q for y in Q}==set(V)
    assert all(q10(x)==q(x&255)^((x>>8)&(x>>9)&1) for x in V)
    print('native route: 10 seeds, 486 productions, 1024 reversible classes, masks covered')
    verify_pairs(t['transitions'])
    counts=[]
    for i,w in enumerate(words):
        t=values['rot'+str(i)]
        assert t['class_of']==list(V) and t['is_reversible']
        P=list(V)
        for v,T in zip(w,t['transitions'][10:],strict=True):
            assert T==[x^v if B10(x,v) else x for x in V]
            P=[T[x] for x in P]
        counts.append(tuple(sum(fn(x,P[x]) for x in sector)
                            for fn in (int.__eq__,B10) for sector in (Q,S)))
    print('fixed Q,S and hit Q,S',counts)
    assert counts==[(1,0,240,272),(1,2,240,240)]
    rng=Random(23)
    draws=[trial(rng) for _ in range(80)]
    assert all(all(a in Q for a in w) and len(w) in (8,9) for c,w in draws)
    print('80 sampled schedules, first',draws[0])
    f=Fraction
    for dim in (16,32):
        num=dim*(dim-1)//2
        den=dim**2-1-num
        def bound(a,c):
            return a+c/num+(1-a-c)/den
        print('d',dim,'zero process overlap',f(1,num),
              'half overlap cap',f(num+1,2*num),'replacement',bound(f(1,dim**2),f(num,dim**2)),
              'real EB',bound(f(1,dim),f(0)), 'complex EB',bound(f(1,dim),f(1,2)))
    assert f(3,1023)>f(1,496)

if __name__=='__main__':check(sys.argv[1])
