"""Finite and arithmetic checks for geometric-dynamics-investigation.md.

No dependencies or downloaded code. These checks do not certify the cited papers.
"""

from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import atanh, cos, isclose, log, pi, sin, sqrt


def close(a, b, tol=1e-9):
    assert isclose(float(a), float(b), rel_tol=tol, abs_tol=tol), (a, b)


def entropy(probabilities):
    return -sum(float(p) * log(float(p)) for p in probabilities if p)


def binary_entropy(p):
    assert -1e-12 <= p <= 1+1e-12, p
    p = min(1, max(0, p))
    return entropy((p, 1 - p))


def geometry():
    count = 0
    for r, depth, angle in product((0.3, 0.6, 0.9), (0.1, 0.2), (0.0, 0.7, 2.0)):
        rho = sqrt(r * r - depth * depth)
        x, y = rho * cos(angle), rho * sin(angle)
        close(x*x + y*y + depth*depth, r*r)
        # Cartesian image Jacobian with respect to (r, angle, h).
        determinant = -(r / rho * cos(angle) * rho * cos(angle)
                        + r / rho * sin(angle) * rho * sin(angle))
        close(determinant, -r)
        for scale in (0.25, 0.5, 0.75):
            close(log(scale*r/(scale*depth)), log(r/depth))
        close(log(r/depth), -log(depth) - (-log(r)))
        close((1-r*r)/4, ((1+r)/2)*((1-r)/2))
        assert binary_entropy((1+depth)/2) >= binary_entropy((1+r)/2)
        count += 1
    # C=cone in canon; do not confuse it with the archive's shell C.
    close(2*pi/3, 2*pi * (F(1, 2) - F(1, 6)))
    return count


def metrics():
    count = 0
    for r in (0.2, 0.7, 0.95, 0.999):
        radial = 1/(4*(1-r*r))
        tangential = (
            r*r/4,                       # Bures
            r*atanh(r)/4,                # BKM, same radial normalization
            (1-sqrt(1-r*r))/2,           # Wigner-Yanase
            r*r/(4*(1-r*r)),             # maximal Petz
        )
        for angular in tangential:
            scale, speed = sqrt(radial)/angular, sqrt(radial)*angular
            close(scale*speed, radial)
            count += 1
        a, b = 4*(1-r*r), 8/r-16*r
        s, m = 1/(4*r*r*(1-r*r)), r*r
        close(s*m, 1/a)
        # L r^2 from divergence form: 1/r^2 d_r[8 r^3(1-r^2)].
        close(a*2+b*2*r, 24-40*r*r)
        # The same test for Bures Laplace-Beltrami is different.
        b_bures = 8*(1-r*r)/r-4*r
        close(a*2+b_bures*2*r, 24-32*r*r)
    # Radial asymptotics of scale and speed, not a numerical Feller proof.
    epsilon = 1e-7
    r = 1-epsilon
    close(epsilon/(4*r*r*(1-r*r)), 1/8, 1e-6)
    return count


def loop(state, axis, amount, coupling=F(1)):
    u, v, z = state
    if axis == 0:
        return u+amount, v, z
    return u, v+amount, z+coupling*u*amount


def memory_and_acquisition():
    a, b = F(2, 3), F(3, 5)
    protocols = (
        ((0,a),(1,b),(0,-a),(1,-b)),
        ((1,b),(0,a),(1,-b),(0,-a)),
    )
    for sign, protocol in zip((1,-1), protocols):
        state = (F(0), F(0), F(0))
        for axis, amount in protocol:
            state = loop(state, axis, amount)
        assert state == (0, 0, sign*a*b)
    count = 0
    # Pair sources choose one of two bins in each of two groups.
    # Derive log-empty from the four source outcomes, not a quadratic surrogate.
    for theta, attenuation, rate in product((F(-1,2),F(0),F(1,2)),
                                           (F(1,4),F(1,2),F(1)), (F(1),F(3))):
        pair = {(i,j): (1+theta*(1 if i==j else -1))/4
                for i,j in product(range(2), repeat=2)}
        assert sum(pair.values()) == 1
        assert all(sum(pair[i,j] for j in range(2)) == F(1,2) for i in range(2))
        background = (F(1,3), F(2,3), F(4,3), F(5,3))
        logs = {}
        for i,j in product(range(2), repeat=2):
            no_click = sum(p*(1-attenuation*(ii==i))*(1-attenuation*(jj==j))
                           for (ii,jj),p in pair.items())
            logs[i,j] = -attenuation*(background[i]+background[j+2])+rate*(no_click-1)
        contrast = logs[0,0]-logs[0,1]-logs[1,0]+logs[1,1]
        assert contrast == rate*attenuation**2*theta
        count += 1
    # Unknown coupling leaves theta equally likely +/-a0 given known actions.
    a0 = F(1,2)
    joint = defaultdict(F)
    for theta in (-a0,a0):
        for first,second,target in product((-1,1),repeat=3):
            joint[first,second,target] += F(1,2)*(1+theta*first*second)/4*(1+theta*target)/2
    assert sum(joint.values()) == 1
    for endpoint in (0,1):
        for observed,target in product((-1,1), repeat=2):
            assert sum(p for xyz,p in joint.items() if xyz[endpoint]==observed and xyz[2]==target)==F(1,4)
    agreement = sum(p for (first,second,target),p in joint.items() if first*second==target)
    assert agreement == (1+a0*a0)/2
    gain = log(2)-binary_entropy(agreement)
    assert gain > 0
    # Exact predictive factorization differs from mere readout nonzero.
    observation = lambda w: w[0]
    prediction = lambda w: w[1]
    assert observation((0,0)) == observation((0,1))
    assert prediction((0,0)) != prediction((0,1))
    return count, gain/log(2)


