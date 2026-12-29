"""Five inputs. Check signed successors and independently check integer projectors."""
from itertools import combinations, product
from collections import Counter

X1,X2,X3,X0 = 1,2,4,8
Z1,Z2,Z3,Z0 = 16,32,64,128

def beta(u,v):
    return ((u >> 4) & v).bit_count() % 2

def B(u,v):
    return beta(u,v) ^ beta(v,u)

menu = [q for q in range(1,256) if not beta(q,q)]

def state(gens):
    s = {0:0}
    for q,r in gens:
        assert q not in s and q in menu and all(not B(q,t) for t in s)
        s.update({t^q:a^r^beta(t,q) for t,a in s.items()})
    assert len(s)==16
    assert all((q in s)==all(not B(q,v) for v in s) for q in range(256))
    assert all(not beta(v,v) for v in s)
    assert all(s[v^w]==s[v]^s[w]^beta(v,w) for v in s for w in s)
    return s

def ask(s,q,r):
    if q in s and s[q]!=r:
        return None
    kept = {t:a for t,a in s.items() if not B(t,q)}
    kept.update({t^q:a^r^beta(t,q) for t,a in kept.items()})
    assert len(kept)==16 and kept[q]==r
    return kept

def follow(bank,q,r):
    return {i:t for i,s in bank.items() if (t:=ask(s,q,r)) is not None}

def conflicts(s,t):
    return {v for v in s.keys() & t.keys() if s[v]!=t[v]}

def common(bank):
    return {v for v in set.intersection(*(set(s) for s in bank.values()))
            if len({s[v] for s in bank.values()})==1}

def losses(bank,report):
    return {i+j for i,j in combinations(bank,2)
            if report[i]!=report[j] and not conflicts(bank[i],bank[j])}

def delivers(bank,questions,report):
    if len({report[i] for i in bank})<=1:
        return True
    if not questions:
        return False
    return all(delivers(follow(bank,questions[0],r),questions[1:],report) for r in (0,1))

def word(w):
    axes = [dict(zip('01+-',((z,0),(z,1),(x,0),(x,1))))
            for x,z in zip((X1,X2,X3,X0),(Z1,Z2,Z3,Z0))]
    return state([a[c] for a,c in zip(axes,w)])

start = {
    'A':state([(Z1,0),(Z2^Z0,1),(X3,0),(X2^X0,0)]),
    'B':state([(Z1^Z0,1),(X2,0),(Z3,0),(X1^X0,0)]),
    'C':word('+010'), 'D':word('---0'), 'F':word('1001')
}
report = dict(zip(start,'AACDF'))
identity = dict(zip(start,start))

def classify(bank,m):
    # Store a lost cross-class pair on each bad reply, not just a count.
    lost = {}
    for q in menu:
        branches = [losses(follow(bank,q,r),m) for r in (0,1)]
        assert branches[0]==branches[1]
        if branches[0]:
            lost[q]=branches[0]
    return lost

def vector(w):
    def amplitude(b):
        out=1
        for i,c in enumerate(w):
            bit=b>>i&1
            if c in '01' and bit!=int(c):
                return 0
            if c=='-' and bit:
                out=-out
        return out
    return tuple(amplitude(b) for b in range(8))

def W(q,u):
    return tuple((-1)**beta(q,b)*u[b^(q&15)] for b in range(16))

def dot(u,v):
    return sum(x*y for x,y in zip(u,v))

def independent(bank,m,rows,lost):
    # Eigenvalue signs and pair collisions from the integer table of amounts.
    for i,s in bank.items():
        u=rows[i]
        assert dot(u,u)>0
        assert s=={q:r for q in [0]+menu for r in (0,1)
                   if W(q,u)==tuple((-1)**r*x for x in u)}
    pairs=[(i,j) for i,j in combinations(bank,2) if m[i]!=m[j]]
    assert all(dot(rows[i],rows[j])==0 for i,j in pairs)
    for q in menu:
        assert {i+j for i,j in pairs if dot(rows[i],W(q,rows[j]))}==lost.get(q,set())

def check():
    assert len(menu)==135 and common(start)=={0}
    left,right=[follow(start,Z0,r) for r in (0,1)]
    assert left=={i:word(w+'0') for i,w in zip('ABCD',('01+','1+0','+01','---'))}
    assert right=={i:word(w+'1') for i,w in zip('ABF',('00+','0+0','100'))}
    assert losses(start,identity)=={'AB'} and losses(right,identity)=={'AB'}
    assert common(left)==common(right)=={0,Z0}
    assert delivers(right,[Z1],report)
    # Every partition on the four labels that merges a given pair is
    # delivered by asking the opposite witness then two incident witnesses.
    for a,b in combinations(left,2):
        c,d=sorted(left.keys()-{a,b})
        m=identity.copy()
        m[b]=m[a]
        def witness(i,j):
            return next(iter(conflicts(left[i],left[j])-{q for q in menu if q&Z0}))
        root=witness(c,d)
        for r in (0,1):
            k=c if left[c][root]==r else d
            assert delivers(follow(left,root,r),[witness(a,k),witness(b,k)],m)
    init=classify(start,report)
    old=classify(left,report)
    fresh=classify(left,identity)
    growth={q for q in menu if q!=Z0 and not B(Z0,q)}
    swaps={q for q in menu if B(Z0,q)}
    assert set(menu)-init.keys()=={Z0}
    assert set(fresh)==growth and len(growth)==70
    assert growth-old.keys()=={X1,Z0^X1}
    assert {q for q,lost in init.items() if 'DF' in lost}==swaps
    assert all('AF' in init[q] for q in (X1,X1^Z0))
    for q,r in product(menu,(0,1)):
        child=follow(left,q,r)
        if q in swaps:
            assert child.keys()==left.keys() and common(child)=={0,q}
            assert follow(child,Z0,0)==left
        elif q==Z0:
            assert child==(left if r==0 else {})
        elif child:
            assert len(common(child))>=4
    zero=(0,)*8
    rows={'A':vector('01+')+vector('00+'), 'B':vector('1+0')+vector('0+0'),
          'C':vector('+01')+zero, 'D':vector('---')+zero, 'F':zero+vector('100')}
    independent(start,report,rows,init)
    after={i:rows[i][:8]+zero for i in left}
    independent(left,report,after,old)
    independent(left,identity,after,fresh)
    print('initial questions',len(menu),'ruled out by cross-class pairs',len(init),
          'only safe question',Z0)
    print('reply 0, growing questions preserving initial report',sorted(growth-old.keys()))
    print('reply 0, growing questions preserving all current reports',sorted(growth-fresh.keys()))
    print('reply 0, numbers of lost pairs for growing questions',sorted(Counter(map(len,fresh.values())).items()))
    print('reply 0, transports',len(swaps),'unchanged 1, strict increases blocked',len(fresh))
    print('integer signs and cross-pair witnesses agree on all three tables')

if __name__=='__main__':
    check()
