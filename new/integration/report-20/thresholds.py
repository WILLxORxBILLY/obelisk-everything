"""Full-decision roots by exact comparison, plus constructive Schur-Horn flows."""
from frontier import *
from collections import defaultdict,deque

def enough(delta,m,groups):
    # sum j sqrt(2c delta-(c delta)^2) >= r - m delta
    a=[j*j*t*(2-t) for j,c in groups for t in [delta*c]]
    assert len(a)<=2 and min(a,default=0)>=0
    bound=sum(j for j,c in groups)-m*delta
    if bound<=0 or bound**2<=sum(a):return True
    return len(a)==2 and 4*a[0]*a[1]>=(bound**2-sum(a))**2

def root(m,groups):
    if not groups:return ['0','0']
    l=Q(0);h=min(1/c for _,c in groups)
    assert enough(h,m,groups)
    for _ in range(48):
        mid=(l+h)/2
        if enough(mid,m,groups):h=mid
        else:l=mid
    return list(map(str,(l*(2-l),h*(2-h))))

def flow(A,L,R):
    # share projection diagonal uniformly on all positive states
    n=sum(A);r=sum(R)
    cap=defaultdict(int);f=defaultdict(int)
    for k,v in enumerate(R):
        cap[-1,k]=v*n
        for i,a in enumerate(A):
            if a*k%L==0:cap[k,L+i]=n
    for i,a in enumerate(A):cap[L+i,-2]=a*r
    neighbours=defaultdict(list)
    for x,y in cap:
        neighbours[x].append(y);neighbours[y].append(x)
    while True:
        parent={-1:None};stack=deque([-1])
        while stack:
            x=stack.popleft()
            for y in neighbours[x]:
                if y not in parent and cap[x,y]>f[x,y]:
                    parent[y]=x;stack.append(y)
        if -2 not in parent:break
        cur=-2;path=[]
        while cur!=-1:
            path.append((parent[cur],cur));cur=parent[cur]
        d=min(cap[z]-f[z]for z in path)
        for x,y in path:f[x,y]+=d;f[y,x]-=d
    out=[[f[k,L+i]for i in range(len(A))] for k in range(L)]
    assert all(sum(row)==v*n and all(0<=x<=n and (not x or k*a%L==0) for a,x in zip(A,row))for k,(v,row)in enumerate(zip(R,out)))
    assert [sum(col)for col in zip(*out)]==[a*r for a in A]
    return out

def make():
    t=json.load(open('data/frontier.json'));ans=[];special=[]
    for typ in t['types']:
        A=typ['A'];B=typ['B'];n=sum(A);m=sum(B);L=B[0];tab=[]
        for z in typ['stair']:
            r=z['r'];R=z['uniform']
            assert Q(z['sign'])==Q(r,n+m)
            if R is not None:
                weights=flow(A,L,R)
                groups=[(r,Q(n,r))] if r else []
            else:
                assert z['count']==1 and r==sum(typ['caps'])
                special.append((A,r))
                assert B==[8]
                if A==[1,1,4] and r==4:groups=[(1,Q(2)),(3,Q(4,3))]
                elif A==[1,2,8] and r==8:groups=[(2,Q(3,2)),(6,Q(4,3))]
                else:raise AssertionError()
                weights=None
            low,high=root(m,groups)
            assert Q(low)>=Q(r,m+n)-Q(1,10**12) and Q(high)<Q(1,2)
            tab.append(dict(flow=weights,terms=[(j,str(c))for j,c in groups],lo=low,hi=high))
        assert all(Q(x['hi'])<Q(y['lo'])for x,y in zip(tab,tab[1:]))
        ans.append(tab)
    assert len(special)==2
    return ans

def cmp(row,e):
    return sum(Q(z['hi'])<=e for z in row)-1
if __name__=='__main__':
    ans=make();save('thresholds',ans)
    print('216 uniform diagonal certificates and two forced exceptions with algebraic thresholds')
    t=json.load(open('data/frontier.json'))
    for typ,tab in zip(t['types'],ans):
        if typ['A'] in [[1,1,4],[1,2,2,4,4],[1,2,8]]:
            print(typ['A'],[round(float(Q(z['hi'])),8)for z in tab])
    for e in [Q(1,8),Q(1,4),Q(2,5),Q(7,16),Q(49,100)]:
        cells=t['records'][9]['cells']
        d=64-sum(len(js)*cmp(ans[i],e) for i,js in cells)
        s=64-sum(len(js)*min((sum(t['types'][i]['A']+t['types'][i]['B'])*e).__floor__(),len(ans[i])-1) for i,js in cells)
        assert all(not (Q(z['lo'])<e<Q(z['hi']))for i,js in cells for z in ans[i])
        print('10',e,s,d,'closed',64+127*s,64+127*d)
