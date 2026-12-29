"""Check the adaptive search reduction with exhaustive tables and linear records."""
from itertools import product, combinations
from math import comb


def rank(rows):
    basis = {}
    for v in rows:
        while v:
            j=v.bit_length()-1
            if j not in basis:
                basis[j]=v
                break
            v ^= basis[j]
    return len(basis)


def matrix(n,mask):
    rows = [0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if mask>>k&1:
            rows[i] |= 1<<j
            rows[j] |= 1<<i
    return rows


def tau(n,s):
    return min(comb(n,2)-comb(2*s-1,2),comb(n-s+1,2))


def direct(n):
    # Minimum coordinate cover by exhaustive subset minimization.
    m=comb(n,2)
    best=[]
    for s in range(1,n//2+1):
        can_avoid=[rank(matrix(n,w))>=2*s for w in range(1<<m)]
        for i in range(m):
            for w in range(1<<m):
                if w>>i&1: can_avoid[w] |= can_avoid[w^(1<<i)]
        k=m-max(w.bit_count() for w in range(1<<m) if not can_avoid[w])
        assert k==tau(n,s)
        best.append(k)
    return best


def subspaces(n):
    seen={frozenset([0])}
    Q=list(seen)
    for S in Q:
        yield S
        for x in range(1,1<<n):
            if x in S: continue
            T=S|frozenset(x^y for y in S)
            if T not in seen:
                seen.add(T)
                Q.append(T)


def all_linear():
    n=4
    Q=list(subspaces(6))
    rank4=[rank(matrix(n,w)) for w in range(64)]
    assert sum(t==4 for t in rank4)==28
    for s in (1,2):
        d=max(len(S).bit_length()-1 for S in Q if max(rank4[x] for x in S)<2*s)
        assert 6-d==tau(n,s)
    # Even granting any linear question, a single bit of prior linear
    # advice cannot do better than this minimization over residual spaces.
    for s in (1,2):
        t=tau(n,s)
        for b in range(7):
            # Directly count answers remaining in the all-zero branch.
            # Find first possible codimension that works after b known bits.
            c=min(6-(len(S).bit_length()-1) for S in Q if len(S)<=1<<(6-b)
                  and max(rank4[x] for x in S)<2*s)
            assert max(1,c-b)==max(1,t-b)
    print('4 slots, all',len(Q),'linear subspaces. Rank 2 or higher needs 6, rank 4 needs 3.')


def native():
    texts = ['# Every nonempty graph on four named slots. The six bits are in order',
             '# 01,02,03,12,13,23. Hidden-table candidates are supplied explicitly.',
             'model Prior { case ['+','.join('g'+str(i) for i in range(1,64))+'] }']
    for k in range(6):
        texts.append('read b'+str(k)+' = ['+','.join(str((i>>k)&1) for i in range(1,64))+']')
    def lor(x,y):
        return 'other(other('+x+','+y+'),change('+x+','+y+'))'
    u = lor(lor('b0','b1'),'b2')
    v = lor(lor('b3','b4'),'b5')
    texts.extend(['read first = '+u,'read second = '+v,
        'read yes = '+lor('first','second'), 'read f = other(b0,b1)','read s = other(b3,b4)',
        'prove force(first,0,second,1)',
        'prove force(first,1,second,"free")',
        'prove force(change(first,other(yes,f)),1,b2,"free")',
        'prove force(change(other(yes,first),other(yes,s)),1,b5,"free")',
        'prove force(change(change(first,other(yes,b0)),other(yes,b1)),1,b2,1)',
        'prove force(change(change(other(yes,first),other(yes,b3)),other(yes,b4)),1,b5,1)',
        'prove force(change(change(change(other(yes,b0),other(yes,b1)),other(yes,b2)),other(yes,b3)),1,b4,"free")',
        'prove force(change(change(change(change(other(yes,b0),other(yes,b1)),other(yes,b2)),other(yes,b3)),other(yes,b4)),1,b5,1)'])
    return '\n'.join(texts)+'\n'


if __name__=='__main__':
    from pathlib import Path
    print('minimum coordinate covers by rank promise for n=2 to 6',[direct(n) for n in range(2,7)])
    all_linear()
    assert Path('Prior.obl').read_text()==native()
