"""Recompute the genuine F18 trajectories in an ambient bank and the coefficient tests independently."""
from itertools import combinations,permutations,product
from collections import Counter,deque
from pathlib import Path
import json
assert __debug__
def bit(x,i):return (x>>i)&1
def units(n):return tuple(1<<i for i in range(n))
def pairs(n):return list(combinations(range(n),2))
def directed(n):return list(permutations(range(n),2))
def vec(X,u):
    z=0
    for i,x in enumerate(X):
        if bit(u,i):z^=x
    return z
def B(G,x,y):return (vec(G,x)&y).bit_count()%2
def gram(G,X):return tuple(sum(B(G,x,y)<<i for i,y in enumerate(X)) for x in X)
def update(X,i,j):return X[:j]+(X[i]^X[j],)+X[j+1:]
def wedge(n,x,y):return sum((bit(x,i)*bit(y,j)^bit(x,j)*bit(y,i))<<k for k,(i,j) in enumerate(pairs(n)))
def matrix(n,c):
    r=[0]*n
    for k,(i,j) in enumerate(pairs(n)):
        if bit(c,k):r[i]|=1<<j;r[j]|=1<<i
    return tuple(r)
def code(G):return sum(bit(G[i],j)<<k for k,(i,j) in enumerate(pairs(len(G))))
def extend(D,x):
    while x:
        i=x.bit_length()-1
        if i not in D:
            D[i]=x;return True
        x^=D[i]
    return False
def rank(S):
    D={}
    for x in S:extend(D,x)
    return len(D)
def tour(order):
    n=len(order)
    if n==2:return [(order[1],order[0]),(order[0],order[1])]
    w=[]
    for i,h in enumerate(order):
        j=order[(i+1)%n]
        w.extend((h,order[(i+k)%n])for k in range(2,n-1))
        w.extend([(j,h),(h,j)])
    assert sorted(w)==sorted(directed(n)) if sorted(order)==list(range(n)) else sorted(w)==sorted(permutations(order,2))
    return w
def shield(n):
    def loop(roles):
        s=tour(roles)
        return s+s[::-1]
    swap=[(0,1),(1,0),(0,1)]
    return loop([1]+list(range(2,n)))+swap+loop([0]+list(range(2,n)))+swap
def embed(n,c):
    # Realize the star and an arbitrary satellite block with n-1 hyperbolic pairs.
    A=matrix(n-1,c);G=tuple(1<<(i^1) for i in range(2*n-2))
    X=[1,2]
    for i in range(1,n-1):
        x=2|bit(A[0],i)|(1<<(2*i))
        for j in range(1,i):
            if bit(A[i],j)^bit(A[0],i)^bit(A[0],j):x|=1<<(2*j+1)
        X.append(x)
    assert rank(X)==n and gram(G,X)==((1<<n)-2,)+tuple(1+2*r for r in A)
    return G,tuple(X)
G=(2,5,10,4)
X=(1,2,4);Y=(3,2,4)
M,N=gram(G,X),gram(G,Y)
S=tour([1,0,2])
E=(22,41,73,134,97,146,148,104)
I=units(8);U=(14,13,11,7,16,32,64,128)
prep=[(0,1),(1,3),(4,6)]
def run(G,X,Y,W,local=(),active=True,full=False):
    n=len(X);F=units(n);a=gram(G,X);b=gram(G,Y)
    rows=[];D={};events=[];left=set();right=set()
    for i,j in W:
        p=B(G,X[i],X[j]);q=B(G,Y[i],Y[j])
        assert p==q and (p or not active)
        assert B(a,F[i],F[j])==p and B(b,F[i],F[j])==q
        mask=wedge(n,F[i],F[j]);rows.append(mask);extend(D,mask)
        if n==3:
            A=gram(G,X);C=gram(G,Y)
            assert A!=C and rank(X)==rank(Y)==3
            left.add((A,i,j));right.add((C,i,j))
        for k in local:
            assert X[k]==Y[k]
            if k in (i,j):assert (X[i],X[j])==(Y[i],Y[j])
        if full:events.append(dict(action=[i,j],signal=p,X=X,Y=Y,F=F,A=gram(G,X),B=gram(G,Y),wedge=mask,rank=len(D)))
        if p:X=update(X,i,j);Y=update(Y,i,j);F=update(F,i,j)
    if full:events.append(dict(X=X,Y=Y,F=F,A=gram(G,X),B=gram(G,Y),rank=len(D)))
    return X,Y,F,rows,left,right,events
