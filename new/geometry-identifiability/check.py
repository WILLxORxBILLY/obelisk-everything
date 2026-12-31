"""Certificate checker, independent of the atlas generator and its two libraries."""
from model import *
from pathlib import Path
from collections import Counter,defaultdict
from math import factorial
import json

assert __debug__
def key(E):
    R=rows(E)
    bins=defaultdict(list)
    for i,row in enumerate(R):
        bins[row.bit_count(),tuple(sorted(R[j].bit_count() for j in ones(row)))].append(i)
    sig=tuple((k,len(v)) for k,v in sorted(bins.items()))
    return sig,[bins[k] for k in sorted(bins)]
def explicit(E):
    # A complete invariant by minimization over bijections respecting vertex colors.
    sig,parts=key(E)
    R=rows(E)
    best=None
    for item in product(*(permutations(part) for part in parts)):
        perm=sum(item,())
        v=tuple((R[perm[i]]>>perm[j])&1 for i,j in pairs)
        if best is None or v<best:best,count=v,1
        elif v==best:count+=1
    return (sig,best),count
def independent(E):
    # Direct rank by distinct row sums and positive orbit by turns of seeds only.
    R=rows(E)
    buf={0}
    for v in R:buf|={x^v for x in buf}
    if len(buf)!=256:return False
    S=set(axes(8));stack=list(S)
    while stack:
        v=stack.pop()
        for i,r in enumerate(R):
            z=v^(1<<i)
            if (r&v).bit_count()%2 and z not in S:
                S.add(z);stack.append(z)
    if len(S)!=120:return False
    # This independent code never uses a quadratic type classifier for acceptance.
    return True
def audit():
    ms=list(map(int,Path('evidence/graphs.txt').read_text().split()))
    target={r[0]:r[1:] for r in [list(map(int,s.split())) for s in Path('evidence/atlas.tsv').read_text().splitlines()[1:]]}
    seen=set();mass=0;labelled=0;answer=set()
    for m in ms:
        assert 0<=m<1<<28
        E=edges(m);sig,count=explicit(E)
        assert sig not in seen
        seen.add(sig);mass+=factorial(8)//count
        if independent(E):
            assert target[m]==[len(E),count,factorial(8)//count,len(local(rows(E)))]
            answer.add(m);labelled+=factorial(8)//count
    assert mass==2**28 and set(target)==answer
    print('Colour permutations and mass:',len(seen),mass,'orbit census',len(answer),labelled)
    assert (len(answer),labelled)==(1242,31671671)
    return answer

def check_shared():
    A=table(rows(cube));q=charge(rows(cube));S=close(A,axes(8))
    assert len(S)==120 and S=={i for i,x in enumerate(q) if x}
    H,P,F=shared()
    assert len(P)==5 and len(H)==4
    print('Joint path',sorted(H),P)
    for E,f in zip(examples,F):
        R=rows(E)
        assert rank(f)==8 and gram(A,f)==R and close(A,f)==S
        assert len(set(table(R)))==256
        assert all(q[table(f)[i]]==charge(R)[i] for i in range(256))
        assert any(len({v for e in D for v in e})==8 for D in combinations(E,4))
        for i in range(8):
            # There is a single slide changing shape while keeping all other sites.
            assert any(gram(A,f[:i]+[f[i]^f[j]]+f[i+1:])!=R and R[j].bit_count()>1 for j in ones(R[i]))
        print(f,'local',local(R))
    assert len(set.intersection(*map(set,F)))==5
    # Intersection of the full Q1 set and the positive generated domain.
    return F

def check_local():
    A=table(rows(cube));S=close(A,axes(8));L=local(rows(cube))
    known={explicit(edges(m))[0]:m for m in map(lambda s:int(s.split()[0]),Path('evidence/atlas.tsv').read_text().splitlines()[1:])}
    counter=Counter();same=[];n=0
    for F in combinations(L,8):
        if rank(F)<8:continue
        R=gram(A,F)
        if close(A,F)!=S:continue
        m=known[explicit([(i,j) for i,j in pairs if R[i]>>j&1])[0]]
        counter[m]+=1
        if {table(F)[x] for x in local(R)}==set(L):same.append(F)
    print('Candidate frames in L',sum(counter.values()),len(counter),sorted(counter.items()))
    assert sum(counter.values())==2360 and len(counter)==11
    assert len(same)==8 and all(explicit([e for e in pairs if polar(A,F[e[0]],F[e[1]])])[0]==explicit(cube)[0] for F in same)
    for E in examples:
        assert len(list(extend(A,L,rows(E))))==384
    for F in same:
        allowed=[{x,y} for x,y in combinations(F,2) if polar(A,x,y)]
        survival=lambda hits:sum(hits<=set(G) for G in same)
        assert {survival(a) for a in allowed}=={3}
        assert min(survival(a|b) for a,b in combinations(allowed,2))==1
    print('Complete cube locality library: eight actual frames, each needs two positive links')
    return same,counter

def controls():
    A=table(rows(cube));Q=charge(rows(cube))
    shifts=[x for x in range(256) if not Q[x]]
    assert len(shifts)==136
    # Every possible selector and 256 payloads; exercise every shift from d=0 too.
    for d in [0,24]:
        for a in range(1,256):
            u=d if Q[a]^polar(A,d,a) else a^d
            assert not Q[u]
            for x in range(256):
                z=turn(A,a,x)
                assert Q[z]^polar(A,u,z)==Q[x]^polar(A,d,x)
    assert all(not Q[d] for d in (24,25)) and polar(A,24,1)==1
    p=1;b=2;c=32
    assert polar(A,p,b)==polar(A,b,c)==1 and not polar(A,p,c)
    a,x=p,b
    for j in range(6):
        a,x=turn(A,a,x),a
        if j==1:assert (a,x)==(b,p^b)
    assert (a,x)==(p,b)
    for d in (3,5,7):
        H=[sum(1<<(v^(1<<i)) for i in range(d)) for v in range(1<<d)]
        assert [sum2(H[y] for y in ones(x)) for x in H]==axes(1<<d)
    print('Reader checks 130560, pure square and six-step reset, odd-cube duality through d=7')

if __name__=='__main__':
    audit()
    F=check_shared()
    U,C=check_local()
    controls()
    Path('evidence/frames.json').write_text(json.dumps(dict(shared=F,complete=U,local_counts=C),indent=2)+'\n')
