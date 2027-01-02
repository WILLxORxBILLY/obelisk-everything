"""Audit the moving flags on actual column matrices, with no pass detector in the bound."""
from pathlib import Path
import sys,random,math,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'18'))
from flags import op,table,check,process
def rank(xs):
    d={}
    for x in xs:
        while x:
            v=x.bit_length()
            if v in d:x^=d[v]
            else:d[v]=x;break
    return len(d)
def flags(T,cols,u,p):
    # priority n..1, then the remaining coordinates
    M=len(T);n=len(cols)
    h=M-n-1
    g,=set(range(h,M))-set(cols)
    order=list(range(h))+cols[:p]+[g]+cols[p:]
    labels=list(range(1-h,1))+list(range(1,p+1))+[p+0.5]+list(range(p+1,n+1))
    d={};a=[]
    for v in reversed(T):
        x=sum((((v>>i)&1) if i!=g else (v&u).bit_count()%2)<<k for k,i in enumerate(order))

        while x:
            k=x.bit_length()
            if k not in d:d[k]=x;break
            x^=d[k]
        assert x
        a.append(labels[k-1])
    return a[::-1]
def count(a,h):
    return sum(u<v for j,v in enumerate(a)if j>=h for u in a[:j])
def audit(N,W,j,trace=False):

    h=7+j;M=N+7;m=M-h;n=m-1
    assert n>=2
    T=op(N,W)
    u=sum(((x>>7&1)^(i==7))<<i for i,x in enumerate(T))
    z=T[-1]^(1<<(M-1))
    assert all(x==1<<i ^ (z if u>>i&1 else 0)for i,x in enumerate(T))
    assert u>>7==z>>7==(1<<N)-1
    slots=list(range(-M,-h));born={};dead={};first={}
    for t,r in enumerate(W,1):
        if r<h-1:continue
        if r==h-1:
            a=slots[0]
            if a<0:first[-a]=t
            else:dead[a]=t
            slots[0]=t;born[t]=True
        else:
            i=r-h;slots[i],slots[i+1]=slots[i+1],slots[i]
    assert len(first)==m and min(slots)>0
    cols=[M+h-i for i in sorted(first,key=first.get)[:n]]
    f=[first[M+h-i]for i in cols]
    ends=[slots[i-h] for i in cols]
    pivot=f[-1];assert pivot<min(slots)
    last={s:i+1 for i,s in enumerate(ends)}
    q=p=0;A=[1<<i for i in range(M)]
    slots=list(range(-M,-h))
    I=U=D=B=F=J=0;ev=[];counts=[0]*n
    E={}
    for s,t in dead.items():
        a=sum(x<=s for x in f);cut=a
        assert all(l>=t or x<=s for x,l in zip(f,ends))
        E[s]=dict(cut=cut,need=sum(s<x<t for x in f[cut:]),pre=0,post=0,drop=0,miss=0,stop=t)
    a=flags(A,cols,u,p)
    v0=count(a,h);tot=0
    def profile(s,R):
        d=E[s];ids=cols[d['cut']:]
        out=[sum(((x>>i)&1)<<k for k,i in enumerate(ids))for x in R]
        return rank(out),rank(out+[(1<<len(ids))-1])-(len(ids)>0)
    for t,r in enumerate(W,1):
        typ='head';change=0
        if t in last and last[t]>p:
            p0=p;p=last[t];q+=1
            old=count(a,h);a=flags(A,cols,u,p)
            change=count(a,h)-old;assert abs(change)<=p-p0;J+=change
        start=count(a,h);prev=a
        if r<7:
            R=op(N,[r]);A=[sumxor([A[k]for k in range(M)if row>>k&1]) for row in R]
        else:A[r],A[r+1]=A[r+1],A[r]
        a=flags(A,cols,u,p)
        dv=count(a,h)-start
        if r<h-1:assert not dv
        elif r==h-1:
            B+=dv;typ='cut';assert abs(dv)<=h
            slots[0]=t
        else:
            i=r-h;x,y=slots[i:i+2];typ='flat'
            assert abs(dv)<=1
            if dv>0:
                U+=1;typ='up'
                if x<0 and y<0:
                    I+=1;typ='input'
                if x in last:
                    k=last[x]
                    if prev[r+1]<k:
                        F+=1;counts[k-1]+=1;typ='output'
            elif dv<0:D+=1;typ='down'
            for s,direction,other in [(x,-1,y),(y,1,x)]:
                if s not in E:continue
                d=E[s];lo=d['cut']
                assert p<=lo
                below=A[r+2:];ext=[A[r+(direction==1)]]+below
                R,C=profile(s,below);X,Y=profile(s,ext)
                assert X-R==(prev[r+(direction==-1)]>=lo+1)
                if direction==1 and X>R:
                    assert dv==1
                    if t<=pivot:d['pre']+=1;typ='early'
                    elif Y>C:
                        assert other not in last
                        d['post']+=1;typ='late'
                    else:d['miss']+=1
                if direction==-1 and other<0 and t<=pivot and X>R:d['drop']+=1
            slots[i],slots[i+1]=y,x
        for i,s in enumerate(slots):
            if s in last:assert a[h+i]>=last[s]
        if trace:ev.append([t,r,typ,p,a[h:],slots[:],dv,change,U,D,count(a,h)])
    C=n*(n-1)//2
    P=sum(i<k for l,k in enumerate(cols)for i in cols[:l])
    assert I>=C-P and F>=P-n*(h+1)
    for l,k in enumerate(cols):assert counts[l]>=sum(i<k for i in cols[:l])-h-1
    k=len(born)
    for s,d in E.items():
        assert d['pre']+d['post']>=d['need']-h-1
    internal=sum(d['pre']+d['post'] for d in E.values())
    need=sum(d['need']for d in E.values())
    assert need==C and p==n
    assert U>=I+F+internal and count(a,h)-v0==U-D+B+J and abs(count(a,h)-v0)<=2*M+n
    S=sum(r>=h for r in W)
    # Death before F costs only the last h covered exits.
    L=[0]*n
    R=0
    for s,d in E.items():
        if d['stop']<=pivot:
            covered=[i for i,x in enumerate(f) if s<x<d['stop']]
            for i in covered[-h:]:L[i]+=1
            R+=min(h,len(covered))
    assert R==sum(L)
    ts=f+[pivot]*(h+1)
    Jt=[sum(x>=h for x in W[f[i]:ts[i+h]-1]) for i in range(n)]
    assert all(a*(a-1)<=2*t for a,t in zip(L,Jt))
    assert sum(Jt)<=h*S and R*(R-n)<=2*n*h*S
    assert internal>=C-R-(h+1)*m
    G=4*C-2*(n+m)*(h+1)-2*M-2*n
    assert S>=U+D>=G-2*R-h*k
    cuts=[]
    for r in range(1,m):
        X=[W[f[i]:ts[i+h]-1].count(h+r-1) for i in range(n)]
        assert all(l<=r+x for l,x in zip(L,X))
        trips=W.count(h+r-1)
        assert R<=n*r+sum(X)<=n*r+h*trips
        cuts.append([r,trips,sum(X),n*r+h*trips])
    return dict(short=R,L=L,windows=Jt,G=G,N=N,j=j,n=n,h=h,k=k,q=q,S=S,U=U,D=D,I=I,F=F,A=internal,P=P,need=need,cols=cols,f=f,l=ends,rows=ev,cuts=cuts,E=E if trace else {})
def sumxor(xs):
    x=0
    for i in xs:x^=i
    return x
if __name__=='__main__':
    for L in [4,8,12,16,24,32,48]:
        G,r,W=table(L)
        print(list(audit(L+1,W,1).values())[:15],flush=True)
