"""Arbitrarily delayed faults, private native masks and full prefix support."""
from collections import Counter
from fractions import Fraction as F
import sys
from bank import here
from occurrence import rpc
from reset import masks

assert __debug__

def make(n):
    lines=(here/'native-bank.obl').read_text().split('case bank =')[0].splitlines()
    # 'turn' over grades is not an installed clock. Use a native compile
    # on an ordered dihedral orbit of alternating turns instead.
    lines+=['case phase = [g1,g2,g3]','read hit = [0,0,1]','read idphase = [0,1,2]',
            'track = compile(phase, hit, [turn(g1), turn(g2)])',
            'refute covers(hit, idphase)','prove covers(track,idphase)',
            'prove reversible(phase,track,hit,[turn(g1),turn(g2)])']
    # Two marked counters in an n-phase table. First n-2 suffixes agree.
    lines+=['case launch = ['+', '.join('g'+str(i%n) for i in range(2*n))+']',
            'read owner = '+str([0]*n+[1]*n)]
    for j in range(n):
        lines.append('read fault'+str(j)+' = '+str([0]*n+[int((i+j)%n>=n-2) for i in range(n)]))
    def group(k):return '['+', '.join('fault'+str(j) for j in range(k))+']'
    lines+=['refute covers('+group(n-2)+',owner)','prove covers('+group(n-1)+',owner)']
    return '\n'.join(lines)+'\n'

def replay(exe):
    issued,_=masks(exe)
    f=here/'reachable.obl'
    assert f.read_text()==make(31)
    r=rpc(exe,f)
    assert len(r['judgments'])==5
    assert len(set(r['values']['track']['class_of']))==3
    # Bell input on S, hidden slot initially j. Test every matrix
    # column for partial or complete clock windows. Hidden output is
    # summed incoherently. Verify also the off-diagonal input terms.
    for first,second in [(0,1),(1,0),(1,1),(0,0)]:
        def tick(s,e,on):return (e,s) if on else (s,e)
        gram=Counter()
        for col in issued:
            amps=Counter()
            for j in range(16):
                for s in range(16):
                    t,e=tick(s,j,first)
                    u,a=col[t]
                    w,k=tick(u,e,second)
                    if w==s:amps[k,j]+=a
            for (k,j),a in amps.items():
                for (l,i),b in amps.items():
                    if k==l:gram[j,i]+=a*b
        value=65536 if first and second else 256
        assert all(gram[i,j]==(i==j)*value for i in range(16) for j in range(16))
    print('prefix: native three-state refinement, 31-phase two-sheet horizon, four full echo effects')
    for n in range(2,101):
        for r in [F(1,2),F(3,4),F(1,5)]:
            q=[(1-r)*r**j/(1-r**n) for j in range(n)]
            assert sum(q)==1 and min(q)>0
            assert q[-1]+q[-2]==(1-r*r)*r**(n-2)/(1-r**n)
            assert all(sum(q[j] for j in range(n) if (j+i)%n>=n-2)>=sum(q[-2:]) for i in range(n))
        assert F(2,n*(n+1))==sum(F(4,(j+1)*(j+2)*(j+3)) for j in range(n-1,2*n))+F(2,(2*n+1)*(2*n+2))
    print('geometric support and worst initial clock phase L=2..100, three rates, telescoping law')
if __name__=='__main__':replay(sys.argv[1])