def affine_compose(left, right):
    a,b = left
    c,d = right
    return a*c, a*d+b


def overlaps():
    maps = tuple((F(1,2), F(i,4)) for i in range(3))
    assert affine_compose(maps[0],maps[2]) == affine_compose(maps[1],maps[0])
    weights = (F(1,4),F(1,2),F(1,4))
    law = {F(0): F(1)}
    for n in range(1,9):
        updated = defaultdict(F)
        for b,mass in law.items():
            for (_,offset),weight in zip(maps,weights):
                updated[b/2+offset] += mass*weight
        law = dict(updated)
        size = 2**n
        expected = {F(k,2*size): F(min(k+1,2*size-1-k),size*size)
                    for k in range(2*size-1)}
        assert law == expected
        assert n*log(2)-1e-12 <= entropy(law.values()) <= (n+1)*log(2)+1e-12
    # Explicit CPTP reset mixtures realize a shifted Cantor subsystem.
    delta = F(1,5)
    for fixed_point in (delta,1-delta):
        for z in (delta,F(1,2),1-delta):
            following = z/3+F(2,3)*fixed_point
            assert delta <= following <= 1-delta
    # Triangular continuous density satisfies the transfer equation away from knots.
    density = lambda x: 4*x if 0 <= x <= .5 else (4*(1-x) if .5 < x <= 1 else 0)
    for k in range(1,100):
        x = k/100
        rhs = sum(float(w)*2*density(2*x-i/2) for i,w in enumerate(weights))
        close(density(x), rhs)
    return 8


def cube_information():
    count = 0
    for dimension in (1,2,3):
        states = tuple(product((0,1),repeat=dimension))
        size = len(states)
        for noise in (0.0,.1,.25,.4,.5):
            kernel = [[noise**sum(a!=b for a,b in zip(x,y)) *
                       (1-noise)**sum(a==b for a,b in zip(x,y)) for x in states]
                      for y in states]
            for bits in range(2**size):
                f = [(bits>>i)&1 for i in range(size)]
                conditional = [sum(row[i]*f[i] for i in range(size)) for row in kernel]
                information = binary_entropy(sum(f)/size)-sum(binary_entropy(p) for p in conditional)/size
                assert information <= log(2)-binary_entropy(noise)+1e-12
                count += 1
    # Correlated repeated input violates that universal cube bound.
    noise = F(1,4)
    conditional_entropy = 0.0
    for y in product((0,1),repeat=3):
        likelihood = []
        for hidden in (0,1):
            likelihood.append(noise**sum(v!=hidden for v in y)*(1-noise)**sum(v==hidden for v in y))
        p_y = sum(likelihood)/2
        conditional_entropy += float(p_y)*binary_entropy(likelihood[1]/sum(likelihood))
    correlated_information = log(2)-conditional_entropy
    assert correlated_information > log(2)-binary_entropy(noise)
    return count, correlated_information/log(2)


def ssep():
    """Exact generator/covariance identities for all starts, N=4 and 6, rate 1."""
    count = 0
    for n in (4,6):
        states = tuple(product((0,1),repeat=n))

        def generator(observable, eta):
            result = F(0)
            for i in range(n):
                j=(i+1)%n
                changed=list(eta)
                changed[i],changed[j]=changed[j],changed[i]
                result += observable(tuple(changed))-observable(eta)
            return result

        # Nonproduct preparation exercises both the covariance and source terms.
        ensembles = [{eta:F(1)} for eta in states]
        ensembles.append({eta:F(k+1,len(states)*(len(states)+1)//2) for k,eta in enumerate(states)})
        for law in ensembles:
            mean=[sum(mass*eta[i] for eta,mass in law.items()) for i in range(n)]
            cov={(i,j):sum(mass*eta[i]*eta[j] for eta,mass in law.items())-mean[i]*mean[j]
                 for i,j in product(range(n),repeat=2) if i!=j}
            dmean=[sum(mass*generator(lambda eta:eta[i],eta) for eta,mass in law.items()) for i in range(n)]
            for i in range(n):
                assert dmean[i]==mean[(i-1)%n]+mean[(i+1)%n]-2*mean[i]
                for j in range(i+1,n):
                    dc=sum(mass*generator(lambda eta:eta[i]*eta[j],eta) for eta,mass in law.items())-dmean[i]*mean[j]-mean[i]*dmean[j]
                    dual=F(0)
                    for k in ((i-1)%n,(i+1)%n):
                        if k!=j:
                            dual+=cov[k,j]-cov[i,j]
                    for k in ((j-1)%n,(j+1)%n):
                        if k!=i:
                            dual+=cov[i,k]-cov[i,j]
                    adjacent=(i-j)%n in (1,n-1)
                    assert dc==dual-int(adjacent)*(mean[i]-mean[j])**2
                    count+=1
        phi=[sqrt(2)*sin(2*pi*i/n) for i in range(n)]
        eta=tuple(i%2 for i in range(n))
        activity=sum((phi[(i+1)%n]-phi[i])**2*(eta[i]-eta[(i+1)%n])**2 for i in range(n))/n
        close(activity,4*sin(pi/n)**2)
        assert sum(p*(1-p) for p in eta)==0 and activity>0
    return count


def main():
    results={"geometry_cases":geometry(),"metric_identities":metrics(),
             "memory_acquisition":memory_and_acquisition(),"ifs_levels":overlaps(),
             "cube_information":cube_information(),"ssep_covariance_identities":ssep()}
    print("PASS:",results)


if __name__ == "__main__":
    main()
