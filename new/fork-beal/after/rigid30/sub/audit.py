"""Independent per-witness replay. The C++ enumeration supplies completeness."""
import csv
from itertools import combinations
from collections import Counter
from functools import lru_cache
from pathlib import Path

def w(x):
    return x.bit_count()

def excluded(d,x,t,axis,p,i):
    # Rebuild each signed score bound by a recursive branch computation.
    nz = sum(1<<a for a,m in enumerate(d) if m)
    assert not p & ~nz
    @lru_cache(None)
    def score(m,J):
        if not m:
            return 0
        bit = 1 << (m.bit_length()-1)
        rest = m ^ bit
        mask = d[m.bit_length()-1]
        if bit & J:
            return score(rest ^ (mask if bit&p else 0),J)
        return 1 + max(score(rest,J),score(rest^mask,J))

    def fix(m):
        if not m:
            return 0
        b = 1 << (m.bit_length()-1)
        return b | fix(m^b^(d[m.bit_length()-1] if b&p else 0))

    hard = [m if axis else m^x for m in t]
    if w(fix(x)) < 5:
        return True
    for a,b in combinations(range(4),2):
        if i not in (a,b) and w(fix(hard[a])|fix(hard[b])) < 4:
            return True
    for J in range(64):
        k = 5-w(J)
        if k < 1:
            continue
        if score(x,J)<k:
            return True
        for a,b in combinations(hard,2):
            if max(score(m,J) for m in [a,b,x^a^b])<k:
                return True
    return False

def verify(row):
    d,x,m,t = row[:6],row[6],row[7],row[8:12]
    axis,i,p,q,reason,mask = row[12:]
    j=next(a for a,b in enumerate(d) if b)
    pivot=1<<j
    low=pivot-1
    tail=63-low-m*pivot
    assert len(set(t))==4 and t[0]^t[1]^t[2]^t[3]==0
    assert axis<=m and x==63-m*pivot and w(d[j])>=3-m
    assert all(a==d[j]+m*pivot for a in d[j+1:])
    assert w(tail)>=2
    for a in {p,q}:
        assert w(a&tail)%2 == m and a&~tail == m*pivot
        assert excluded(d,x,t,axis,a,i)
    z=t[i]^(x if axis else 0)
    if reason=='base':
        assert p==q
        toggle = bool(z&pivot) if m else w(z&p)%2
        assert mask and mask == (z&low) ^ (d[j] if toggle else 0)
    else:
        assert m and reason=='vary' and mask and mask==z&(p^q)

with Path(__file__).with_name('reject.csv').open() as f:
    rows=list(csv.reader(f))[1:]
rows=[tuple(s if i==16 else int(s) for i,s in enumerate(r)) for r in rows]
assert len(rows)==len({r[:12] for r in rows})==288
for r in rows:
    verify(r)
    try:
        verify(r[:-1]+(0,))
    except AssertionError:
        continue
    raise AssertionError('zero obstruction accepted')
assert Counter(r[16] for r in rows)=={'base':90,'vary':198}
print('288 independent certificate replays and 288 rejected zero-mask reversals')
