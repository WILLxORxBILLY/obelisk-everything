"""Small linear banks, exact pair flows and a fully expanded small common tape."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product, permutations
from math import lcm
from pathlib import Path
import hashlib, sys

if not __debug__:
    raise RuntimeError("Assertions required")
print("Python", sys.version.split()[0])
# Bit i of a byte is the value at cube vertex i.
U = range(8)
def adjoin(W, u):
    return W.union({w ^ u for w in W})
x, y, z = [sum(1 << i for i in U if i >> j & 1) for j in range(3)]
A = frozenset([0,255])
for v in (x,y,z):
    A = adjoin(A,v)
def isolated(W):
    return {i for i in U if 1 << i in W}
def lines(W):
    return {g for g in range(256) if not any((g & f).bit_count() % 2 for f in W)}

level = reached = {A}
assert lines(A) == A
total = 0
for k in range(5):
    assert reached <= level
    total += len(level)
    for W in level:
        T = lines(W)
        assert T <= A and len(T) == 2**(4-k)
        S = isolated(W)
        assert S == {i for i in U if all((t >> i & 1)==0 for t in T)}
        assert len(S) == (0 if 255 in T else 2**(k-1))
        assert all(i^j^h in S for i,j,h in product(S,repeat=3))
    counts = Counter(len(isolated(W)) for W in level)
    print("Independent additions",k,"spaces",len(level),"isolatable histogram",sorted(counts.items()),
          "reached by k gates",len(reached))
    if k<4:
        def extend(W, values):
            seen=set(W)
            for v in values:
                if v not in seen:
                    L = adjoin(W,v)
                    seen.update(L)
                    yield L
        # All extensions; separately, just products of available XOR reads.
        level = {J for W in level for J in extend(W,range(256))}
        reached = {J for W in reached for J in extend(W,(i&j for i,j in combinations(W,2)))}
assert total==67
W = A
for k,g in enumerate([0,x&y,x&y&z,x&z,y&z]):
    W = adjoin(W,g)
    assert len(isolated(W)) == [0,0,2,4,8][k]
    print("Gate prefix",k,sorted(isolated(W)))
# Complete alternating comparison and all possible flat-to-curve actors.
F = range(286)
C = range(286,294)
D = range(294)
bits=[1<<i for i in D]
def B(a,b):
    return (a.bit_count()*b.bit_count() + (a&b).bit_count())%2
def turn(a,r):
    return r ^ a if B(a,r) else r
def swap(s,t):
    i,j=t
    return j if s==i else i if s==j else s
for t in product(F,C):
    a=bits[t[0]]^bits[t[1]]
    assert all(turn(a,bits[i])==bits[swap(i,t)] for i in D)
print("All 2288 cross actors tested at all 294 charged basis items")
# Ordered pairs. Ignore loops in the connectivity test. Only edges incident
# to at least one coordinate can lead to a new pair.
def connected(f,c):
    n=f+c
    edges=list(product(range(f),range(f,n)))
    moves=[set(t for t in edges if i in t) for i in range(n)]
    todo=[(0,1)]
    found=set(todo)
    for i,j in todo:
        for a in moves[i]|moves[j]:
            v=(swap(i,a),swap(j,a))
            if v not in found:
                todo.append(v)
                found.add(v)
    assert len(found)==n*(n-1)
    print("Connected ordered pairs",len(found))
connected(286,8)

def tests(f,c,tau,p,slots,expand=False):
    # For one actor check EVERY ordered pair before using relabeling.
    # tau is the total base mass within a row. Endpoints are 0 and f.
    n=f+c
    verts=range(n)
    a=(0,f)
    base=tau/(n-1)
    def amount(i,j):
        if i in a:
            return base+(1-tau if j in a else 0)
        if j in a:
            return base
        if j<f:
            return base+(1-tau)*(1-p)/(f-1-(i<f))
        if p==0:
            return base
        return base+(1-tau)*p/(c-1-(i>=f))
    values={(i,j):amount(i,j) for i,j in permutations(verts,2)}
    assert min(values.values())>0
    assert all(values[swap(i,a),swap(j,a)]==m for (i,j),m in values.items())
    def proj(which):
        hist=Counter()
        for ij,m in values.items():
            hist[ij[which]]+=m
        return hist
    left,right=proj(0),proj(1)
    assert set(left.values())=={1} and right[0]==right[f]==1
    assert len({right[i] for i in range(1,f)})==1
    assert len({right[i] for i in range(f+1,n)})==1
    assert sum(right.values())==n
    scale=lcm(*(v.denominator for v in set(values.values())))
    # Each actor has isomorphic weights, via these coordinate relabelings.
    total=Counter()
    actors=list(product(range(f),range(f,n)))
    for r,t in actors:
        for i in verts:
            total[i]+=right[swap(swap(i,(0,r)),(f,t))]
    assert len(set(total[i] for i in range(f)))==1
    assert len(set(total[i] for i in range(f,n)))==1
    theta=sum(total[i] for i in range(f,n))/sum(total.values())
    assert theta==(1+(c-1)*tau+(n-2)*(1-tau)*p)/n
    print("Pair flow",f,c,"tau",tau,"p",p,"curved mass",theta,"raw ratio",slots*total[0]/total[f],
          "integer period",n*f*c*scale)
    if expand:
        # Hierholzer, then replay identical labels starting at different vertices.
        edges=defaultdict(list)
        for a1 in actors:
            r,t=a1
            for (i,j),m in values.items():
                start=tuple(swap(swap(s,(0,r)),(f,t)) for s in (i,j))
                edges[start].extend([a1]*int(scale*m))
        begin=(0,1)
        stack=[(begin,None)]
        reverse=[]
        while stack:
            ij,_=stack[-1]
            if edges[ij]:
                e=edges[ij].pop()
                stack.append((tuple(swap(i,e) for i in ij),e))
            else:
                _,label=stack.pop()
                if label is not None:
                    reverse.append(label)
        tape=reverse[::-1]
        assert len(tape)==n*f*c*scale and not any(edges.values())
        def replay(start):
            i=start
            seen=Counter()
            hits=Counter()
            for edge in tape:
                seen[i,edge]+=1
                if i in edge:
                    hits[i,edge]+=1
                i=swap(i,edge)
            assert i==start and len(seen)==n*f*c
            return [sum(seen[j,a] for a in actors) for j in verts],hits
        x,h=replay(0)
        y,h1=replay(1)
        assert h==h1 and set(h.values())=={scale}
        assert x==[f*c*scale]*n and y==[total[i]*scale for i in verts]
        print("Small common tape",''.join(str(actors.index(a)) for a in tape))
        print("Two visit vectors",x,y,"each direction of each actor",scale)
    return theta
assert tests(286,8,Q(1,287),Q(0),512)==Q(1,287)
assert tests(286,8,Q(1),Q(0),512)==Q(8,294)
for theta in [Q(1,293),Q(1,2),Q(99,100)]:
    tau=min(Q(1,2),(294*theta-1)/14,(293-294*theta)/570)
    p=(294*theta-1-7*tau)/(292*(1-tau))
    assert 0<tau<1 and 0<p<1
    assert tests(286,8,tau,p,512)==theta
assert tests(3,2,Q(1,4),Q(0),2,True)==Q(1,4)

root=Path(__file__).resolve().parent
reports=0
for path in sorted(root.rglob('*.lean')):
    log=path.with_name('lean.log').read_text()
    src=path.read_text()
    assert hashlib.sha256(path.read_bytes()).hexdigest() in log
    assert 'sorryAx' not in log and 'error:' not in log and 'warning:' not in log
    assert not any(s in src for s in ('sorry','native_decide','admit ','axiom '))
    reports+=src.count('#print axioms')
assert reports==33
print("Five Lean files checked against local replay hashes,",reports,"printed dependency reports")

# A deterministic selector that can keep a finite memory state. Commands
# are cross swaps, silent commands included. No statement about a raw lift.
def memory_test(count):
    assert count>=36
    timeline=[]
    for j in range(8*count):
        timeline.append(286+j%8)
        if j>=286:
            timeline.append(j%286)
        else:
            others=(8*count-1-j)//286
            timeline.extend([j]*(count-others))
    assert Counter(timeline)==Counter({i:count for i in D})
    seen=Counter()
    states=[]
    for i in timeline:
        states.append((i,seen[i]))
        seen[i]+=1
    policy={}
    for (i,a),(j,b) in zip(states,states[1:]+states[:1]):
        if i!=j:
            act=tuple(sorted((i,j)))
        else:
            act=((i+1)%286,286)
        assert act[0] in F and act[1] in C and swap(i,act)==j
        policy[i,a]=act,b
    assert len(policy)==294*count
    s=states[0]
    for t in states:
        assert s==t
        act,a=policy[s]
        s=swap(s[0],act),a
    assert s==states[0]
    print("Deterministic selector",count,"memory values",len(states),"ticks per cycle")
assert 8*35<286<=8*36
memory_test(36)
memory_test(512)
print("PASS")
