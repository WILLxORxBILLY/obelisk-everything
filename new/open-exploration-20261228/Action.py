"""Exact first moves and feedback on six signed states. See Action.md."""
from itertools import combinations
from pathlib import Path
from Extra import ask, state, conflicts, B, beta, obstructed

words = ('01++0','1+00+','+0100','---00','0+0-1','11+1-')
start = {name: state(word) for name, word in zip("ABCDEF", words)}
menu = [v for v in range(1, 1024) if beta(v,v) == 0]


def follow(bank, c, r):
    return {i:t for i,s in bank.items() if (t := ask(s,c,r)) is not None}


def common(bank):
    return {v for v in set.intersection(*(set(s) for s in bank.values()))
            if len({s[v] for s in bank.values()}) == 1}


def collision(bank):
    return next((i+j for i,j in combinations(bank,2)
                 if not conflicts(bank[i],bank[j])), None)


def moves(bank):
    K = common(bank)
    for c in menu:
        if c not in K and all(not B(c,k) for k in K):
            yield c


def winning_tree(bank, depth):
    """Exhaustive for minimum depth using the change-of-coordinates lemma.
    No quartet shortcut, no pair-only sufficiency assumption."""
    if len(bank) <= 1:
        return ''.join(bank)
    if len(bank) > 2**depth or collision(bank):
        return None
    for c in moves(bank):
        children = []
        for r in (0,1):
            child = winning_tree(follow(bank,c,r), depth-1)
            if child is None:
                break
            children.append(child)
        if len(children) == 2:
            return [c, *children]
    return None


def test_move(bank,c,remaining):
    children = [follow(bank,c,r) for r in (0,1)]
    for r,child in enumerate(children):
        pair = collision(child)
        if pair:
            return ('pair',r,pair)
    for r,child in enumerate(children):
        if winning_tree(child,remaining) is None:
            return ('joint',r,next((''.join(q) for q in combinations(child,4)
                     if obstructed([child[i] for i in q])),None))
    return ('works',)


def check_tree(bank,tree):
    if isinstance(tree,str):
        assert len(bank)<=1 and tree==''.join(bank)
        return 0
    c,*branches = tree
    assert c in menu and len(branches)==2
    return 1+max(check_tree(follow(bank,c,r),branches[r]) for r in (0,1))


def run():
    assert len(menu)==527 and common(start)=={0}
    assert not collision(start)
    decisions={c:test_move(start,c,4) for c in menu}
    works=[c for c in decisions if decisions[c][0]=='works']
    counts=[sum(u[0]==k for u in decisions.values()) for k in ('pair','joint','works')]
    print('pair loss, joint loss only, successful',counts)
    assert counts==[506,19,2] and works==[24,56]
    print('joint failures (first, bad reply, obstructed quartet)')
    for c,t in decisions.items():
        if t[0]=='joint':
            # None means this failing branch has no obstructed four-subset.
            print(c,*t[1:])
    acceptable=[]
    for c in works:
        for r in (0,1):
            bank=follow(start,c,r)
            assert bank.keys()==start.keys() and common(bank)=={0,c}
            # Outside c-perp steps are a relabeling, excluded as in Families.md.
            good=[v for v in moves(bank) if test_move(bank,v,3)[0]=='works']
            print('after',c,r,'productive winning moves',good)
            assert good=={(24,0):[40,48], (24,1):[8,16],
                         (56,0):[8,48], (56,1):[16,40]}[c,r]
            for v in good:
                assert all(len(follow(bank,v,b))==4 for b in (0,1))
                acceptable.append((c,r,v))
    for d in range(3,6):
        t=winning_tree(start,d)
        if t is not None:
            assert check_tree(start,t)==d
            print('min depth',d,'tree [charge, reply 0, reply 1]',t)
            break
    assert t is not None
    return decisions,acceptable



def symmetry():
    def T(v):
        return v ^ ((v & 1)<<8) ^ ((v & 8)<<2)
    def rho(v):
        return int(bool(v&1 and v&8))
    assert {T(24),T(56)}=={24,56} and T(24)==56
    for s in start.values():
        assert {T(v):b^rho(v) for v,b in s.items()}==s
    for v in range(1024):
        assert T(T(v))==v
        for w in range(1024):
            assert T(v^w)==T(v)^T(w)
            assert rho(v^w)^rho(v)^rho(w)==beta(T(v),T(w))^beta(v,w)
    print('involution exchanges both winners and fixes every candidate')


def table(decisions,acceptable):
    safe=[q for q in menu if decisions[q][0]!='pair']
    def col(name,xs):
        return f'read {name} = {list(xs)}'
    text=['# The 21 pair-preserving roots from Action.py. A root is successful',
          '# when every possible reply still permits identification.',
          'model Roots { case 21 }',col('rootid',safe),
          col('success',(int(decisions[q][0]=='works') for q in safe)),
          col('bothfree',(int(all(q not in s for s in start.values())) for q in safe)),
          col('shown',(int(q==56) for q in safe)),
          col('zeroes',(0 for q in safe)),
          'prove force(success,1,bothfree,1)',
          'prove force(success,1,shown,"free")',
          'refute covers(zeroes,success)']
    assert Path('Roots.obl').read_text()=='\n'.join(text)+'\n'
    text=['# All successful productive continuations. Questions differing by',
          '# the known first charge give the same distinction up to reply coding.',
          'model Steering { case 8 }',
          col('firstbit',(int(c==56) for c,r,v in acceptable)),
          col('replybit',(r for c,r,v in acceptable)),
          col('secondid',(v for c,r,v in acceptable)),
          col('side',(int(bool(v&16)) for c,r,v in acceptable)),
          col('zbit',(int(bool(v&32)) for c,r,v in acceptable)),
          col('ones',(1 for _ in acceptable)),
          'read actionclass = other(zbit,change(firstbit,side))',
          'read expected = other(ones,other(firstbit,replybit))',
          'prove force(ones,1,other(actionclass,expected),0)',
          'refute covers(firstbit,actionclass)',
          'prove covers([firstbit,replybit],actionclass)',
          'prove covers([firstbit,actionclass],replybit)',
          'refute covers([firstbit,replybit],secondid)']
    assert Path('Steering.obl').read_text()=='\n'.join(text)+'\n'


if __name__=='__main__':
    symmetry()
    table(*run())
