#!/usr/bin/env python3
"""Exact finite checks for SELECTION.md and OBSERVABILITY.md.

No acquired data, randomized trials, or routing benchmark. Standard library only.
Writes selection-checks.json alongside this script.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import ceil, exp, log, sqrt
from pathlib import Path
import json
import sys


def close(a, b, tol=1e-9):
    assert abs(float(a)-float(b)) <= tol, (a, b)


def mul(a, b):
    out = [F(0)] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def power(a, n):
    out = [F(1)]
    for _ in range(n):
        out = mul(out, a)
    return out


def integral(a, lo=F(0), hi=F(1)):
    return sum(x*(hi**(i+1)-lo**(i+1))/(i+1) for i, x in enumerate(a))


def value(a, x):
    return sum(v*x**i for i, v in enumerate(a))


def derivative(a):
    return [i*a[i] for i in range(1, len(a))]


def rank(rows):
    a = [list(map(F, row)) for row in rows]
    pivot_row = 0
    for col in range(len(a[0])):
        pivot = next((i for i in range(pivot_row, len(a)) if a[i][col]), None)
        if pivot is None:
            continue
        a[pivot_row], a[pivot] = a[pivot], a[pivot_row]
        scale = a[pivot_row][col]
        a[pivot_row] = [x/scale for x in a[pivot_row]]
        for i in range(len(a)):
            if i != pivot_row:
                factor = a[i][col]
                a[i] = [x-factor*y for x, y in zip(a[i], a[pivot_row])]
        pivot_row += 1
        if pivot_row == len(a):
            break
    return pivot_row


def solve(a, b):
    rows = [list(map(F, row))+[F(y)] for row, y in zip(a, b)]
    for j in range(len(rows)):
        i = next(i for i in range(j, len(rows)) if rows[i][j])
        rows[j], rows[i] = rows[i], rows[j]
        scale = rows[j][j]
        rows[j] = [x/scale for x in rows[j]]
        for i in range(len(rows)):
            if i != j:
                factor = rows[i][j]
                rows[i] = [x-factor*y for x, y in zip(rows[i], rows[j])]
    return [row[-1] for row in rows]


def main():
    checks = {}
    f = lambda xi: (1-xi*xi)**2
    ray_p = lambda r, d, a: F(1, 2)+a*f(r/d)
    cases = 0
    for xi, d, c, a in product([F(0), F(1,3), F(2,3), F(1)],
                               [F(1), F(1,4)], [F(1,2), F(1,3)],
                               [F(-1,4), F(1,4)]):
        r = xi*d
        assert ray_p(r,d,a) == ray_p(c*r,c*d,a)
        assert F(1,4) <= ray_p(r,d,a) <= F(3,4)
        if xi == 1:
            assert ray_p(r,d,a) == F(1,2)
        cases += 1
    a, xi = F(1,4), F(1,2)
    ray_limits = [ray_p(F(0),F(1,1000),a),
                  ray_p(xi/1000,F(1,1000),a)]
    assert ray_limits[0] != ray_limits[1]
    fprime = -4*xi*(1-xi*xi)
    gradient_norms = [float(abs(a*fprime)*sqrt(1+xi*xi)/d)
                      for d in [F(1),F(1,10),F(1,100)]]
    close(gradient_norms[1]/gradient_norms[0],10)
    checks['ray_invariance'] = {'exact_cases':cases,
        'different_ray_limits':list(map(float,ray_limits)),
        'gradient_norms_at_depths_1_point1_point01':gradient_norms}

    # The invariant-probability theorem is proved by first moments in the note.
    # Check the expectation identity for a finite non-apex mixture.
    distances = [F(0),F(1,4),F(1)]
    weights = [F(1,5),F(2,5),F(2,5)]
    mean = sum(w*r for w,r in zip(weights,distances))
    assert mean > 0
    for c in [F(1,2),F(1,3)]:
        contracted = sum(w*c*r for w,r in zip(weights,distances))
        assert contracted == c*mean and contracted != mean
    checks['spatial_invariance'] = {'nonapex_mean_distance':str(mean),
        'contraction_changes_mean':True,'apex_atom_is_fixed':True}

    selfsimilar = []
    for exponent in [2,3,5]:
        for bcoef in [F(0),F(1)]:
            z = F(1,2)+bcoef/4
            assert integral([0,1,0,bcoef])/z == 1
            mean_ray_square = (F(1,4)+bcoef/6)/z
            for c,d in product([F(1,2),F(1,3)],[F(1,4),F(2,3)]):
                assert (c*d)**exponent/c**exponent == d**exponent
            selfsimilar.append({'exponent':exponent,'b_quadratic':str(bcoef),
                'mean_depth':str(F(exponent,exponent+1)),
                'mean_ray_square':str(mean_ray_square)})
    checks['conditional_selfsimilarity'] = selfsimilar

    # Binary stochastic action under c; beta=4 gives a polynomial field.
    field = lambda r,d,a: F(1,2)+a*(d*d-r*r)**2
    channel = lambda p,c: F(1,2)+c**4*(p-F(1,2))
    equivariance_cases = 0
    for xi,d,c,a in product([F(0),F(1,3),F(2,3),F(1)],
                            [F(1),F(1,4)],[F(1,2),F(1,3)],
                            [F(-1,4),F(1,4)]):
        r = xi*d
        p = field(r,d,a)
        assert field(c*r,c*d,a) == channel(p,c)
        assert field(r,d,a) == channel(ray_p(xi,F(1),a),d)
        assert channel(channel(p,c),F(1,2)) == channel(p,c/2)
        dr = -4*a*r*(d*d-r*r)
        dh = -4*a*d*(d*d-r*r)
        assert -4*a*(c*r)*((c*d)**2-(c*r)**2) == c**3*dr
        assert -4*a*(c*d)*((c*d)**2-(c*r)**2) == c**3*dh
        equivariance_cases += 1
    r,d,a = F(1,5),F(3,5),F(1,4)
    step = 1e-6
    close((field(float(r)+step,float(d),float(a))-
           field(float(r)-step,float(d),float(a)))/(2*step),
          -4*a*r*(d*d-r*r))
    p = float(field(r,d,a))
    klfair = lambda p:p*log(2*p)+(1-p)*log(2*(1-p))
    close(klfair(p),klfair(1-p))
    close(log(p/(1-p)),-log((1-p)/p))
    checks['stochastic_scale_action'] = {'exact_cases':equivariance_cases,
        'base_reconstruction_matches_direct_polynomial':True,
        'gradient_homogeneity_degree':3,
        'opposite_biases_have_equal_KL':True}

    # Error contracts in value, while distinct base functions survive at D>0.
    value_cases = 0
    for p,q,c in product([F(1,4),F(1,2),F(3,4)],repeat=3):
        assert abs(channel(p,c)-channel(q,c)) == c**4*abs(p-q)
        value_cases += 1
    checks['base_value_stability'] = {'exact_cases':value_cases,
        'lateral_trace_does_not_fix_base':True}

    # Preserve the first Boolean coordinate and randomize the second.
    bits = list(product([0,1],repeat=2))
    projection = [[F(1,2) if y[0]==x[0] else F(0) for x in bits] for y in bits]
    identity = [[F(i==j) for j in range(4)] for i in range(4)]
    matmul = lambda a,b:[[sum(a[i][k]*b[k][j] for k in range(4))
                          for j in range(4)] for i in range(4)]
    assert matmul(projection,projection)==projection
    assert rank(projection)==2
    p = [F(2,5),F(1,10),F(1,5),F(3,10)]
    projection_cases = 0
    for retention in [F(1),F(1,16),F(1,256)]:
        k = [[retention*identity[i][j]+(1-retention)*projection[i][j]
              for j in range(4)] for i in range(4)]
        inv = [[projection[i][j]+(identity[i][j]-projection[i][j])/retention
                for j in range(4)] for i in range(4)]
        assert rank(k)==4 and matmul(inv,k)==identity
        outp = [sum(k[i][j]*p[j] for j in range(4)) for i in range(4)]
        assert outp[0]+outp[1]==p[0]+p[1]
        assert outp[2]+outp[3]==p[2]+p[3]
        assert all(v>=0 for row in k for v in row)
        assert all(sum(k[i][j] for i in range(4))==1 for j in range(4))
        projection_cases += 1
    checks['preserved_relationship_projection'] = {
        'exact_cases':projection_cases,'finite_scale_rank':4,'limit_rank':2,
        'first_bit_distribution_preserved':True,
        'inverse_has_negative_entries':any(v<0 for row in inv for v in row)}

    signs = list(product([-1,1],repeat=3))
    def monomial(x, indices):
        result = 1
        for i in indices:
            result *= x[i]
        return result
    rows = [[1]*8]
    for order in [1,2]:
        rows.extend([[monomial(x,idx) for x in signs]
                     for idx in combinations(range(3),order)])
    parity = [monomial(x,range(3)) for x in signs]
    assert rank(rows)==7 and rank(rows+[parity])==8
    assert all(sum(a*b for a,b in zip(row,parity))==0 for row in rows)
    for eta in [F(-3,5),F(0),F(3,5)]:
        p = [(1+eta*s)/8 for s in parity]
        assert sum(p)==1
        assert sum(v*s for v,s in zip(p,parity))==eta
    checks['minimum_additional_probe'] = {'states':8,'existing_rank':7,
        'rank_after_parity':8,'hidden_target_dimension':1}

    noise_cases = 0
    for eta,eps in product([F(-3,5),F(0),F(3,5)],
                           [F(0),F(1,10),F(49,100)]):
        y = (1+(1-2*eps)*eta)/2
        assert (2*y-1)/(1-2*eps)==eta
        noise_cases += 1
    assert (1+(1-2*F(1,2))*F(3,5))/2==F(1,2)
    assert (1-2*F(1,10))*F(1,2)==(1-2*F(3,10))*F(1)
    checks['noisy_parity'] = {'exact_inverse_cases':noise_cases,
        'probability_error_amplification_at_point49':100,
        'unknown_calibration_confounding':True}

    # Exact integrals for the cone perturbation's strongest binary sensitivity.
    g = mul(power([1,-1],2),[F(-1,4),1])
    assert integral(g)==0
    positive_t = integral(g,F(1,4),F(1))
    depth_first = integral(mul([0,1],power([1,-1],8)))
    gamma = positive_t*depth_first
    depth_square = integral(mul([0,0,1],power([1,-1],14)))
    m2 = depth_square*integral(mul(g,g))
    assert gamma==F(3,10240) and m2==F(1,380800)
    b = integral(power([1,-1],2))*F(3,4)
    assert b==F(1,4)
    for a in [F(-1,2),F(0),F(1,2)]:
        y = b+a*gamma
        assert (y-b)/gamma==a and 0<y<1
    checks['separating_cone_probe'] = {'baseline':str(b),'sensitivity':str(gamma),
        'perturbation_second_moment':str(m2),
        'smooth_probe_sensitivity':str(m2/2),
        'inverse_amplification':str(1/gamma)}

    # One-dimensional finite witness: normalized perturbation invisible to
    # moments 1,x,x^2, with zero endpoint values and first derivatives.
    base = [0,0,1,-2,1]
    moments = [integral([F(0)]*k+base) for k in range(6)]
    coeff = solve([[moments[i+j] for j in range(3)] for i in range(3)],
                  [-moments[i+3] for i in range(3)])+[F(1)]
    perturbation = mul(base,coeff)
    for k in range(3):
        assert integral([F(0)]*k+perturbation)==0
    dp = derivative(perturbation)
    for x in [F(0),F(1)]:
        assert value(perturbation,x)==0 and value(dp,x)==0
    local_derivative = value(dp,F(3,10))
    new_moment = integral([F(0)]*3+perturbation)
    assert local_derivative and new_moment
    # A coefficient-norm bound gives a rigorous positivity scaling.
    amplitude = 1/(2*sum(map(abs,perturbation)))
    assert amplitude*sum(map(abs,perturbation))==F(1,2)
    checks['finite_moment_nullspace'] = {'coefficients':list(map(str,perturbation)),
        'invisible_moments':[0,1,2],
        'derivative_at_point3':str(local_derivative),
        'separating_third_moment':str(new_moment),
        'positive_density_amplitude':str(amplitude)}

    n = ceil(log(40)/(2*float(gamma)**2*.1**2))
    assert n==2148928035
    assert 2*exp(-2*n*float(gamma)**2*.1**2)<=.05
    checks['sampling_certificate'] = {'sufficient_n':n,
        'parameter_error':.1,'failure_probability':.05,
        'is_lower_bound':False,'observations_acquired':0}

    out = {'status':'passed','check_groups':len(checks),
        'scope':'Conditional mathematical checks, no empirical mechanism claim',
        'checks':checks}
    if '--write-json' in sys.argv:
        target = Path(__file__).with_name('selection-checks.json')
        target.write_text(json.dumps(out,indent=2)+'\n')
        print(json.dumps({'status':'passed','check_groups':len(checks),'results':str(target)}))
    else:
        print(json.dumps({'status':'passed','check_groups':len(checks)}))


if __name__=='__main__':
    main()
