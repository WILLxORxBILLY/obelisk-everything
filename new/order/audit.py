"""Finite independent audit. Dimension 2 and 4 over F2, all isometries."""
from collections import Counter, deque, defaultdict
from itertools import combinations, permutations, product
import json


def check(condition, note):
    if not condition:
        raise AssertionError(note)


def census(n):
    V = tuple(range(1 << n))
    basis = tuple(1 << i for i in range(n))
    B = [[sum((x >> i & 1)*(y >> (i^1) & 1) for i in range(n))%2 for y in V] for x in V]
    def masks(rows): return sum(1 << v for v in rows)
    hit = [masks(v for v in V if B[x][v]) for x in V]
    def turn(m,U): return tuple(x ^ m*B[m][x] for x in U)
    all_maps = set()
    for images in permutations(V[1:],n):
        if any(B[a][b] != B[u][v] for a,u in zip(basis,images) for b,v in zip(basis,images)):
            continue
        idx = {tuple(B[u][x] for u in images):x for x in V}
        U = tuple(idx[tuple(B[a][x] for a in basis)] for x in V)
        check(all(B[U[x]][U[y]]==B[x][y] for x,y in product(V,repeat=2)),'not isometry')
        all_maps.add(U)
    check(len(all_maps)=={2:6,4:720}[n],'group')
    W,F,Q,answers,blind={},{},{},{},{}
    for U in sorted(all_maps):
        lifts=defaultdict(list)
        for x in V: lifts[x^U[x]].append(x)
        W[U]=frozenset(lifts)
        F[U]=frozenset(lifts[0])
        check(len(W[U])*len(F[U])==len(V),'dimension')
        check(set(W[U])=={m for m in V if all(not B[m][z] for z in F[U])},'orthogonality')
        half={}
        for v,ls in lifts.items():
            for u in W[U]:
                values={B[u][x] for x in ls}
                check(len(values)==1,'lift ambiguity')
                half[u,v]=next(iter(values))
        check(all((t^half[v,u])==B[u][v] for (u,v),t in half.items()),'split')
        Q[U]={a for a in W[U] if not half[a,a]}
        answers[U]={(x,y):v for (x,y),v in half.items() if B[x][y]}
        # Passive blind pairs via the Gram comparison test. A bank
        # detects every pair iff its mask meets each blind pair's marks.
        P=[V]
        while True:
            T=tuple(U[v] for v in P[-1])
            if T==V: break
            P.append(T)
        quiet=[]
        for x in V[1:]:
            if any(B[x][p[x]] for p in P): continue
            if not any(B[x][a] and all(B[x][p[a]]==B[a][p[x]] for p in P) for a in V):
                continue
            marks=masks(m for m in V if any(B[m][p[x]] or B[x][p[m]] for p in P))
            quiet.append(marks)
        blind[U]=quiet
        # Equivalent hitting problems for ALL banks, via mutual containment.
        fixed=[hit[x] for x in F[U] if x]
        for left,right in [(quiet,fixed),(fixed,quiet)]:
            check(all(any(q&f==f for f in right) for q in left),'bank')
    # Breadth first search from full maps using involutive generators.
    dist={U:0 for U in all_maps if len(W[U])==len(V)}
    queue=deque(dist)
    while queue:
        U=queue.popleft()
        for m in V[1:]:
            N=turn(m,U)
            if N not in dist:
                dist[N]=dist[U]+1
                queue.append(N)
    def conflict(U,N):
        return any(k in answers[N] and answers[N][k]!=v for k,v in answers[U].items())
    hist=Counter()
    sample=None
    for N in sorted(all_maps):
        d=dist[N]
        r=n-d
        check(2**d==len(F[N]),'distance')
        parents=[turn(m,N) for m in V]
        for m,U in enumerate(parents):
            check((dist[U]==d-1)==(m not in W[N]),'first')
            if m in W[N]:
                check(len(W[U])*(1 if m in Q[N] else 2)==len(W[N]),'shear')
            if answers[N]:
                check((W[N]<=W[U] and not conflict(N,U))==(m==0 or m not in W[N]),'extension')
        # Compare all candidate supports against positive-query clashes.
        adjacency={u:{v for v in V if conflict(parents[u],parents[v])} for u in V}
        for u,v in combinations(V,2):
            clash=v in adjacency[u]
            same=bool(answers[parents[u]]) and W[parents[u]]==W[parents[v]]
            check(not same or clash,'determine')
            check(not clash or same or u in adjacency[0] or v in adjacency[0],'fibre')
        # Exact chromatic number by matching clique and coloring. A clique
        # is a lower bound and any proper coloring is an upper bound.
        # Generic backtracking on the actual conflict graph, no support test.
        vertices=sorted(V,key=lambda x:-len(adjacency[x]))
        def clique(s):
            best=[]
            while len(s)>len(best):
                u=s[0]
                s=s[1:]
                option=[u]+clique([x for x in s if x in adjacency[u]])
                if len(option)>len(best): best=option
            return best
        lower=clique(vertices)
        colors={}
        for u in vertices:
            used={colors[v] for v in adjacency[u] if v in colors}
            colors[u]=next(i for i in V if i not in used)
        size=1+(len(Q[N])-1)*bool(answers[N])+(len(W[N])-1)*(r<n)
        check(len(lower)==len(set(colors.values()))==size,'side labels')
        hist[d,size]+=1
        if n==4 and N==turn(5,turn(2,turn(1,V))):
            sample=dict(images=[N[x] for x in basis],fixed=sorted(F[N]),space=sorted(W[N]),
                        zero_square=sorted(Q[N]),clique=lower,minimum_labels=size,
                        minimum_bits=(size-1).bit_length(),
                        eight=[dict(actor=m,answers=[answers[parents[m]][x,8] for x in (4,5,6)])
                               for m in range(8,16)])
    return dict(isometries=len(all_maps),one_step_candidates=len(all_maps)*len(V),
                fixed_dimension_and_minimum_labels=[dict(fixed_dim=d,labels=c,maps=num)
                for (d,c),num in sorted(hist.items())],example=sample)

if __name__=='__main__':
    print(json.dumps({str(n):census(n) for n in (2,4)},indent=2))
