"""Matched clocks and complementary signed loops at the six-leaf star."""
from doublecheck import u,v,T,fired,lifts,run,coordinates,Path,lean,native
import sys
def close(x,y):return x+y[::-1].replace('F','E')
a,b=close(u,v),close(v,u)
for w in (a,b):
    p,d=coordinates(w)
    assert p==list(range(8))
    print(len(w),w,'signs',d)
assert len(a)==len(b)==52 and coordinates(a)[1]^coordinates(b)[1]==255
for e in T:
    for x in lifts[e]:
        r=fired(a,x)[0]
        assert r==fired(b,x)[0]
    print(e,r)
assert run(a,1)!=run(b,1)
print('A alone',run(a,1),run(b,1))
print('differences',sum(run(a,i)!=run(b,i) for i in range(256)))
def code(w):return [ord(n)-65 for n in w]
s=f'''import Star
namespace Six
set_option maxRecDepth 16384
set_option maxHeartbeats 20000000
def loopA : W := {code(a)}
def loopB : W := {code(b)}
theorem clock : loopA.length = 52 ∧ loopB.length = 52 ∧
    twin star270 loopA loopB 1 = true := by decide
#print axioms clock
end Six
'''
p=Path('Clock.lean')
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
