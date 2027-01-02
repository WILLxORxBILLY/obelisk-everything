import itertools
def model(dim):
    m=dim//2
    def B(x,y):  # standard symplectic: pairs (2i, 2i+1)
        return sum(((x>>(2*i))&1)*((y>>(2*i+1))&1) ^ ((x>>(2*i+1))&1)*((y>>(2*i))&1) for i in range(m))%2
    return list(range(1<<dim)),B
def make(params,B):
    al,be,ga,p0,q0,p1,q1=params
    def F(x,y):
        if x==0 and y==0: return 0
        if y==0: return x if al else 0
        if x==0: return y if be else 0
        if x==y: return x if ga else 0
        if B(x,y): return (x if p1 else 0)^(y if q1 else 0)
        return (x if p0 else 0)^(y if q0 else 0)
    return F
for dim in (4,6):
    Vs,B=model(dim)
    surv=[]
    for params in itertools.product((0,1),repeat=7):
        al,be,ga,p0,q0,p1,q1=params
        productive=(p0 and q0) or (p1 and q1)
        if not productive: continue
        F=make(params,B)
        ok=all(F(F(x,y),z)^F(F(y,z),x)^F(F(z,x),y)==0 for x in Vs for y in Vs for z in Vs) if dim==4 else \
           all(F(F(x,y),z)^F(F(y,z),x)^F(F(z,x),y)==0 for x in Vs[:64] for y in Vs[:64] for z in Vs[:64])
        if ok: surv.append(params)
    print(dim,"productive Jacobi survivors:",surv)
Vs,B=model(4)
for params,name in [((0,0,0,1,1,0,0),"iso-sum only"),((0,0,0,1,1,1,1),"sum on all independent pairs")]:
    F=make(params,B)
    bad=[(x,y,z) for x in Vs for y in Vs for z in Vs if F(F(x,y),z)^F(F(y,z),x)^F(F(z,x),y)!=0]
    # prefer triples built from basis e=1,f=2,g=4,h=8 (pairs (e,f),(g,h) hyperbolic)
    print(name,len(bad),"e.g.",[t for t in bad if all(v in (1,2,4,8,3,5,6,9,10,12) for v in t)][:6])
