from ground import *
Y=sorted(HH[0]^HH[1]^x^y for x,y in C(BB,2))
T3=[q for q in C(Y,3) if all(edge(u,v)in I for u,v in C(q,2))]
def row(l,r=0):
 for q in l:
    r^=2<<T3.index(tuple(sorted(q)))
    r^=sum(x>y for x,y in C(q,2))%2
 return r
def equations():
 for p in C(Y,4):
    if all(edge(u,v)in I for u,v in C(p,2)):
        i,j,k,h=p
        yield row([(i,j,k),(i,k,h),(i,h,j),(j,h,k)])
 for a,b in C(Y,2):
    if edge(a,b)in I:continue
    m=[u for u in Y if edge(u,a) in I and edge(u,b)in I]
    i,j,k,h=m
    h=next(u for u in m if u!=i and edge(u,i)not in I);j,k=sorted(set(m)-{i,h})
    for p in (a,b):yield row([(p,x,y)for x,y in around([i,j,h,k])],1)
rows=list(equations())
