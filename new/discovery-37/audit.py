"""Second exclusion. No prescribed circuit types, first plane or lift normalization."""
from roots import *
from bank import L,G,A
import itertools as it
x=min(axes)
I=[g for g in L if x in g]
F=[g for g in L if x not in g]
inside=frozenset.union(*I)
outside=set(axes)-inside
rep=lambda v:min(v,v^x)
W=sorted(set(rep(v) for v in inside-{x}))
# Compute all valid small choices from the original local sign differences alone.
def rank_ok(g,s):
    return len({bytes(A[v][j] for v in s) for j in G[g]})==16
def local(g):
    cuts=[g&h for h in F if len(g&h)==7]
    assert len(cuts)==8
    # All selected subsets of a tight support must read independently.
    cuts=[(h,next(k for k in F if k&g==h)) for h in cuts]
    valid=set()
    for s in it.combinations(g-{x},5):
        if not rank_ok(g,s):continue
        if all(len({bytes(A[v][j] for v in part) for j in G[k]})==2**len(part)
               for h,k in cuts for part in [h.intersection(s)]):
            valid.add(bytes(sorted(map(rep,s))))
    return valid
# Derive mappings taking x to each point from actual turns.
P={x:bytes(V)};todo=deque([x])
while todo:
    v=todo.popleft()
    for t in turns:
        if t[v] not in P:P[t[v]]=P[v].translate(t);todo.append(t[v])
assert set(P)==set(axes)
inv={v:bytes(map(p.index,V)) for v,p in P.items()}
generators={p.translate(t).translate(inv[t[v]]) for v,p in P.items() for t in turns}
assert all(g[x]==x for g in generators)
maps=sorted({bytes(rep(g[v]) for v in V) for g in generators})
print('centers',len(P),'stabilizer generators',len(generators),'quotient maps',len(maps))
# Join all thirty relations by exact compatibility masks on the 35 projected points.
rows=[]
for g in I:
    plane=set(map(rep,g-{x}))
    r=[]
    for s in sorted(local(g)):
        yes=sum(1<<(3*v+s.count(v)) for v in plane)
        no=sum(7<<(3*v) for v in plane)^yes
        r.append((yes,no))
    rows.append(r)
print('patterns',Counter(map(len,rows)))
states=set()
def join(R,b):
    if not R:
        states.add(bytes(v for v in W for j in (1,2) if (b>>(3*v+j))&1 for _ in range(j)))
        return
    index=min(range(len(R)),key=lambda i:len(R[i]))
    for yes,no in R[index]:
        Q=[]
        for row in R:
            if row is R[index]:continue
            ok=[z for z in row if not z[0]&no]
            if not ok:break
            Q.append(ok)
        else:join(Q,b|yes)
join(rows,0)
print('all projections',len(states))
reps=[]
while states:
    s=min(states)
    orb={s};todo=deque([s])
    while todo:
        u=todo.popleft()
        for t in maps:
            v=bytes(sorted(u.translate(t)))
            if v not in orb:orb.add(v);todo.append(v)
    assert orb<=states
    states-=orb;reps.append(s)
    print('orbit',s.hex(),len(orb))
# Build possible exterior completions for each tight fibre by actual distinct records.
def mask(s):return sum(1<<v for v in s)
def completions(g):
    d={}
    base=mask(g&outside)
    for c in it.combinations(g,4):
        if rank_ok(g,c):
            m=mask(c)
            d.setdefault(m&~base,[]).append((m&base,base&~m))
    return d
rules=[(mask(g&inside),completions(g)) for g in F]
def refute(R,yes,no):
    count['nodes']+=1
    while True:
        Q=[]
        old=yes,no
        for r in R:
            t=[(a,b) for a,b in r if not (a&no or b&yes)]
            if not t:
                count['dead']+=1
                return
            y,n=t[0]
            for a,b in t[1:]:y&=a;n&=b
            yes|=y;no|=n
            if len(t)>1:Q.append(t)
        assert Q, "possible 37 solution"
        if old==(yes,no):break
        R=Q
    # Ask one unsettled bit both ways.
    r=min(Q,key=len)
    bit=r[0][0]^r[1][0];bit&=-bit
    refute(Q,yes|bit,no)
    refute(Q,yes,no|bit)
survivors=[]
for s in reps:
    count=Counter()
    viable=[]
    singles=[v for v in W if s.count(v)==1]
    D={u for v in W if s.count(v)==2 for u in (v,v^x)}
    for lifts in it.product(*[(v,v^x) for v in singles]):
        h=D|set(lifts)
        count['lifts']+=1
        if not all(rank_ok(g,h&g) for g in I):continue
        count['pencil']+=1
        m=mask(h)
        R=[d.get(m&b,[]) for b,d in rules]
        if all(R):
            count['viable']+=1
            viable.append(sorted(h))
            refute(R,0,0)
    print('all lift bits',len(singles),count)
    # Realize the lift equivalence by actual products of charged transvections.
    # For any t perpendicular to x the induced flip on y is B(t,y)x.
    # For charged t use T(t) and T(t+x). Their linear combinations suffice.
    def flip(s,t):return tuple(sorted(v^(x if B(t,v) else 0) for v in s))
    h=min(viable)
    assert {flip(h,t) for t in V if not B(x,t)}==set(map(tuple,viable))
    assert len(viable)==16
    survivors.append(h)
Path(os.environ['OUT'],'seeds.json').write_text(json.dumps(survivors)+'\n')
