"""Exact parity, count and chronology audit on the counted 512-phase ingress.
No randomness. The packet and partition projection are pinned by peer.py."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from functools import reduce
from math import factorial
from operator import xor
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
packet = json.loads((HERE/'inputs.json').read_text())
taps = packet['X']
parts = packet['labels']
five = [140, 538, 553, 708, 884]
beta = [36,20,11,4,2,1,128,64,512,256]
D = [32,16,8,52,10,9]
F = [1,1,2,4,8,8]
R = range(64)
weights = Counter(taps)


def bit(a,b):
    return (a & b).bit_count()%2


def linear(cols,x):
    return reduce(xor,(a for i,a in enumerate(cols) if (x>>i)&1),0)


def sign(x):
    return (-1)**bit(x,51)


def run(word,x):
    moved = 0
    for i,a in enumerate(word):
        if bit(linear(beta,a),x):
            moved |= 1<<i
            x ^= a
    return x,moved


def stats(labels):
    counts = Counter((labels[x],sign(x)) for x in taps)
    rows = [[counts[k,1],counts[k,-1]] for k in sorted(set(labels))]
    area = 1-sum(Fraction((a-b)**2,a+b) for a,b in rows)/512
    return dict(U=str(area),rows=rows)


def rank(rows):
    pivots = {}
    for a in rows:
        v = list(map(Fraction,a))
        for j in range(len(v)):
            if v[j] == 0:
                continue
            if j not in pivots:
                pivots[j] = [t/v[j] for t in v]
                break
            v = [t-v[j]*s for t,s in zip(v,pivots[j])]
    return len(pivots)


def levels(trace):
    # Exact ordinary binary answer and parity-compensated answer with three products.
    a,b,c,d,e = [(trace>>i)&1 for i in range(5)]
    h = a^b^c
    q = ((a^c)&(b^c))^c
    p = h^d^e
    s = ((h^e)&(d^e))^e
    count = p+2*(q^s)+4*(q&s)
    wrapped = 2*(p^q^s)+4*(((p^q)&(p^s))^p)
    assert count == trace.bit_count() and wrapped == count+p
    return count,wrapped


def inspect(word):
    assert all(not bit(linear(beta,u),v) for u in word for v in word)
    assert all(run(word,x)[0] == run(five,x)[0] for x in range(1024))
    tr = [run(word,x)[1] for x in R]
    masks = [linear(beta,a)&63 for a in word]
    assert len(set(tr)) == 32 and all(tr[x] == tr[x^51] for x in R)
    assert linear(masks,31) == 63
    assert all(tr[x] == sum(bit(x,m)<<i for i,m in enumerate(masks)) for x in R)
    detector, = [a for a in range(32) if linear(masks,a)==51]
    assert all(bit(t,detector) == bit(x,51) for x,t in enumerate(tr))
    assert all(len(set(zip(tr,p)))>32 for p in parts)
    counts = [levels(t)[0] for t in tr]
    rows = stats(counts)
    assert rows['rows'][0] == [23,0] and rows['rows'][5] == [28,0]
    good = [u for u in range(64) if sum((a-b)*((u>>i)&1) for i,(a,b) in enumerate(rows['rows']))==0]
    assert good == [0,21,42,63]
    sig = []
    for p in parts:
        sig.append([[sum(sign(x)*weights[x] for x in R if p[x]==i and counts[x]==k)
                     for k in range(6)] for i in sorted(set(p))])
    pairs = [[i+1,j+1] for i,j in combinations(range(17),2) if rank(sig[i]+sig[j]) == 5]
    assert len(pairs)==14 and [1,10] in pairs
    Y = list(R)
    tags = [() for _ in R]
    profile = []
    for i in range(8):
        tags = [t+(counts[y],) for t,y in zip(tags,Y)]
        Y = [linear(D,y) for y in Y]
        profile.append([len(set(tags)),stats(tags)['U']])
    assert profile[2][1]=='0' and profile[2:]==[profile[2]]*6
    return dict(word=word,masks=masks,signRow=detector,count=rows,fairSubsets=good,
                rankFivePairs=pairs,history=profile,traceJoin=[len(set(zip(tr,p))) for p in parts])


def main():
    assert len(taps)==512 and len(weights)==64 and len(parts)==17
    assert all(run(five,x)[0] == linear(D,x)+64*linear(F,x) for x in R)
    assert all(stats(p)['U']=='1' and len(set((p[x],p[linear(D,x)]) for x in R))==len(set(p)) for p in parts)
    basis = [i for i in range(1,32) if bit(i,i)]
    sets = [r for r in combinations(basis,5) if all(not bit(a,b) for a,b in combinations(r,2))]
    assert len(sets)==6
    analyses = [inspect([linear(five,i) for i in rr]) for rr in sets]
    best, = [t for t in analyses if Fraction(t['count']['U'])==max(Fraction(a['count']['U']) for a in analyses)]
    assert best['word']==five
    print(len(sets)*factorial(5),'ordered optima, six actor sets, one maximizing U on public count')
    print('maximal residual',best['count'],'masks',best['masks'])
    p0 = [bit(x,63) for x in R]
    p1 = [bit(x,15) for x in R]
    p2 = [bit(x,12) for x in R]
    assert [linear(D,i) for i in [63,15]] == [15,12]
    assert all(p0[x]^p2[x]==bit(x,51) for x in R)
    gate = [stats(list(zip(p0,g))) for g in parts]
    assert all(g['U']!='1' for g in gate)
    assert stats(list(zip(p0,p1)))['U']=='1'
    print('parity alone',stats(p0),'two visits',stats(list(zip(p0,p1))))
    print('parity joins fair',0,'of',len(gate),'independence forcing pairs per word',14)
    print('first visit parity plus third visit parity = sign bit on 64 chart inputs')
    b = 960
    six = [a^b for a in five]+[b]
    seven = six+[run(five,b)[0]]
    assert all(bit(linear(beta,b),a) for a in five) and linear(beta,b)&63==0
    for x in range(1024):
        y,t = run(five,x)
        a,s = run(six,x)
        e,r = run(seven,x)
        assert e==y and r.bit_count()%2==0
        assert (a!=y)==s.bit_count()%2==bit(linear(beta,b),x)
        if x<64:
            assert y==a and s.bit_count()==levels(t)[1] and s%32==t
    bad = sum(run(six,x)[0]!=run(five,x)[0] for x in range(1024))
    assert bad==512
    print('shifted',six,'wrong full endpoints',bad,'full repair',seven)
    repaired = stats([run(six,x)[1].bit_count() for x in R])
    print('shifted count',repaired)
    print('PASS all words, parity guards, direct 1024-state repairs, three-product count laws')
    obj=dict(optima=analyses,parityJoins=gate,six=six,seven=seven,repairedCount=repaired)
    out = json.dumps(obj,indent=2)+'\n'
    if '--write' in sys.argv:
        (HERE/'bill.json').write_text(out)
    assert (HERE/'bill.json').read_text()==out


if __name__ == '__main__':
    main()
