# clock48.py -- own check of class/CLAIMS.md. Exact counts.
from fractions import Fraction as Fr
def frame(G):
    m=len(G); return [[sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1 for q in range(1<<m)] for p in range(1<<m)]
pair=[[0,1],[1,0]]; row=[[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]
def bysize(G,start,n):
    B=frame(G); M=range(len(B)); P=[(p,q) for p in M for q in M if B[p][q]]; A=[[0]*len(B) for _ in range(n+1)]
    for s in start: A[1][s]+=1
    for k in range(2,n+1):
        for p,q in P: A[k][p^q]+=sum(A[i][p]*A[k-i][q] for i in range(1,k))
    return A
def rounds(G,start,d):
    B=frame(G); M=range(len(B)); st=[start.count(m) for m in M]; c=st[:]; out=[c]
    for _ in range(d): c=[st[r]+sum(c[p]*c[p^r] for p in M if B[p][p^r]) for r in M]; out.append(c)
    return out
def shares(A,n,f):
    T=sum(map(sum,A[:n+1])); return round(float(Fr(sum(A[k][m] for k in range(n+1) for m in range(len(A[0])) if f(m)),T)),4)
wt=lambda m:bin(m).count('1')%2==0
print('1. by size, share of the meanings made of an even number of start items. bare pair: limits by hand 3/4 and 1/10')
A=bysize(pair,[1,2],200); print('   bare pair, sizes',{n:shares(A,n,wt) for n in (49,50,99,100,199,200)})
A=bysize(row,[1,2,4,8],120); print('   four in a row, sizes',{n:shares(A,n,wt) for n in (59,60,119,120)},'even would be 0.4')
print('   last size / all:',{n:round(float(Fr(sum(A[n]),sum(map(sum,A[:n+1])))),3) for n in (20,21,60,61,119,120)})
print('2. starts that do not add up independently')
def table(name,G,st,n,kinds=None):
    A=bysize(G,st,n); K=[m for m in range(len(A[0])) if any(A[k][m] for k in range(n+1))]
    for N in (n-1,n):
        T=sum(map(sum,A[:N+1])); s=[round(float(Fr(sum(A[k][m] for k in range(N+1)),T))*len(K),3) for m in K]; print('   ',name,'| start',st,'| up to size',N,'| shares times even, lowest and highest',min(s),max(s),'| kinds of size just',N,':',sum(1 for m in K if A[N][m]),'of',len(K))
table('one pair, x, y, x+y',pair,[1,2,3],60)
table('one pair, x, x, y',pair,[1,1,2],60)
table('row and x1+x2 (three things add up to nothing)',row,[1,2,4,8,3],100)
table('row and x1+x3',row,[1,2,4,8,5],100)
table('row and x1+x4 (x1,x4 silent)',row,[1,2,4,8,9],100)
table('row and x1+x2+x3',row,[1,2,4,8,7],100)
table('row and x1+x2+x3+x4',row,[1,2,4,8,15],100)
print('3. can one thing, by how it was made, tell how those who read are counted? "one of my two makers is a start item"')
def startmaker_size(G,start,n):
    A=bysize(G,start,n); B=frame(G); c=0; t=0
    for k in range(2,n+1):
        t+=sum(A[k])
        for p in range(len(B)):
            o=sum(1 for s in start if B[p][s]); c+=(1 if k==2 else 2)*A[k-1][p]*o
    return Fr(c,t)
def startmaker_depth(G,start,d):
    R=rounds(G,start,d); B=frame(G); c=R[d-1]; T=sum(R[d])-len(start)
    s0=sum(1 for a in start for b in start if B[a][b]); s=sum(c[p]*sum(1 for x in start if B[p][x]) for p in range(len(B)))
    return Fr(2*s-s0,T)
for name,G,st in (('bare pair',pair,[1,2]),('four in a row',row,[1,2,4,8])):
    print('  ',name,'| counted by size, up to',{n:round(float(startmaker_size(G,st,n)),3) for n in (20,21,60,61)},'| counted by depth, up to',{d:float('%.3g'%float(startmaker_depth(G,st,d))) for d in (3,4,5,6,7,8)})
print('   depth of a thing of size just n, mean (bare pair), counted by size:')
def depth_given_size(n):
    # h[d][k][m] things of size k, meaning m, depth <= d
    B=frame(pair); prev=[[0]*4 for _ in range(n+1)]; prev[1][1]=prev[1][2]=1; H=[prev]
    P=[(p,q) for p in range(4) for q in range(4) if B[p][q]]
    for d in range(1,n):
        cur=[[0]*4 for _ in range(n+1)]; cur[1][1]=cur[1][2]=1
        for k in range(2,n+1):
            for p,q in P: cur[k][p^q]+=sum(prev[i][p]*prev[k-i][q] for i in range(1,k) if prev[i][p])
        H.append(cur); prev=cur
    return {k:round(float(sum(d*(sum(H[d][k])-(sum(H[d-1][k]) if d else 0)) for d in range(n))/Fr(sum(H[-1][k]))),1) for k in (8,16,32,n)}
print('    size: mean depth',depth_given_size(48),'| by depth, things of depth d have mean size',end=' ')
def size_given_depth(D):
    R=rounds(pair,[1,2],D); B=frame(pair); st=[0,1,1,0]; S=[0,1,1,0]; out={} # S[m]: sum of sizes over things of depth<=d
    for d in range(1,D+1):
        c=R[d-1]; S2=[st[r]+sum(S[p]*c[p^r]+c[p]*S[p^r] for p in range(4) if B[p][p^r]) for r in range(4)]
        out[d]=round(float(Fr(sum(S2)-sum(S),sum(R[d])-sum(R[d-1]))),1); S=S2
    return out
print(size_given_depth(9))
print('4. one run in step, four in a row: in each round first all acts that make one meaning (x1). share of x1')
R=rounds(row,[1,2,4,8],9)
for d in range(3,9):
    o,n=R[d],R[d+1]; new=n[1]-o[1]; print('   end of round',d,':',round(o[1]/sum(o),4),'| after the first lot of round',d+1,':',round((o[1]+new)/(sum(o)+new),4),end='')
print('\n   even is 0.1')
