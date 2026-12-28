"""Finite verifications. Standard library only. Use python3 -B verify.py."""
from collections import Counter, defaultdict
from itertools import combinations, product, permutations
from search import find, turn, dot, cross, other_records

V = range(16)
names = (1,2,4,8)
word = (1,2,1,3,4,2,6,3,1,3,7,2,5)

def pair(x,y):
    # Four-name table with a zero diagonal and every other entry 1.
    return (bin(x).count('1')*bin(y).count('1')+bin(x & y).count('1'))%2

def span(gen):
    s = {0}
    for x in gen:
        s |= {z^x for z in s}
    return frozenset(s)

def perp(s):
    return frozenset(x for x in V if not any(pair(q,x) for q in s))

def record(q,x):
    return sum(pair(y,x) << i for i,y in enumerate(q))

def axis(q,w):
    z=0
    for i,u in enumerate(q):
        if w & (1<<i):
            z ^= u
    return z

def audit(cases,read,target):
    fibres = defaultdict(set)
    for x in cases:
        fibres[read(x)].add(target(x))
    return len(fibres),sum(len(v)>1 for v in fibres.values()),max(map(len,fibres.values()))

def check_spaces():
    spaces = {span(gen) for i in range(5) for gen in combinations(V[1:],i)}
    assert len(spaces)==67
    p = {s:perp(s) for s in spaces}
    stats=Counter()
    for Q in spaces:
        assert p[p[Q]]==Q
        qs=sorted(Q)
        readings={x:record(qs,x) for x in V}
        assert len(set(readings.values()))==len(Q)
        for x in V:
            C={y for y in V if readings[y]==readings[x]}
            assert perp({u^v for u in C for v in C})==Q
        for I in spaces:
            J=Q & p[I]
            H=I & p[Q]
            assert len(J)*len(I)==len(H)*len(Q)
            internal={readings[i] for i in I}
            essential={x:record(sorted(J),x) for x in V}
            assert len(set(essential.values()))==len(J)
            for x in V:
                assert (readings[x] in internal)==(essential[x]==0)
                assert {x^i^n for i in I for n in p[Q]}=={y for y in V if essential[y]==essential[x]}
        if len(Q)>len(Q & p[Q])>1:
            stats[len(Q),len(Q & p[Q])]+=1
    assert stats=={(8,2):15}
    print('All 67 subspaces. Checked 4,489 input/probe pairs on 71,824 inputs.')
    print('Both capacities occur on exactly 15 common spans. Each has 8 inputs and radical size 2.')

def check_frames():
    counts=Counter()
    for triple in permutations(V[1:],3):
        S=span(triple)
        if len(S)!=8:continue
        a,b,c=triple
        g=pair(b,c)+2*pair(c,a)+4*pair(a,b)
        assert g and (S & perp(S))=={0,axis(triple,g)}
        gen={record(triple,x) for x in S}
        assert gen=={cross(g,q) for q in range(8)}
        axes=tuple(axis(triple,q) for q in word)
        for x in V:
            r=record(triple,x)
            counts[g,r]+=1
            assert (r not in gen)==bool(dot(g,r))==(x not in S)
            # Apply the full 4-dimensional transvections, without using
            # the reduced 3-bit turn formula to compute the result.
            y=x
            for q in axes:
                if pair(q,y):y^=q
            t=record(triple,y)
            assert (t!=r)==(x not in S)
            assert ((r^t)&2)==0
            assert ((r^t)&5!=0)==(x not in S)
    assert len(counts)==56 and set(counts.values())=={720}
    print('All 2,520 ordered independent triples and 16 inputs. 40,320 full-space trials.')
    print('Every one of 56 local cases occurs exactly 720 times.')
    assert audit(counts,lambda x:x[1],lambda x:dot(*x))==(8,7,2)
    assert audit(counts,lambda x:x,lambda x:dot(*x))==(56,0,1)
    def outcome(x):
        g,r=x
        t=r
        for q in word:t=turn(g,q,t)
        return r,t
    result=audit(counts,outcome,lambda x:dot(*x))
    assert result[1:]==(0,1)
    print('Raw readings leave 7 of 8 classes ambiguous. All 56 augmented classes decode.')
    print('Before/after readings give %d classes, none ambiguous.' % result[0])
    for g in range(1,8):
        # Classify each record under arbitrary internal turns.
        seen=set()
        for r in range(8):
            orbit={r}
            while True:
                more=orbit|{turn(g,q,v) for q in range(1,8) for v in orbit}
                if more==orbit:break
                orbit=more
            assert orbit=={s for s in range(8) if (s==0)==(r==0) and dot(g,s)==dot(g,r)}
            seen.add(frozenset(orbit))
        assert sorted(map(len,seen))==[1,3,4]
    print('The three orbits in every table have sizes 1, 3 and 4.')
    for t,g in [((1,2,4),7),((1,2,9),6)]:
        x=9
        assert record(t,x)==1 and (x in span(t))==(g==6)
        y=x
        for q in word:
            h=axis(t,q)
            if pair(h,y): y ^= h
        assert record(t,y)==(4 if g==7 else 1)
    for i in (2,3,4):
        for qs in combinations(names[:i],i):
            assert (record(qs,8) in {record(qs,x) for x in span(qs)})==(i!=3)
    print('Fixed input A+D with probes (A,B,C) or (A,B,A+D): 100 -> 001 or 100 -> 100.')

