from discover import *
from functools import reduce
def masks(Q,square,act=turn):
    # Compose via actual native transitions restricted to outputs of actors.
    after={a:{x for x in range(256) if act(a,x) in L} for a in Q}
    return {(a,b):m for a,b in product(Q,Q) if (m:=sum(all(act(a,x) in after[b] for x in l)<<i for i,l in enumerate(square)))}
def two(bank,p,act=turn):
 seen={(a,a,*bank[:2]):(a,()) for a in bank}
 frontier=list(seen)
 sizes=[]
 while frontier:
    s=[];sizes.append(len(frontier))
    for a,b,x,y in frontier:
      for side,(k,l,m,n) in enumerate([(a,b,x,y),(x,y,a,b)]):
        if p.get((k,m),0)|p.get((l,n),0)==63:
            s.append((seen[(a,b,x,y)],side,(k,l,m,n),p[k,m],p[l,n]))
    if s:return sizes,s
    n=[]
    for x in frontier:
        for t in range(2):
            for a in bank+(0,):
                z=list(x)
                for j in range(2):z[2*t+j]=act(a or x[2-2*t+j],x[2*t+j])
                z=tuple(z)
                if z not in seen:
                    r,w=seen[x];seen[z]=r,w+((t,a),);n.append(z)
    frontier=n
 raise ValueError('no solutions')
if __name__=='__main__':
 p=masks(Q,square())
 for bank in E,U: print(two(bank,p))
