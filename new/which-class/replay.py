# exact counts, one x and one y (1, 2, 3 = x, y, x+y), and two linked pairs in a row (meanings 1..15)
from fractions import Fraction as Fr
from itertools import product
def frame(G):
    m=len(G); return lambda p,q: sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
pair=([[0,1],[1,0]],[1,2]); row=([[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]],[1,2,4,8])
# the joint count: how many things of each depth, size and meaning
def joint(G,start,D):
    B=frame(G); c={}
    for s in start: c[(0,1,s)]=c.get((0,1,s),0)+1
    for d in range(1,D+1):
        old=[(k,n) for k,n in c.items()]; new={}
        for (d1,s1,m1),n1 in old:
            for (d2,s2,m2),n2 in old:
                if max(d1,d2)==d-1 and B(m1,m2): k=(d,s1+s2,m1^m2); new[k]=new.get(k,0)+n1*n2
        c.update(new)
    return c
for name,(G,st),D in (('one x and one y',pair,5),('four in a row',row,3)):
    c=joint(G,st,D); wt=lambda m:bin(m).count('1')&1
    assert all(s%2==wt(m) for d,s,m in c)
    print(name,'| size odd or even tells if the meaning is a sum of an odd or an even number of start items: in all',sum(c.values()),'things up to depth',D)
    for d in range(D+1): print('   depth',d,'| things',sum(n for k,n in c.items() if k[0]==d),'| meanings that occur:',sorted({m for dd,s,m in c if dd==d}))
    for s in range(1,7): print('   size',s,'| meanings that occur:',sorted({m for dd,ss,m in c if ss==s}) if s<=D+1 else 'not complete here')
# up to which round are "depth at most d" and "size at most d + 1" the same things?
c=joint(*pair,5)
for d in range(0,5):
    a={k:n for k,n in c.items() if k[0]<=d}; b={k:n for k,n in c.items() if k[1]<=d+1}; f=lambda z:Fr(sum(n for k,n in z.items() if k[2]==3),sum(z.values()))
    print(f'one x and one y | depth at most {d}: {sum(a.values())} things, share of x+y {f(a)} | size at most {d+1}: {sum(b.values())} things, share {f(b)} | the same things: {a==b}')
# go by size, or go by depth: both can be found wrong, both give all of it. The share at the ends of the classes:
def by_size(G,start,N):
    B=frame(G); M=1<<len(G); A=[[0]*M for _ in range(N+1)]
    for s in start: A[1][s]+=1
    P=[(p,q) for p in range(M) for q in range(M) if B(p,q)]
    for n in range(2,N+1):
        for p,q in P: A[n][p^q]+=sum(A[i][p]*A[n-i][q] for i in range(1,n))
    run=[0]*M; out=[]
    for n in range(1,N+1): run=[a+b for a,b in zip(run,A[n])]; out.append(run[:])
    return out
def by_depth(G,start,D):
    B=frame(G); M=1<<len(G); st=[start.count(r) for r in range(M)]; c=st[:]; out=[c]
    for _ in range(D): c=[st[r]+sum(c[p]*c[p^r] for p in range(M) if B(p,p^r)) for r in range(M)]; out.append(c)
    return out
for name,(G,st),even in (('one x and one y',pair,1/3),('four in a row',row,.4)):
    sh=lambda c:float(Fr(sum(n for m,n in enumerate(c) if bin(m).count('1')%2==0),sum(c)))
    print(name,'| share of the meanings that are a sum of an even number of start items; all alike would be',round(even,4)); print('   going by size, sizes 35 to 40:',[round(sh(c),4) for c in by_size(G,st,40)[34:]]); print('   going by depth, depths 5 to 10:',[round(sh(c),4) for c in by_depth(G,st,10)[5:]])
# can one who reads how it was made tell? "Is one of my two makers a start item?", one x and one y, each thing once
G,st=pair; B=frame(G)
d=by_depth(G,st,7)
for D in (3,4,5,6,7):
    thin=sum(2*n for s in st for m,n in enumerate(d[D-1]) if B(s,m))-sum(1 for s in st for t in st if B(s,t)); print('counted by depth, up to',D,'| one in',round(sum(d[D])/thin),'has a start item as a maker')
A=by_size(G,st,61); new=lambda n:[a-b for a,b in zip(A[n-1],A[n-2] if n>1 else [0]*4)]
for n in (10,11,30,31,60,61): print('counted by size, up to',n,'|',round(100*(sum(2*k for s in st for m,k in enumerate(A[n-2]) if B(s,m))-2)/sum(A[n-1]),1),'in 100 have')