def check_word():
    fast,medium=other_records()
    assert fast==(1,2,4,2,3)
    assert medium==(1,2,4,6,3,4,5,2)
    def trace(state,w):
        g,r=state
        seq=[r]
        for q in w:seq.append(turn(g,q,seq[-1]))
        return tuple(seq)
    for w in (fast,medium,word):
        rows=list(product(range(1,8),range(8)))
        tests=[lambda z:z,lambda z:(z[0],z[-1]),lambda z:z[0]!=z[-1],lambda z:z[-1]]
        stats=[audit(rows,lambda s:f(trace(s,w)),lambda s:dot(*s)) for f in tests]
        print(len(w),'turns',w,'conflicting classes for full path, endpoints, change bit, final alone:',
              [a[1] for a in stats])
        assert [a[1] for a in stats]=={5:[0,9,2,7],8:[0,0,2,7],13:[0,0,0,7]}[len(w)]
    assert find(6)==(None,[1,7,42,231,1211,6328,32669])
    w,levels=find(7)
    assert w==word and len(w)==13
    print('Distinct simultaneous linear maps at depths 0 through 7:',levels)
    print('No valid word through 12 turns. Shortest witness:',w)
    # Independent lower bound via 56-entry permutations. Use internal
    # supports directly instead of selecting a basis at each mask.
    issues=tuple(product(range(1,8),range(8)))
    def direct(g,q,r):
        i,j,k=[(g>>n)&1 for n in range(3)]
        mat=((0,k,j),(k,0,i),(j,i,0))
        c=[(q>>n)&1 for n in range(3)]
        if sum(((r>>n)&1)*c[n] for n in range(3))%2==0:return r
        y=[sum(a*b for a,b in zip(row,c))%2 for row in mat]
        return r^(y[0]+2*y[1]+4*y[2])
    moves=[bytes(8*(g-1)+direct(g,q,r) for g,r in issues)+bytes(range(56,256)) for q in range(1,8)]
    ids=bytes(range(56))
    seen=front={ids}
    for n in range(1,7):
        front={u.translate(m) for m in moves for u in front}-seen
        seen|=front
        assert len(front)==levels[n]
    even=[i for i,(g,r) in enumerate(issues) if not dot(g,r)]
    odd=[i for i in range(56) if i not in even]
    groups=defaultdict(list)
    for p in seen:groups[bytes(p[i] for i in even)].append(p)
    assert Counter(map(len,groups.values()))=={1:25327,2:6321,3:840}
    pairs=0
    for group in groups.values():
        for u,v in combinations(group,2):
            pairs+=1
            assert any(u[i]==v[i] for i in odd)
    assert pairs==8841
    print('Independent permutation check: 40,489 maps through depth 6, 8,841 candidate pairs, 0 solutions.')

def check_pauli():
    # The signed operators X^a Z^b, omitting their scalar phases.
    # A=XI, B=ZI, C=Y Z, D=Y X. Check the actual product sign on all kets.
    def apply(u,ket):
        xx,zz=axis((1,0,1,3),u),axis((0,1,3,1),u)
        return (ket^xx,(-1)**dot(zz,ket))
    for x,y,k in product(V,V,range(4)):
        a,s=apply(y,k)
        b,t=apply(x,a)
        c,v=apply(x,k)
        d,w=apply(y,c)
        assert b==d and s*t==(-1)**pair(x,y)*v*w
    print('Two-qubit Pauli realization: all 1,024 comparisons on basis kets passed.')

if __name__=='__main__':
    if not __debug__:raise RuntimeError("Assertions must be enabled")
    check_spaces()
    check_frames()
    check_word()
    check_pauli()
    from meter import verify_meter
    verify_meter(V,span,axis,pair,record)
