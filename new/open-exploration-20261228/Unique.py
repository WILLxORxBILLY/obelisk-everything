"""Independent integer-vector calculation. No imports from the signed solver."""
from itertools import combinations
from pathlib import Path

labels = 'ABCDEFC'  # Test the partition proved maximal in Unique.md.
def targets(report):
    return [(i,j) for i,j in combinations(range(7),2) if report[i]!=report[j]]


pairs = targets(labels)


def vector(word):
    for k in range(32):
        x = 1
        for j,s in enumerate(word):
            b = (k >> j) & 1
            if s=='-':
                x *= (-1)**b
            elif s in '01' and b != int(s):
                x = 0
        if len(word)==3:  # G has amplitudes (-1)^(a+ab) on its final two wires.
            a,b = (k>>3)&1, k>>4
            x *= (-1)**(a+a*b)
        yield x


bank = [tuple(vector(w)) for w in ('01++0','1+00+','+0100','---00','0+0-1','11+1-','+01')]


def dot(x,y):
    return sum(i*j for i,j in zip(x,y))


def parity(v):
    return v.bit_count() & 1


questions = [q for q in range(1,1024) if not parity((q>>5)&q)]


def silent(u,v):
    return parity((u>>5)&v)==parity((v>>5)&u)


def word(v,q):
    # q is singular, so the phase is the same before and after swapping.
    return tuple((-1)**parity((q>>5)&i) * v[i^(q&31)] for i in range(32))


def project(V,q,r):
    return [tuple(x+(-1)**r*y for x,y in zip(v,word(v,q))) for v in V]


def separates(V,q,required=pairs):
    # With orthogonal inputs of different labels, both projections must
    # keep them orthogonal. The zero vector represents a dropped source.
    return all(dot(V[i],word(V[j],q))==0 for i,j in required)


def continuations(V,K,required=pairs):
    for q in questions:
        if q in K or not all(silent(q,d) for d in K) or not separates(V,q,required):
            continue
        extended = K | {d^q for d in K}
        if all(wins(project(V,q,r),extended,required) for r in (0,1)):
            yield q


def wins(V,K,required=pairs):
    if not any(any(V[i]) and any(V[j]) for i,j in required):
        return True
    return next(continuations(V,K,required),None) is not None


def check():
    assert all(dot(bank[i],bank[j])==0 for i,j in pairs)
    assert dot(bank[2],bank[6])!=0
    assert all(word(bank[6],q)==tuple((-1)**r * x for x in bank[6])
               for q,r in [(1,0),(64,0),(128,1),(272,0),(520,1)])
    assert len(questions)==527
    safe = [q for q in questions if separates(bank,q)]
    assert safe==[8,12,16,24,72,76,144,256,512,768]
    print('pair losses',len(questions)-len(safe))
    after = [[int(wins(project(bank,q,r),{0,q})) for q in safe] for r in (0,1)]
    print('charge',safe)
    print('reply0',after[0])
    print('reply1',after[1])
    assert list(continuations(bank,{0}))==[24]
    for r in (0,1):
        V = project(bank,24,r)
        assert all(any(v) for v in V)
        opts = list(continuations(V,{0,24}))
        print('after 24',r,'productive continuations',opts)
        assert opts==([8,16] if r else [40,48])
    for r in (0,1):
        V = project(bank,56,r)
        assert dot(V[3],V[6])!=0
    lines = ['# Ten pair-preserving questions. Can each reply branch still',
             '# report all six distinguishable classes? Unique.py verifies the rows.',
             'model Necessary { case 10 }',f'read chargeid = {safe}',
             f'read leftok = {after[0]}',f'read rightok = {after[1]}',
             f'read xa = {[q>>3 & 1 for q in safe]}',
             f'read xb = {[q>>4 & 1 for q in safe]}',
             'read guaranteed = change(leftok,rightok)',
             f'read ischosen = {[int(q==24) for q in safe]}',
             'prove force(guaranteed,1,ischosen,1)',
             'prove force(ischosen,1,guaranteed,1)',
             'prove force(guaranteed,1,xa,1)',
             'prove force(guaranteed,1,xb,1)',
             'prove covers(guaranteed,change(xa,xb))',
             'prove force(rightok,1,xa,"free")',
             'refute covers(guaranteed,chargeid)']
    assert Path('Necessary.obl').read_text()=='\n'.join(lines)+'\n'


if __name__=='__main__':
    check()
