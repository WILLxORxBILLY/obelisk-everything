"""Exact constants and physical point replays for the signed inward comparison."""

import hashlib
from pathlib import Path

from flint import acb, acb_mat, arb, ctx, fmpq_mpoly_ctx
import sympy as sp

from critical_quartic_completion import R as Q, add, inv, mul, nodes, overlap, scale, sub
from search_critical_zero_spare import arb_symbol, replay
from verify_critical_anchored_gauge import check_inward_monotonicity_obstruction
from verify_critical_equality_scale import defect_matrix


R = sp.Rational
J = sp.I*sp.sqrt(2)
KAPPA = R(11,2700)
SOURCES = {
    'verify_critical_anchored_gauge.py':
        'cd20c5c37fa9d19a0d0f5ebbaef6be68388bc3bcfe260ce4f0a7e19a11b0bb0e',
    'verify_critical_equality_scale.py':
        'd5a598aef8aea477fe4f17b8b8ab4cffab7f27d2d91d129086cce85a26902821',
    'search_critical_zero_spare.py':
        '23a3986664cef9d554ee2bbb59a37b5b9e7d5de15e5a86382c871165e95f8956',
}


def equality_derivatives():
    """Differentiate each inward coordinate at the balanced pair."""
    e, y = sp.symbols('e y', real=True)
    c = (2+J*y)/(3-2*y*y+2*J*y)
    edge = sp.simplify(c.diff(y).subs(y,1))
    assert sp.simplify(edge*edge.conjugate()) == R(22,27)
    for left, right in ((-1+e,1),(-1,1-e)):
        cross = -1/(1+J*(left-right))
        X = sp.Matrix([[0,cross],[cross.conjugate(),0]])
        w = sp.Matrix([c.subs(y,left),c.subs(y,right)])/sp.sqrt(2)
        phi = (X*w).subs(e,0).applyfunc(sp.simplify)
        assert (phi+w.subs(e,0)/3).applyfunc(sp.simplify) == sp.zeros(2,1)
        assert sp.simplify((phi.H*X.diff(e).subs(e,0)*phi)[0]) == -R(8,729)
        D = defect_matrix(left)[0,0]+defect_matrix(right)[1,1]
        assert sp.simplify(D.diff(e).subs(e,0)) == R(8,81)


def constants():
    """All bounds are coefficients of alpha=sqrt(1-g^2) unless marked absolute."""
    alpha = R(1,1000)
    # Variance, overlap, and the gauge alignment bound the port displacement.
    mass = R(1,2)+5*alpha
    assert R(49,100) < R(1,2)-mass*alpha
    assert mass/(R(7,10)+1/sp.sqrt(2)) < R(37,100)
    assert 2*R(37,100)**2+4 < R(21,10)**2
    assert 2/(1+R(99,100)) < R(101,100)**2
    assert R(101,100)+R(21,10)+2*alpha < R(16,5)
    outer = 1/sp.sqrt(2)+R(37,100)*alpha
    assert outer < R(71,100)
    # Operator, input, and derivative differences from the balanced pair.
    assert sp.sqrt(2)*(R(21,10)+R(16,5)) < R(15,2)
    assert R(15,2)+4*alpha < 8
    assert sp.sqrt(2)*(R(15,2)+8*alpha) < 11
    assert R(21,10)+4*alpha < R(22,10)
    assert 2*R(37,100)+10*alpha <= R(3,4)
    assert 4*sp.sqrt(R(3,2)) < 5
    assert R(1,3)+8*alpha < R(342,1000)
    assert sp.sqrt(R(2,3))+R(22,10)*alpha < R(82,100)
    assert sp.sqrt(2)/9+11*alpha < R(17,100)
    assert sp.sqrt(R(11,27))+R(3,4)*alpha < R(65,100)
    assert R(17,100)*R(82,100)+R(342,1000)*R(65,100) < R(37,100)
    assert 8*R(82,100)+R(22,30) < R(73,10)
    ref_phi = sp.sqrt(R(2,3))/3
    assert ref_phi+R(73,10)*alpha < R(28,100)
    assert (R(342,1000)+R(1,3))*R(73,10)+8*ref_phi < R(72,10)
    assert (2*R(37,100)*R(72,10)+11*R(28,100)**2
            +sp.sqrt(2)/9*(R(28,100)+ref_phi)*R(73,10)) < 7
    # Defect derivative, including the change of positive-port gauge.
    assert sp.sqrt(2)+R(1,2) < 2
    assert 4+R(1,2)+32/(8*sp.sqrt(8)) < 6
    assert R(999,1000)-2*alpha**2 > R(99,100)
    assert 4/R(999,1000) < 5
    assert R(21,10)**2+(R(16,5)+5*alpha)**2 < 16
    assert (R(71,100)*(R(16,5)+R(37,100))+R(5,2)*alpha)/R(99,100) < 3
    assert 16*sp.sqrt(2)+12*alpha+2*sp.sqrt(2)*R(9,10)*3 < 34
    assert R(8,81)*(R(1,9)-2*KAPPA)-(7+68*KAPPA)*alpha > R(1,400)
    # Global second derivative along a unit total-ingress ray, when |m|>=1/8.
    assert R(37,200)-R(3,50) == R(1,8)
    d2 = (2*192*R(9,10)*sp.sqrt(2)+2*8**2*R(9,10)
          +4*8*2*sp.sqrt(2)+2*6)
    assert d2 < 800
    f2 = 2*19*R(4,3)+2*4**2*R(4,3)+4*4*2+6
    assert f2+2*KAPPA*800 < 138


