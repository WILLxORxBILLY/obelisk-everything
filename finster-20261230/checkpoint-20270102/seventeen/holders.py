"""n cells, S all that is sure (greatest silent set).  Cell 0 has three ways (1, 2, 3).  A group A of the other cells holds way p if p + (something of A) is in S.
Test: what A holds = the ways silent to all that the rest B holds.  And how small can a group be that holds all three ways?"""
import random,itertools,collections,numpy as np
rnd=random.Random(11); pc=lambda x:bin(x).count('1')
def om(a,b,n):
    m=sum(1<<2*i for i in range(n)); return pc((a&(b>>1)&m)^((a>>1)&b&m))&1
def span(g):
    S=[0]
    for x in g: S+= [s^x for s in S]
    return S
def rand(n):
    g=[1<<2*i for i in range(n)]
    for _ in range(6*n):
        a=rnd.randrange(1,4**n); g=[x^a if om(a,x,n) else x for x in g]
    return g
def net(n,E):
    N=[[] for _ in range(n)]
    for a,b in E: N[a].append(b); N[b].append(a)
    return [1<<2*i|sum(2<<2*j for j in N[i]) for i in range(n)]
def parts(S,n):
    a=np.array(S,dtype=np.int64); sup=np.zeros(len(a),dtype=np.int64)
    for i in range(1,n): sup|=((a>>2*i&3)!=0).astype(np.int64)<<(i-1)
    return a&3,sup
def smallest(S,n):
    p,s=parts(S,n); c=np.array([pc(int(x)) for x in s]); M=[sorted({int(x) for x in s[(p==k)]},key=pc)[:3000] for k in (1,2,3)]; best=99
    for A,B in itertools.combinations(M,2):
        for x in A:
            if pc(x)>=best: break
            for y in B:
                if pc(y)>=best: break
                best=min(best,pc(x|y))
    return best if best<99 else None
T=collections.Counter()
for n in (4,5,6,7,8):
    for _ in range(30):
        S=span(rand(n)); p,s=parts(S,n); full=(1<<(n-1))-1
        H=lambda A:set(p[(s&~A&full)==0].tolist())
        sure=bool(((s==0)&(p>0)).any())
        for A in range(full+1):
            a,b=H(A),H(full^A); ok=a=={x for x in range(4) if all(om(x,y,1)==0 for y in b)}
            if not sure: T['no sure way: A and the rest hold %s, rule holds %s'%('all and none' if {len(a),len(b)}=={1,4} else 'the same one way' if a==b and len(a)==2 else 'other',ok)]+=1
            else: T['cell has a sure way: each side holds just that one %s'%(a==b and len(a)==2)]+=1
[print(k,':',v) for k,v in T.items()]
for n in (5,7,9,11): print('blind world, %d others: smallest group that holds all three ways:'%(n-1),dict(sorted(collections.Counter(smallest(span(rand(n)),n) for _ in range(25)).items(),key=str)))
for n in (5,8,11,13): print('ring, %d others: smallest'%(n-1),smallest(span(net(n,[(i,(i+1)%n) for i in range(n)])),n))
def grid(a,b): return a*b,sorted({tuple(sorted((i*b+j,k))) for i in range(a) for j in range(b) for k in (((i+1)%a)*b+j,i*b+(j+1)%b)})
for a,b in ((3,4),(4,4)): n,E=grid(a,b); print('net %d x %d closed, %d others, 4 neighbours each: smallest'%(a,b,n-1),smallest(span(net(n,E)),n))
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=1j*X@Z; k=np.kron; print('XX YY ZZ = -1:',np.allclose(k(X,X)@k(Y,Y)@k(Z,Z),-np.eye(4)))
