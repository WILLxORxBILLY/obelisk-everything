"""Reproduce the short transport certificates. Python standard library only."""
from collections import Counter
from functools import lru_cache
from itertools import permutations,combinations
from pathlib import Path
import ast

B = (36,20,11,4,2,1,128,64,512,256)
B8 = (22,41,73,134,97,146,148,104)
C = (96,80,136,308,522,521,68,131,304,651)
I = tuple(1<<i for i in range(10))
FIVE = (140,538,553,708,884)
SEVEN = (759,319,884,832,704,97,82)
BEST7 = (1020,756,97,836,790,268,880)
FREE = (332,282,297,132,564)
POSITIVE = (332,282,297,388,628)

def apply(x, columns):
    result = 0
    for i,c in enumerate(columns):
        if (x>>i)&1:
            result ^= c
    return result

def metric(B):
    return [apply(i,B) for i in range(1<<len(B))]

def hit(M,x,y):
    return (M[x]&y).bit_count()&1

def turn(M,x,y):
    return y ^ (hit(M,x,y)*x)

def pulse(M,A,y):
    for x in A:
        y = turn(M,x,y)
    return y

def displacement(X):
    """Return one input witness for each displacement."""
    pred = {0:0}
    for u,v in zip(I,X):
        h = u^v
        if h not in pred:
            pred.update({a^h:x^u for a,x in pred.items()})
    return pred

def all_shortest(M,target):
    """Resolve rank-tight words up to their unordered actor sets."""
    @lru_cache(None)
    def sets(X):
        if X==I[:len(X)]:
            return {()}
        out = set()
        for a,u in displacement(X).items():
            if hit(M,a,u):
                nxt = tuple(turn(M,a,w) for w in X)
                out.update(tuple(sorted(s+(a,))) for s in sets(nxt))
        return out
    ans = sets(target)
    sets.cache_clear()
    return ans

def symplectic(M):
    for x,y,z,w in permutations(range(64,1024,64),4):
        if hit(M,x,y) and hit(M,z,w) and not any(hit(M,i,j) for i in (x,y) for j in (z,w)):
            yield x,y,z,w

def change(a,S):
    return (a&63)^apply(a>>6,S)

def q(B,x,axis):
    return ((axis&x).bit_count()+sum((b&x&((1<<i)-1)).bit_count()
                  for i,b in enumerate(B) if x>>i&1))&1

def cols(t):
    col = [0]*10
    for i,x in enumerate(t):
        while x:
            z = x&-x
            col[z.bit_length()-1] |= 1<<i
            x ^= z
    return col

def closable(known,goals,budget):
    """Monotone circuit search. Only non-target additions consume this budget."""
    while goals:
        pick = next((a for a in goals if any(a^b in known for b in known)),0)
        if not pick:
            break
        goals = goals-{pick}
        known = known|{pick}
    if not goals:
        return True
    if not budget:
        return False
    candidates = {a^b for a in known for b in known if a<b} - known
    return any(closable(known|{c}, goals,budget-1) for c in candidates)

def prove_lower(family,cost,label):
    counts = Counter()
    for t in family:
        values = cols(t)
        base = set(I[:len(t)])
        targets = set(values)-base-{0}
        use = sum(bool(x) for x in values)
        # Transposing a forward circuit of length cost-1 leaves this budget.
        lower = use-len(t)+len(targets)
        counts[lower] += 1
        if lower < cost:
            assert not closable(base,targets,cost-1-lower), (t,cost)
    print(label,'sets',sum(counts.values()),'column histogram',sorted(counts.items()),'XOR minimum',cost)

def verify_schedule(axes,t,pairs,length):
    known = set(axes)
    assert len(pairs)==length
    for a,b in pairs:
        assert a in known and b in known and a^b not in known and a!=b
        known.add(a^b)
    assert set(t)<=known

def verify_emission():
    """Read constant declarations, never import a generator or interpreter."""
    syntax = ast.parse((Path(__file__).resolve().parents[1]/'machine.py').read_text())
    defs = {n.targets[0].id:ast.literal_eval(n.value) for n in syntax.body
            if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)
            and n.targets[0].id in ('ACTORS','PREP')}
    words = {k:tuple(v) for k,v in defs['ACTORS'].items()}
    assert words['five']==FIVE and words['seven']==SEVEN and words['best7']==BEST7
    assert words['eight']==(23,142,178,212)
    assert words['paper']==(512,832,192,73,125,948,3,515,26,164,1,236,97)
    for k,l in [('five',13),('eight',10),('paper',17),('seven',15),('best7',13)]:
        V = words[k]
        X = B8 if k=='eight' else B
        M = metric(X)
        verify_schedule(I[:len(X)],V,defs['PREP'][k],l)
        end = tuple(pulse(M,V,x) for x in I[:len(X)])
        if k=='five':
            assert end[:6]==C[:6] and end[6:]!=C[6:]
        for i in range(1<<len(X)):
            z = pulse(M,V,i)
            assert pulse(M,V[::-1],z)==i
            assert z==apply(i,end if k=='five' else (B8 if k=='eight' else C))
        print(k,'forward and inverse',1<<len(X),'preparation',l,'columns',end)

