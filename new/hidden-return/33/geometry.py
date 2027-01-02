"""Small exact controls for extending triangular invariants across three holes."""
from chart import *
from itertools import combinations
def ty(tri):
    a,b,c=tri
    return 4 if a^b^c==0 else B(a,b)+B(a,c)+B(b,c)
def tetra(pattern):
    # Find four vertex-disjoint witnesses so one misses any three holes.
    import random
    r=random.Random(330)
    choices=[];free=set(E)
    for _ in range(50000):
        s=r.sample(sorted(free),4)
        if sorted(ty(t) for t in combinations(s,3))==pattern:
            choices.append(s);free.difference_update(s)
            if len(choices)==4:return choices
    raise AssertionError(pattern)
def run():
    assert (C@C==32*np.eye(n,dtype=int)+32-4*C).all()
    assert (C.sum(0)==64).all() and (C@R==-8*R).all()
    null=np.array(json.loads(Path('../32/data/balance.json').read_text())['null'])
    patterns=Counter(map(tuple,null.T))
    assert patterns.pop((0,0,0,0))==99 and sorted(patterns.values())==[4]*9
    from sieve import piv
    assert all(len(piv(np.array([q for q in patterns if q!=row])))==4 for row in patterns)
    assert all(len(piv(np.array([q for q in patterns if q not in pair])))==4 for pair in combinations(patterns,2))
    single=both={0,1}
    for _ in range(5):
        single=single|{turn(a,x)for a in L for x in single}
        both=both|{turn(a,x)for a in L for x in both}|{1^x for x in single}
    F=signs[sorted(both)]
    assert len(piv(F))==131 and not (F@null.T).any()
    tests=[tetra(p)for p in [[0,0,0,4],[0,1,1,2],[1,1,1,3]]]
    mins=[]
    for color in (0,1):
        A=((C==color)&~np.eye(n,dtype=bool)).astype(int)
        h=[]
        for i,j in combinations(range(n),2):
            if A[i,j]:continue
            S=np.flatnonzero(A[i]*A[j])
            Z=A[np.ix_(S,S)]
            h.append([len(S),int((Z@Z+135*Z+135*np.eye(len(S))).min())])
        m=min(int((A[i]*A[j])@A[k]) for i,j,k in combinations(range(n),3)
              if A[i,j]+A[i,k]+A[j,k]==1)
        mins.append([min(a for a,b in h),min(b for a,b in h),m])
    assert mins==[[35,9,19],[32,4,16]]
    neighbors={x:[turn(a,x)for a in L if B(a,x)] for x in E}
    assert min(map(len,neighbors.values()))==2
    traps=[[x,*y] for x,y in neighbors.items() if len(y)==2]
    assert len(traps)==16 and all(len(neighbors[z])==5 for x,y in neighbors.items()if len(y)==2 for z in y)
    # Absolute row bound on the projector onto constants plus blind space.
    H=5*R+4
    assert (H@H==540*H).all()
    assert (H.diagonal()==204).all() and abs(H-204*np.eye(n)).max()==24
    assert 204+5*24<540
    # Gram on triples 10+10+... normalization, carrier on the surviving bank.
    assert np.array_equal(10*R,400*np.eye(n,dtype=int)+40*(1-C-np.eye(n,dtype=int))-50*C)
    print('Graph floors',mins,'12 tetrahedra and',len(traps),'traps checked')
    Path('data/geometry.json').write_text(json.dumps(dict(mins=mins,witness=tests,traps=traps))+'\n')
if __name__=='__main__':run()
