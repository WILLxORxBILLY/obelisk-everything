"""Fixed signed object, moving original readers. 1 encodes a missing coefficient."""
from roots import *
from bank import A,G,L,span
from functools import cache
D=Path(os.environ['OUT'])
dual=[m for m in range(1,1024) if all(not (m&M[a]).bit_count()%2 for a in E)]
start=tuple(v for v in axes if any(M[v]&~m==0 for m in dual if m.bit_count()==5))
assert len(start)==10 and len(span(start))==256
allS=(1<<len(L))-1
hits={v:sum(1<<i for i,g in enumerate(L) if v in g) for v in axes}
def items(s):
    while s:
        b=s&-s
        yield b.bit_length()-1
        s-=b
@cache
def moves(f):
    return tuple(tuple(sorted(t[x] for x in f)) for t in turns)
def step(f,j):
    a=E[j]
    return [(T(a,v),s^(B(a,v)&coc(a,v))) for v,s in f]
def grow(h,x):
    return h|frozenset(x^v for v in h)
empty=frozenset({0})
def save(name,obj):
    (D/name).write_text(json.dumps(obj,separators=(',',':'))+'\n')
