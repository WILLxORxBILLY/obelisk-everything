"""Site-window compiler for fresh, one-origin two-site prefix draws.
No width bound, lookup table or state-space expansion. Public functions accept
a list of ('D', i), ('F', i) and ('T', i, b) commands on a prepared zero word.
F is a known translation and can always be folded into the tap constants.
"""
from collections import defaultdict
from itertools import combinations, product

def windows(events):
    last = defaultdict(int)
    demands = []
    owner = {}
    for t,row in enumerate(events):
        kind,site,*rest = row
        if not isinstance(site,int) or site<0: raise ValueError('negative site')
        if kind=='T' and rest in ([0],[1]):
            b=rest[0]
            owner[t]=len(demands)
            demands.append(last[site]^b)
            last[site]=b
        elif kind=='F' and not rest:last[site]^=1
        elif kind!='D' or rest:raise ValueError('invalid command')
    tails={}
    edges=[]
    for t in reversed(range(len(events))):
        k,i,*_=events[t]
        if k=='T':tails[i]=owner[t]
        if k=='D':
            u,v=tails.get(i,-1),tails.get(i+1,-1)
            if u>=0:demands[u]^=1
            edges.append((u,v))
    return demands,edges[::-1]

def replay(events,labels):
    word=defaultdict(int)
    draws=iter(labels)
    for k,i,*rest in events:
        if k=='D':
            j=next(draws,None)
            if j not in (0,1,2):return False
            word[i]^=int(j>0)
            word[i+1]^=int(j==2)
        elif k=='F':word[i]^=1
        elif word[i]!=rest[0]:return False
    return not list(draws)

class Classes:
    def __init__(self,vertices):
        self.parent={i:i for i in vertices}
        self.size={i:1 for i in self.parent}
    def __call__(self,i):
        while self.parent[i]!=i:
            self.parent[i]=self.parent[self.parent[i]]
            i=self.parent[i]
        return i
    def join(self,x,y):
        x,y=self(x),self(y)
        if x==y:return False
        if self.size[x]<self.size[y]:x,y=y,x
        self.parent[y]=x;self.size[x]+=self.size[y]
        return True

def tree_walk(adj,start):
    work=[(start,None,None)]
    for i,p,_ in work:
        for j,e in adj[i]:
            if j!=p:work.append((j,i,e))
    return work

def weights(E,ws):
    if ws is None:return [(1,1,1)]*len(E)
    if len(ws)!=len(E) or any(len(w)!=3 or any(type(x)!=int or x<0 for x in w) for w in ws):
        raise ValueError('expected a nonnegative triple per draw')
    return ws

def witness(events,positive=None):
    """Legal witness, or require positive mass when positive tables are supplied."""
    d,E=windows(events)
    W=weights(E,positive)
    # Every endpoint beyond its last tap maps to a common unconstrained vertex -1.
    V=range(-1,len(d))
    d=dict(enumerate(d));d[-1]=0
    A=Classes(V);pairs=defaultdict(list)
    saved={};full=[];chosen=[]
    for i,((u,v),w) in enumerate(zip(E,W)):
        allowed=[j for j,x in enumerate(w) if x]
        if not allowed:return None
        if len(allowed)==3:
            full.append((u,v,i));chosen.append(1)
        else:
            a=allowed[0];chosen.append(a)
            x=[u,-1,v][a];d[x]^=1
            if len(allowed)==2:
                y=[u,-1,v][allowed[1]]
                if A.join(x,y):
                    pairs[x].append((y,i));pairs[y].append((x,i))
                    saved[i]=allowed[1]
    groups=defaultdict(list);r=defaultdict(int)
    for i in V:groups[A(i)].append(i);r[A(i)]^=d[i]
    r[A(-1)]=0
    B=Classes(groups);adj=defaultdict(list);extra={}
    for u,v,i in full:
        x,y=A(u),A(v)
        if B.join(x,y):
            adj[x].append((y,i));adj[y].append((x,i))
        else:extra[x]=i
    parts=defaultdict(list)
    for x in groups:parts[B(x)].append(x)
    for part in parts.values():
        root=next((x for x in part if not r[x]),None)
        if root is None:
            root=next((x for x in part if x in extra),None)
            if root is None:return None
        for x,p,i in tree_walk(adj,root):
            if not r[x]:continue
            if p is None:i=extra[x]
            u,v=E[i]
            chosen[i]=0 if A(u)==x else 2
            d[u if chosen[i]==0 else v]^=1
    for group in groups.values():
        root=group[0]  # -1 comes first when present
        for x,p,i in reversed(tree_walk(pairs,root)):
            if p is not None and d[x]:
                chosen[i]=saved[i];d[x]^=1;d[p]^=1
        assert root==-1 or not d[root]
    assert replay(events,chosen)
    return chosen

def force(events,query):
    """Whole final conjunction versus its complement under all earlier taps."""
    assert all(k=='T' for k,i,b in query)
    yes=witness(events+query) is not None
    no=any(witness(events+[('T',i,1-b)]) is not None for k,i,b in query)
    return ('Neither','Is','Isnt','Both')[yes+2*no]

