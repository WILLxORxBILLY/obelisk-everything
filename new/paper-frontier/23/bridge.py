from ground import *
def clusters():
 for i in BB:
    for p in C(HH,2):
        x=i^parity(p)
        N={h for h in ax.mixed if actor(h)==x}
        pieces=[]
        while N:
            lst=[min(N)];N.remove(lst[0])
            for h in lst:
                t,u=E[h]
                for y in U:
                    if edge(x,y) not in Pset or not B[t][y]or ax.kind[y]==(1,2) or edge(t^y,u^y) not in I:continue
                    v=I[edge(t^y,u^y)]
                    if v in N:N.remove(v);lst.append(v)
            pieces.append(lst)
        yield i,p,x,pieces
if __name__=='__main__':
 print(collections.Counter(tuple(map(len,f))for i,p,x,f in clusters()))