def slopes(y,u,v,velocity):
    """The physical, filtered, and regauged defect slopes on one level ray."""
    jj = acb(0,arb(2).sqrt())
    g = -sum(x*a.conjugate()*b for x,a,b in zip(y,u,v)).real
    gauge_rate = -sum(t*a.conjugate()*b for t,a,b in zip(velocity,u,v)).imag/g
    defect_slope = arb(0)
    for x,a,b,t in zip(y,u,v,velocity):
        left, right = 1+2*(x-1)**2,1+2*(x+1)**2
        e = 2-2*x*x
        cross = e/(3*(1-e+2*jj))
        cross_slope = -4*t*x*(1+2*jj)/(3*(1-e+2*jj)**2)
        L,Rp = (b+a)/arb(2).sqrt(),(b-a)/arb(2).sqrt()
        Lp = acb(0,gauge_rate)*a/arb(2).sqrt()
        defect_slope += (-4*t*(x-1)/left**2*abs(L)**2
                         -4*t*(x+1)/right**2*abs(Rp)**2
                         +2*(L.conjugate()*cross_slope*Rp).real)
        defect_slope += 2*(Lp.conjugate()*((1/left-arb(1)/9-cross.conjugate())*L
                                           +(cross-1/right+arb(1)/9)*Rp)).real

    c,cp,tail,tailp = [],[],[],[]
    for x,t in zip(y,velocity):
        h = 3-2*x*x+2*jj*x
        c.append((2+jj*x)/h)
        cp.append(t*(jj-c[-1]*(-4*x+2*jj))/h)
        product, derivative = acb(1),acb(0)
        for node in nodes:
            shift = jj*(x-arb(str(node)))
            derivative = derivative*shift/(1+shift)+product*jj*t/(1+shift)**2
            product *= shift/(1+shift)
        tail.append(product)
        tailp.append(derivative)
    w = acb_mat([[b*d] for b,d in zip(v,c)])
    wp = acb_mat([[b*d] for b,d in zip(v,cp)])
    X,Xp,X9,X9p = (acb_mat(3,3) for _ in range(4))
    for i,x in enumerate(y):
        for j,z in enumerate(y):
            X[i,j] = (u[i]*u[j].conjugate()-v[i]*v[j])/(1+jj*(x-z))
            Xp[i,j] = -jj*(velocity[i]-velocity[j])*X[i,j]/(1+jj*(x-z))
            multiplier = 1-tail[i]*tail[j].conjugate()
            X9[i,j] = multiplier*X[i,j]
            X9p[i,j] = (multiplier*Xp[i,j]-X[i,j]*(tailp[i]*tail[j].conjugate()
                                                  +tail[i]*tailp[j].conjugate()))

    def form_slope(matrix,derivative):
        phi = matrix*w
        phip = derivative*w+matrix*wp
        residual = matrix*phi+phi/3
        return (2*phip.conjugate().transpose()*residual
                +phi.conjugate().transpose()*derivative*phi)[0,0].real

    return form_slope(X,Xp),form_slope(X9,X9p),defect_slope