def determinant(rows):
    pivots={}
    for x in rows:
        while x:
            k=x.bit_length()-1
            if k not in pivots:pivots[k]=x;break
            x^=pivots[k]
        else:return 0
    return 1

def parity(events,ws=None):
    """Unweighted uses only the site-window matrix. Weighted keeps all draw vertices."""
    d,E=windows(events)
    W=weights(E,ws);n=len(d)
    rows=[(1^b)<<i for i,b in enumerate(d)]
    if ws is None:
        for u,v in E:
            col=(1<<u if u>=0 else 0)^(1<<v if v>=0 else 0)
            if u>=0:rows[u]^=col
            if v>=0:rows[v]^=col
    else:
        for j,((u,v),w) in enumerate(zip(E,W),n):
            rows.append((sum(w)&1)<<j)
            for x,a in ((u,w[0]),(v,w[2])):
                if x>=0 and a&1:
                    rows[j]^=1<<x;rows[x]^=1<<j
    return determinant(rows)

def monomers(A,d,k):
    """Weighted matching sum including monomer factors modulo 2**k.
    Matrix A symmetric with diagonal zero. Positional monomer weights d.
    """
    if k<=0:return 0
    A=[list(row) for row in A];d=list(d)
    mod=1<<k;ans=0;mult=1
    if k==1:
        return determinant([sum(((d[i] if i==j else z)&1)<<j for j,z in enumerate(row)) for i,row in enumerate(A)])
    def minor(*delete):
        idx=[i for i in range(len(d)) if i not in delete]
        return [[A[i][j] for j in idx] for i in idx],[d[i] for i in idx]
    def lower(*drop):return monomers(*minor(*drop),k-1)
    def add(i,j,c):
        # j += c*i. Compensate the double unmatched term on edge i,j.
        nonlocal ans
        c%=mod
        if not c:return
        S=[h for h in range(len(d)) if h not in (i,j) and A[i][h]%(mod//2)]
        adjust=0
        if d[i]%(mod//2):
            adjust+=sum(A[i][h]*d[i]*lower(i,j,h) for h in S)
        for h,l in combinations(S,2):
            if (A[i][h]*A[i][l])%(mod//2):
                adjust+=A[i][h]*A[i][l]*lower(i,j,h,l)
        ans=(ans-mult*2*c*adjust)%mod
        for h in range(len(d)):
            if h not in (i,j):A[h][j]=A[j][h]=(A[j][h]+c*A[i][h])%mod
        A[i][j]=A[j][i]=(A[i][j]-c*d[i]**2)%mod
        d[j]=(d[j]+c*d[i])%mod
    while d:
        n=len(d)
        p=next((i for i in range(n) if d[i]&1),None)
        if p is not None:
            inv=pow(d[p],-1,mod)
            for j in range(n):
                if j!=p:add(p,j,-d[j]*inv)
            if n%2:
                mult=mult*d[p]%mod
                A,d=minor(p)
            else:d[p]=0
            continue
        e=next(((i,j) for i,j in combinations(range(n),2) if A[i][j]&1),None)
        if e is None:
            z=d[0]*lower(0) if d[0]%mod else 0
            z+=sum(A[0][j]*lower(0,j) for j in range(1,n) if A[0][j]%mod)
            return (ans+mult*z)%mod
        p,q=e
        inv=pow(A[p][q],-1,mod)
        for j in range(n):
            if j not in e:add(q,j,-A[p][j]*inv)
        if d[p]%mod:ans=(ans+mult*d[p]*lower(p))%mod
        mult=mult*A[p][q]%mod
        A,d=minor(p,q)
    return (ans+mult)%mod

def low(events,k,ws=None):
    """Bottom k bits of the count or nonnegative product mass.
    Sum all repeated selections first. Each extra selection uses one bit.
    """
    if type(k)!=int or k<=0:raise ValueError('positive precision required')
    d,E=windows(events);W=weights(E,ws)
    mod=1<<k;n=len(d);m=len(E)
    incidence=[{x:b%mod for x,b in [(u,w[0]),(v,w[2])] if x>=0 and b%mod} for (u,v),w in zip(E,W)]
    def singleton(used,sites,h):
        row={v:j for j,v in enumerate(x for x in range(n) if x not in sites)}
        idx=[i for i in range(m) if i not in used]
        mon=[1-d[v] for v in row]+[sum(W[i])%mod for i in idx]
        A=[[0]*len(mon) for _ in mon]
        for j,i in enumerate(idx,len(row)):
            for v,b in incidence[i].items():
                if v in row:
                    z=row[v];A[z][j]=A[j][z]=b if d[v] else -b
        return monomers(A,mon,h)
    total=singleton((),(),k)
    active=[i for i,e in enumerate(incidence) if e]
    for size in range(2,min(len(active),2*k-2)+1):
        for used in combinations(active,size):
            for assignment in product(*(incidence[i] for i in used)):
                sites=set(assignment)
                h=k-size+len(sites)
                if h<=0 or any(assignment.count(x)<2 for x in sites):continue
                c=(-2)**(k-h)*(-1)**sum(1-d[x] for x in sites)
                for i,x in zip(used,assignment):c=c*incidence[i][x]%mod
                if c:total=(total+c*singleton(used,sites,h))%mod
    return total%mod
