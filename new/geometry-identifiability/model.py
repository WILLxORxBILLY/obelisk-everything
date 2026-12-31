"""The three ELLIS tables. Bit strings are verification coordinates only."""
from itertools import combinations, permutations, product
from functools import reduce
from operator import xor

pairs=list(combinations(range(8),2))
cube=tuple((i,j) for i,j in pairs if (i^j).bit_count()==1)
ladder=tuple((i,j) for i,j in pairs if j==i+2 or (j==i+1 and i%2==0))
branch=tuple((i,i+1) for i in range(6))+((2,7),)
examples=(cube,ladder,branch)
names=('Cube','Ladder','Branch')
def axes(n):return [1<<i for i in range(n)]
def ones(x):
    while x:
        i=x&-x
        yield i.bit_length()-1
        x^=i
def sum2(row):return reduce(xor,row,0)
def rank(xs):
    piv={}
    for v in xs:
        while v:
            k=v.bit_length()
            if k not in piv:
                piv[k]=v
                break
            v^=piv[k]
    return len(piv)
def rows(E,n=8):
    r=[0]*n
    for a,b in E:
        r[a]|=1<<b;r[b]|=1<<a
    return tuple(r)
def mask(E):return sum(1<<pairs.index(tuple(sorted(e))) for e in E)
def edges(m):return [pairs[i] for i in ones(m)]
def table(M):
    A=[0]
    for row in M:A.extend([a^row for a in A])
    return A
def polar(A,x,y):return (A[x]&y).bit_count()%2
def turn(A,x,y):return x^y if polar(A,x,y) else y
def charge(R):
    q=[0]
    for a in R:q+=[1^s^((x&a).bit_count()%2) for x,s in enumerate(q)]
    return q
def close(A,F):
    L=list(F);s=set(L)
    for i,x in enumerate(L):
        v=A[x]
        for y in L[:i]:
            z=x^y
            if z not in s and (v&y).bit_count()%2:
                L.append(z);s.add(z)
    return s
def gram(A,F):return tuple(sum(polar(A,x,y)<<j for j,y in enumerate(F)) for x in F)
def length(E,n=8):
    D=[[n if i!=j else 0 for j in range(n)] for i in range(n)]
    for a,b in E:D[a][b]=D[b][a]=1
    for k in range(n):
        for i in range(n):
            for j in range(n):D[i][j]=min(D[i][j],D[i][k]+D[k][j])
    return D
def local(R):
    A=table(R)
    return [x for x in range(1,len(A)) if A[x] and all(not (x&~(R[j]|1<<j)) for j in ones(A[x]))]
def extend(A,bank,R,first=()):
    if len(first)==len(R):
        yield first
        return
    k=len(first)
    for x in bank:
        if x not in first and all(polar(A,x,y)==(R[k]>>i&1) for i,y in enumerate(first)):
            yield from extend(A,bank,R,first+(x,))
def same_subframes():
    # Find a largest jointly induced subgraph, maximizing its edges at that size.
    for k in range(8,0,-1):
        tables=[]
        for E in examples:
            graphs={}
            for v in permutations(range(8),k):
                H=frozenset((i,j) for i,j in combinations(range(k),2) if tuple(sorted((v[i],v[j]))) in E)
                graphs.setdefault(H,v)
            tables.append(graphs)
        common=set.intersection(*map(set,tables))
        if common:
            H=min(common,key=lambda h:(-len(h),sorted(h)))
            return H,[d[H] for d in tables]
def shared():
    H,V=same_subframes()
    A=table(rows(cube));S=sorted(close(A,axes(8)))
    start=tuple(1<<i for i in V[0])
    out=[]
    for E,v in zip(examples,V):
        perm=v+tuple(i for i in range(8) if i not in v)
        R=gram(table(rows(E)),[1<<i for i in perm])
        F=next(extend(A,S,R,start))
        out.append([F[perm.index(i)] for i in range(8)])
    return H,start,out
if __name__=='__main__':
    H,start,F=shared()
    print(sorted(H),start)
    for E,f in zip(examples,F):
        print(E,f,local(rows(E)))