def obstruction_slope():
    y = [arb(-1),arb('0.85940612'),arb(1)]
    b = [arb('0.60409838'),arb('0.35570655')]
    b.append(1-sum(b))
    anchor = arb_symbol(y,b,arb('0.7127413927377352'),
                        acb(0,arb('1.8116282105728247')).exp(),include_ports=True)
    df,df9,dd = slopes(y,*anchor['ports'],(0,0,-1))
    kappa = arb(11)/2700
    dC,dA = -df9-kappa*dd,-df-2*kappa*dd
    assert -arb(15)/1000 < dC < -arb(14)/1000
    step = arb(1)/1000
    lower = -anchor['F']-2*kappa*anchor['D']+dA*step-69*step**2
    assert lower > arb(39)/1000
    far = arb(1)/50
    assert dA < 0
    assert -anchor['F']-2*kappa*anchor['D']+dA*far-69*far**2 > arb(1)/100
    print('Saved obstruction: C slope, physical-transfer slope, Taylor lower bound',dC,dA,lower)


def relative_loss_obstruction():
    """A strictly ordered symbol loses over 18 percent of its actual anchor margin."""
    y = [arb('-0.999999'),arb('0.60398'),arb('0.60400')]
    anchor_levels = [arb(-1),y[1],arb(1)]
    b = [arb('0.53615'),arb('0.41385'),arb('0.05000')]
    phase = acb(0,arb('2.21363')).exp()
    inward = arb_symbol(y,b,arb('0.95302'),phase,include_ports=True)
    u,v = inward['ports']
    m = -sum(t*a.conjugate()*h for t,a,h in zip(anchor_levels,u,v))
    g = abs(m)
    u = [a*m/g for a in u]
    mean = sum(t*h for t,h in zip(anchor_levels,b))
    a = [h*(t-mean) for h,t in zip(v,anchor_levels)]
    V = sum(h*h for h in a)
    orth = sum(u[i]*(v[(i+1)%3]*a[(i+2)%3]-v[(i+2)%3]*a[(i+1)%3]) for i in range(3))
    assert 0 < g < V.sqrt() and abs(orth) > 0
    anchor = arb_symbol(anchor_levels,b,g/V.sqrt(),orth/abs(orth))
    for values in (inward,anchor):
        assert arb(1)/2 < values['s'] < arb(2)/3
        assert max(values['P'],values['F9'],values['F']) < 0
    assert inward['scalar'] < 0 and inward['mu'] < arb(23)/50
    assert inward['V'] > arb(107)/1000
    A,A0 = [-p['F']-arb(22)/2700*p['D'] for p in (inward,anchor)]
    assert A0 > 0 and arb(819)/1000 < A/A0 < arb(82)/100
    print('Large-ingress same-port ratio and actual P, F9, F',A/A0,
          *(inward[key] for key in ('P','F9','F')))


# Rational decimal coordinates selected by searches over the actual quartic,
# and over its stronger physical-transfer sufficient bound.
SEARCH_POINTS = [
    (('-0.999999999912822','0.18926316358236628','0.9999999999319467'),
     ('0.4036432598425836','0.20234286451362857'),'0.908867086978465','-0.4681211736722223'),
    (('-0.9999999999789999','-0.1898178729115887','0.9999999997988062'),
     ('0.3934137760446985','0.20297126376022084'),'0.9087063535806942','-2.6735947518558896'),
    (('-0.9999999999984067','-0.18927126126954785','0.9999999999396739'),
     ('0.39400794654335536','0.20234517614629824'),'0.9088631562352433','-2.6734677209734437'),
    (('-0.9999999999106044','0.1897985513095577','0.9999999999979712'),
     ('0.4036129909619068','0.20296126401386755'),'0.9087098627769702','-0.4679861442125935'),
    (('-0.9999995880102901','-0.18979154980470997','0.9999995876390448'),
     ('0.39341654508571006','0.20297097472397166'),'0.908701146284243','-2.6735921368494775'),
    (('-0.999999999998945','-8.976071381761042e-05','0.9999999999917041'),
     ('0.49999747340874356','5.003026380480129e-06'),'0.9999987496792545','-1.5706146242588874'),
]


