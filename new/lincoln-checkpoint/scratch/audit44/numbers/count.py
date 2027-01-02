# How many things are there in all? A thing: a start item, or [u, v] with u other to v. [u, v] and [v, u] are two things (decision 2). The number has no end. Read it in binary, from the small end.
import itertools
def bits(n,k): return ''.join(str(n>>i&1) for i in reversed(range(k)))
M=1<<400
# 0. the things themselves, one by one, to four levels: is the count right?
def others(a,b): return a!=b
def level(T): return ['x','y']+[(u,v) for u in T for v in T if others(kind(u),kind(v))]
def kind(t): return 1 if t=='x' else 2 if t=='y' else kind(t[0])^kind(t[1])
T=['x','y']; N=[(1,1,0)]
for t in range(3):
    T=level(T); assert len(set(T))==len(T); N.append(tuple(sum(kind(u)==k for u in T) for k in (1,2,3)))
print('things of kind x, y, both, listed one by one:',N)
# 1. by levels
n=[1,1,0]; froze=[]; L=[n]
for t in range(300):
    a,b,c=n; n=[(1+2*b*c)%M,(1+2*a*c)%M,(2*a*b)%M]; L.append(n)
A,_,C=L[-1]
for t in range(12): froze.append(min(next(i for i in range(400) if (L[t][j]^L[-1][j])>>i&1) if L[t][j]!=L[-1][j] else 400 for j in (0,2)))
print('digits that never change again, after 0, 1, 2, ... levels:',froze)
# 2. by the number of makings in a thing
w=[[1,1,0]]
for k in range(1,420):
    r=[0,0,0]
    for i in range(k):
        u=w[i]; v=w[k-1-i]
        for p in range(3):
            q=(p+1)%3; r[3-p-q]+=u[p]*v[q]+u[q]*v[p]
    w.append(r)
print('number of things with k makings, over 2^k, and what is left over:',[(sum(w[k])>>k,sum(w[k])%2**k) for k in range(8)],'| left over nothing up to 419 makings:',all(v%2**k==0 for k in range(420) for v in w[k]))
s=[sum(w[k][j] for k in range(420))%M for j in range(3)]
print('both ways of counting give the same 400 digits:',s[0]==A and s[2]==C)
print('kind x solves a = 1 + 4 a^3, both = 2 a^2, to 400 digits:',(1+4*A**3-A)%M==0,(C-2*A*A)%M==0)
print('kind x ends in',bits(A,40)); print('all of it ends in',bits(2*A+C,40))
# 3. if [u, v] and [v, u] were one thing
n=[1,1,0]; o=[]
for t in range(16): o.append((n[0]&1,n[2]&1)); a,b,c=n; n=[1+b*c,1+a*c,a*b]
print('one thing for each two: last digit of x and of both, level by level:',o)
# 4. any start of two to four items, any net
bad=tot=0
for m in (2,3,4):
    E=list(itertools.combinations(range(m),2))
    for r in range(1<<len(E)):
        A_=[0]*m
        for i,(a,b) in enumerate(E):
            if r>>i&1: A_[a]|=1<<b; A_[b]|=1<<a
        row=[0]*(1<<m)
        for v in range(1,1<<m): row[v]=row[v&(v-1)]^A_[(v&-v).bit_length()-1]
        f=lambda a,b: bin(row[a]&b).count('1')&1
        st=[1 if bin(v).count('1')==1 else 0 for v in range(1<<m)]; n=st[:]; P=[(a,b) for a in range(1,1<<m) for b in range(1,1<<m) if f(a,b)]; S=[n]
        for t in range(14):
            q=st[:]
            for a,b in P: q[a^b]+=n[a]*n[b]
            n=[v%(1<<64) for v in q]; S.append(n)
        for t in range(13):
            tot+=1; bad+=any((S[t][v]-S[14][v])%(1<<(t+1)) for v in range(1<<m))
print('all starts of two to four items: levels looked at',tot,'| after t levels the last t+1 digits not yet settled:',bad)
