"""Test the terminal implication and long blocks without a common split."""
from native import Path,replay
from six import fired,lifts,run
import sys
def model():
    s='''model Terminal {
  port [A,B]
  compare = [[0,1],[1,0]]
}
'''
    for name,f in [('same',lambda d:0),('reports',lambda d:d not in (0,15)),
                   ('large',lambda d:d.bit_count()>2),('answer',lambda d:d!=0)]:
        s+=f'read {name} = '+str([int(f(d)) for d in range(16)])+'\n'
    return s+'''
refute covers(reports,answer)
refute covers(large,answer)
prove covers([reports,large],answer)
prove force(reports,0,answer,"free")
prove force(large,0,answer,"free")
'''
# On 8,7,3 put first center, first leaf, second leaf.
T=[(1,8),(2,8),(7,8),(3,4),(4,5),(4,6)]
def trace(w):
    return tuple(fired(w,lifts[e][0])[0] for e in T)
for m in range(1,16):
    a='D'*(2*m)
    u,v='H'+a+'H'+a,a+'H'+a+'H'
    assert trace(u)==trace(v)==(a+a,a+a,'H'+a+'H','H'+a+'H','','')
    assert all(run(u,1<<i)==run(v,1<<i)==0 for i in range(8))
    p,q=[{trace(w[:i]) for i in range(1,len(w))} for w in (u,v)]
    assert p.isdisjoint(q)
    print('length',len(u),'common proper nonempty prefix vectors',len(p&q))
file=Path('Terminal.obl')
if '--write' in sys.argv:file.write_text(model())
assert file.read_text()==model()
replay(file)
