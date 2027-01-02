"""Direct test on alternating comparison tables. A mask is a formal sum of labels."""
from collections import Counter,deque,defaultdict
from itertools import combinations,product
from functools import lru_cache
from pathlib import Path
import json
assert __debug__
def save(name,payload):
    Path('evidence/'+name+'.json').write_text(json.dumps(payload,sort_keys=True,separators=(',',':'))+'\n')
def unit(i):return 1<<i
def hit(row,i):return (row>>i)&1
def dot(x,y):return (x&y).bit_count()&1
def row(M,a):
    s=0
    for i,b in enumerate(M):
        if hit(a,i):s^=b
    return s
def gram(M,X):return tuple(sum(dot(row(M,x),y)<<j for j,y in enumerate(X))for x in X)
def matrix(n,code):
    t=[0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if hit(code,k):t[i]|=unit(j);t[j]|=unit(i)
    return tuple(t)
def move(M,i,j):
    assert hit(M[i],j)
    x=[unit(k)for k in range(len(M))]
    x[j]^=x[i]
    return gram(M,x)
def fired(M,w,a,b):
    # Transport an input probe b by the mask a, then take one terminal reading.
    return dot(M[w], b^(a if dot(row(M,a),b) else 0))
def chain(M,N,w):
    # Search in the two spaces of actual rows. Self-adjointness reverses the chosen word.
    queue=deque([(M[w],N[w],[])])
    seen=set()
    while queue:
        l,r,path=queue.popleft()
        if l!=r:
            target=((l^r)&-(l^r)).bit_length()-1
            return [target]+path[::-1]
        if l in seen: continue
        seen.add(l)
        for i in range(len(M)):
            if hit(l,i):
                queue.append((l^M[i],r^N[i],path+[i]))
    return []
def readword(M,w,L):
    x=unit(L[0])
    for j in L[1:]:
        if dot(M[j],x):x^=unit(j)
    return dot(M[w],x)
def graph(M,N,w):
    q=deque([(w,0)]);visited=set()
    while q:
        i,d=q.popleft()
        if i in visited:continue
        visited.add(i)
        if M[i]!=N[i]:return d
        q.extend((j,d+1) for j in range(len(M)) if hit(M[i]&N[i],j))
    return -1
def decode(M,w):
    # Decoder gets the row and calls a one-bit oracle. No raw matrix entries below.
    l=M[w];n=len(M)
    assert l
    r=(l&-l).bit_length()-1
    J=[i for i in range(n) if i!=w]
    H={i:unit(i)^(0 if hit(l,i) else unit(r))for i in J}
    T=[0]*n;T[w]=(1<<n)-1-unit(w)
    for i in J:T[i]=unit(w)
    for i,j in combinations(J,2):
        b=1^fired(M,w,H[i],H[j])
        T[i]|=b<<j;T[j]|=b<<i
    return gram(T,[H[i]if i!=w else unit(w)for i in range(n)])
def analyze(M,N,w):
    L=chain(M,N,w)
    d=graph(M,N,w)
    assert (len(L)-1)==d
    if L:assert readword(M,w,L)!=readword(N,w,L)
    if M[w]!=N[w]:return dict(w=w,cost=0,path=L)
    n=len(M)
    for a in range(1,1<<n):
        if not dot(M[w],a):continue
        k=row(M,a)^row(N,a)
        if not k:continue
        b=k&-k
        assert M!=N and M[w]
        assert fired(M,w,a,b)!=fired(N,w,a,b)
        return dict(w=w,cost=1,path=L,actor=a,probe=b)
    assert M==N or M[w]==0
    return dict(w=w,cost=-1,path=L)
def sweep():
    T=[matrix(4,c)for c in range(64)]
    cnt=Counter();visible=0
    for M in T:
        for w in range(4):
            if M[w]:
                assert decode(M,w)==M
                visible+=1
    for M,N,w in product(T,T,range(4)):
        t=analyze(M,N,w)
        cnt[t['cost'],len(t['path'])-1]+=1
        # Independent direct computation of every one-turn probe row.
        D=M[w]!=N[w]
        one=any((M[w]^(row(M,a)if dot(M[w],a) else 0))!=(N[w]^(row(N,a)if dot(N[w],a) else 0))
                for a in range(16))
        assert (0 if D else 1 if one else -1)==t['cost']
    print('All four-label ordered tables and readers',sum(cnt.values()),'decoder recoveries',visible)
    print('Minimum (fusion allowed, chain only), -1 impossible',sorted(cnt.items()))
    return sorted((k[0],k[1],v)for k,v in cnt.items())
def residents():
    B=(22,41,73,134,97,146,148,104)
    data=[]
    for name,Y in [('E',[1,2,4,8,16,32,64,128]),('U',[14,13,11,7,16,32,64,128])]:
        M=gram(B,Y)
        C=Counter()
        assert sum(t.bit_count() for t in M)==(24 if name=='E' else 40)
        for i,j in product(range(8),repeat=2):
            if not hit(M[i],j):continue
            N=move(M,i,j)
            assert M!=N
            rec=[]
            for w in range(8):
                assert decode(M,w)==M and decode(N,w)==N
                p=analyze(M,N,w)
                C[p['cost'],len(p['path'])-1]+=1
                rec.append(p)
            data.append(dict(name=name,actor=i,target=j,M=M,N=N,readers=rec))
        print('Historical',name,'ordered hits and readers',sum(C.values()),sorted(C.items()))
    return data
def controls():
    A=(2,1)
    assert move(A,0,1)==A
    for x in (1,2,3):
        y=1 if hit(x,1) else 0
        v=x^y
        assert hit(v,1)==hit(x,1)
    M=(2,5,10,4);N=move(M,1,0)
    assert N==(6,5,11,4)
    assert len({row(M,i)for i in range(16)})==len({row(N,i) for i in range(16)})==16
    assert M[1]==N[1] and fired(M,1,1,4)!=fired(N,1,1,4)
    # Same nonzero row in a disconnected component, differing remote edge.
    U=(2,1,8,4);V=(2,1,0,0)
    assert not chain(U,V,0) and fired(U,0,6,8)!=fired(V,0,6,8)
    # Empty peer row cannot detect even a change of table.
    assert analyze((0,0,0),(0,4,2),0)['cost']==-1
    # A sublist of resident labels need not achieve the 50/75 percent bounds.
    assert sum(x!=y for x,y in zip(M,N))==2
    return [dict(M=X,N=Y,readers=[analyze(X,Y,i)for i in range(len(X))])
            for X,Y in [(A,A),(M,N),(U,V),((0,0,0),(0,4,2))]]
if __name__=='__main__':save('audit',dict(four=sweep(),banks=residents(),tests=controls()))

# Search all paid DAG extensions with no grade XOR. Paired wires have two actual formal masks.
def dag(M,N,w,cap):
    def view(u):return dot(M[w],u[0])!=dot(N[w],u[1])
    init=frozenset((unit(i),unit(i))for i in range(len(M)))
    if any(map(view,init)):return 0
    level={init}
    for depth in range(1,cap+1):
        nextset=set()
        for S in level:
            for a,b in product(S,repeat=2):
                bits=[dot(row(g,u),v)for g,u,v in zip((M,N),a,b)]
                for positive in (False,True):
                    z=tuple((u^v)if bit else (0 if positive else v)for u,v,bit in zip(a,b,bits))
                    if z in S or z==(0,0):continue
                    if view(z):return depth
                    if depth<cap:nextset.add(S|{z})
        level=nextset
    return -1
if __name__=='__main__':
    for n in range(3,7):
        M=tuple(sum(1<<j for j in range(n)if abs(i-j)==1)for i in range(n))
        N=tuple((x^(1<<(2*n-3-i))) if i>=n-2 else x for i,x in enumerate(M))
        assert graph(M,N,0)==dag(M,N,0,n-2)==n-2
        print('Shortest no-fusion circuit depth in paid calls along path of',n,'labels:',n-2)
