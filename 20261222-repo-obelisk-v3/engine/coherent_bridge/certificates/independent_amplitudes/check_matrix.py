"""Compare the polynomial residual with the pullback on 20 exact physical matrices."""

import argparse
from functools import cache
from itertools import product

from flint import fmpq
import sympy as sp

from generate import cleared_spectral_paths, gram, monomials, spacing

I, h = sp.I, sp.sqrt(2)
q, b = sp.Rational(1,4), sp.Rational(1,2)
E, z, y = sp.Rational(4,9), 1+2*I, -2+I


def rational(x):
    return fmpq(int(x.p),int(x.q))


def sample(index):
    # Denominators of r,tau,D. The two endpoint-imbalance examples exchange r,tau.
    denominators = ((8,2,8), (16,8,4), (2,8,32), (8,16,4), (2,16,16))
    return tuple(sp.Rational(1,k) for k in denominators[index])


@cache
def path_scale(r, t, angle):
    positions = (-sp.Integer(1), r*angle, t, sp.Integer(1))
    levels = [(rational(x),fmpq(1)) for x in positions]
    rows = cleared_spectral_paths(spacing.paths,levels,(0,3),fmpq(1),fmpq(1))
    scale, imaginary = rows[spacing.path_index[0,0,0,0]]
    assert not imaginary and scale>0
    return sp.Rational(str(scale))


def direct(r, sigma, tau, D, t, site, angle, *, left_face=False):
    k = 1-D
    u = sp.Matrix([-sigma*z-tau*y-k,z,y,1,sp.sqrt(E)])
    v = sp.Matrix([1,sigma,tau,k,0])
    x = [-h,h*r*angle,h*t,h]
    if left_face:
        # Evaluate X in physical increasing level order, including the extra axis.
        order = [0,2,1,3,4]
        u, v = u[order,:], v[order,:]
        x = [x[j] for j in order[:4]]
        site = order.index(site)
    assert sp.expand((v.H*u)[0]) == 0
    nu, nv = (u.H*u)[0].expand(), (v.H*v)[0]
    x.append(x[site])
    # This X equals nu*nv times the normalized physical X.
    X = sp.Matrix(5,5,lambda i,j: sp.simplify(
        (nv*u[i]*u[j].conjugate()-nu*v[i]*v[j])/(1+I*(x[i]-x[j]))))
    w = sp.Matrix([sp.simplify(a*(2+I*xi)/((1+I*xi)**2+2)) for a,xi in zip(v,x)])
    phi = (X*w).applyfunc(sp.simplify)
    return sp.simplify((phi.H*(X+nv*nu*sp.eye(5)/3)*phi)[0])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--sigma-larger", action="store_true")
    mode.add_argument("--left-face", action="store_true")
    options = parser.parse_args()
    reversed_order = options.sigma_larger
    left_face = options.left_face
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")

    def physical(ch):
        r, amplitude, D = sample(ch)
        if left_face:
            near, far = (amplitude, b*amplitude) if ch%2 else (b*amplitude, amplitude)
            D = sp.Integer(0) if ch==0 else sp.Integer(1) if ch==4 else D
            angle = (sp.Rational(-1,2),sp.Rational(1,2),0,sp.Rational(-2,3),sp.Rational(2,3))[ch]
            return r, near, far, D, sp.sympify(angle)
        if reversed_order:
            return r, amplitude, amplitude*b, D, (1-2*q)*(-1)**ch
        return r, b*amplitude, amplitude, D, 2*q-1

    total = {(site,ch): 0 for site,ch in product(range(4),range(5))}
    for e in range(4):
        for site in range(4 if e else 1):
            centered = reversed_order and e == 0
            H, upper = gram(site,e,sigma_larger=centered,left_face=left_face)
            for ch in range(5):
                r,sigma,tau,D,angle = physical(ch)
                if left_face:
                    parameters = (r,angle,sigma/tau,tau,D)
                elif centered:
                    parameters = (r,angle,tau/sigma,sigma,D)
                else:
                    parameters = (r,(1+angle)/2,sigma/tau,tau,D)
                args = tuple(map(rational, parameters))
                zz, yy = (z+I*sigma/h,y+I*tau/h) if e == 0 else (z,y)
                m = [zz**i*yy**j for i,j in monomials(e)]
                form = 0
                for i,j in upper:
                    re, im = (sp.Rational(str(poly(*args))) for poly in H[i][j])
                    value = sp.expand(m[i].conjugate()*(re+I*h*im)*m[j])
                    form += value if i == j else 2*sp.re(value)
                if left_face:
                    second = r*angle
                    form *= (1+2*(second-1)**2)**2 * (1+2*(second+1)**2)**4
                elif centered:
                    second = r*angle
                    form *= (1+2*(second+1)**2)**2 * (1+2*(second-1)**2)**4
                for loc in ([site] if e else range(4)):
                    total[loc,ch] += E**e*form
    for (site,ch), found in total.items():
        r,sigma,tau,D,angle = physical(ch)
        face = sp.Integer(-1 if left_face else 1)
        third = face*r
        scale = path_scale(r,third,angle)*path_scale(r,face,angle)*sp.Rational(3,2)/(1-r)
        expected = scale*(r**12*direct(r,sigma,tau,D,face,site,angle,left_face=left_face)
                          -direct(r,sigma,tau,D,third,site,angle,left_face=left_face))
        assert sp.simplify(found-expected) == 0, (site,ch)
        print(f"Exact matrix agrees for sample={ch} site={site}",flush=True)


if __name__ == "__main__":
    main()
