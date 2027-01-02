from itertools import permutations,combinations
from collections import Counter
def rank(G):
 d={}
 for x in G:
    while x:
        r=x.bit_length()-1
        if r not in d:d[r]=x;break
        x^=d[r]
 return len(d)
def hit(M,a,b):
 assert M[a]>>b&1
 N=list(M);N[b]^=M[a]
 for k in range(len(M)):N[k]^=((M[a]>>k)&1)<<b
 return tuple(N)
def rows(n,c):
 M=[0]*n
 for k,(i,j) in enumerate(combinations(range(n),2)):
    if c>>k&1:M[i]^=1<<j;M[j]^=1<<i
 return tuple(M)
def perm(M,p):
 return tuple(sum((M[i]>>j&1)<<k for k,j in enumerate(p))for i in p)
def edges(M):return sum(x.bit_count()for x in M)//2
from pathlib import Path
import json
assert __debug__
E=tuple(1<<i for i in range(8))
U=(14,13,11,7,16,32,64,128)
BANK=(22,41,73,134,97,146,148,104)
FIVE=(26,5,2,1,1)
SIX=(52,12,3,2,1,1)
PREP={'E':(E,[(0,1),(1,2),(4,1)],(4,3,1,7,2,0)),
      'U':(U,[(0,1),(0,2),(1,5),(3,4)],(3,5,1,7,4,2))}
def save(k,d):Path('evidence/'+k+'.json').write_text(json.dumps(d,sort_keys=True,separators=(',',':'))+'\n')
def B(a,b):return sum((a>>i&1)*(v&b).bit_count()for i,v in enumerate(BANK))%2
def gram(X):return tuple(sum(B(x,y)<<j for j,y in enumerate(X))for x in X)
def turn(X,i,j):
 assert B(X[i],X[j])
 return tuple(x^X[i]if k==j else x for k,x in enumerate(X))
def prepare(chart):
 X,path,slots=PREP[chart]
 for a,b in path:X=turn(X,a,b)
 X=tuple(X[i]for i in slots)
 assert rank(X)==6 and gram(X)==SIX
 return X
def policy(M,s):
    d=[v.bit_count() for v in M]
    def parity(a,b):return sum((M[i]>>j)&1 for i,j in permutations(range(6),2) if d[i]==a and d[j]==b)%2
    L,R=parity(3,2),parity(3,4)
    ui={(2,3):1^R,(4,2):1^L^R,(3,4):1^L}
    return [(i,j)for i,j in permutations(range(6),2) if M[i]>>j&1 and ui.get((d[i],d[j])[::s],0)],(L,R)
def step(M,s):
    actions,flags=policy(M,s)
    assert len(actions)==1
    return actions[0]
def census(n):
    P=list(permutations(range(n)))
    rep={};aut={};fixed={};allowed={};hist=Counter();examples={}
    for c in range(1<<(n*(n-1)//2)):
        M=rows(n,c)
        if M in rep:continue
        aut[M]=[]
        for p in P:
            N=perm(M,p);rep[N]=M
            if N==M:aut[M].append(p)
        fixed[M]=[i for i in range(n)if all(g[i]==i for g in aut[M])]
    for M in aut:
        allowed[M]=[]
        for i,j in permutations(fixed[M],2):
            if M[i]>>j&1:
                N=rep[hit(M,i,j)]
                if N!=M and len(aut[M])==len(aut[N]):allowed[M].append((i,j,N))
        cnt=len({N for i,j,N in allowed[M]})
        hist[cnt]+=1
    for M,A in allowed.items():
        for i,j,N in A:assert any(v==M for _,_,v in allowed[N])
    if n in [5,6]:
        root=FIVE if n==5 else SIX
        states=[root,hit(root,0,1)]if n==5 else [root,hit(root,0,2),hit(root,2,0)]
        D=set(rep[M]for M in states);assert len(D)==len(states)
        for M in states:
            l=rep[M]
            legal=[(i,j,edges(N))for i,j,N in allowed[l]if N in D]
            examples[edges(M)]=dict(representative=l,automorphisms=len(aut[l]),available=legal)
            assert {e for a,b,e in legal}=={edges(x)for x in D-{l}}
    assert len(rep)==1<<(n*(n-1)//2)
    print('Size',n,'tables',len(rep),'shapes',len(aut),'counts by number of distinct exits',sorted(hist.items()))
    return dict(shapes=len(aut),dist=hist,cases=examples)
def paths():
    traces={};checks=0
    for c in PREP:
        X=prepare(c);T={}
        for s in [1,-1]:
            stages=[];Y=X
            for t in range(6):
                M=gram(Y);a,b=step(M,s);N=hit(M,a,b)
                assert edges(N)==5+(edges(M)-5+s)%3
                stages.append(dict(X=Y,M=M,action=(a,b),count=edges(M),flags=policy(M,s)[1]))
                Y=turn(Y,a,b)
                assert gram(Y)==N and turn(Y,*step(N,-s))==stages[-1]['X']
                for p in permutations(range(6)):
                    r=perm(M,p)
                    assert step(r,s)==(p.index(a),p.index(b))
                    assert hit(r,*step(r,s))==perm(N,p)
                    checks+=1
            assert X==Y and len({v['X']for v in stages})==6
            T[s]=stages
        traces[c]=T
        print(c,X,'visible cycles',[v['count']for v in T[1]],[v['count']for v in T[-1]])
    print('Simultaneous reindexing checks',checks)
    return traces
if __name__=='__main__':
    save('dynamics',dict(census=[census(n)for n in range(1,7)],paths=paths()))
