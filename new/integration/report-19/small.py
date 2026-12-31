"""Exact finite decision trees over realizable scalar columns."""
from audit import *
from itertools import product
from math import comb
def masks(r):
    A=list(frames(r));a=axes(r)
    base=list(combinations(a[:-1],3)) if r==5 else [(1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)]
    def val(F,u):return cubic(F,*u)^cubic(a,*u)
    lab={sum(val(F,t)<<i for i,t in enumerate(base)):F for F in A}
    keys=sorted(lab);assert keys==([0,1,2,4,8,15]if r==5 else list(range(32)))
    lookup={tuple(dot(x,j)for x in keys):j for j in range(1,1<<len(base))}
    found={}
    for q in combinations(range(1,1<<(r-1)),3):
        z=tuple(val(lab[k],q)for k in keys)
        if z in lookup:found.setdefault(lookup[z],q)
    return lab,dict(sorted(found.items()))
def griesmer(d):return sum((d+(1<<i)-1)>>i for i in range(4))
def fixed(t):
    m,s=divmod(2*t+1,8)
    return list(range(1,16))*m+{1:[1,2,4,8],3:[1,2,4,8,7,11,13],5:list(range(5,16)),7:list(range(1,15))}[s]
def five():
    lab,m=masks(5);assert len(m)==15
    pairs={};keys=sorted(lab)
    for v in m:
        answer=[dot(v,k)for k in keys]
        target=int(sum(answer)==2)
        subset=tuple(i for i,b in enumerate(answer)if b==target)
        assert len(subset)==2
        pairs[subset]=[v,target]
    assert len(pairs)==15
    params=[]
    for t in range(81):
        xs=fixed(t)
        assert min(sum(dot(v,u)for u in xs)for v in range(1,16))==2*t+1 and len(xs)==griesmer(2*t+1)
        params.append([t,3*t+3,len(xs),(5*(2*t+1)+3)//4])
    def experiment(t,actual,lies):
        lives=[t+1]*6;idx=0
        while sum(v>0 for v in lives)>1:
            active=sorted(range(6),key=lambda k:(-lives[k],k))
            a=active[0]
            b=a^1 if lives[active[2]]>0 else active[-1]
            assert b!=a and idx<3*t+3
            mask,target=pairs[tuple(sorted([a,b]))]
            triple=m[mask]
            given=cubic(lab[keys[actual]],*triple)^cubic(axes(5),*triple)^(idx in lies)
            lives=[max(0,v-(dot(k,mask)!=given)) for v,k in zip(lives,keys)]
            idx+=1
        assert lives[actual]>0
        return idx
    hist=[]
    for t in range(6):
        q=3*t+3
        h=[0]*(q+1)
        for i in range(6):
            for j in range(t+1):
                for lies in combinations(range(q),j):h[experiment(t,i,lies)]+=1
        assert h[-1]>0
        hist.append(h)
    print('Rank five',len(pairs),'pair tests',sum(map(sum,hist)),'synthetic runs, complete budgets 0..5')
    return dict(frames=lab,masks=m,questions=[[a,b,v,u]for (a,b),(v,u)in sorted(pairs.items())],prices=params,hist=hist)
def six():
    lab,m=masks(6)
    code=[1,2,3,4,8,13,16,21,27]
    assert set(code)<=set(m) and min(sum(dot(i,j)for j in code)for i in range(1,32))==3
    def child(S,v,b):return tuple(max(-1,t-(dot(i,v)!=b))for i,t in enumerate(S))
    def normalize(S):
        b=S.index(max(S))
        return tuple(S[i^b]for i in range(32)),b
    def volume(S,k):
        return sum(sum(comb(k,j)for j in range(v+1))for v in S if v>=0)
    table={}
    @lru_cache(None)
    def search(S,k):
        if sum(t>=0 for t in S)<=1:return True
        if not k:return False
        opts=[]
        for v in m:
            A,B=[normalize(child(S,v,b))[0]for b in (0,1)]
            a,b=volume(A,k-1),volume(B,k-1)
            if max(a,b)<=1<<(k-1):opts.append((abs(a-b),v,A,B))
        for _,v,A,B in sorted(opts):
            if search(A,k-1) and search(B,k-1):
                table[S,k]=v
                return True
        return False
    assert search((2,)*32,12)
    nodes=[]
    @lru_cache(None)
    def check(S,k):
        j=len(nodes);nodes.append(None)
        if max(S)<0:nodes[j]=dict(stop=-1)
        elif sum(t>=0 for t in S)==1:
            assert S[0]>=0;nodes[j]=dict(stop=0)
        else:
            v=table[S,k];answers=[]
            for b in (0,1):
                C,u=normalize(child(S,v,b))
                answers.append([check(C,k-1),u])
            nodes[j]=dict(k=k,mask=v,next=answers,state=S)
        return j
    assert check((2,)*32,12)==0
    lengths=[0]*13
    for k,F in sorted(lab.items()):
        for n in range(3):
            for errors in combinations(range(12),n):
                j=pos=offset=0
                while 'stop' not in nodes[j]:
                    a=nodes[j];v=a['mask'];q=m[v]
                    b=cubic(F,*q)^cubic(axes(6),*q)^dot(offset,v)^(pos in errors)
                    j,h=a['next'][b]
                    offset^=h;pos+=1
                assert nodes[j]['stop']==0 and offset==k and pos<=12
                lengths[pos]+=1
    assert lengths[-1]!=0 and sum(lengths)==2528
    print('Rank six',len(m),'available linear masks, tree nodes',len(nodes),'all noise paths',lengths)
    return dict(frames=lab,masks=m,nodes=nodes,hist=lengths,one=code)
if __name__=='__main__':save('small',dict(five=five(),six=six()))
