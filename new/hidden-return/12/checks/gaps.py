"""Off-face integer-window separators. Algebra uses all input coordinates, then drops zeros."""
from density import F,save,local,target,law,mixture
def separator(t,n):
    w=24*n*(n+1)/t**2
    def score(x):
        s,delta,z=local(x)
        return 1-(2*n+1)*s+n*(n+1)*delta/2+w*(delta-4*t*z+2*t*t)
    c=score([0]*10)
    g=[c]+[score([int(i==j) for i in range(10)])-c for j in range(10)]
    assert not any(g[i+1] for i in (1,5,9))
    return g
def value(g,x):return g[0]+sum(a*b for a,b in zip(g[1:],x))
holes=[]
for n in range(4,45):
    t=F(2,2*n+1);g=separator(t,n)
    assert value(g,target(t))==-F(1,(2*n+1)**2)
    mass=sum(map(abs,g[1:]))
    radius=-value(g,target(t))/(2*mass)
    horizon=1+int(2/radius)
    assert value(g,target(t))+mass*(radius+F(2,horizon))<0
    holes.append(dict(n=n,t=t,cut=g,radius=radius,horizon=horizon))
    for m in range(5,50):assert value(g,target(F(1,m)))>0
    for l in range(-2,3):
        for c in [-1,1]:
            for h in (t/2,min(3*t/2,F(1,2))):
                e=(1-2*t)*l*l-l*(1-2*h)+2*t*l*c
                assert l==(1-c)//2 or e>=(2*h-4*t if c<0 else 0)+t
save('gaps',holes)
print('41 open exclusion cubes. Canonical reciprocal controls p=5..49 passed all cuts')