def search_receipt():
    for i,(y,b,lam,phase) in enumerate(SEARCH_POINTS,1):
        values = replay(dict(y=y,b=b,lam=lam,phase=phase))
        assert max(values['P'],values['F9'],values['F']) < 0
        assert arb(107)/1000 < values['V'] and values['mu'] < arb(15)/32
        assert values['g'] < arb(3)/4 or values['mu'] < arb(23)/50
        assert values['scalar'] < 0
        transfer = -values['F']-arb(22)/2700*values['D']
        assert transfer > 0
        print('Search',i,'P, F9, F, physical-transfer margin',
              *(values[key] for key in ('P','F9','F')),transfer)


def lifted_polynomial(levels, b, k, z, zb):
    """Exact projective selector for the physical cap at three rational levels.

    Entries are pairs in Q(i sqrt(2)), with the phase powers in ascending order.
    Positivity of this selector on the continuous domain is a separate obligation.
    """
    variables = (zb,z,*z.context().gens()[2:])
    zero = 0*z

    def star(value):
        a,c = value
        return a.compose(*variables),-c.compose(*variables)

    def total(values):
        result = (zero,zero)
        for value in values:
            result = add(result,value)
        return result

    v = [Q(1),b,k]
    u = [k-b*z,(1+k*k)*z,-1-b*k*z]
    ub = [x.compose(*variables) for x in u]
    nv = sum(x*x for x in v)
    nu = sum(x*y for x,y in zip(u,ub))
    M = nv*nu
    w = [scale(overlap(y),x) for x,y in zip(v,levels)]
    weighted_overlap = sum(a*a+2*c*c for a,c in w)
    X = [[scale(inv((Q(1),x-y)),u[i]*ub[j]*nv-v[i]*v[j]*nu)
          for j,y in enumerate(levels)] for i,x in enumerate(levels)]
    phi = [total(mul(a,h) for a,h in zip(row,w)) for row in X]
    shifted = [add(total(mul(a,h) for a,h in zip(row,phi)),scale(p,M/3))
               for p,row in zip(phi,X)]
    physical = total(mul(star(a),h) for a,h in zip(phi,shifted))

    m = -sum(y*x*h for y,x,h in zip(levels,v,ub))
    mb = m.compose(*variables)
    mm = m*mb
    den = [9-4*y*y+4*y**4 for y in levels]
    L = [4*(1-y*y)*(3-2*y*y)/(9*d) for y,d in zip(levels,den)]
    sigma = [scale((32*y**3,Q(-24)),(1-y*y)/(9*d)) for y,d in zip(levels,den)]
    gsig = total(scale(h,x*c) for h,x,c in zip(sigma,v,ub))
    signed = scale(add(scale(gsig,mb),star(scale(gsig,mb))),Q(1,2))
    signed = sub(signed,(Q(8,9)*mm,zero))
    diagonal = (4*weighted_overlap*nu/3-nv*sum(a*c*h for a,c,h in zip(u,ub,L)),zero)
    cap = total((scale(diagonal,M*M),scale(signed,(15*M*M-10*M*mm+3*mm*mm)/8),
                 ((M-mm)**3/20,zero)))
    real,imag = scale(sub(scale(physical,Q(-1)),scale(cap,Q(22,2700)*nv)),1+nv*z*zb)
    assert star((real,imag)) == (real,imag)
    assert max(real.degrees()[:2]) <= 4
    assert not imag or max(imag.degrees()[:2]) <= 4
    return real,imag


def lifted_gram(levels, b, k):
    ring = fmpq_mpoly_ctx.get(('z','zbar'))
    real,imag = lifted_polynomial(levels,b,k,*ring.gens())
    return [[(real[j,i],imag[j,i]) for j in range(5)] for i in range(5)]


