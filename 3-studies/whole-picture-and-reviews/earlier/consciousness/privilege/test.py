"""Exhaustive internal capacities and one-question recovery in Obelisk v6."""
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path
import json
import sys

here = Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent / 'participation'))
from study import trial, test, turn, A, B

assert __debug__

def live(s):
    return test(*s)

def profiles(s):
    x,y = s
    return {(test(z,x),test(z,y)) for z in (0,x,y,x^y)}

def together(s):
    x,y = s
    return turn(y,x),turn(x,y)

def fresh(s):
    x,y = s
    u = turn(y,x)
    return u,turn(u,y)

def record(s):
    return ''.join(format(v,'06b') for v in s)

def inverse_labels(domain,step):
    labels = defaultdict(Counter)
    for s in domain:
        labels[step(s)][live(s)] += 1
    return labels

def audit(n):
    domain = list(product(range(n), repeat=2))
    active = [s for s in domain if live(s)]
    assert len(active) == (n-1)*n//2
    for s in domain:
        x,y = s
        assert len(profiles(s)) == 1+3*live(s)
        assert (live(together(s)),live(fresh(s))) == (0,live(s))
        assert fresh(fresh(fresh(s))) == s
        if live(s):
            z = x^y
            assert z and together(s) == (z,z) and fresh(s) == (z,x)
            assert together((z,z)) == (z,z)
        else:
            assert together(s) == fresh(s) == s
    f = inverse_labels(domain,fresh)
    t = inverse_labels(domain,together)
    assert len(f) == n*n and len(t) == n*n-len(active)
    mixed = {s:b for s,b in t.items() if len(b)>1}
    assert mixed == {(z,z):Counter({0:1,1:n//2}) for z in range(1,n)}
    print(n,'charges,',len(domain),'pairs,',len(active),'live,',len(active)//3,
          'fresh 3-cycles,',len(mixed),'ambiguous simultaneous endpoints')
    return domain,active

def run():
    assert (A,B) == (1,2) and test(A,B)
    plane,active = audit(4)
    audit(64)
    winners = Counter()
    for bits in product([0,1], repeat=len(active)):
        policy = dict(zip(active,bits))
        def step(s):
            return (fresh if policy.get(s,0) else together)(s)
        ok = all(len(b) == 1 for b in inverse_labels(plane,step).values())
        assert ok == all(bits)
        # Surviving a full period implies retention on every subsequent period.
        winners[sum(live(step(step(step(s)))) for s in active)] += 1
    assert winners == {0:49,3:14,6:1}
    print('Number of forever-live starts -> distinct policies:',dict(winners))
    # The extra tag and quiet reset are controls outside the closed turn model.
    tests = [
        ('together',plane,lambda s:record(together(s)),'collision'),
        ('fresh',plane,lambda s:record(fresh(s)),'recovers'),
        ('fresh_one_bit',plane,lambda s:str(live(fresh(s))),'recovers'),
        ('together_plus_log',plane,lambda s:record(together(s))+str(live(s)),'recovers'),
        ('together_known_live',active,lambda s:record(together(s)),'recovers'),
        ('reset_quiet',plane,lambda s:record(together(s) if live(s) else (0,0)),'recovers')]
    evidence = {name:trial(name,[(view(s),live(s)) for s in domain],result)
                for name,domain,view,result in tests}
    (here/'recovery.json').write_text(json.dumps(evidence,indent=2)+'\n')

if __name__ == '__main__':
    run()
