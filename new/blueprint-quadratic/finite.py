"""Exact finite checks and deterministic attack replays against hidden frames offline."""
from fixtures import *
from algebra import acquire
from paired import paired
from walk import walk,budget
from triangles import repair
from noise.rows import encode_matrix
from costs import count
from math import comb

def frames(n):
    def rec(v,slots):
        if len(v)==n:
            yield v
        else:
            for i,x in enumerate(slots):
                if len(slots)-i<n-len(v): break
                yield from rec(v+[x],[z for z in slots[i+1:] if not dot(z,x)])
    yield from rec([],[j for j in range(1<<n) if dot(j,j)])

def check_all():
    for n in range(4,9):
        sizes=[]
        words=[]
        for f in frames(n):
            stream=[]; rng=Random(71)
            def measure(x,y,z):
                b=reference(f,x,y,z)
                stream.append(str(b))
                return b
            answer=paired(n,measure,rng)
            assert answer==f
            sizes.append(len(stream))
            words.append(''.join(stream))
            rng=Random(71)
            assert f==acquire(n,measure,lambda s:rng.randrange(1,2**s-1))
        words.sort()
        assert not any(b.startswith(a) for a,b in zip(words,words[1:]))
        assert len(sizes)==count(n)
        m=max(sizes)
        assert sum(1<<(m-q) for q in sizes)<=1<<m
        print('rank',n,'frames',len(words),'paired lengths on tape 71',min(sizes),sum(sizes),m,'prefix free')

def sharp():
    for k in range(2,7):
        c=code(k)
        e=encode_matrix(c,[2,1]+[0]*(k-2))
        positions=pairs(c.length)
        diff=[i for i,(u,v) in enumerate(positions) if e[u][v]]
        assert len(diff)==8
        def test(faults):
            try:return repair(c,[int(i in faults) for i in range(len(positions))])
            except ValueError:return None
        good=test([])
        assert not any(good) and test(diff[:3])==good
        assert test(diff[:4]) is None and test(diff[:5])==test(diff)!=good
        for seed in range(12):
            assert test(Random(seed).sample(range(len(positions)),3))==good
        print('k',k,'edges',len(positions),'radius 3, refuse midpoint, wrong at 5','witness',diff)

def concentrated():
    for n in (4,6,8,16):
        r=Random(n+127)
        f=axes(n)
        for _ in range(4*n):
            m=r.randrange(1<<n); m^=dot(m,m)
            f=[x ^ dot(m,x)*m for x in f]
        f.sort()
        T=budget(n,1/32)
        y=0
        for fast in [False,True]:
            # Use every allowed corruption. Target an uninterrupted run of data slots.
            attacks=set(44+45*(i+1) for i in range(T//16))
            def ask(x,y,z):
                ask.i+=1
                return reference(f,x,y,z)^int(ask.i-1 in attacks)
            ask.i=0; events=[]
            a=walk(n,ask,T,200+n,events,fast)
            assert len(events)==T and ask.i==45*T and a==f
            assert events[-1]['depth']>T//4
            print('paired' if fast else 'triangle',n,'steps',T,'reads',ask.i,'burst',len(attacks),
                  'retractions',sum(d['action']=='pop' for d in events),'final depth',events[-1]['depth'])
if __name__=='__main__':
    check_all(); sharp(); concentrated()

