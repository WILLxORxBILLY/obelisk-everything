"""Test every comparison geometry of rank at most four and a connected rank-six example."""
from itertools import combinations, permutations
from collections import Counter
from Witness import rank


def durations(n,triples):
    # good[s] iff some next productive act can lead to a good state
    good=bytearray(1<<n)
    good[-1]=1
    for s in reversed(range((1<<n)-1)):
        for t in triples:
            if (t&s).bit_count()==2 and good[s|t]:
                good[s]=1
                break
    sizes=Counter()
    for s,y in enumerate(good):
        if y and all(not good[s^(1<<i)] for i in range(n) if s>>i&1):
            sizes[s.bit_count()]+=1
            if n==18 and s.bit_count()==8: assert s&(1<<X.index(4))
    return sizes


def small():
    # Rank four is the edge geometry of K6, up to the silent position.
    E=list(combinations(range(6),2))
    action=[[E.index(tuple(sorted((p[i],p[j])))) for i,j in E]
            for p in permutations(range(6))]
    todo=set(range(1<<len(E)))
    classes=0
    while todo:
        m=todo.pop()
        S=[i for i in range(len(E)) if m>>i&1]
        todo.difference_update(sum(1<<p[i] for i in S) for p in action)
        edges=[set(E[i]) for i in S]
        triples=[(1<<i)|(1<<j)|(1<<k) for i,j,k in combinations(range(len(S)),3)
                 if edges[i]^edges[j]==edges[k]]
        sizes=durations(len(S),triples)
        assert set(sizes)=={len(S)-rank(triples)}
        classes+=1
    print('rank at most four, all 32768 subsets in',classes,'classes verified')


X=[1,4,11,18,19,20,26,28,32,35,38,39,48,50,55,57,60,61]
A={4,18,26,28,32,38,61}
B={4,26,28,35,38,48,57,60}


def pair(x,y):
    return ((((x&21)<<1)^((x&42)>>1)) & y).bit_count()%2


def check():
    assert rank(X)==6
    T=[{x,y,x^y} for x,y in combinations(X,2) if x<y<x^y and x^y in X and pair(x,y)]
    masks=[sum(1<<X.index(x) for x in t) for t in T]
    assert len(T)==rank(masks)==11
    def grow(s,connected=False):
        s=set(s)
        while True:
            old=len(s)
            for t in T:
                if len(s&t)>=(1 if connected else 2): s.update(t)
            if len(s)==old:return s
    assert grow({4},True)==set(X)
    for s in (A,B):
        assert grow(s)==set(X)
        print('size',len(s),'missing counts on omitting successive inputs',end=' ')
        losses=[len(set(X)-grow(s-{x})) for x in sorted(s)]
        print(losses)
        assert min(losses)>0
    print('rank six, all irredundant sizes and frequencies',sorted(durations(len(X),masks).items()))


if __name__=='__main__':
    small()
    check()


def native():
    axes = list('abcdef')
    lines = ['# Formal basis for calculation. The two histories use only the listed supplies.',
             'model Duration {', ' port [a,b,c,d,e,f]',
             ' compare = [[0,1,0,0,0,0],[1,0,0,0,0,0],[0,0,0,1,0,0],[0,0,1,0,0,0],[0,0,0,0,0,1],[0,0,0,0,1,0]]','}']
    T=[(x,y,x^y) for x,y in combinations(X,2) if y<x^y and x^y in X and pair(x,y)]
    for name,S in [('u',A),('v',B)]:
        def label(x): return name+str(x)
        for x in sorted(S):
            bits = [axis for k,axis in enumerate(axes) if x>>k&1]
            rhs=bits[0]
            for a in bits[1:]: rhs='other('+rhs+','+a+')'
            lines.append(label(x)+' = '+rhs)
        known=set(S)
        lines.append('# Products in order. Each argument is already present.')
        while known!=set(X):
            t=next(set(t) for t in T if len(known&set(t))==2)
            x,y=sorted(t&known)
            z,=t-known
            lines.extend([label(z)+' = turn('+label(x)+','+label(y)+')',
                          'case parent'+label(z)+' = ['+label(y)+']',
                          'prove force([1],1,compare('+label(x)+',parent'+label(z)+'),1)'])
            known.add(z)
        lines.append('case '+name+'full = ['+','.join(map(label,X))+']')
    lines.append('read allCases = ['+','.join(['1']*len(X))+']')
    for a in axes:
        lines.append('prove force(allCases,1,other(compare('+a+',ufull),compare('+a+',vfull)),0)')
    return '\n'.join(lines)+'\n'


if __name__=='__main__':
    from pathlib import Path
    assert Path('Duration.obl').read_text()==native()
