"""Finite checks for Hidden.md. No archive programs. Run from new/integration."""
import itertools as it
import math
from fractions import Fraction as F
from pathlib import Path
from collections import Counter

bits = (0, 1)
tuples = list(it.product(bits, repeat=2))


def write(z, s, i, k):
    l, r = divmod(k, 2)
    b = r ^ s
    x, y = z
    if b:
        top = 2*l+i
    else:
        top = l
        x ^= i
        y ^= 1-i
    return 4*top+2*x+(x ^ y), b


def decode(slot):
    x = (slot//2) % 2
    return (x, x ^ (slot % 2))


def invert(z, s, slot):
    y = decode(slot)
    v = slot // 4
    if z == y:
        return v % 2, 2*(v//2)+(s ^ 1)
    assert sum(a != b for a, b in zip(z, y)) == 1
    return int(z[0] != y[0]), 2*v+s


def table():
    records = []
    for z in tuples:
        for i in bits:
            for k in range(4):
                slot, b = write(z, 0, i, k)
                x, y = decode(slot)
                records.append((*z, i, k//2, b, x, y, slot//4 % 2, slot//8,
                                int(slot == 0)))
    fields = "za zb origin tail shared ya yb upperA upperB atZero".split()
    lines = ['model Hidden {','  port [A,B]','  compare = [[0,1],[1,0]]','}']
    for name, values in zip(fields, zip(*records)):
        lines.append('read '+name+' = ['+','.join(map(str,values))+']')
    slot = 'ya,yb,upperA,upperB'
    lines += ['refute covers(['+slot+'],origin)',
              'prove force(atZero,1,origin,"free")',
              'refute covers(['+slot+',za],origin)',
              'refute covers(['+slot+',zb],origin)']
    for name in ['origin','shared','tail']:
        lines.append('prove covers(['+slot+',za,zb],'+name+')')
    lines += ['refute covers([ya,yb,za,zb],origin)',
              'prove force(origin,0,other(ya,za),0)',
              'prove force(origin,1,other(yb,zb),0)']
    return '\n'.join(lines)+'\n'


def check_map():
    for z in tuples:
        for s in bits:
            seen = set()
            for i,k in it.product(bits, range(4096)):
                slot,b = write(z,s,i,k)
                assert slot not in seen
                seen.add(slot)
                assert decode(slot)[i] == z[i]
                assert invert(z,s,slot) == (i,k)
                assert slot+3 <= (k+3) << (1+b)
    print('65536 integer updates, inverse, no collisions per letter, output, rank bound')


def all_words(T):
    seeds = range(1<<T.bit_length())
    def u(a,t):
        return (a&t).bit_count()%2
    def walk(t,i,ranks,offset):
        if t>T:
            return 0
        count = 0
        for z in tuples:
            new = []
            outcomes = []
            for seed,k in zip(seeds,ranks):
                kk,b = write(z,u(seed,t)^u(seed,t-1),i,k)
                assert b == u(seed,t)^offset
                outcomes.append(decode(kk))
                new.append(kk)
            assert all(y[i]==z[i] for y in outcomes)
            assert sorted(Counter(outcomes).values())==[len(seeds)//2]*2
            for j in bits:
                count += 1+walk(t+1,j,new,offset^1^z[0]^z[1])
        return count
    n = walk(1,0,[0]*len(seeds),0)
    assert n == sum(8**i for i in range(1,T+1))
    print(n,'nonempty command words through depth',T,'all',len(seeds),'seeds, exact unbounded outputs')


def tails():
    for t in (3,7,15,31,63,127,255,511,1023):
        masks = [sum(((s&k).bit_count()%2) << (k-1) for k in range(1,t+1))
                 for s in range(t+1)]
        offsets = range(1<<t) if t<=15 else (0,(1<<t)-1,sum(1<<i for i in range(0,t,2)))
        for offset in offsets:
            counts = [(mask^offset).bit_count() for mask in masks]
            assert 2*sum(counts) == len(counts)*t
            assert sum((2*n-t)**2 for n in counts) == len(counts)*t
            for margin in (1,2,4,8,16,32):
                events = sum(2*n > t+2*margin for n in counts)
                assert 4*margin**2*events <= len(counts)*t
    print('pairwise schedule moments and tail bounds, every offset at 3,7,15 and controls to 1023')


def sample(i,z,y,p):
    return (1-p if y[i]==z[i] else p)/2


def certificates():
    for p in (F(0),F(1,10),F(1,4),F(1,2)):
        mixture = {(z,y):sum(sample(i,z,y,p) for i in bits)/2 for z in tuples for y in tuples}
        assert all(sum(mixture[z,y] for z in tuples)==1 for y in tuples)
        def h(v):
            return -float(v)*math.log2(v) if v else 0.
        expected = 1+(1-h(p)-h(1-p))/2
        for z in tuples:
            assert sum(mixture[z,y] for y in tuples)==1
            assert abs(3-sum(h(mixture[z,y]) for y in tuples)-expected)<1e-12
            for i in bits:
                logcost = 0.
                for y in tuples:
                    m = mixture[z,y]
                    mass = sample(i,z,y,p)
                    if mass:
                        frac = mass/(2*m)
                        assert mass/(F(1,4)*frac)==8*m
                        logcost += float(mass)*math.log2(8*m)
                assert abs(logcost-expected)<1e-12
        print('p',p,'hidden',round(expected,10),'edge',round(2*expected-1,10))
    for m in range(2,50):
        law = [math.comb(m,l)*F((m-1)**(m-l),m**m) for l in range(m+1)]
        assert sum(law)==1
        assert sum(p*l for l,p in enumerate(law))==1
        assert sum(p*l*l for l,p in enumerate(law))==2-F(1,m)
    print('q=m gap, exact first and second likelihood moments through 49')


def coherent():
    # Exact real orthogonal bases, varied across letters. No split information
    # is measured in the terminal density. y is used only for propagation.
    rotations = [(1,0,1),(3,4,5),(5,12,13)]
    def basis(triple):
        a,b,c = triple
        return ((F(a,c),F(b,c)),(-F(b,c),F(a,c)))
    def gram(x,y):
        return sum(a*b for a,b in zip(x,y))
    def write_columns(rot):
        # Two origins with two positive eigenvectors each in dimension four.
        # An orthogonal basis of origin labels changes with the command.
        return [tuple(x*y for x in basis(rot)[i] for y in basis(rotations[1])[u])
                for i,u in it.product(bits,repeat=2)]
    count = 0
    for rot in rotations:
        vecs = write_columns(rot)
        assert all(gram(v,w)==(i==j) for i,v in enumerate(vecs) for j,w in enumerate(vecs))
        for masses in ((1,3),(2,2),(3,1)):
            # split sorted ties and merge at center q=(1,2,3,4)/10
            def events(weights,n):
                return sorted((F(l,w),i,l) for i,w in enumerate(weights)
                              for l in range(1,n+1))[:n]
            rank = {(y,l):k for k,(_,y,l) in enumerate(events((1,2,3,4),200),1)}
            columns = []
            for i in bits:
                total = [[F(0) for _ in range(4)] for _ in range(4)]
                for _,u,l in events(masses,16):
                    vec = vecs[2*i+u]
                    column = {rank[y,l]:v for y,v in enumerate(vec)}
                    for w in columns:
                        assert sum(v*w.get(k,0) for k,v in column.items())==0
                    assert sum(v*v for v in column.values())==1
                    columns.append(column)
                    for a,b in it.product(range(4),repeat=2):
                        total[a][b]+=column[rank[a,l]]*column[rank[b,l]]/16
                for a,b in it.product(range(4),repeat=2):
                    assert total[a][b]==sum(F(masses[u],4)*vecs[2*i+u][a]*vecs[2*i+u][b] for u in bits)
                # One coherent off-diagonal would be lost by a premature measurement.
                if masses[0]!=masses[1]:
                    assert any(total[a][b] for a,b in it.permutations(range(4),2))
                assert sum(total[a][a] for a in range(4))==1
                count += 1
    assert gram(write_columns(rotations[0])[0],write_columns(rotations[1])[2])!=0
    print(count,'rational coherent marginals, 9 isometries x 32 columns, cross-letter overlap')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    assert Path('capacity/Hidden.obl').read_text()==table()
    check_map()
    all_words(6)
    tails()
    certificates()
    coherent()
