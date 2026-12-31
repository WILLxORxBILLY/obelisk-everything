"""Complementary proofs by direct input perturbations and raw charge sums."""
from core import *
from fractions import Fraction
from itertools import combinations_with_replacement
assert __debug__
def effects(F,menu):
    # Evaluate on one deliberate site change, then expand by inverse lookup.
    reported=[]
    enc=table(F); inv={x:i for i,x in enumerate(enc)}
    for i,x in menu:
        y=F[i] if i<5 else D[x]
        eligible=True
        for v in F:
            out=v^(y if polar(A,v,D[x]) else 0)
            for j in ones(inv[v]^inv[out]):
                if F[j]!=v and not polar(A,v,F[j]):eligible=False
        reported.append(eligible)
    return reported
def forbidden(F):
    c=[sum(polar(A,x,p)<<j for j,p in enumerate(P)) for x in F]
    return [set(table([c[j] for j in range(8) if j!=i and not polar(A,F[i],F[j])])) for i in range(5)]
def is_cube(F):
    if {r.bit_count() for r in gram(A,F)}!={3}:return False
    return any(all((i in left)!=(j in left) for i,j in graph(F)) for left in combinations(range(8),4))
def separation():
    menu=[(i,u) for i in range(6) for u in range(1,64)]
    target=effects(cubeF,menu)
    diffs=[]
    for F in json.loads(Path('data/rivals.json').read_text()):
        assert list(P)==F[:5] and rank(F)==8 and close(A,F)==S and not is_cube(F)
        diff={m for m,u,v in zip(menu,target,effects(F,menu)) if u!=v}
        assert diff and len(set(mixed)&diff)==1
        diffs.append(diff)
    assert len(diffs)==8 and all(not x&y for x,y in combinations(diffs,2))
    print('Direct disjoint rival disagreements',[len(u) for u in diffs])
    assert forbidden(cubeF)==forbidden(twin)
    print('Identical five forbidden spans',list(map(sorted,forbidden(twin))))
    assert not is_cube(twin) and all(rank(F)==8 and close(A,F)==S for F in (cubeF,twin))
    print('Direct panel',list(map(int,effects(cubeF,mixed))),list(map(int,effects(twin,mixed))))
def raw():
    masks=[(m,int(n)) for m,n in (line.split() for line in Path('source/pins.tsv').read_text().splitlines()[1:])]
    for name,panel in panels.items():
        def code(t):
            return tuple(answer(name,sum(sum((x>>i)&1 for i in ones(a))%2 for x in t)) for a in panel)
        trial=code((10,17,21))
        ok=[t for t in combinations_with_replacement(range(32),3) if code(t)==trial]
        kept=[]
        for t in ok:
            for h in range(8):
                E=[(i,i+1) for i in range(4)]+[(i,j) for j,c in enumerate(t,5) for i in ones(c)]
                E+=[e for i,e in enumerate([(5,6),(5,7),(6,7)]) if h>>i&1]
                weight=sum((s.bit_count()+sum(bool(s>>a&1 and s>>b&1) for a,b in E))%2 for s in range(256))
                if weight==120:kept.append((t,h))
        assert kept==[((10,17,21),1)]
        print(name,len(ok),'boundary triples before charge, unique internal completion',kept[0])
    for name in ['unique','majority','interval']:
        # Direct, no memoization or minimal-clause preprocessing.
        p=panels[name]
        diff=set()
        for m,_ in masks:
            if int(m)==C:continue
            c=[v&31 for v in rows(edges(int(m)))[5:]]
            h=sum(1<<i for i in interval if answer(name,volume(c,i))!=answer(name,volume([10,17,21],i)))
            diff.add(h)
        k=len(p)
        assert not any(all(h&sum(1<<i for i in y) for h in diff) for y in combinations(interval,k-1))
        print(name,'direct interval lower bound',k)
def entropy():
    x,y,w=97,113,16
    m=(x,y,w)
    assert x^y==w and all(polar(A,a,b) for a,b in combinations(m,2))
    s=lambda a:qd(a)
    fixed=[s(turn(A,x,i)) for i in m]
    carried=[Q[turn(A,x,i)]^polar(A,30^x,turn(A,x,i)) for i in m]
    assert fixed==[0,1,0] and carried==list(map(s,m))==[0,0,1]
    area=lambda p,q:4*p*q/(p+q)
    vals=[]
    for a,b in [(3,3),(4,2)]:
        v=[Fraction(1,a),Fraction(1,a),Fraction(1,b)]
        vals.append([str(area(v[i],v[j])) for i,j in [(0,2),(1,2),(0,1)]])
    assert vals==[['2/3','2/3','2/3'],['2/3','2/3','1/2']]
    print('Role triangle',m,'fixed',fixed,'carried',carried,'areas divided by pi',vals)
def eight():
    # E_8 / <all ones>, using representatives with top bit clear.
    vs=[x for x in range(128) if x.bit_count()%2==0]
    assert len(vs)==64
    pi=lambda x:x if x<128 else x^255
    for i,j in combinations(range(8),2):
        a=(1<<i)|(1<<j)
        for v in vs:
            hit=(v&a).bit_count()%2
            p=list(range(8));p[i],p[j]=p[j],p[i]
            assert pi(v^(a if hit else 0))==pi(sum(1<<p[k] for k in ones(v)))
    assert sum(v.bit_count()//2%2 for v in vs)==28
    print('Rank-six quotient: 64 classes, 28 pair transpositions, 1792 actions checked')
def growing():
    # Contact graph of h, rows, columns, then pendant copies.
    for a,b in [(1,2),(2,3),(3,4)]:
        k=a+b+1
        E=[(0,i) for i in range(1,k)]+[(i,i+k) for i in range(k)]
        switch=range(1,a+1)
        pins=[0]+list(range(k,2*k))
        A=rows(E,2*k)
        values=[x for x in range(1<<b) if not x.bit_count()%2]
        for M in product(values,repeat=a):
            G=E+[(i,1+a+j) for i in switch for j in ones(M[i-1])]
            R=rows(G,2*k)
            assert all(A[i]==R[i] for i in pins)
            assert rank(R)==2*k
        print('Growing control',2*k,'sites',len(values)**a,'hidden presentations')
if __name__=='__main__':
    separation();raw();entropy();eight();growing()
