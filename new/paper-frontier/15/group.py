"""Arbitrary alternating comparison graph. Signed stabilizer chain on live rows."""
import sys,json
from pathlib import Path
from itertools import combinations,product
from math import prod,factorial
sys.path.insert(0,str(Path.cwd()))
from trees import take,rank,star,broom,greedy,reduce_layer
def generators(G,h):
    Q=[0];idx={0:0}
    def go(i,x):
        if (h>>i^(G[i]&x).bit_count())&1:
            return x^(1<<i),(x&G[i]&(-2<<i)).bit_count()%2
        return x,0
    for x in Q:
        for i in range(len(G)):
            y=go(i,x)[0]
            if y not in idx:idx[y]=len(Q);Q.append(y)
    return Q,[tuple((idx[y]<<1)^b for y,b in (go(i,x) for x in Q)) for i in range(len(G))]
def times(a,b):
    return tuple(b[i>>1]^(i&1) for i in a)
def inv(a):
    z=[0]*len(a)
    for j,i in enumerate(a):z[i>>1]=2*j+(i&1)
    return tuple(z)
def calc(G,h):
    Q,S=generators(G,h)
    one=tuple(2*i for i in range(len(Q)))
    base=[];test={}
    for j,x in enumerate(Q):
        if take(test,2*x+1):base.append(j)
    T=[{i:(one,one)} for i in base];B={};checks=0
    def sift(z,start=0):
        nonlocal checks
        checks+=1
        for i in range(start,len(T)):
            y=z[base[i]]>>1
            if y not in T[i]:
                T[i][y]=(z,inv(z))
                return True
            if y!=base[i]:z=times(z,T[i][y][1])
        assert all(i>>1==j for j,i in enumerate(z))
        take(B,sum((i&1)<<j for j,i in enumerate(z)))
        return False
    for s in S:sift(s)
    while True:
        fresh=False;L=[]
        for i in reversed(range(len(T))):
            L.extend(u for u,_ in T[i].values() if u!=one)
            for a,_ in list(T[i].values()):
                for b in L:
                    if sift(times(a,b),i):fresh=True;break
                if fresh:break
            if fresh:break
        if not fresh:break
    todo=list(B.values())
    for x in todo:
        for s in S:
            z=sum(((x>>(v>>1))&1)<<j for j,v in enumerate(s))
            if take(B,z):todo.append(z)
    order=prod(map(len,T))
    return dict(incidence=G,initial=h,live=len(Q),grade=order,r=len(B),signed=order<<len(B),
                widths=list(map(len,T)),sifts=checks)
def validation(G,h):
    # Independent exhaustive check used only through order four.
    q,S=generators(G,h)
    one=tuple(2*i for i in range(len(q)));Q=[one];seen={one}
    for z in Q:
        for s in S:
            x=times(z,s)
            if x not in seen:Q.append(x);seen.add(x)
    return len(Q)
def line(E):
    return [sum(int(len(set(x)&set(y))==1)<<i for i,y in enumerate(E)) for x in E]
def graph(n,E):return [sum(1<<(a+b-i) for a,b in E if i in (a,b)) for i in range(n)]
def main():
    small=[]
    for n in range(1,5):
        pairs=list(combinations(range(n),2));count=0
        for mask in range(1<<len(pairs)):
            G=graph(n,[v for j,v in enumerate(pairs) if (mask>>j)&1])
            for h in range(1<<n):
                assert calc(G,h)['signed']==validation(G,h);count+=1
        small.append(count)
    for n in range(4,9):
        for E in (broom(n),star(n)):
            for p in range(1,1+n//2):
                G=line(E);H=sum(((a<p)^(b<p))<<i for i,(a,b) in enumerate(E))
                z=calc(G,H)
                assert z['grade']==factorial(n) and z['r']==len(reduce_layer(n,p,greedy(E)))
    cases={}
    for name,n,E in [('claw',4,[(0,i) for i in range(1,4)]),
                     ('ring5',5,[(i,(i+1)%5) for i in range(5)]),
                     ('fork6',6,[(i,i+1) for i in range(4)]+[(2,5)]),
                     ('house',5,[(0,1),(1,2),(2,3),(3,0),(2,4),(3,4)])]:
        cases[name]=calc(graph(n,E),1)
    print(json.dumps(dict(validated=small,cases=cases),indent=1))
if __name__=='__main__':main()
