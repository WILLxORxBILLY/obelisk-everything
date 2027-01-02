"""One observed reset, arbitrary signed input and the cost of storing a stream."""
from fractions import Fraction as F
from collections import Counter
from bank import V,axes,actors,profile,here,span
from calibration import J,pairs
from occurrence import rpc
import sys,lift

assert __debug__
D=range(16)

def make():
    line=['case moves = ['+', '.join('g'+str(x) for x in span([a for a,b in pairs]))+']']
    for i,(_,z) in enumerate(pairs):
        line+=[f'read flip{i} = compare(g{z}, moves)']
    def panel(s=-1):
        return '['+', '.join('flip'+str(i) for i in range(4) if i!=s)+']'
    line+=['read out = '+str(list(D)),f'prove covers({panel()}, out)']
    line+=[f'refute covers({panel(i)}, out)' for i in range(4)]
    return lift.make()+'\n'.join(line)+'\n'

def masks(exe):
    src=here/'reset.obl'
    assert src.read_text()==make()
    a=rpc(exe,src)
    assert len(a['judgments'])==18
    v=a['values']
    inv={profile(x):x for x in V}
    def label(key,g):
        return inv[sum(x*v[key+str(x)][g] for x in axes)]
    issued=[]
    for g in V:
        l,r=label('l',g),label('r',g)
        assert l in actors and r in actors and l^r==g
        issued.append([(J[l][i][0],s*J[l][i][1]) for i,s in J[r]])
    # Actual random channel on every matrix unit |i><j|, including coherence.
    for i in D:
        for j in D:
            c=Counter()
            for col in issued:
                a,b=col[i]
                x,y=col[j]
                c[a,x]+=b*y
            assert +c==Counter({(k,k):16 for k in D} if i==j else {}) and not (-c)
    small=span([a for a,b in pairs])
    visits=[sum(v['flip'+str(i)][j]<<i for i in range(4)) for j in D]
    assert visits==[J[g][0][0] for g in small] and sorted(visits)==list(D)
    # Dropping any single grade puts a hole in the output spectrum on |0>.
    for g in V:
        counts=Counter(col[0][0] for x,col in enumerate(issued) if x!=g)
        assert sorted(counts.values())==[15]+[16]*15
        assert F(255-min(counts.values()),255)>F(15,16)
    print('reset 18 native judgments, 256 matrix units erased, 16 pure-state shifts, 256 bias controls')
    return issued,visits

def run(issued,visits):
    # k-level partial exchange, input E=0. Check each signed input, every
    # mask, and every hidden start in the block, for the fixed output 0.
    for k in range(1,17):
        for i in D:
            for j in range(k):
                hits=sum((j if col[i][0]<k else col[i][0])==0 for col in issued)
                assert F(hits,256)==(F(k,16) if j==0 else 0)
    # FIFO at depth two. Actual successive masks generate all 256 words.
    def fifo(e,s):return e[0],e[1:]+(s,)
    out=Counter()
    for col in issued:
        y,e=fifo((0,0),col[0][0])
        assert y==0
        for z in visits:
            y,u=fifo(e,z)
            assert y==0
            out[u]+=1
    assert len(out)==256 and set(out.values())=={16} and out[0,0]==16
    assert sum(t for u,t in out.items() if u[0]==0)==256
    # Fresh hidden level required for each new pure return.
    assert 20*15**47<16**47 and 20*15**46>16**46
    print('reset k=1..16 all block starts, FIFO 4096 paths, after two passes third pass 1/16, 47/47 threshold')

def damping():
    # A column for each input. The two leakage branches have disjoint
    # outputs on S. Check norm, echo probability, and the missing output.
    for i in range(65):
        r=F(i,64)
        pops=[[(0,j,F(1))] for j in range(15)]+[[(0,15,1-r),(1,0,r)]]
        assert len({(s,e) for row in pops for s,e,p in row})==17
        assert all(sum(p for s,e,p in row)==1 for row in pops)
        h=sum(p for row in pops for s,e,p in row if not s)/16
        assert max(sum(p for s,e,p in row if e==15) for row in pops)==1-r
        assert r==16*(1-h)
    for j in range(65):
        a=F(j,64)
        for k in range(65):
            s=a*a+(1-a*a)*F(k,64)
            t=(s+a)/(1+a)
            assert (1+s)**2-4*t*t <= (1+s-2*a*a)**2
    print('sharp channel loss at 65 damping values, 4225 rational polar inequalities')

def forward(issued):
    # T=(J_u x I) SWAP. For each mask at hidden basis j=0, T twice
    # returns J_u on S. Inverse second returns I. Bell trace includes signs.
    for u in V:
        for mask in issued:
            j=0
            b,v=J[u][j]
            c,w=mask[b]
            amp=Counter()
            for i in D:
                s,z=J[u][i]
                if s==i:amp[c]+=z*v*w
            assert sum(a*a for a in amp.values())==256*(u==0)
    # Coherent superposition probes. T = SWAP with a minus sign
    # on |15,15>. With initial hidden level zero the first call is
    # unaffected. The second applies a sign iff the masking output is 15.
    for j in D:
        v=[0] if not j else [0,j]
        score=sum(F(sum((-1 if b==15 and i==15 else 1) for i in v)**2,len(v)**2)
                  for b in (col[0][0] for col in issued))/256
        assert score==(F(15,16) if j==15 else 1)
    print('65536 forward exchange settings, 16 connected real probes, hidden phase detection 1/16')

def test(exe):
    issued,visits=masks(exe)
    run(issued,visits)
    damping()
    forward(issued)

if __name__=='__main__':test(sys.argv[1])
