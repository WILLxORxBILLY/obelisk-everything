"""A five-name recurrent obstruction. All entries are rational. Each hidden
edge supplies both S slots on one consistent path. No operational sampling."""
from itertools import product
from collections import defaultdict
from fractions import Fraction as F
from recurrent import cos,save

def letters():
    for a,b,c,s,t in product((-1,1),repeat=5):
        v=2*a-b+2*c-s-t
        if abs(v)==1:yield (a,b,s),(b,c,t),v

edges=list(letters())
assert len(edges)==14
def both(L,den,parity):
    return [F(x,den) for x in L]+[F(parity*x,den) for x in L[::-1]]
f=both([1,1,2,1,1,1,2],18,1)
h=both([0,0,-2,0,0,-2,0],8,-1)
k=both([-1,-1,-1,1,2,0,0],8,-1)
def flux(weights,i):
    return [sum(w for e,w in zip(edges,weights) if e[i]==s) for s in product((-1,1),repeat=3)]
assert sum(f)==1 and sum(h)==sum(k)==0
assert flux(f,0)==flux(f,1)
assert flux(h,1)==[-x for x in flux(k,0)]
assert flux(k,1)==[a+b/2 for a,b in zip(flux(h,0),flux(k,0))]
def letter(e):
    (a,b,s),(_,c,t),v=e
    return (a,b,s,v,c,t)
def weighted(z):
    return [sum(w*letter(e)[i] for e,w in zip(edges,z)) for i in range(6)]
assert weighted(f)==[0]*6
assert weighted(h)==[1,0,0,0,-1,0] and weighted(k)==[0,1,0,0,F(1,2),0]
def law(x,y):
    g=[w+(x*i+y*j)/8 for w,i,j in zip(f,h,k)]
    assert sum(g)==1 and min(g)>0
    return g

def run(n):
    # For each of the four modulations, evolve the flow exactly. The
    # diagnostic X is sampled independently given the modulation.
    Q=[]
    for t in (0,1):
        for sign in (-1,1):
            x=F(sign,4) if t==0 else F(sign)
            y=F(sign) if t==0 else F(0)
            out=[];prev=None
            for j in range(n):
                z=y if t==0 else y*F(15,16)
                g=law(x,y)
                assert abs(z)<=1 and max(abs(x),abs(y))<F(16,15)
                if prev is not None:assert prev==flux(g,0)
                prev=flux(g,1)
                out.append((z,g,weighted(g)))
                x,y=y,y/2-x
            Q.append(out)
    base=[[sum(w*letter(e)[a]*letter(e)[b] for w,e in zip(f,edges))
           for b in range(6)] for a in range(6)]
    for i in range(n):
        assert sum(r[i][0] for r in Q)==0
        assert [sum(r[i][1][a] for r in Q)/4 for a in range(14)]==f
        for j in range(n):
            u=[sum(r[i][0]*r[j][2][a] for r in Q)/4 for a in range(6)]
            assert u==[cos(j-i-1)/16,cos(j-i)/16,0,0,cos(j-i+1)/16,0]
    # Convert four dates to a joint word law by rational path transport.
    W=defaultdict(F)
    for q in Q:
        def walk(w,site,p):
            if len(w)==4:
                W[tuple(w)]+=p
                return
            z,g,_=q[len(w)]
            norm=sum(r for e,r in zip(edges,g) if site in (None,e[0]))
            for e,r in zip(edges,g):
                if site not in (None,e[0]):continue
                for x in (-1,1):
                    prob=p*(1+x*z)*r/(2*norm)
                    if prob:walk(w+[(x,*e[0],e[2])],e[1],prob)
        walk([],None,F(1,4))
    assert sum(W.values())==1
    # Verify the full weighted edge marginals for every neighboring date,
    # including the sign slots shared by two edges.
    for i in range(3):
        hist=defaultdict(F)
        for w,p in W.items():
            x,a,b,s,v=w[i];_,bb,c,t,_=w[i+1]
            assert b==bb and 2*a-b+2*c==s+t+v
            hist[((a,b,s),(b,c,t),v)]+=p
        assert hist==dict(zip(edges,f))
    for i,j in product(range(4),repeat=2):
        for r in (1,2,3,4):
            v=sum(p*w[i][0]*w[j][r] for w,p in W.items())
            assert v==[cos(j-i-1)/16,cos(j-i)/16,0,0][r-1]
    save('fivewords',list(W.items()))
    save('five',dict(labels=['A','B','S','V','next B','next S'],gram=base,
        edges=[[letter(e),a,b,c] for e,a,b,c in zip(edges,f,h,k)],
        paths=len(W),sample=max(W.items(),key=lambda pair:pair[1]),
        compare=[cos(t)/16 for t in range(65)]))
    print('Five names: 14 edges,',len(W),'four-date words, both slot identities and',n*n,'ordered date pairs')
if __name__=='__main__':run(65)
