#!/usr/bin/env python3
"""Bounded mathematical checks; no data acquisition or routing benchmark.

Run from any directory. Writes only checks.json alongside this script.
Proofs and limitations are in RESULTS.md. Python standard library only.
"""
from fractions import Fraction as F
from itertools import product, combinations
from math import log, sin, cos, pi, isclose
from pathlib import Path
import json
import sys


def close(a, b, tol=1e-10):
    assert abs(float(a) - float(b)) <= tol, (a, b)


def tv(p, q):
    return sum(abs(a - b) for a, b in zip(p, q)) / 2


def kl(p, q):
    return sum(a * log(a / b) for a, b in zip(p, q) if a)


def solve(a, b):
    """Small exact rational Gaussian elimination, with explicit singular failure."""
    a = [list(map(F, row)) + [F(v)] for row, v in zip(a, b)]
    n = len(a)
    for j in range(n):
        pivot = next((i for i in range(j, n) if a[i][j]), None)
        if pivot is None:
            raise ValueError('singular')
        a[j], a[pivot] = a[pivot], a[j]
        scale = a[j][j]
        a[j] = [v / scale for v in a[j]]
        for i in range(n):
            if i != j:
                scale = a[i][j]
                a[i] = [x - scale * y for x, y in zip(a[i], a[j])]
    return [row[-1] for row in a]