def edges(A,i,j):return gram(A,update(units(len(A)),i,j))
def all_states():
    Q=[M];T=set()
    for a in Q:
        for i,j in directed(3):
            if not bit(a[i],j):continue
            T.add((a,i,j))
            z=edges(a,i,j)
            if z not in Q:Q.append(z)
    assert len(Q)==4 and len(T)==18
    def solve(a,b,F,L,R,T):
        if not R:return L if F==units(3) else None
        for u,i,j in sorted(R):
            if u==a and (b,i,j)in T:
                y=solve(edges(a,i,j),edges(b,i,j),update(F,i,j),L+[(i,j)],R-{(a,i,j)},T-{(b,i,j)})
                if y:return y
    L=solve(M,N,units(3),[],T,T)
    assert run(G,X,Y,L)[4:6]==(T,T)
    return L
def shortest(local):
    # BFS for all six actions, full grade return and equality of the indicated local records.
    queue=deque([(X,Y,0,[])]);seen=set()
    while queue:
        A,C,H,L=queue.popleft()
        if A==X and C==Y and H==63:return L
        if (A,C,H)in seen:continue
        seen.add((A,C,H))
        for k,(i,j) in enumerate(directed(3)):
            if not (B(G,A[i],A[j]) and B(G,C[i],C[j])):continue
            if local in (i,j) and (A[i],A[j])!=(C[i],C[j]):continue
            queue.append((update(A,i,j),update(C,i,j),H|1<<k,L+[(i,j)]))
    return None
def eu():
    # All paths of length below 3. The goal is one named hub positive to all other inputs in both.
    Q=[(I,U)]
    for d in range(3):
        nxt=[]
        for x,y in Q:
            assert not any((a&b).bit_count()==7 for a,b in zip(gram(E,x),gram(E,y)))
            for i,j in directed(8):
                if B(E,x[i],x[j]) and B(E,y[i],y[j]):nxt.append((update(x,i,j),update(y,i,j)))
        Q=nxt
    a,b,*_=run(E,I,U,prep)
    assert gram(E,a)[6]==gram(E,b)[6]==191
    L=tour([6,0,1,2,3,4,5,7])
    assert run(E,a,b,L*7)[:2]==(a,b)
    assert run(E,I,U,prep+L*7+prep[::-1])[:2]==(I,U)
    return prep+L
def examples():
    L=all_states()
    assert [len(shortest(w)or []) for w in (None,1,2)]==[10,12,10]
    assert shortest(0) is None
    return dict(Six=(G,X,Y,S*4,[]),Every=(G,X,Y,L,[]),Local=(G,X,Y,shortest(1),[1]),
                Short=(G,X,Y,shortest(2),[2]),Banks=(E,I,U,eu(),[]))
def sweep_tests():
    # Universal blindness for independent star entries. Test all up to n=6 and large examples.
    for n in range(3,11):
        d=(n-1)*(n-2)//2; W=tour(list(range(n)))
        H=shield(n);F=units(n);D={};actor=F[0]
        for i,j in W:
            assert F[i]^F[j]==actor or actor in (F[i],F[j])
            extend(D,wedge(n,F[i],F[j]));F=update(F,i,j)
        assert len(D)==n-1
        count=0
        for c in (range(1<<d) if n<=6 else [0,1,(1<<d)-1]):
            g,x=embed(n,c);count+=1
            assert all(B(g,x[0],z) for z in x[1:])
        g,x=embed(n,0)
        # Reorder slots so x[0] holds a satellite and x[1] holds the hub.
        x=(x[1],x[0])+x[2:];y=update(x,1,0)
        assert set(H)==set(directed(n))
        assert run(g,x,y,H,range(2,n))[:2]==(x,y)
        w=tour([1,0]+list(range(2,n)))
        r=(n-1)*(2 if n%2 else 1)
        assert run(g,x,y,w*r)[:2]==(x,y)
        assert rank(run(g,x,y,w)[3])==n-1
        print('Star',n,'names',len(w),'contacts',n-1,'independent',d,'unread',count,'embeddings',len(H),'local checks')
def main():
    sweep_tests()
    data={}
    for name,(g,x,y,L,local) in examples().items():
        a,b,F,R,_,_,events=run(g,x,y,L,local,full=True)
        if name!='Banks':assert (x,y)==(a,b) and set(L)==set(directed(3))
        assert rank(R)==(9 if name=='Banks' else 2)
        data[name]=dict(local=local,events=events)
        print(name,'hits',len(L),'rank',rank(R),'return',x==a and y==b)
    Path('evidence/paths.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
