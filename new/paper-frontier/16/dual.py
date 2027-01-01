from span import *
def separating(G,C):
    n=len(G);W=span(G,C);f,c=W[-1];Z=squares(n)
    for h in range(1,1<<n):
        Q,_=generators(G,h)
        A={}
        for x in Q:
            y=h^sum(((g&x).bit_count()%2)<<i for i,g in enumerate(G))
            a=Z[y];v=sum(((m&a).bit_count()%2)<<j for j,(m,_) in enumerate(W))
            while v:
                j=(v&-v).bit_length()-1
                if j==len(W)-1:
                    return h,c,[sum(bool(pair(i,j)&a)<<j for j in range(n)) for i in range(n)]
                if j not in A:A[j]=(v,a);break
                u,b=A[j];v^=u;a^=b
