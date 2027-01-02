"""One-device temporal tests and a finite classical replica. Native 32-word arithmetic."""
from collections import Counter,deque
from itertools import combinations,permutations
import sys
import packed
from bank import V,B,q,eta,span,axes,here
from occurrence import rpc
from finite_rigidity import inv,ask,step,questions,plan
from ground_trial import push,pull
assert __debug__
real=[x for x in V if x and not q(x)]
lines=[(x,y,x^y) for x,y in combinations(real,2) if y<x^y and not B(x,y)]
def make():
    src=packed.make()
    return src+''.join(f'word seq{x}n{y} = enact(w{x}, w{y})\n' for x,y,_ in lines)

# Each occurrence is issued unmarked. There is one physical instrument, m.
def macro(z):
    s,x=z
    return min(((p+'m'+inv(p),f) for f in [0,1]
              for p in [plan['terminal'][f'{s}/{x+256*f}']]),
              key=lambda a:(len(a[0]),a[1]))
ops={z:macro(z) for z in questions}
def same(x,y):return x[0]!=y[0] or not B(x[1],y[1])
def law():
    # Each ticket is (law, chronological symbols, parity mask on answer
    # bits in chronological order low bit first, expected parity).
    def ticket(name,zz,m,b=0):
        w=''.join(t if isinstance(t,str) else ops[t][0] for t in zz)
        f=[ops[t][1] for t in zz if not isinstance(t,str)]
        return name,w,m,b^(sum(x<<i for i,x in enumerate(f))&m).bit_count()%2
    for x in questions:
        yield ticket('repeat',[x,x],3)
        for y in questions:
            if x!=y and same(x,y):yield ticket('preserve',[x,y,x],5)
        for l in 'ac':
            s,g=step(x,l)
            yield ticket('transport',[x,l,(s,g%256)],3,g//256)
    for s in [0,1]:
        for line in lines:
            for x,y,z in permutations(line):
                a,b,c=(s,x),(s,y),(s,z)
                yield ticket('product',[a,b,c],7,eta(x,y))
                yield ticket('preserve2',[a,b,c,a],9)

def geometry():
    # Incidence multiplicities for the classical missing output theorem.
    # Pair orbits suffice. There is no need to generate group elements.
    def orbit(seed):
        reached={seed}
        todo=deque([seed])
        while todo:
            a=todo.popleft()
            for t in axes:
                v=tuple(sorted(x^(B(x,t)*t) for x in a))
                if v not in reached:reached.add(v);todo.append(v)
        return reached
    assert len(orbit((6,)))==135
    assert len(orbit((6,9)))==135*70//2 and not B(6,9)
    assert len(orbit((6,33)))==135*64//2 and B(6,33)
    start=tuple(sorted(packed.mask(0,x) for x in packed.cells))
    assert all(sum(B(x,y) for y in start)==4 for x in start)
    # An omitted set of m points must hit each square at least twice.
    # Ordered pairs have probability at least 4/(15*70).
    assert min(m for m in range(30,136) if 4*m*(m-1)<=700*m-18900)==34
    print('square orbit pair degrees 70 and 64, at least 34 omitted inputs per bank')

def classical():
    # Stabilizer ray encoded by the signed singular grades of which
    # it has eigenvalue +1. Identity omitted. Act exactly in this table.
    def turn(S,t):
        return tuple(sorted(x^((t+256*eta(t,x%256)) if B(t,x%256) else 0) for x in S))
    def meter(S):
        fixed=next((x//256 for x in S if x%256==6),None)
        if fixed is not None:return [(fixed,S)]
        F=[x for x in S if not B(6,x%256)]
        assert len(F)==7
        return [(b,tuple(sorted(F+[6+256*b]+[(x^6)^(256*(eta(6,x%256)^b)) for x in F]))) for b in [0,1]]
    def ray(base):
        a=[0]
        for x in base:a += [(y^x)^(256*eta(y%256,x)) for y in a]
        return tuple(sorted(a[1:]))
    init=ray(plan['alice'][0]['basis'][0])
    seen={init}
    todo=deque([init])
    while todo:
        S=todo.popleft()
        for t in axes:
            T=turn(S,t)
            if T not in seen:todo.append(T);seen.add(T)
    assert len(seen)==4320
    assert all(len(S)==15 and all(x%256 in real for x in S) for S in seen)
    after=set()
    for S in seen:
        for b,T in meter(S):
            assert T in seen and meter(T)==[(b,T)]
            after.add(T)
    assert len(after)==480
    print('classical stabilizer bank',len(seen),'paired',len(seen)**2,'single meter image',len(after),'paired',len(after)*len(seen))

def verify(exe):
    packed.native(exe)
    f=here/'sequence_cut.obl'
    assert f.read_text()==make()
    r=rpc(exe,f)
    assert len(r['judgments'])==36 and r==rpc(exe,f)
    v=r['values']
    assert len(lines)==1575
    for x,y,z in lines:
        p=v[f'seq{x}n{y}']
        h=v[f'w{z}']
        assert p['x']==h['x'] and p['z']==h['z']
        assert p['sign']^h['sign']==eta(x,y)
        assert all(eta(a,b)==eta(x,y) for a,b in permutations((x,y,z),2))
    # Recover the full real menu from the two squares by commuting lines.
    S={packed.mask(h,x) for x in packed.cells for h in [0,1]}|{0}
    sizes=[len(S)]
    while len(S)<136:
        S|={a^b for a,b in combinations(S,2) if not B(a,b)}
        assert len(S)>sizes[-1]
        sizes.append(len(S))
    assert sizes==[19,100,136] and S==set(real)|{0}
    assert len(span(x for x in S if not B(x,6)))==128
    assert ops[0,6]==('m',0)
    for z,(w,b) in ops.items():
        a,h=w.split('m')
        assert ask((0,6),a)==(z[0],z[1]+256*b)
        for y in questions:assert ask(y,a+h)==y
        for l in 'ac':assert step(z,l)==push['ac'.index(l)][z]
    cost=Counter()
    count=Counter()
    for name,w,m,b in law():
        assert 0<m<1<<w.count('m') and b in (0,1)
        count[name]+=1
        cost[name]=max(cost[name],len(w))
    print('32 words, 36 judgments twice, 1575 signed lines, closure',sizes)
    print('temporal trials',sorted(count.items()),sum(count.values()),'max lengths',sorted(cost.items()))
    geometry()
    classical()
if __name__=='__main__':verify(sys.argv[1])
