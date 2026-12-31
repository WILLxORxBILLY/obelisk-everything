"""Scalar comparison sensor and direct adjacent turns on a six-site full path."""
from itertools import permutations
from heapq import heapify,heappop,heappush
from prices import write
import json
def optimize(c):
    n=len(c)+1
    p=list(permutations(range(n)))
    index={s:i for i,s in enumerate(p)}
    adj=[[index[s[:j]+(s[j+1],s[j])+s[j+2:]] for j in range(n-1)] for s in p]
    D={};step={}
    full=(1<<n)-1
    total=0
    for known in range(full,0,-2):
        valid=[i for i,s in enumerate(p) if 1<<s[0]&known]
        for y in range(full+1):
            if y&~known:continue
            d={};r={};q=[]
            if known==full:
                for i in valid:
                    s=p[i]
                    if all((y>>t&1)==(y>>j&1) for j,t in enumerate(s)):
                        d[i]=0;r[i]=-1
                        q.append((0,i))
            else:
                for i in valid:
                    f=1<<p[i][1]
                    if f&known:continue
                    j=adj[i][0]
                    d[i]=c[0]+max(D[known|f,y][j],D[known|f,y|f][j])
                    r[i]=0
                    q.append((d[i],i))
            heapify(q)
            while q:
                v,i=heappop(q)
                if d[i]<v:continue
                for a,j in enumerate(adj[i]):
                    if not (1<<p[j][0])&known:continue
                    u=v+c[a]
                    if j not in d or u<d[j]:
                        d[j]=u
                        r[j]=a
                        heappush(q,(u,j))
            # Certify by local inequalities on every valid state and every letter.
            assert len(d)==len(valid)
            for i in valid:
                choices=[]
                for a,j in enumerate(adj[i]):
                    b=1<<p[j][0]
                    h=d[j] if b&known else max(D[known|b,y][j],D[known|b,y|b][j])
                    choices.append(c[a]+h)
                assert d[i]<=min(choices)
                if r[i]!=-1:assert d[i]==choices[r[i]]
                else:assert d[i]==0 and known==full
            total+=len(valid)
            D[known,y]=d;step[known,y]=r
    rows=[]
    for y in range(full+1):
        m=1;v=y&1;i=0;w=[];samples=[0]
        while (a:=step[m,v][i])!=-1:
            w.append(a);i=adj[i][a]
            f=1<<p[i][0]
            if not m&f:samples.append(len(w))
            m|=f;v=m&y
        rows.append((w,samples))
    bound=max(D[1,0][0],D[1,1][0])
    assert bound==max(sum(c[a] for a in w) for w,_ in rows)
    return bound,rows,total

def hit(x,z,n):
    return sum((x>>j&1)*(z>>(j^1)&1) for j in range(n))%2
def check(c):
    n=len(c)+1
    actors=[1,2,5,8,20,32][:n]
    for i,x in enumerate(actors):
        for j,z in enumerate(actors):
            assert hit(x,z,n)==(abs(i-j)==1)
    value,rows,num=optimize(c)
    C=sum((n-1-j)*v for j,v in enumerate(c))
    if max(c)==min(c):assert value==C+c[0]*(n*n//4)
    records=[];seen=set()
    for x in range(1<<n):
        init=0;y=0
        for k,a in enumerate(actors):
            init^=a;y|=hit(x,init,n)<<k
        w,samples=rows[y]
        z=x;outputs=[hit(x,1,n)];miss=0
        for j in w:
            a=actors[j+1]
            t=hit(z,a,n)
            miss+=1-t
            z^=t*a
            outputs.append(hit(z,1,n))
        receipt=''.join(str(outputs[t]) for t in samples)
        assert x==z and len(samples)==n and receipt not in seen
        seen.add(receipt)
        records.append(dict(x=x,word=''.join('abcde'[j] for j in w),samples=samples,
                          receipt=receipt,price=sum(c[j] for j in w),silent=miss))
    print('Exact path',actors,'prices',c, 'diagnosis',C,'restored',2*C,value,'states',num)
    return dict(actors=actors[1:],prices=c,states=num,diagnosis=C,restoredFixed=2*C,restoredAdaptive=value,rows=records)
if __name__=='__main__':
    res=[check(s) for s in ([2,3,5],[1,1,1,1,1],[2,3,5,7,11])]
    write('six.json',json.dumps(res,indent=2)+'\n')
