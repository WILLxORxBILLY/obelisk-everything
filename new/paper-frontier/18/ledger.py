"""Independent cyclic time cuts. Slots numbered 0 to N-1, port at 0."""
from sweeps import *
from collections import Counter
def process(N,W):
    pos=list(range(N));seen={0};ends=[]
    for t,i in enumerate(W,1):
        if i>=7:
            j=i-6;pos[j-1],pos[j]=pos[j],pos[j-1]
        seen.add(pos[0])
        if len(seen)==N:ends.append(t);seen={pos[0]}
    return ends
def traffic(N,W,m):
    # Simulate three periods to read ages and residual waiting times in the middle one.
    j=N-m;k=W.count(j+6);s=sum(i>j+6 for i in W)
    a=[None]*m;h=0;dep={};log=[];ev=[]
    for period in range(3):
        for i in W:
            z=i-6-j
            if z<0:continue
            if z:a[z-1],a[z]=a[z],a[z-1];continue
            h+=1
            if a[0]!=None:dep[a[0]]=h
            a[0]=h
            if period==1:
                assert None not in a
                log.append(a[:])
    old=fut=inv=0
    for l,row in enumerate(log):
        t=k+1+l;last=sorted(row);D=[dep[a] for a in row]
        assert all(D[u]<row[v]+k for u in range(m)for v in range(m)if u!=v)
        age=t-last[1];wait=max(D)-t
        J=sum(z<row[0] and dep[z]>D[0] for z in row)
        old+=age-(m-2);fut+=wait-m;inv+=J
        ev.append([age,wait,J,[t-v for v in row],[v-t for v in D]])
    assert k>=2*m-1 and old+k>=inv and fut>=inv
    assert old+fut<=k*(k-2*m+1) and s+inv>=k*(m-1)
    assert k*(4*m-2-k)<=2*(s+k) and 2*(s+k)>=3*(m-1)**2
    return dict(m=m,k=k,S=s,I=inv,old=old,future=fut,ev=ev)
def sweep(n):
    return [6+j for i in range(1,n)for j in range(i,0,-1)]
def model(L):
    G,r,W=table(L);n=L+1;check(G,r,W);P=sweep(n)*3
    assert len(process(n,W))>=3 and len(process(n,P))>=3
    return dict(N=n,W=W,P=P,ends=process(n,W),full=[traffic(n,W,m)for m in range(2,n)],relaxed=[traffic(n,P,m)for m in range(2,n)])
def brute():
    # Reachability of the network with free whole memory at port 0.
    def complete(N,W):
        for i in range(len(W)):
            a=[1<<i for i in range(N)];mem=a[0]
            for j in W[i:]+W[:i]:
                a[j],a[j-1]=a[j-1],a[j]
                mem|=a[0];a[0]=mem
            if any((v|1<<i)!=(1<<N)-1 for i,v in enumerate(a)):return False
        return True
    stats=[]
    for n,cap in [(3,9),(4,11),(5,8)]:
        count=0;first=None
        for length in range(1,cap+1):
            for c in itertools.product(range(1,n),repeat=length):
                if min(c)!=1 or not complete(n,c):continue
                count+=1;first=first or length
                for m in range(2,n):traffic(n,[v+6 for v in c],m)
        stats.append((n,cap,count,first))
    return stats
if __name__=='__main__':
    print('causal words',brute())
    for n in range(3,41):
        for m in range(2,n):
            a=traffic(n,3*sweep(n),m)
            assert a['k']==3*m
    for L in [4,8,12,16,24,32,48,64]:
        v=model(L);print('dimension',L+8,'paid',len(v['W']),'passes',v['ends'])
    print('all cuts checked')
