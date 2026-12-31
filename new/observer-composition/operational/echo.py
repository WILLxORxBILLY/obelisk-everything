"""Two-slide versus one-slide widths. Real translate ranks via exact residue sums."""
import json
from pathlib import Path
s=list(map(int,json.loads(Path('packet/data.json').read_text())['trace']))
def real(x):
    # Each order-2^h rational component is present exactly on a nonzero residue difference.
    rank=1
    for h in range(1,10):
        r=1<<h
        a=[sum(1-2*u for u in x[i::r]) for i in range(r)]
        if a[:r//2]!=a[r//2:]:rank+=r//2
    return rank
def compare(k):
    v=[bit^(s[(i+k)%512] if k else 0) for i,bit in enumerate(s)]
    # Highest binary mask and hence dimension of cyclic translates.
    c=v[:]
    for j in range(9):
        for i in range(512):
            if i>>j&1:c[i]^=c[i^(1<<j)]
    high=max(i for i,t in enumerate(c) if t)
    period=next(m for m in range(1,513) if v[m:]+v[:m]==v)
    assert high==264-(k&-k if k else 0)
    assert period==1<<high.bit_length()
    return [real(v),period,high+1]
r=[compare(k) for k in range(257)]
assert [x[0] for x in r[:10]]==[481,505,503,505,488,505,497,505,257,512]
assert r[9]==[512,512,264] and sum(x[0]==512 for x in r)==172
Path('echo.json').write_text(json.dumps(r)+'\n')
print('Real rank with constant, phase period, affine width including address. Single and lag nine',r[0],r[9])

assert min((width,k) for k,(span,_,width) in enumerate(r) if span==512)==(261,12)
assert "'lag': 6, 'missing': [1, 2, 4, 8, 16], 'rank': 497" in Path('peer/echo/echo.log').read_text()
print('Minimum across the 172 complete lags is 261 bits including address. First attained at 12.')
