"""Compressed controller check. Each row describes a whole constant-state block.
The first length-1 actors are idle at the indicated state. The last moves.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
import sys

if not __debug__:
    raise RuntimeError("assertions required")

F,V,A=286,8,512
N=(F+V)*A
unit=216
K=3*A*unit
def act(point,command):
    i,u=point
    f,v,d=command
    assert 0<=f<F<=v<F+V and 0<=d<A
    return ((v if i==f else f),u^d) if i in (f,v) else point

def controller():
    # All 3 cycles use the same sequence of blocks. Tick positions at a
    # name are numbered in order across the cycles. This is the slot.
    count=[[0]*N for _ in range(3)]
    used=[0]*(F+V)
    marker=[Counter() for _ in range(3)]
    dirs=[(216,216),(108,324),(324,108)]
    edges=Counter()
    for u in range(A):
        for j in range(288):
            f=j%F
            v=F+j%V
            w=F+(j+1)%V
            r=(u+(j==287))%A
            for point,dest,command in (
                    ((v,u),(f,u),(f,v,0)),((f,u),(w,r),(f,w,u^r))):
                i,x=point
                idle=((f+1)%F,F+(j+1)%V,0)
                assert act(point,idle)==point
                assert act(point,command)==dest
                assert act(dest,command)==point
                edges[command]+=1
                lens=[]
                for a,quota in enumerate(dirs):
                    if i>=F: length=6
                    elif i>1: length=unit
                    else:
                        tail=12 if i==u==0 else 6
                        length=tail if j>=F else quota[i]-tail
                        if i==0:marker[a][length]+=1
                    assert length>=6
                    lens.append(length)
                    count[a][i*A+x]+=length
                    used[i]+=length
                # Every changed idle run is >=5. Differences are 0 mod 6.
                assert len({(l-1)%6 for l in lens})==1
    assert set(used)=={K}
    for a,t in enumerate(count):
        # A unique block length at flat zero distinguishes every rotation,
        # and the large marked lengths separate the three cycles.
        mark=dirs[a][0]-12
        assert marker[a][mark]==1
        assert all(mark not in m for b,m in enumerate(marker) if a!=b)
        assert min(t)>0 and len(t)==N and sum(t)==N*unit
        assert t==[dirs[a][0]]*A+[dirs[a][1]]*A+[unit]*(N-2*A)
        one=t[F*A]
        theta=Fraction(sum(t[F*A:]),sum(t))
        depth=Fraction(sum(t[:269*A])-sum(t[269*A:F*A]),sum(t))
        rad=theta+depth**2
        assert Fraction(16,3)*theta==rad**2/4
        print('lap',a,'ticks',sum(t),'flat 0,1 vs signed',
              sum(t[:A])//one,sum(t[A:2*A])//one,
              'depth, defect, r^2',depth,theta,rad)
    print('slots',K,'moves per lap',sum(edges.values()),'used crossing actors',len(edges))
    # Bulk controls: for a variable run, observation of any cut through a
    # marked letter depends only on the classes on the left and right.
    def cls(n): return n if n<2 else 2+(n-2)%6
    def cuts(n):return {(cls(i),cls(n-1-i)) for i in range(n)}
    for tick in (6,12):
        outcomes=[cuts(k-tick-1) for k in [108,216,324]]
        assert outcomes[0]==outcomes[1]==outcomes[2]
    print('all 3 use the same cut classes at threshold 2 and period 6')

def small():
    # Two flats A,B and one profile with two ranks 0 and 1.
    # Every curve tick exits. The two successive crossings take the
    # specified rank into and out of the flat block.
    rows=['0AA0BB1AA1BB','0A0BBB1A1BBB','0AAA0B1AAA1B']
    def conflicts(q,r,word):
        return any(r[i]==r[j] and q[i]!=q[j] for i in word for j in word)
    bits=[dict(zip('AB01',b)) for b in product([0,1], repeat=4)]
    trials=0
    for q,r in product(bits,bits):
        assert len({conflicts(q,r,x) for x in rows})==1
        trials+=1
    assert Counter(''.join(rows[1:]))==Counter(rows[0]*2)
    assert [min(w.count('A'),len(w)-w.count('A')) for w in rows]==[4,2,6]
    print('small binary F15 judgments',trials,'same verdicts, deletion costs',4,2,6)
print('Python',sys.version.split()[0])
small()
controller()
print('PASS')
