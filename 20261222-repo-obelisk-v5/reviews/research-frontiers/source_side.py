"""Frozen endpoint-blind source-side saturation and bucket tests at five depths."""
import argparse
import hashlib
import json
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
from pathlib import Path

from one_pad import HOSTS, fixture, ordered_buttons, read_rows, rref


SEALED = "4decfdbf4873b6328413fe82e3eb956340959660abdd519b5f6b760b48a21313"


def dot(row, col):
    return sum(a*b for a, b in zip(row, col))


def mv(matrix, x):
    return [dot(row, x) for row in matrix]


def saturate(x):
    assert all(0 <= a <= 1 for a in x)
    return [a-a*a/2 for a in x]


def emit(model, family):
    pure = [[Q(i in edge) for i in range(5)] for edge in ordered_buttons(model)]
    if family == 'pair':
        return pure
    if family in ('triple','refit'):
        triples = [[1-a for a in x] for x in pure]
        if family == 'refit':
            # The first two frozen buttons are disjoint and omit coordinate 3.
            for x in triples:
                x[3] /= 2
        return triples
    target, donor = {'shear': (1,2), 'collision': (2,4)}[family]
    for x in pure:
        x[target] += x[donor]/2
    return pure


def mix(family, x):
    if family in ('triple','refit'):
        if family == 'refit':
            x = x.copy()
            x[3] *= 2
        return [sum(x)/3-a for a in x]
    if family in ('shear','collision'):
        target, donor = (1,2) if family == 'shear' else (2,4)
        x = x.copy()
        x[target] -= x[donor]/2
    return x


def effective_launch(model, z):
    # Evaluate the fixed downstream transfer on a prepared source z in the
    # observable exterior subspace. B^T (BB^T)^-1 is a right inverse, since
    # BB^T=3I+J. Exterior vectors in ker B stay outside until the reset.
    v = [(a-sum(z)/8)/3 for a in z]
    return [v[i]+v[j] for i,j in model.PAIRS]


def receive(model, walk, sources):
    loads = [effective_launch(model, z) for z in sources]
    den = lcm(*(v.denominator for load in loads for v in load))
    states = []
    for load in loads:
        state = [0]*walk.size
        for edge, v in zip(model.PAIRS,load):
            state[walk.cells[0,edge]] = int(den*v)
        states.append(state)
    for _ in range(model.WRITE_TICKS):
        states, den = walk.advance(states,den)
    for state in states:
        state[:walk.exterior_size] = [0]*walk.exterior_size
    traces = [[] for _ in sources]
    for _ in range(5):
        states, den = walk.advance(states,den)
        for trace, state in zip(traces,states):
            trace.append(Q(state[walk.cells[1,(0,1)]],den))
    return traces


def baseline(model, host):
    ticks = read_rows(model,host)
    columns = list(zip(*ticks))
    return [list(columns[model.PAIRS.index(edge)]) for edge in ordered_buttons(model)]


def button_sums(traces):
    sums = {}
    for i,j in combinations(range(10),2):
        key = tuple(a+b for a,b in zip(traces[i],traces[j]))
        sums.setdefault(key,[]).append((i,j))
    return sums


def geometry(traces):
    adjacent = {group[0] for group in button_sums(traces).values() if len(group)==1}
    stars = [set(s) for s in combinations(range(10),4)
             if all(edge in adjacent for edge in combinations(s,2))]
    assert len(stars)==5
    return adjacent,stars


def blind_forecast(traces):
    if len(rref(traces)[1]) != 5:
        return {'abstain': True}
    i,j = min(pair for group in button_sums(traces).values() if len(group)>1 for pair in group)
    together = [a+b for a,b in zip(traces[i],traces[j])]
    pair = [3*x/8 for x in together]
    triple = [x/8+sum(row)/24 for x,row in zip(together,zip(*traces))]
    return {'buttons':[i,j], 'pair':list(map(str,pair)), 'triple':list(map(str,triple))}


def verify(model, host, forecast):
    walk = model.Walk(host,delayed=False)
    # The dark host cannot choose a pair from data. Exercise the same hardware
    # on buttons 0,1 as a control without counting this as identification.
    i,j = forecast.get('buttons',[0,1])
    powers = {}
    pure = emit(model,'pair')
    missing, = (k for k in range(5) if not (pure[i][k] or pure[j][k]))
    # A reciprocal unitary retarder with round trip I-vv^T and v=e_missing-w,
    # where w is unit norm and orthogonal to the two disjoint source vectors.
    w = [Q(0)]*5
    for edge in (pure[i],pure[j]):
        left,right = [k for k,a in enumerate(edge) if a]
        w[left],w[right] = Q(1,2),Q(-1,2)
    v = [Q(k==missing)-a for k,a in enumerate(w)]
    assert dot(v,v)==2
    for family in ('pair','triple'):
        sources = emit(model,family)
        x,y = sources[i],sources[j]
        assert dot(x,y) == (0 if family == 'pair' else 1)
        joint = [(a+b)/2 for a,b in zip(x,y)]
        difference = [(a-b)/2 for a,b in zip(x,y)]
        assert dot(joint,joint)-dot(difference,difference) == dot(x,y)
        assert dot(x,y)-dot(x,v)*dot(y,v) == 0
        if family == 'triple':
            # A fixed positive gain before the nonlinearity, undone after it,
            # reproduces the pair's disjoint double as well as its baseline.
            gains = [Q(1,2) if k==missing else Q(1) for k in range(5)]
            clipped = saturate([g*a for g,a in zip(gains,joint)])
            response = mix(family,[a/g for a,g in zip(clipped,gains)])
            assert response == [3*(a+b)/8 for a,b in zip(pure[i],pure[j])]
        limited = saturate(joint)
        trace, = receive(model,walk,[mix(family,limited)])
        expected = list(map(Q,forecast[family])) if family in forecast else [Q(0)]*5
        assert trace == expected
        powers[family] = [v*v for v in trace]
        # A fixed linear source operation proportional to identity commutes
        # with the mixer. Check it on this physical launch.
        assert mix(family,joint) == [(a+b)/2 for a,b in zip(emit(model,'pair')[i],emit(model,'pair')[j])]
    gap = max(abs(a-b) for a,b in zip(powers['pair'],powers['triple']))
    if forecast.get('abstain'):
        assert host.name == 'MonotoneNull' and gap == 0
    else:
        assert gap > 0
    return gap, powers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage',choices=['forecast','score'])
    parser.add_argument('file',type=Path)
    args = parser.parse_args()
    model = fixture(5)
    if args.stage == 'forecast':
        data = {}
        for factory in HOSTS:
            host = factory(5)
            data[host.name] = blind_forecast(baseline(model,host))
        with args.file.open('x') as stream:
            json.dump(data,stream,sort_keys=True)
            stream.write('\n')
        digest = hashlib.sha256(args.file.read_bytes()).hexdigest()
        assert digest == SEALED
        print(digest)
    else:
        raw = args.file.read_bytes()
        if hashlib.sha256(raw).hexdigest() != SEALED:
            raise SystemExit('Sealed forecast mismatch')
        data = json.loads(raw)
        for factory in HOSTS:
            host = factory(5)
            gap,powers = verify(model,host,data[host.name])
            print(host.name, data[host.name].get('buttons'), 'power gap', float(gap),
                  'first powers', *(float(p[0]) for p in powers.values()))


if __name__ == '__main__':
    main()