def gram_receipt():
    # A substantial inward shift and two separate collision limits. All
    # contractions are direct physical evaluations at the same projective ports.
    cases = [((-Q(4,5),Q(1,5),Q(17,20)),Q(3,4),Q(9,8)),
             ((Q(-1),Q(-1),Q(1)),Q(3,4),Q(5,4)),
             ((Q(-1),Q(1),Q(1)),Q(3,4),Q(5,4))]
    jj = acb(0,arb(2).sqrt())
    for levels,b,k in cases:
        gram = lifted_gram(levels,b,k)
        matrix = acb_mat([[arb(str(a))+jj*arb(str(c)) for a,c in row] for row in gram])
        x = acb(arb(1)/10,arb(1)/9)
        yy,bb,kk = [arb(str(t)) for t in levels],arb(str(b)),arb(str(k))
        vp = [arb(1),bb,kk]
        up = [kk-bb*x,(1+kk*kk)*x,-1-bb*kk*x]
        nu,nv = sum(abs(u)**2 for u in up),sum(v*v for v in vp)
        v = [a/nv.sqrt() for a in vp]
        u = [a/nu.sqrt() for a in up]
        m = -sum(y*a.conjugate()*h for y,a,h in zip(yy,u,v))
        g = abs(m)
        u = [a*m/g for a in u]
        w = acb_mat([[h*(2+jj*y)/(3-2*y*y+2*jj*y)] for y,h in zip(yy,v)])
        X = acb_mat([[(a*c.conjugate()-h*t)/(1+jj*(y-z))
                      for z,c,t in zip(yy,u,v)] for y,a,h in zip(yy,u,v)])
        phi = X*w
        F = (phi.conjugate().transpose()*(X*phi+phi/3))[0,0].real
        Dd,Asig = (w.conjugate().transpose()*w)[0,0].real*4/3,arb(0)
        for y,a,h in zip(yy,u,v):
            q = 9-4*y*y+4*y**4
            Dd -= abs(a)**2*4*(1-y*y)*(3-2*y*y)/(9*q)
            Asig += ((1-y*y)*(32*y**3-24*jj)/(9*q)*a.conjugate()*h).real
        cap = Dd+(15-10*g*g+3*g**4)/8*(-8*g*g/9+g*Asig)+(1-g*g)**3/20
        pow_x = acb_mat([[x**j] for j in range(5)])
        contraction = (pow_x.conjugate().transpose()*matrix*pow_x)[0,0].real
        expected = nu**3*nv**4*(1+nv*abs(x)**2)*(-F-arb(22)/2700*cap)
        assert contraction.overlaps(expected)
        assert contraction > 0
    print('General rational-level Gram matches the physical cap, including both collision limits.')


def collision_gram():
    """Check the canonical Gram on the complete critical-endpoint collision faces."""
    ring = fmpq_mpoly_ctx.get(('z','zbar','k'))
    z,zb,k = ring.gens()
    x = sp.Symbol('k')
    for collision in (Q(-1),Q(1)):
        real,imag = lifted_polynomial((Q(-1),collision,Q(1)),Q(0),k,z,zb)
        assert not imag
        diagonal = [sp.S.Zero]*5
        for (i,j,n),value in real.terms():
            assert i == j
            diagonal[i] += R(str(value))*x**n
        for i,value in enumerate(diagonal):
            polynomial = sp.Poly(value,x)
            if i == 0:
                polynomial = polynomial.exquo(sp.Poly((x*x-1)**2,x))
            assert polynomial.eval(0) > 0
            assert polynomial.count_roots(0,sp.oo) == 0
    print('Both full critical-endpoint collision faces passed by exact diagonal Sturm checks.')


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    for filename,digest in SOURCES.items():
        assert hashlib.sha256(Path(__file__).with_name(filename).read_bytes()).hexdigest() == digest
    equality_derivatives()
    constants()
    print('Both equality derivatives and uniform signed comparison constants passed.')
    ctx.prec = 192
    check_inward_monotonicity_obstruction()
    obstruction_slope()
    relative_loss_obstruction()
    search_receipt()
    gram_receipt()
    collision_gram()


if __name__ == '__main__':
    main()
