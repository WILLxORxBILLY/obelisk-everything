"""Recover supports from five probes and a spatially uniform local quadratic response."""
from collections import Counter
from fractions import Fraction as Q

from source_side import HOSTS, blind_forecast, dot, emit, fixture, mix, mv, receive, rref, saturate
from baseline import solve
from one_pad import ordered_buttons
from one_pad_power import power_reads


def combine(writes,weights):
    return [dot(col,weights) for col in zip(*writes)]


def nonlinear_reads(model,walk,family,inputs,traces):
    # inputs are ten ordinary launch coefficients. Reconstruct nonlinear
    # amplitudes in the baseline frame using two power-only exposures.
    sources = emit(model,family)
    preps = [combine(sources,weights) for weights in inputs]
    full = [mix(family,saturate(q)) for q in preps]
    half = [mix(family,saturate([x/2 for x in q])) for q in preps]
    readings = receive(model,walk,full+half)
    out = []
    for weights,one,other in zip(inputs,readings,readings[len(inputs):]):
        base = combine(traces,weights)
        recovered = []
        for h,p,r in zip(base,[v*v for v in one],[v*v for v in other]):
            if not h:
                raise ValueError('A dark linear reference leaves the power-only sign ambiguous.')
            z = (3*h*h+p-16*r)/(2*h)
            recovered.append(h-z)
        out.append(recovered)
    return out


def quarters(basis):
    return [[Q(j==i,4) for j in range(10)] for i in basis]


def measures(model,walk,family,basis,traces):
    pump = [Q(k,256) for k in [2,3,5,7,11,13,17,19,23,0]]
    probes = quarters(basis)
    joint = [[a+b for a,b in zip(pump,probe)] for probe in probes]
    reads = nonlinear_reads(model,walk,family,[pump,*probes,*joint],traces)
    crosses = [[4*(a+b-c) for a,b,c in zip(reads[0],alone,both)]
               for alone,both in zip(reads[1:6],reads[6:])]
    return crosses,combine(traces,pump)


def full_calibration(model,walk,family,basis,traces):
    probes = quarters(basis)
    pairs = [(i,j) for i in range(5) for j in range(i,5)]
    doubles = [[a+b for a,b in zip(probes[i],probes[j])] for i,j in pairs]
    reads = nonlinear_reads(model,walk,family,probes+doubles,traces)
    products = {(i,j): [16*(a+b-c) for a,b,c in zip(reads[i],reads[j],both)]
                for (i,j),both in zip(pairs,reads[5:])}
    for t in range(1,42):
        crosses = [[sum(t**i * products[min(i,j),max(i,j)][k] for i in range(5))
                    for k in range(5)] for j in range(5)]
        inferred = decode(traces,basis,crosses)
        if inferred is not None:
            pump = [sum(t**i * traces[j][k] for i,j in enumerate(basis)) for k in range(5)]
            return inferred,crosses,pump
    raise AssertionError('An invertible source basis must separate within 41 offline choices.')


def trim(poly):
    while poly and not poly[-1]:
        poly.pop()
    return poly


def divide(p, q):
    remainder = p.copy()
    quotient = [Q(0)]*max(0,len(p)-len(q)+1)
    while len(remainder)>=len(q):
        offset = len(remainder)-len(q)
        coeff = remainder[-1]/q[-1]
        quotient[offset] = coeff
        for j, value in enumerate(q):
            remainder[j+offset] -= coeff*value
        trim(remainder)
    return quotient, remainder


def gcd(p,q):
    while q:
        _,remainder = divide(p,q)
        p,q = q,remainder
    return [a/p[-1] for a in p]


def annihilator(operator,x):
    # Smallest monic polynomial P with P(operator)x=0.
    powers = [list(x)]
    for _ in range(5):
        y = mv(operator,powers[-1])
        if len(rref([*powers,y])[1]) == len(powers):
            _,rows = rref(powers)
            matrix = [[v[i] for v in powers] for i in rows]
            coeff = solve(matrix,[y[i] for i in rows])
            return [-a for a in coeff]+[Q(1)]
        powers.append(y)
    raise ArithmeticError('degree exceeds receiver dimension')


