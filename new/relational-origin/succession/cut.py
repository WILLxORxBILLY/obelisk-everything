"""Elementary port restrictions, exact-once factorization, and deliberately inadequate controls.
The port sets here describe deletions in the physical model. They are never produced by the payload."""
from itertools import product, permutations, combinations
from collections import Counter
from pathlib import Path
import sys, json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'enable'))
from closure import save

def guard(k,edges,m):
    return all(not(m>>i&1) or m>>j&1 for i,j in edges)
def cycle(k):
    return [(i,(i+1)%k) for i in range(k)]
def strong(k,edges):
    def grow(E):
        x={0}
        for _ in range(k):x|={j for i,j in E if i in x}
        return len(x)==k
    return grow(edges) and grow([(j,i)for i,j in edges])
def step(k,mask,spent,edges=None):
    # Only for the stated restricted interface. A partial footprint is a candidate
    # at the physical boundary. Rejected proposals are not completed transfers.
    assert 0<=mask<(1<<k)
    if not mask or not guard(k,cycle(k) if edges is None else edges,mask):return spent,False
    if mask&1:
        if spent:return spent,False
        return True,True
    return spent,True
def test_policies():
    for k in range(2,6):
        links=list(permutations(range(k),2))
        N=Counter();alln=0
        for r in range(len(links)+1 if k<5 else k+1):
            for E in combinations(links,r):
                alln+=1
                exact=not any(guard(k,E,m)for m in range(1,(1<<k)-1))
                assert exact==strong(k,E)
                if exact:N[r]+=1
        assert min(N)==k and N[k]==[1,2,6,24][k-2]
        print(k,'legs, policies',alln,'least directed tests',min(N),'minimal policies',N[k])
        for m,p in product(range(1<<k),range(2)):
            assert step(k,m,p)==(p or int(m==(1<<k)-1),m==(1<<k)-1 and not p)
        for j in range(k):
            E=cycle(k);E.pop(j)
            # Proper succession missing exactly the port just after the deleted arrow.
            m=((1<<k)-1)^(1<<((j+1)%k))
            assert step(k,m,False,E)[1]
            assert not step(k,m,False)[1]
def reach(n,E,start,ban=0):
    R={start}
    for _ in range(n):R|={y for x,m,y in E if x in R and not m&ban}
    return R
def trim(n,E):
    left=reach(n,E,0)
    right=reach(n,[(y,m,x)for x,m,y in E],n-1)
    return left&right,[(x,m,y)for x,m,y in E if x in left and y in right]
def counts(n,E,kind):
    # All finite path counts, capped at 2. kind='full' also flags any partial edge.
    todo=[(0,0)];seen=set(todo)
    while todo:
        x,r=todo.pop()
        for i,m,y in E:
            if i!=x:continue
            u=2 if kind=='full' and m in (1,2) else min(2,r+(int(bool(m))if kind=='full' else int(bool(m&kind))))
            if (y,u) not in seen:
                todo.append((y,u));seen.add((y,u))
    return {c for x,c in seen if x==n-1}
def factor(n,E):
    v,e=trim(n,E)
    if not v:return False
    # P is the root request channel. Compute the unique candidate cut by deletion.
    pre=reach(n,e,0,1)
    return all((m in (0,3)) and int(x in pre)-int(y in pre)==(m&1) for x,m,y in e) and n-1 not in pre
def graph_check():
    cases=Counter()
    for n,graphs in [(2,range(1<<16)),(3,None)]:
        if n==2:
            arcs=list(product(range(n),range(4),range(n)))
            stream=([e for i,e in enumerate(arcs)if b>>i&1]for b in graphs)
        else:
            # All four-valued labelled subsets of the six non-loop arcs.
            arcs=list(permutations(range(n),2))
            stream=([(i,m,j)for (i,j),m in zip(arcs,v) if m>=0]for v in product(range(-1,4),repeat=6))
        tot=0
        for E in stream:
            tot+=1
            c=counts(n,E,'full')
            assert factor(n,E)==(c=={1})
            if c=={1}:cases[n,'exact']+=1
            elif c and counts(n,E,1)==counts(n,E,2)=={1}:cases[n,'split']+=1
        print(n,'states',tot,'systems, exact',cases[n,'exact'],'split despite both counts one',cases[n,'split'])
    assert cases[3,'split']>0
def main():
    test_policies()
    graph_check()
    # Minimal examples, including a minuscule split invisible under all whole-window deletions.
    once=[(0,3,2)]
    split=[(0,1,1),(1,2,2)]
    for b in range(4):
        assert (2 in reach(3,once,0,b))==(2 in reach(3,split,0,b))==(b==0)
    assert counts(3,once,'full')=={1} and counts(3,split,'full')=={2}
    assert not factor(2,[(0,3,1),(1,3,0)])
    # Exact local storage at a stationary demand. No rotation of rank, address or payload.
    for b in range(1,9):
        states=list(range(1<<b))
        assert len({tuple((s>>i)&1 for i in range(b))for s in states})==2**b
    print('Whole-window disablements equal on single/split. Reversible repeat fails. Independent cuts 1..8 pass.')
if __name__=='__main__':main()
