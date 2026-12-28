"""Verify the seven-state witness with signed charges and its transport orbit."""
from Action import start, menu, collision, follow, test_move, winning_tree, beta, B, ask
from Unique import bank, word, labels
from itertools import combinations


def seven():
    g={0:0}
    for q,r in [(1,0),(64,0),(128,1),(272,0),(520,1)]:
        assert all(not B(q,v) for v in g)
        g.update({v^q:e^r^beta(v,q) for v,e in g.items()})
    return dict(start,G=g)


def outcomes(s,tree):
    if isinstance(tree,str):
        return {tree}
    c,*branches=tree
    return set.union(*(outcomes(t,branches[r]) for r in (0,1)
                       if (t:=ask(s,c,r)) is not None))


def first():
    seven_rows=seven()
    for s,v in zip(seven_rows.values(),bank):
        assert len(s)==32
        for q,r in s.items():
            assert word(v,q)==tuple((-1)**r*x for x in v)
    tree=winning_tree(start,5)
    assert tree[0]==24
    for s,label in zip(seven_rows.values(),labels):
        assert 24 not in s and outcomes(s,tree)=={label}
    print('same tree on seven inputs',labels)
    replacement=dict(start,C=seven_rows['G'])
    # A loss in either six-element subproblem rules out the maximal report.
    surviving=[q for q in menu if test_move(start,q,4)[0]=='works']
    assert surviving==[24,56]
    for r in (0,1):
        h=follow(replacement,56,r)
        assert collision({'G':h['C'],'D':h['D']})=='GD'
        assert set(h['C'])&set(h['D'])=={0,56}
    print('56 fails on D,G after either answer')


def swap(v,w):
    # A singular pair with B=1 is exchanged by one nonsingular transvection.
    assert B(v,w)==1
    return v^w


def transport():
    basis=[1<<i for i in range(10)]
    counts=[0,0,0]
    for q in menu:
        if q==24:
            steps=[]
        elif B(q,24):
            steps=[swap(24,q)]
        else:
            w=next(v for v in menu if B(24,v) and B(q,v))
            steps=[swap(24,w),swap(w,q)]
        counts[len(steps)]+=1
        def T(x):
            for d in steps:
                if B(x,d):
                    x ^= d
            return x
        assert T(24)==q
        assert {T(x) for x in menu}==set(menu)
        def E(v,w):
            return beta(T(v),T(w)) ^ beta(v,w)
        assert all(not E(x,x) for x in basis)
        assert all(E(x,y)==E(y,x) for x,y in combinations(basis,2))
    print('targets reached by 0,1,2 transvections',counts)
    assert sum(counts)==527 and 2**9<sum(counts)<=2**10


if __name__=='__main__':
    first()
    transport()