def orbit(M,basis):
    # Repeatedly act by original generators. Conjugation gives closure.
    reached = set(basis)
    frontier = list(basis)
    for x in frontier:
        for y in basis:
            z = turn(M,y,x)
            if z not in reached:
                reached.add(z)
                frontier.append(z)
    return reached

def main():
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    verify_emission()
    M=metric(B)
    M8=metric(B8)
    assert [len(displacement(X)) for X in (C[:6],C,B8)]==[32,128,16]
    graph=all_shortest(M,C[:6])
    cube=all_shortest(M8,B8)
    assert cube=={(23,142,178,212),(43,77,113,232)}
    assert len(graph)==6 and FIVE in graph
    for m,forms in [(M,graph),(M8,cube)]:
        assert all(not hit(m,x,y) for t in forms for x in t for y in t)
    assert all(q(B8,x,255) for t in cube for x in t)
    prove_lower(cube,10,'eight')
    prove_lower(graph,13,'graph')
    prove_lower([SEVEN],15,'seven fixed')
    full=all_shortest(M,C)
    assert len(full)==142448
    assert tuple(sorted(BEST7)) in full and tuple(sorted(SEVEN)) in full
    prove_lower(full,13,'all exact lifts of prescribed full matrix')
    changes=list(symplectic(M))
    assert len(changes)==720
    varied={tuple(change(v,R) for v in t) for R in changes for t in graph}
    assert len(varied)==4320
    positive={t for t in varied if all(q(B,i,1023) for i in t)}
    assert len(positive)==432
    for t,R,pairs,cost,family in [
        (FREE,(192,320,960,256),[(8,256),(64,4),(68,264),(2,264),(266,16),
           (1,264),(265,32),(128,4),(512,4),(516,32),(548,16)],11,varied),
        (POSITIVE,(448,320,640,256),[(8,256),(16,264),(64,264),(328,4),(2,280),
           (1,264),(265,32),(128,256),(384,4),(512,32),(544,280),(824,332)],12,positive)]:
        assert R in changes and t in family
        verify_schedule(I,t,pairs,cost)
        for x in range(1024):
            y=pulse(M,t,x)
            assert pulse(M,t[::-1],y)==x
            if x<64:
                assert y==change(apply(x,C),R)
        prove_lower(family,cost,'all-positive rebased' if t==POSITIVE else 'free rebase')
        print('rebase',R,'actors',t,'prep',pairs)
    # Old six charge bits are one. Which auxiliary charge assignments make a lift positive?
    for X,answer in [(C[:6],[8]),(C,[])]:
        valid=[m for m in range(16) if all(q(B,x,63|(m<<6))==q(B,y,63|(m<<6))
                                      for x,y in zip(I,X))]
        assert valid==answer
        print(len(X),'prescribed columns, compatible auxiliary charge words',valid)
    assert all(q(B,x,63|(8<<6)) for t in graph for x in t)
    assert not any(all(q(B,x,1023) for x in t) for t in graph)
    base=orbit(M,I)
    assert len(base)==42 and not set(FIVE)&base
    assert len(orbit(M8,I[:8]))==120
    for word,extra in [(FIVE,323),(POSITIVE,321),(SEVEN,323)]:
        assert not set(word)<=base and set(word)<=orbit(M,I+(extra,))
        print('turn-only bridge',extra,'sufficient for',word)
    aux=tuple(range(64,1024,64))
    cliques=[A for A in combinations(aux,5) if all(hit(M,x,y) for x,y in combinations(A,2))]
    assert len(cliques)==6
    clique=(128,192,320,576,832)
    assert clique in cliques
    verify_schedule(I,clique,[(64,128),(64,256),(64,512),(320,512)],4)
    for A in cliques:
        for x in range(1024):
            received=0
            for a in A: received^=turn(M,a,x)
            assert received==x&63
    print('Five-turn projected copy, all inputs and cliques',1024,len(cliques),clique)
    # Explicit attainments of the d+2 clause with a fixed six-dimensional target chart.
    rads=[x for x in range(64) if (apply(x,C)>>6)==0]
    axis=1
    assert any(q(B,u,axis)!=q(B,apply(u,C)&63,axis) for u in rads)
    B12=B+(2048,1024)
    def L(x):
        return q(B,x,axis)^q(B,apply(x,C),axis)
    X12=tuple(apply(i,C)^(1024*L(i)) for i in I[:6])
    M12=metric(B12)
    opt12=all_shortest(M12,X12)
    assert len(opt12)==6
    assert all(q(B12,a,axis|1024) for t in opt12 for a in t)
    for x in range(64):
        assert pulse(M12,min(opt12),x)==apply(x,X12)
    print('d+2 witness, old charge word',axis,'extended graph columns',X12,'actors',min(opt12))

if __name__=='__main__':
    main()
