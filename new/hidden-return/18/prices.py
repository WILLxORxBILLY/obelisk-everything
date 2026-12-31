"""Charged return, mixed budgets and streaming source with first refusal."""
from frontier import *
from math import comb
def receipt(p,H,r):
    cap=[2**min(t,r,H-1-t) for t in range(p)]
    return (1<<p)+2+sum((1<<t)//c for t,c in enumerate(cap))
def general():
    # Given one symbol for each of the first p+1 failure ages, pay for the
    # remaining addresses by taking groups with largest possible capacity.
    count=0
    for p in range(1,10):
        for H in range(p+1,2*p+3):
            for r in range(p+2):
                cap=[1<<min(t,r,H-t-1) for t in range(p+1)]
                rem=(1<<p)-sum(cap)
                best=p+1
                # Include later ages as potential extra cells.
                extra=[1<<min(r,H-t-1) for t in range(p+1,H)]
                extra+= [c for i,c in enumerate(cap) for _ in range((1<<i)//c-1)]
                extra+=[cap[-1]]*(1<<p)
                for c in sorted(extra,reverse=True):
                    if rem<=0:break
                    rem-=c;best+=1
                assert rem<=0 and best+(1<<p)+1==receipt(p,H,r)
                count+=1
    print(count,'power-plus-one receipt bounds')
def charged():
    z=json.load(open('data/frontier.json'))['programs'][2]
    D=[]
    for H in range(6,11):
        for r in range(5):
            groups=[]
            for t in range(6):
                L=sorted(w for w in z['terminals'] if w.endswith('!') and len(w)==t+1)
                groups+=group(L,min(H-1-t,r))
            groups+=[[w] for w in z['terminals'] if not w.endswith('!')]
            assert len(groups)==receipt(5,H,r)
            y={w:j for j,G in enumerate(groups) for w in G};spent={}
            for w in z['terminals']:
                R=[t for t in splits(groups[y[w]]) if w.startswith(t)]
                assert len(R)<=r and len(w)+len(R)<=H
                spent[w]=R
            D.append(dict(H=H,r=r,size=len(groups),groups=groups,
                         calls={w:sorted(L) for w,L in spent.items()}))
    save('combined',D)
    print('25 combined budgets with actual inverse plans')
def side(k,m):
    g=[1]+[2**max(1,t-m) for t in range(1,k+1)]
    # blank, parity, then explicit tail
    def label(word):return (str(word[:m+1].count('1')%2)+word[m+1:]) if word else ''
    A=[(t,bin(j)[2:].zfill(max(1,t-m)) if t else '') for t in range(k+1) for j in range(g[t])]
    B=[('!',i) for i,(t,p) in enumerate(A) if t<k]
    states=A+B;ids={v:i for i,v in enumerate(states)}
    N=len(states)
    assert N==2*sum(g)-g[-1]
    edges={a:{} for a in '01!'}
    for u,(t,c) in enumerate(A):
        if t==k:continue
        for a in '01':
            edges[a][u]=ids[t+1,label(c+a) if t<=m else c+a]
        edges['!'][u]=ids['!',u]
    G={a:complete(E,N) for a,E in edges.items()}
    count=0
    for t in range(k+1):
        for x in product('01',repeat=t):
            v=0;w=''.join(x)+('!' if t<k else '');L=[v]
            for a in w:
                v=G[a][v];L.append(v)
            side=w[1:min(t,m+1)]
            if t<k:
                assert states[v][0]=='!'
                v=G['!'].index(v);L.pop()
            for j in range(t,0,-1):
                h,c=states[v];assert h==j
                a=side[j-2] if 2<=j<=m+1 else c[-1]
                assert w[j-1]==a
                v=G[a].index(v);L.pop();assert v==L[-1]
            count+=1
    return dict(k=k,m=m,g=g,clean=sum(g),fault=N,traces=count)
def tables():
    a=[side(k,m) for k in range(1,9) for m in range(k)]
    save('stream',a)
    print(len(a),'stream prices and',sum(x['traces'] for x in a),'chronological gate runs including refusal')
    for d in (2,4,6,8):
        for r in range(5):
            L=sorted((v for v in range(1,1<<d) if v.bit_count()<=1+r),key=int.bit_count)
            assert len(L)==cap(d,r)
            for i,v in enumerate(L):
                for j,u in enumerate(L):
                    if v&u==u:assert i>=j
    print('20 triangular contact capacity constructions')
if __name__=='__main__':general();charged();tables()
