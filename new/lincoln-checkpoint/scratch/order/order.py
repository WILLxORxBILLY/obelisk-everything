# 1. Worlds of the sum: is "u and w are other" the same as "the order of their turns matters"? All sets of three to six start items with any net of others, closed. 2. One pair, by the two demands alone: how many things?
import itertools
def closed(n,net):
    f=lambda a,b: sum(1 for i,j in net if (a>>i&1)&(b>>j&1)^(a>>j&1)&(b>>i&1))&1
    X=[1<<i for i in range(n)]
    for a in X:
        for b in X:
            if f(a,b) and a^b not in X: X.append(a^b)
    return X,f
tot=bad=0; blind=0
for n in (2,3,4,5):
    E=list(itertools.combinations(range(n),2))
    for r in range(1<<len(E)):
        X,f=closed(n,[e for i,e in enumerate(E) if r>>i&1]); T=lambda u,w: w^u if f(u,w) else w
        row={x:tuple(f(x,y) for y in X) for x in X}
        for u in X:
            for w in X:
                tot+=1; same=all(row[T(u,T(w,k))]==row[T(w,T(u,k))] for k in X); bad+= (f(u,w)==1)==same
print('worlds of the sum, 2 to 5 start items, all nets: pairs',tot,'| other and order disagree',bad)
for name,g in (('halfway',lambda u,v,n:(u+v)*((n+1)//2)%n),('mirror',lambda u,v,n:(2*u-v)%n)):
    out=[]
    for n in range(2,16):
        if name=='halfway' and n%2==0: continue
        X=[0,1]
        for a in X:
            for b in X:
                c=g(a,b,n)
                if c not in X: X.append(c)
        R=range(n); ok=all(g(u,g(v,w,n),n)==g(g(u,v,n),g(u,w,n),n) for u in R for v in R for w in R)
        fair=all(g(u,v,n)==g(v,u,n) for u in R for v in R); twice=all(g(u,g(u,v,n),n)==v for u in R for v in R)
        out.append((n,len(X),'fair' if fair else '-','twice' if twice else '-','' if ok else 'NO CARRY'))
    print(name,out)
