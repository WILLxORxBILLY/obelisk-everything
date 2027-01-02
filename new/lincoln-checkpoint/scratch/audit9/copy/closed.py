# Which sets can be remembered by real visits? Conjecture: exactly those closed under making (y, z in, other => y+z in).
import random, itertools, sys
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit9/copy/visit.py').read().split("for r in (1,2,3):")[0])
from fractions import Fraction
rnd=random.Random(int(sys.argv[2])); r=int(sys.argv[1]); N,B=form(r)
def closed(Y): return all(not B[y][z] or (y^z) in Y for y in Y for z in Y)
def close(Y):
    Y=set(Y)
    while True:
        n={y^z for y in Y for z in Y if B[y][z]}-Y
        if not n: return frozenset(Y)
        Y|=n
if r==1: print('one pair: closed sets',sum(closed({y for y in range(1,4) if m>>y&1}) for m in range(0,16,2)))
if r==2 and sys.argv[2]=='1':
    c=0
    for m in range(0,2**16,2):
        Y=[y for y in range(1,16) if m>>y&1]; s=set(Y); c+=all(not B[y][z] or (y^z) in s for y,z in itertools.combinations(Y,2))
    print('two pairs: closed sets',c,'of 32768')
got={}; notclosed=0; notgen=0; ex=None; tot=0
for t in range(6000 if r==2 else 500):
    w=(1,)*N; h=[]
    for _ in range(rnd.randint(1,9)):
        z=rnd.randrange(1,N); w=visit(w,z,B); h.append(z); Y=yes(w,B); tot+=1; got.setdefault(Y,tuple(h))
        if not closed(Y): notclosed+=1
        if Y!=close(h):
            notgen+=1
            if ex is None or len(h)<len(ex[0]): ex=(tuple(h),sorted(Y),sorted(close(h)))
print(f'{r} pair(s): {tot} histories; remembered set not closed: {notclosed}; differs from "all the visitors can make": {notgen}; different sets {len(got)}; smallest difference {ex}')