def decode(traces,basis,crosses):
    # Inputs are anonymous receiver rows. No emission coordinates enter here.
    op = [solve([traces[i] for i in basis],col) for col in zip(*crosses)]
    all_modes = annihilator(op,[sum(col) for col in zip(*traces)])
    if len(all_modes) != 6:
        return None
    atoms = [(all_modes,())]
    for i,trace in enumerate(traces):
        poly = annihilator(op,trace)
        parts = []
        for factor,members in atoms:
            shared = gcd(factor,poly)
            rest,remainder = divide(factor,shared)
            assert not remainder
            if len(shared)>1:
                parts.append((shared,members+(i,)))
            if len(rest)>1:
                parts.append((rest,members))
        atoms = parts
    return sorted(members for factor,members in atoms for _ in range(len(factor)-1))


def predict_new_double(traces,basis,crosses,pump):
    operator = [solve([traces[i] for i in basis],col) for col in zip(*crosses)]
    target = [(a+b)/4 for a,b in zip(traces[3],traces[9])]
    powers = [pump]
    for _ in range(5):
        powers.append(mv(operator,powers[-1]))
    # In source coordinates q=r(p)*p. Thus q^2=r(p)^2*p^2.
    poly = solve(list(zip(*powers[:5])),target)
    value = powers[1]
    for _ in range(2):
        orbit = [value]
        for _ in range(4):
            orbit.append(mv(operator,orbit[-1]))
        value = combine(orbit,poly)
    return [(v-w/2)**2 for v,w in zip(target,value)]


def six_power_test(model,walk,traces,selection):
    i,j = selection
    inputs = [[Q(k==i,2) for k in range(10)], [Q(k==j,2) for k in range(10)]]
    inputs.append([a+b for a,b in zip(*inputs)])
    for family in ('pair','triple','refit'):
        first,second,both = nonlinear_reads(model,walk,family,inputs,traces)
        residual = [a+b-c for a,b,c in zip(first,second,both)]
        assert any(residual) == (family != 'pair')


def support_score(model,host):
    walk = model.Walk(host,delayed=False)
    off,_ = power_reads(model,walk,ordered_buttons(model),False)
    traces = list(zip(*off))
    _,basis = rref(list(zip(*traces[:9])))
    if len(basis) != 5:
        assert host.name == 'MonotoneNull'
        return 'abstain'
    six_power_test(model,walk,traces,blind_forecast(traces)['buttons'])
    result = []
    for family in ('pair','triple','shear','collision'):
        crosses,pump = measures(model,walk,family,basis,traces)
        inferred = decode(traces,basis,crosses)
        if family == 'collision':
            assert inferred is None
            inferred,crosses,pump = full_calibration(model,walk,family,basis,traces)
        prediction = predict_new_double(traces,basis,crosses,pump)
        # Score only after decoding and holding the tenth button out of the pump and all probes.
        sources = emit(model,family)
        challenge = [(a+b)/4 for a,b in zip(sources[3],sources[9])]
        measured, = receive(model,walk,[mix(family,saturate(challenge))])
        assert [v*v for v in measured] == prediction
        actual = sorted(tuple(i for i,v in enumerate(col) if v) for col in zip(*sources))
        assert inferred == actual
        arities = [sum(i in s for s in inferred) for i in range(10)]
        result.append((family,dict(Counter(arities)),arities[-1]))
        constant = [[Q(v) for v in traces[i]] for i in basis]
        assert decode(traces,basis,constant) is None
    return result


if __name__ == '__main__':
    model = fixture(5)
    for factory in HOSTS:
        host = factory(5)
        print(host.name,support_score(model,host))
