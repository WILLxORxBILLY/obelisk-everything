# caught48.py -- own check of caught/CLAIMS.md
import random
from itertools import combinations
random.seed(3)
def rows(n):
    P={p:i for i,p in enumerate(combinations(range(n),2))}
    R=[[0]*(1<<n) for _ in range(1<<n)]
    for a in range(1<<n):
        for b in range(1<<n):
            e=0
            for i,j in P:
                if ((a>>i&1)&(b>>j&1))^((a>>j&1)&(b>>i&1)): e|=1<<P[i,j]
            R[a][b]=e
    return R
def fits(rs):                       # system over two: every row = 1. returns (can it be?, rank)
    B=[]
    for r in rs:
        v=r<<1|1
        for b in B: v=min(v,v^b)
        if v==1: return False,len(B)
        if v: B.append(v); B.sort(reverse=True)
    return True,len(B)
R4=rows(4)
path=[[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]
C=[[sum(path[i][j] for i in range(4) if p>>i&1 for j in range(4) if q>>j&1)&1 for q in range(16)] for p in range(16)]
# 1. things of depth just d, each with the same chance (four in a row, both orders): acts behind one, how many had to agree
D=10; upto=[[1 if m in (1,2,4,8) else 0 for m in range(16)]]; just=[upto[0][:]]
for d in range(D):
    c=upto[-1]; n=[(1 if r in (1,2,4,8) else 0)+sum(c[p]*c[p^r] for p in range(16) if C[p][p^r]) for r in range(16)]; just.append([a-b for a,b in zip(n,c)]); upto.append(n)
pool={}
def mk(*k): return pool.setdefault(k,k)
def pick(w): 
    t=sum(w); r=random.randrange(t)
    for i,x in enumerate(w):
        if r<x: return i
        r-=x
def lot(d,m):                       # a thing of depth just d and meaning m
    if d==0: return mk(m)
    while True:
        o=[(a,b) for a in range(16) for b in [a^m] if C[a][b]]
        w=[]; k=[]
        for a,b in o:
            w+= [just[d-1][a]*just[d-1][b], just[d-1][a]*(upto[d-2][b] if d>1 else 0), (upto[d-2][a] if d>1 else 0)*just[d-1][b]]; k+=[(a,b,0),(a,b,1),(a,b,2)]
        a,b,c=k[pick(w)]
        low=lambda m:lot(pick([just[e][m] for e in range(d-1)]),m)
        return mk(lot(d-1,a) if c!=2 else low(a), lot(d-1,b) if c!=1 else low(b))
def mean(t,M={}):
    if t not in M: M[t]=t[0] if len(t)==1 else mean(t[0])^mean(t[1])
    return M[t]
def acts(t):
    S=set(); todo=[t]
    while todo:
        a=todo.pop()
        if len(a)==2 and a not in S: S.add(a); todo+=a
    return S
print('1. four in a row, both orders, things of depth just d, each with the same chance: acts behind one; of these had to agree')
for d,k in ((4,300),(6,200),(8,80),(10,30)):
    s=[]
    for _ in range(k):
        A=acts(lot(d,pick(just[d]))); ok,r=fits([R4[mean(u)][mean(v)] for u,v in A]); assert ok; s.append((len(A),len(A)-r))
    print('   depth',d,':',round(sum(a for a,_ in s)/k,1),';',round(sum(b for _,b in s)/k,1))
# 2. runs of 12 acts by some other rule; caught by the whole record, and by some one thing in it
def run(ready,K,meaning,n=4):
    T=[(1<<i,frozenset()) for i in range(n)]; done=set(); rs=[]; whole=one=True; out=[]
    for k in range(K):
        L=[(i,j) for i in range(len(T)) for j in range(len(T)) if i!=j and (i,j) not in done and ready(T[i][0],T[j][0])]
        if not L: break
        i,j=random.choice(L); done.add((i,j)); rs.append(R4[T[i][0]][T[j][0]])
        T.append((T[i][0]^T[j][0],T[i][1]|T[j][1]|{k}))
        whole=whole and fits(rs)[0]; one=one and fits([rs[a] for a in T[-1][1]])[0]; out.append((whole,one))
    return out
def tab():
    while True:
        b=[[0]*4 for _ in range(4)]
        for i,j in combinations(range(4),2): b[i][j]=b[j][i]=random.randint(0,1)
        if any(map(any,b)): return [[sum(b[i][j] for i in range(4) if p>>i&1 for j in range(4) if q>>j&1)&1 for q in range(16)] for p in range(16)]
print('2. four start items, 4000 runs each; in 100: still like some Obelisk after 4, 8, 12 acts, asked of the whole record | asked of each thing by itself')
def show(name,mkrule):
    w=[0]*12; o=[0]*12; N=4000
    for _ in range(N):
        for k,(a,b) in enumerate(run(mkrule(),12,None)): w[k]+=a; o[k]+=b
    print('  ',name,':',[round(100*w[k]/N,1) for k in (3,7,11)],'|',[round(100*o[k]/N,1) for k in (3,7,11)])
show('any two different things',lambda:(lambda a,b:True))
show('any two that mean something, and not the same',lambda:(lambda a,b:a and b and a!=b))
def two():
    x,y=tab(),tab(); return lambda a,b:x[a][b] or y[a][b]
show('comparing adds up, with two bits for an answer (other: not both 0)',two)
def half():
    x=tab(); return lambda a,b:x[a][b] and a<b
show('Obelisk, but u acts on v only if its meaning stands first',half)
# 3. in a world with two bits: one thing with x y, x z, x [y,z] behind it
x,y,z=1,2,4
b1=lambda a,b:((a&1)*(b>>1&1)+(a>>1&1)*(b&1)+(a>>1&1)*(b>>2&1)+(a>>2&1)*(b>>1&1))&1
b2=lambda a,b:((a&1)*(b>>2&1)+(a>>2&1)*(b&1))&1
oth=lambda a,b:b1(a,b) or b2(a,b)
X,Y,Z='x','y','z'; val={X:1,Y:2,Z:4}
m=lambda t:val[t] if isinstance(t,str) else m(t[0])^m(t[1])
A,Bq,Cq=(X,Y),(X,Z),(X,(Y,Z)); base=[X,Y,Z,(Y,Z),A,Bq,Cq]
found=None
L=base+[(p,q) for p in base for q in base if oth(m(p),m(q))]
def has(t,s): return t==s or (not isinstance(t,str) and (has(t[0],s) or has(t[1],s)))
for p in L:
    for q in L:
        t=(p,q)
        if oth(m(p),m(q)) and all(has(t,s) for s in (A,Bq,Cq)) and (found is None or len(str(t))<len(str(found))): found=t
print('3. two bits: one thing with all three behind it:',found)
