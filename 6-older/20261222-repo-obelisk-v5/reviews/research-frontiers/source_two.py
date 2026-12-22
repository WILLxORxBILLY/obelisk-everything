"""Two positive source-side drives identify pure order at the equal-arm baseline."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import isqrt, prod

from source_side import HOSTS, dot, emit, fixture, geometry, mix, receive, rref, saturate
from source_support import combine
from one_pad import ordered_buttons
from one_pad_power import power_reads
from baseline import solve


def anonymous_incidence(traces):
    _,stars = geometry(traces)
    return [[Q(j in star) for star in stars] for j in range(10)]


def determinant(matrix):
    return sum((-1)**sum(i>j for i,j in combinations(p,2)) *
               prod(matrix[i][j] for i,j in enumerate(p))
               for p in permutations(range(len(matrix))))


def plan(traces):
    pair = anonymous_incidence(traces)
    triple = [[1-a for a in x] for x in pair]
    _,basis = rref(list(zip(*pair)))
    weights = [[Q(1,8)]*10, [Q(k,256) for k in (2,3,5,7,11,13,17,19,23,0)]]
    designs = []
    for incidence in [pair,triple]:
        receiver = [solve([incidence[i] for i in basis],row)
                    for row in zip(*(traces[i] for i in basis))]
        designs.append((receiver,[combine(incidence,w) for w in weights]))
    a,b = [[int(v*256) for v in drives[1]] for _,drives in designs]
    matrix = [[(1-2*int(i==j))*(9*x*x-4*b[i]**2) for j,x in enumerate(a)]
              for i in range(5)]
    assert determinant(matrix) == -262224653882880000
    scales = []
    for k,pattern in enumerate(weights):
        h = combine(traces,pattern)
        limits = [Q(1)]
        for receiver,drives in designs:
            u = drives[k]
            # Common upper bound 2 on positive gains relative to the equal-arm gauge.
            limits.append(1/(2*max(u)))
            for baseline_value,row in zip(h,receiver):
                bound = sum(abs(v)*a*a for v,a in zip(row,u))
                assert baseline_value and bound
                limits.append(abs(baseline_value)/(2*bound))
        scales.append(min(limits))
    return designs,weights,scales


def classify(traces,designs,weights,scales,powers):
    residuals = []
    for pattern,scale,power in zip(weights,scales,powers):
        h = combine(traces,pattern)
        amplitudes = [Q(isqrt(p.numerator),isqrt(p.denominator)) for p in power]
        assert [x*x for x in amplitudes] == power
        residuals.append([2*(scale*v-(x if v>0 else -x))/scale**2
                          for v,x in zip(h,amplitudes)])
    fits = []
    for label,(receiver,drives) in zip(('pair','triple'),designs):
        gains = [v/(u*u) for v,u in zip(solve(receiver,residuals[0]),drives[0])]
        predicted = [dot(row,[g*u*u for g,u in zip(gains,drives[1])]) for row in receiver]
        if all(0<g<=2 for g in gains) and predicted==residuals[1]:
            fits.append(label)
    return fits


def run(model,host):
    walk = model.Walk(host,delayed=False)
    rows,_ = power_reads(model,walk,ordered_buttons(model),False)
    traces = list(zip(*rows))
    if len(rref(traces)[1])!=5:
        assert host.name=='MonotoneNull'
        return 'abstain'
    designs,weights,scales = plan(traces)
    for family in ('pair','triple','refit'):
        source = emit(model,family)
        prepared = []
        for pattern,scale in zip(weights,scales):
            raw = [scale*a for a in combine(source,pattern)]
            prepared.append(mix(family,saturate(raw)))
        read = receive(model,walk,prepared)
        powers = [[a*a for a in row] for row in read]
        assert classify(traces,designs,weights,scales,powers) == [
            'pair' if family=='pair' else 'triple']
    return [float(s) for s in scales]


if __name__ == '__main__':
    model = fixture(5)
    for factory in HOSTS:
        host = factory(5)
        print(host.name, run(model,host))
