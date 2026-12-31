"""Strict lower certificates for all finite paths by a common Fourier multiplier."""
from flint import arb,arb_poly,arb_series,ctx
ctx.prec=300
def setup(z,c,three=False):
    s=1-c*c
    h=(1+c)*arb(".5")
    if three:
        d=-(77967+25191*c)*arb(".00001")
        g=1+z*(631266+c*(191142-125074*c))*arb(".00001")
        l=arb('1.874')
        v=arb('0.6562')
    else:
        d=-arb('.61')-z*(arb('.3')+8*z+arb('2.2')*c)
        g=arb('1.563217')+z*(arb('.47034')+z*(arb('5.86031')+2*z+110*z*z)+c*(arb('1.4')+6*z-10*z*c))
        l=arb('1.39')+z*(arb('2.5')+18*z)
        v=arb('.636')+arb('.110')*z
    x=1-(1-c)*(z*d);y=1+(1+c)*(z*d)
    H=h*g*g
    N=1+z*(H+z*s*d*d)
    # The two integrands are the excess of the test direction divided by z
    # and the bank amplitude divided by sqrt(q). Store their numerators.
    D=(1+z*z*l*l)*(2/(1+z)*N-H-2*z*s*d*d)+2*z*l*(H*c-l*s*x*y)
    return N,D,h*g*x*(1+z),v
def brackets(m,scale):
    for i in range(m):yield arb(2*i+1,1)*scale/(2*m)
def checks():
    # Each second derivative / 2 bounded uniformly. d/dz here holds c fixed.
    cap=arb('.084')
    for three in [False,True]:
        zz=(arb(1)-1/arb('2.6562')).sqrt()
        z3=(1-zz)/(1+zz)
        for c in brackets(40,arb(1)):
            if three:
                N,D,E,v=setup(z3,c,True)
                assert abs(1-N)<arb('.5') and abs(D)<20 and abs(E)<20
            else:
                for z0 in brackets(24,cap):
                    z=arb_series([z0,1],prec=3)
                    N,D,E,v=setup(z,c+0*z)
                    assert abs(1-N[0])<arb('.5') and abs(D[0])<20 and abs(E[0])<20
                    assert abs((D/N)[2])<2000 and abs((E/N-(1+v).sqrt())[2])<2000
    moments=[arb(1),2/arb.pi()]
    for j in range(2,400):moments.append(moments[-2]*(j-1)/j)
    def integral(P):return sum(x*y for x,y in zip(P.coeffs(),moments))
    def point(z,three=False):
        N,D,E,v=setup(z,arb_poly([0,1]),three)
        # Geometric sum of 32 terms, evaluated by doubling.
        P=1-N;U=arb_poly([1])
        for _ in range(5):
            U*=1+P
            P=P*P
        assert max((D*U).degree(),(E*U).degree())<400
        delta=arb(40)/2**32
        return integral(D*U)-delta,integral(E*U)-delta-(1+v).sqrt()
    intervals=500
    out=[point(cap*i/intervals) for i in range(intervals+1)]
    for gap in (g for pair in out for g in pair):
        assert gap-2000*(cap/intervals)**2/4>arb('0.00003')
    assert all(g>arb('0.00003') for g in point(z3,True))
    assert z3<arb('.12')
    t=arb('.289')
    assert 4*t*t*(3+arb('.636')+arb('.11')*t*t)>(1+t*t)**2
    assert t*t<cap
    print('Fourier multiplier. Both gaps above 3/100000 at degree three and on 500 complete subintervals through z = .084')
if __name__=='__main__':checks()
