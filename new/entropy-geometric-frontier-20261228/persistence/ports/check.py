"""Construct the 572-port controller and independently replay the true rank.
No stochastic sampling or frequency equations are used during execution.
"""
from array import array
from collections import Counter, defaultdict
from fractions import Fraction
import sys

if not __debug__:
    raise RuntimeError("Use assertions")
print("Python",sys.version.split()[0])
F,N,B,H,M = 286,294,512,128,572
groups=[40,40,40,40,39,39,39,9]
actors=[]
for j,n in enumerate(groups):
    for b in range(n):
        f=len(actors)//2
        actors.extend([(f,F+j,0),(f,F+(j+1)%8,0 if j<7 else (1<<(b+1))-1)])
assert len(set(actors))==M
silent={i: [a for a,(f,v,d) in enumerate(actors) if i not in (f,v)] for i in range(N)}

def word(i,r):
    return (r&63) | ((i-F^(r&7)^((r>>3)&7))<<6) | ((r>>6)<<9)

def selected(q):
    """Choose one lift for each projected flat. Both incident edges follow."""
    graph=defaultdict(list)
    for f in range(F):
        j=actors[2*f][1]-F
        b=f-sum(groups[:j])
        for l in range(q):
            top=(b+l if j==7 else b)%(B//q)
            x=(f,l+q*top)
            for a in (2*f,2*f+1):
                _,v,d=actors[a]
                y=(v,x[1]^d)
                graph[x].append((y,a))
                graph[y].append((x,a))
    need={(i,r) for i in range(F,N) for r in range(B)}
    assert need<=set(graph)
    seen={(F,0)}
    queue=list(seen)
    for i in queue:
        for y,_ in graph[i]:
            if y not in seen:
                seen.add(y)
                queue.append(y)
    assert seen==set(graph)
    deg=Counter({x:len(row) for x,row in graph.items()})
    md=max(deg[x] for x in need)
    print("Tracked states",q,"connected active vertices",len(seen),
          "max curved degree",md,"exact target per sign",M*q//B)
    assert len(seen)==F*q+8*B and md<M*q//B-1
    return graph,deg

for q in (512,256):
    selected(q)
graph,degree=selected(H)
# Hierholzer's algorithm on both orientations of each chosen edge.
stack=[((F,0),None)]
rev=[]
while stack:
    x,_=stack[-1]
    if graph[x]:
        stack.append(graph[x].pop())
    else:
        rev.append(stack.pop())
rev.reverse()
assert rev[0]==((F,0),None) and rev[-1][0]==(F,0) and len(rev)-1==2*M*H
tour=[(rev[t][0],rev[t+1][1]) for t in range(len(rev)-1)]
assert len(set((i,r%H,a) for (i,r),a in tour))==len(tour)
assert all(i in actors[a][:2] for (i,r),a in tour)
print("Projected moving darts",len(tour))

def walsh(x):
    z=x.copy()
    k=1
    while k<len(z):
        for i in range(0,len(z),2*k):
            for j in range(i,i+k):
                u,v=z[j],z[j+k]
                z[j],z[j+k]=u+v,u-v
        k*=2
    return z
def first_difference(groups):
    changed=[s.bit_count() for g in groups for s,t in enumerate(walsh(g)) if t]
    return min(changed,default=None)
def audit(mask):
    # One projected port is the name of the preceding command. Compile the
    # cyclic ordering as local permutations. No vertex reads physical rank.
    q=H
    lengths={}
    for x,n in degree.items():
        i,r=x
        if i<F:
            lengths[x]=M-n
        else:
            eps=(-1)**((mask & word(i,r)).bit_count()) if mask else 0
            lengths[x]=M*q//B+eps-n
            assert lengths[x]>=0
    cells=N*q
    rows=[array('H',[M])*M for _ in range(cells)]
    used=[0]*cells
    prev=tour[-1][1]
    for (i,r),a in tour:
        c=i*q+r%q
        n=lengths.pop((i,r),0)
        row=rows[c]
        if n:
            labels=silent[i][used[c]:used[c]+n]
            assert len(labels)==n
            used[c]+=n
            for w in labels:
                row[prev]=w
                prev=w
        row[prev]=a
        prev=a
    assert not lengths and all(n==len(silent[c//q]) for c,n in enumerate(used))
    allports=list(range(M))
    assert all(sorted(row)==allports for row in rows)
    # Direct autonomous execution from the preceding actor at the cut.
    # Since the update is bijective, a first return at the total number
    # of addresses proves the single-cycle condition on the full product.
    start=tour[-1][1]
    i,r,low,port=F,0,0,start
    curved=[0]*4096
    flat=[0]*F
    for t in range(N*q*M):
        if i<F:
            flat[i]+=1
        else:
            curved[word(i,r)]+=1
        port=rows[i*q+low][port]
        f,v,d=actors[port]
        if i==f or i==v:
            i=i^f^v
            low^=d%q
            r^=d
            assert low==r%q
        if i==F and low==0 and port==start:
            assert t+1==N*q*M
    assert (i,r,low,port)==(F,0,0,start)
    assert set(flat)=={M*q} and sum(curved)==8*q*M
    delta=[n-143 for n in curved]
    assert delta==[(-1)**((mask&w).bit_count()) if mask else 0 for w in range(4096)]
    vgroups=[[0]*4096 for _ in range(8)]
    pairgroups=[[0]*4096 for _ in range(16)]
    for w,d in enumerate(delta):
        v=(w^(w>>3)^(w>>6))&7
        vgroups[v][w]=d
        pairgroups[2*v+w.bit_count()%2][w]=d
    assert all(sum(g)==0 for g in pairgroups)
    degs=(first_difference([delta]),first_difference(vgroups),first_difference(pairgroups))
    assert Fraction(sum(curved),N*q*M)==Fraction(4,147)
    assert Fraction(sum(flat[:269])-sum(flat[269:]),N*q*M)==Fraction(6,7)
    print("Mask",hex(mask),"first return",N*q*M,"flat",flat[0],"curve counts",
          sorted(Counter(curved).items()),"first differing orders",degs)
    return degs
assert audit(0)==(None,None,None)
assert audit(2047)[0]==11
assert audit(7|(7<<9))[1]==6
assert audit(7|(1<<11))[2]==4
print("PASS")
