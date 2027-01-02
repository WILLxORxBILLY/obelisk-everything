"""All possible unmarked real readout contexts for the six-setting extension."""
from bank import B, q, V, span
import contextlib, io
with contextlib.redirect_stdout(io.StringIO()):
    from packed import L, mask
from itertools import combinations

def decode(a):
    return mask(0,a>>4)^mask(1,a&15)

extra=[
[[10,18,37,64],[26,33,72,133],[6,41,73,146],[17,34,72,132],
 [20,40,66,129],[18,41,70,136],[21,40,65,138],[20,42,69,130]],
[[18,33,72,132],[9,22,97,134],[26,33,72,133],[18,37,74,132],
 [6,41,73,146],[15,51,85,150],[20,41,70,129],[22,40,66,137]]]

def emit(s):print(format(sum(1<<x for x in s),'0256b'))
def generate():
    t={a for a in V if a and not q(decode(a))}
    charged={a for a in t if q(mask(0,a>>4))}
    assert len(t)==135 and len(charged)==36
    p=(0,1,3,2,4,5)
    R=set()
    for i,j in enumerate(p):
        R.update((a<<4)|b for a in [0]+L[i] for b in [0]+L[j])
    R.remove(0)
    assert len(R)==67 and R<=t and not R&charged
    S={(0,)}
    for _ in range(4):
        S={tuple(sorted(set(s)|{x^v for v in s})) for s in S for x in t
           if x>max(s) and all(x^v in t for v in s)}
    assert len(S)==270
    for slot in extra:
        assert all(tuple(span(z)) in S for z in slot)
    emit(t);emit(charged);emit(R);print(len(S))
    for s in sorted(S):emit(s[1:])
if __name__=='__main__':generate()
