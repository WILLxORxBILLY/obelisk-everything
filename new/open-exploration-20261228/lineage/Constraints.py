"""Test actual positive productions against the linear span of their equations."""
import sys
from itertools import combinations, permutations
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'presence'))
from Witness import rank

def triangles(rows):
    return [(1<<i)|(1<<j)|(1<<k) for i,j,k in combinations(range(len(rows)),3)
            if rows[i]>>j&1 and rows[i]^rows[j]==rows[k]]


def feasible(n,T):
    # Bits set in P are exactly the positions claimed produced.
    ok = bytearray(1<<n)
    ok[0] = 1
    for P in range(1,1<<n):
        for row in T:
            move=row&P
            if move and not (move & (move-1)) and ok[P^move]:
                ok[P]=1
                break
    return ok


def small():
    E=list(combinations(range(6),2))
    action=[[E.index(tuple(sorted((p[i],p[j])))) for i,j in E]
            for p in permutations(range(6))]
    todo=set(range(1<<len(E)))
    classes=tests=0
    while todo:
        x=todo.pop()
        S=[i for i in range(len(E)) if x>>i&1]
        todo.difference_update(sum(1<<p[i] for i in S) for p in action)
        edges=[set(E[i]) for i in S]
        T=[(1<<i)|(1<<j)|(1<<k) for i,j,k in combinations(range(len(S)),3)
           if edges[i]^edges[j]==edges[k]]
        ok=feasible(len(S),T)
        for P,status in enumerate(ok):
            assert status==(rank(h&P for h in T)==P.bit_count())
        classes+=1
        tests+=len(ok)
    print('rank through four, all 32768 subsets via',classes,'classes and',tests,'origin assignments')


def pair(x,y):
    return ((((x&21)<<1)^((x&42)>>1))&y).bit_count()%2


X=[11,20,32,50,55,60,57,18,35,38,28,1]


def example():
    rows=[sum(pair(x,y)<<i for i,y in enumerate(X)) for x in X]
    T=triangles(rows)
    P=(1<<6)-1
    assert rank(rows[6:])==6 and len(set(rows))==len(X)
    assert len(T)==6 and rank(t&P for t in T)==6
    assert all((t&P).bit_count()>=2 for t in T)
    ok=feasible(len(X),T)
    assert not ok[P] and all(ok[i] for i in range(P))
    assert all(ok[1<<i] for i in range(11)) and not ok[1<<11]
    print('triples',[[X[i] for i in range(len(X)) if t>>i&1] for t in T])
    print('rank six, six independent restricted equations, all proper subsets achievable')
    return rows,T


def native():
    # Use all six one-member supplied scenarios on the disputed set.
    lines=['# Six disputed items and six others. The higher six positions are supplied.',
           'model First {',' port [a,b,c,d,e,f]',
           ' compare = [[0,1,0,0,0,0],[1,0,0,0,0,0],[0,0,0,1,0,0],[0,0,1,0,0,0],[0,0,0,0,0,1],[0,0,0,0,1,0]]','}']
    def vec(x):
        t=[a for i,a in enumerate('abcdef') if x>>i&1]
        z=t.pop(0)
        for a in t:z='other('+z+','+a+')'
        return z
    def var(x):return 'x'+str(x)
    for x in X:lines.append(var(x)+' = '+vec(x))
    T=[(i,j,k) for i,j,k in combinations(X,3) if i^j==k and pair(i,j)]
    for h,(i,j,k) in enumerate(T):
        lines.extend([f'case y{h} = [{var(j)}]',f'prove force([1],1,compare({var(i)},y{h}),1)'])
    lines.extend(['case actual = ['+','.join('x'+str(z) for z in X[:6])+']',
                  'read allSix = [1,1,1,1,1,1]'])
    for j in range(6):
        lines.append('read supplied'+str(j)+' = ['+','.join(str(int(i==j)) for i in range(6))+']')
        lines.append('prove force(allSix,1,supplied'+str(j)+',"free")')
    # Produce every missing item on each of the six possible one-member starts.
    def col(i):return 'col'+str(i)
    got=[]
    for h in range(6):
        known={x:var(x) for x in [X[h]]+X[6:]}
        while len(known)<len(X):
            tr=next(set(t) for t in T if sum(x in known for x in t)==2)
            i,j=sorted(tr&known.keys())
            k,=tr-known.keys()
            name='s'+str(h)+'x'+str(k)
            lines.append(f'{name} = produce({known[i]},{known[j]})')
            known[k]=name
        got.append(known)
    for i,x in enumerate(X[:6]):
        lines.append(f'case {col(i)} = ['+','.join(d[x] for d in got)+']')
        for j,a in enumerate('abcdef'):
            lines.append(f'prove force(allSix,1,compare({a},{col(i)}),{pair(x,1<<j)})')
    return '\n'.join(lines)+'\n'


if __name__=='__main__':
    small()
    example()
    assert Path('First.obl').read_text()==native()
