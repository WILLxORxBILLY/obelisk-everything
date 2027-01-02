import itertools
def gram(G,c,d,k):
    s=0
    for i in range(k):
        for j in range(k):
            if (c>>i)&1 and (d>>j)&1: s^=G[i][j]
    return s
def symF(P,G,k,c,d):
    al,be,ga,p0,q0,p1,q1=P
    if c==0 and d==0: return 0
    if d==0: return c if al else 0
    if c==0: return d if be else 0
    if c==d: return c if ga else 0
    b=gram(G,c,d,k)
    p,q=(p1,q1) if b else (p0,q0)
    return (c if p else 0)^(d if q else 0)
def J(P,G,k,a,b,c):
    F=lambda u,v: symF(P,G,k,u,v)
    return F(F(a,b),c)^F(F(b,c),a)^F(F(c,a),b)
G2=[[0,1],[1,0]]
# x,y silent; z: B(z,x)=1, B(z,y)=0
G3=[[0,0,1],[0,0,0],[1,0,0]]
Ps=list(itertools.product((0,1),repeat=7))
def survivors(G,k,cond,triples=None):
    N=1<<k
    T=triples or list(itertools.product(range(N),repeat=3))
    return [P for P in Ps if cond(P) and all(J(P,G,k,*t)==0 for t in T)]
print("k2 active, p1=q1=1:",survivors(G2,2,lambda P:P[5] and P[6]))
print("k3, p0=q0=1:",survivors(G3,3,lambda P:P[3] and P[4]))
print("k3, p1=q1=1:",survivors(G3,3,lambda P:P[5] and P[6]))
# greedy minimal triple sets
def greedy(G,k,cond,target):
    N=1<<k; T=list(itertools.product(range(N),repeat=3)); chosen=[]
    cur=[P for P in Ps if cond(P)]
    while len(cur)>len(target):
        best=max(T,key=lambda t: sum(1 for P in cur if J(P,G,k,*t)!=0))
        chosen.append(best); cur=[P for P in cur if J(P,G,k,*best)==0]
    return chosen,cur
print(greedy(G2,2,lambda P:P[5] and P[6],[0]))
print(greedy(G3,3,lambda P:P[3] and P[4],[]))
print(greedy(G3,3,lambda P:P[5] and P[6],[0]))