def main():
    out = {'scope': 'Constructed finite and analytic checks, not empirical identification',
           'log_base': 'natural', 'checks': {}}
    checks = out['checks']

    weights = [F(1), F(2), F(3)]
    normalized = lambda w: [v / sum(w) for v in w]
    assert normalized(weights) == normalized([17 * v for v in weights])
    p = normalized(weights)
    assert sum([p[0] + p[1], p[2]]) == 1
    checks['normalization'] = {'mass': 1, 'common_scale_lost': True,
                                'pushforward_mass_preserved': True}

    # Exact polynomial integral in R2: (1-t)^2(t-1/4).
    coefficients = [F(-1, 4), F(3, 2), F(-9, 4), F(1)]
    integral = sum(c / (i + 1) for i, c in enumerate(coefficients))
    assert integral == 0
    def psi(r, h):
        d = 1 - h
        return h * (d*d-r*r)**2 * (r*r-d*d/4) if r < d else 0
    r, h, eps = F(1, 5), F(2, 5), F(1, 2)
    d = 1 - h
    derivative = 3*h*r*(d*d-r*r)*(d*d-2*r*r)
    close(derivative, .021504)
    step = 1e-6
    finite_derivative = (psi(float(r)+step, float(h)) -
                         psi(float(r)-step, float(h))) / (2*step)
    close(finite_derivative, derivative)
    exterior_count = 0
    for hi in range(20):
        hh = F(hi, 20)
        for ri in range(21):
            rr = F(ri, 20)
            val = psi(rr, hh)
            assert 1 + eps*val > 0 and 1 - eps*val > 0
            if rr >= 1-hh:
                assert val == 0
                exterior_count += 1
        assert psi(1-hh, hh) == 0
        assert psi(hh, F(0)) == 0
    checks['same_exterior_different_interior'] = {
        'exact_radial_integral': str(integral), 'exterior_grid_points': exterior_count,
        'radial_density_derivatives': [float(eps*derivative), -float(eps*derivative)],
        'likelihood_score_derivatives': [float(eps*derivative/(1+eps*psi(r,h))),
                                         float(-eps*derivative/(1-eps*psi(r,h)))]}

    xs = list(product([-1, 1], repeat=3))
    parity = lambda x: x[0]*x[1]*x[2]
    laws = [[(1+eta*parity(x))/8 for x in xs] for eta in [F(3,5),F(-3,5)]]
    marginal_cases = 0
    for size in range(3):
        for subset in combinations(range(3), size):
            for values in product([-1, 1], repeat=size):
                masses = [sum(p for x,p in zip(xs,law)
                              if tuple(x[j] for j in subset)==values) for law in laws]
                assert masses[0] == masses[1] == F(1, 2**size)
                marginal_cases += 1
    close(kl(laws[0], [F(1,8)]*8), kl(laws[1], [F(1,8)]*8))
    assert tv(*laws) == F(3,5)
    checks['joint_ambiguity'] = {'proper_marginal_events': marginal_cases,
                                'tv': float(tv(*laws)), 'same_entropy': True,
                                'parity_expectations': [float(sum(p*parity(x) for x,p in zip(xs,l))) for l in laws]}
    assert not any(x[0]==x[1] and x[1]==x[2] and x[0]!=x[2] for x in xs)
    checks['inconsistent_pair_marginals'] = {'feasible_configurations': 0}

    kernel_cases = 0
    for a,b,t0,t1,s0,s1 in product([F(1,5),F(1,2),F(4,5)], repeat=6):
        p,q = [a,1-a],[b,1-b]
        T,S = [[t0,1-t0],[t1,1-t1]],[[s0,1-s0],[s1,1-s1]]
        joint_p = [p[e]*T[e][i] for e in range(2) for i in range(2)]
        joint_q = [q[e]*S[e][i] for e in range(2) for i in range(2)]
        bound = tv(p,q) + sum(q[e]*tv(T[e],S[e]) for e in range(2))
        assert tv(joint_p,joint_q) <= bound
        kernel_cases += 1
    checks['kernel_stability'] = {'exact_cases': kernel_cases}

    # Relative entropy selects the reference conditional within an observation fiber.
    pE = [.4,.6]
    reference = [.1,.4,.4,.1]
    selected = [.08,.32,.48,.12]
    assert isclose(sum(selected),1)
    maximum_residual = 0
    for a,b in product(range(21),repeat=2):
        cond = [a/20,b/20]
        pp = [pE[e]*v for e in range(2) for v in [cond[e],1-cond[e]]]
        residual = abs(kl(pp, reference) - kl(pp, selected) - kl(selected, reference))
        maximum_residual = max(maximum_residual,residual)
        assert kl(pp,reference) >= kl(selected,reference)-1e-12
    assert maximum_residual < 1e-12
    checks['relative_entropy_completion'] = {'competitors':441,
        'selected_joint':selected, 'chain_identity_max_residual':maximum_residual,
        'unobserved_conditionals_from_reference':[.2,.8]}

    def extension(b0,b1,middle):
        return solve([[1+middle,-middle],[-middle,1+middle]],[b0,b1])
    original = extension(F(1,5),F(4,5),F(1))
    changed = extension(F(1,5),F(4,5),F(1,10))
    assert original == [F(2,5),F(3,5)]
    assert changed == [F(1,4),F(3,4)]
    graph_cases = 0
    for b0,b1,b2,b3 in product([F(0),F(1,4),F(1,2),F(1)],repeat=4):
        u,v=extension(b0,b1,F(1)),extension(b2,b3,F(1))
        assert max(abs(x-y) for x,y in zip(u,v))<=max(abs(b0-b2),abs(b1-b3))
        complements=extension(1-b0,1-b1,F(1))
        assert all(x+y==1 for x,y in zip(u,complements))
        graph_cases += 1
    try:
        solve([[1,-1],[-1,1]],[0,0])
        raise AssertionError('unanchored graph unexpectedly unique')
    except ValueError:
        pass
    checks['graph_extension']={'unit_weights':list(map(float,original)),
       'changed_middle_weight':list(map(float,changed)), 'stability_cases':graph_cases,
       'unanchored_component_singular':True}

    x=.5
    du_dx=1+2*x
    dF_du=1/du_dx
    g_uu=1/du_dx**2
    gradient_u=dF_du/g_uu
    close(g_uu*gradient_u**2,1)
    score_u=-2/du_dx**2
    checks['coordinate_metric_and_measure']={'transformed_log_density_derivative':score_u,
        'correct_gradient_squared_norm':g_uu*gradient_u**2,
        'new_euclidean_metric_squared_norm':dF_du**2}
    checks['derivative_instability']=[{'n':n,'uniform_density_error':1/n,
        'derivative_at_zero':2*pi*n/n} for n in [2,10,100,1000]]

    fisher_cases = 0
    for p0,err in product([F(1,10),F(1,2),F(9,10)],
                          [F(0),F(1,10),F(49,100),F(1,2)]):
        pp=[p0,1-p0]
        v=[F(1),F(-1)]
        kp=[(1-err)*pp[0]+err*pp[1],err*pp[0]+(1-err)*pp[1]]
        kv=[1-2*err,2*err-1]
        gp=sum(a*a/b for a,b in zip(v,pp))
        gk=sum(a*a/b for a,b in zip(kv,kp))
        assert 0<=gk<=gp
        if p0==F(1,2):
            assert gk/gp==(1-2*err)**2
        fisher_cases+=1
    t=1e-4
    kl_quadratic_ratio=kl([.5+t,.5-t],[.5,.5])/(.5*t*t*4)
    close(kl_quadratic_ratio,1,1e-7)
    checks['fisher_contraction']={'cases':fisher_cases,
        'visibility_at_error_049':.0004,'inverse_error_amplification':50,
        'KL_over_half_Fisher_quadratic':kl_quadratic_ratio}

    # Every pair of positive radial-depth grid points: geometric identities.
    geometry_cases=0
    for r,d,c in product([F(1,5),F(2,5),F(4,5)],repeat=3):
        assert c*r/(c*d)==r/d
        close(log(float(c*r/(c*d))),log(float(r/d)))
        close(log(float(d/r)),-log(float(r/d)))
        assert (d/r)*(r/d)==1  # swap volume factors compose to one
        geometry_cases+=1
    r,d=F(1,2),F(1,4)
    assert r-d!=r*r-d*d
    checks['geometry']={'contraction_and_swap_cases':geometry_cases,
        'nonlinear_height_arms':[float(r-d),float(r*r-d*d)],
        'exterior_volume':2*pi/3,'interior_volume':pi/3}

    # A fixed quotient law can have incompatible hidden branch laws.
    quotient=[.3,.7]
    hidden1=[.2,.8]
    hidden2=[.8,.2]
    joint1=[quotient[i]*v for i in range(2) for v in [hidden1[i],1-hidden1[i]]]
    joint2=[quotient[i]*v for i in range(2) for v in [hidden2[i],1-hidden2[i]]]
    residual=kl(joint1,joint2)-sum(quotient[i]*kl([hidden1[i],1-hidden1[i]],
                         [hidden2[i],1-hidden2[i]]) for i in range(2))
    close(residual,0)
    checks['fold_disintegration']={'same_quotient':quotient,
                                  'joint_KL':kl(joint1,joint2), 'chain_residual':residual}

    # Diagonal observations cannot identify coherence; PSD via eigenvalues.
    for coherence in [0,.2,-.2,.5]:
        assert .5-abs(coherence)>=0
    checks['algebraic_completion']={'same_diagonal':[.5,.5],
       'coherences_checked':[0,.2,-.2,.5], 'all_positive_semidefinite':True}

    # Exact finite logical pseudometric, and incomparable preservation profiles.
    bits=list(product([0,1],repeat=2))
    tests=[lambda x:x[0],lambda x:x[1],lambda x:x[0]^x[1]]
    dist=lambda x,y:sum(F(1,3)*(q(x)!=q(y)) for q in tests)
    for x,y,z in product(bits,repeat=3):
        assert dist(x,z)<=dist(x,y)+dist(y,z)
    x=(0,0)
    assert tests[0](x)==tests[0]((0,1)) and tests[2](x)!=tests[2]((0,1))
    assert tests[2](x)==tests[2]((1,1)) and tests[0](x)!=tests[0]((1,1))
    checks['logical_metric']={'triangle_cases':64,'incomparable_invariances':True}

    # End-to-end consistency construction: cone addresses, graph, joint, slopes.
    addresses=[(F(1),F(0)),(F(1,4),F(1,4)),
               (F(1,4),F(1,2)),(F(1,2),F(1,2))]  # r,h; theta=0
    assert all(addresses[i][0]==1-addresses[i][1] for i in [0,3])
    assert all(addresses[i][0]<1-addresses[i][1] for i in [1,2])
    interior=solve([[2,-1],[-1,2]],[F(1,5),F(4,5)])
    f=[F(1,5),*interior,F(4,5)]
    assert f==[F(1,5),F(2,5),F(3,5),F(4,5)]
    assignments=list(product([0,1],repeat=4))
    joint=[]
    for assignment in assignments:
        mass=F(1)
        for probability,bit in zip(f,assignment):
            mass*=probability if bit else 1-probability
        joint.append(mass)
    assert sum(joint)==1
    for i in range(4):
        assert sum(p for x,p in zip(assignments,joint) if x[i])==f[i]
    entropy=lambda p:-p*log(p)-(1-p)*log(1-p)
    edge_length=F(1,4)
    slopes={
        'probability':float((f[2]-f[1])/edge_length),
        'entropy':float((entropy(f[2])-entropy(f[1]))/edge_length),
        'relative_entropy':float((kl([f[2],1-f[2]],[.5,.5])-
                                  kl([f[1],1-f[1]],[.5,.5]))/edge_length),
        'event_log_likelihood':float(log(f[2]/f[1])/edge_length)}
    close(slopes['probability'],.8)
    close(slopes['entropy'],0)
    close(slopes['relative_entropy'],0)
    close(slopes['event_log_likelihood'],4*log(1.5))
    changed=solve([[F(11,10),F(-1,10)],[F(-1,10),F(11,10)]],
                  [F(1,5),F(4,5)])
    assert (changed[1]-changed[0])/edge_length==2
    checks['complete_finite_binding']={'joint_states':len(joint),
        'joint_mass':str(sum(joint)), 'interior_probabilities':list(map(float,interior)),
        'interior_edge_length':float(edge_length),'slopes':slopes,
        'changed_conductance_probability_slope':2,
        'joint_independence_is_supplied':True}

    out['check_groups']=len(checks)
    out['status']='passed'
    if '--write-json' in sys.argv:
        target=Path(__file__).with_name('checks.json')
        target.write_text(json.dumps(out,indent=2)+'\n')
        print(json.dumps({'status':'passed','check_groups':len(checks),'results':str(target)}))
    else:
        print(json.dumps({'status':'passed','check_groups':len(checks)}))


if __name__=='__main__':
    main()
