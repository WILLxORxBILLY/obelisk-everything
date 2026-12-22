"""One nonlinear double, with competing positive sources allowed to refit the baseline."""
import argparse
import hashlib
import json
from fractions import Fraction as Q
from itertools import product
from math import sqrt
from pathlib import Path

from source_side import (HOSTS, baseline, dot, emit, fixture, geometry, mix, receive, rref, saturate)
from one_pad import ordered_buttons
from one_pad_power import power_reads
from baseline import solve


SEALED = "dd4a99cd0774209a064f7ef48b8493f35ad024c22ea7058d80c822ceb143456c"


def select(traces):
    if len(rref(traces)[1]) < 5:
        return None
    adjacent,stars = geometry(traces)
    i,j = min(adjacent)
    common, = (s for s in stars if i in s and j in s)
    unused = [s for s in stars if not ({i,j} & s)]
    triangle = set(range(10)).difference(*unused)
    assert len(triangle)==3
    return i,j,sorted(common),sorted(triangle)


def predictions(traces):
    selection = select(traces)
    if selection is None:
        return {'abstain': True}
    i,j,common,triangle = selection
    third, = set(triangle)-{i,j}
    # In pair coordinates the common singleton is (b_i+b_j-b_third)/2.
    pair, triple = [], []
    for row in zip(*traces):
        u = row[i]+row[j]
        apex = (u-row[third])/2
        total = sum(row)/4
        pair.append(3*u/8-apex/4)
        # Complementary triples overlap on the two endpoints outside the union.
        # M (1 - b_i - b_j + e_common) = u - apex - 1/3.
        triple.append(3*u/8-(u-apex-total/3)/4)
    return {'buttons':[i,j],'star':common,'triangle':triangle,
            'pair_power':[str(x*x) for x in pair],'triple_power':[str(x*x) for x in triple]}


def min_signed_residual_sq(trace,space):
    gram = [[dot(x,y) for y in space] for x in space]
    assert len(rref(gram)[1]) == len(space)
    best = None
    for signs in product([-1,1], repeat=len(trace)-1):
        candidate = [x*s for x,s in zip(trace,(1,*signs))]
        dots = [dot(row,candidate) for row in space]
        distance = dot(candidate,candidate)-dot(dots,solve(gram,dots))
        best = distance if best is None else min(best,distance)
    return best


def score(model,host,frozen):
    walk = model.Walk(host,delayed=False)
    buttons = ordered_buttons(model)
    off,_ = power_reads(model,walk,buttons,False)
    anonymous = list(zip(*off))
    assert predictions(anonymous)==frozen
    i,j = frozen.get('buttons',[0,2])
    values = []
    traces = []
    for family,subspace in [('pair','star'),('triple','triangle')]:
        sources = emit(model,family)
        joint = [(a+b)/2 for a,b in zip(sources[i],sources[j])]
        trace, = receive(model,walk,[mix(family,saturate(joint))])
        powers = [v*v for v in trace]
        assert powers == list(map(Q,frozen.get(family+'_power',[0]*5)))
        traces.append(powers)
        if not frozen.get('abstain'):
            residual = min_signed_residual_sq(trace,[anonymous[k] for k in frozen[subspace]])
            assert residual > 0
            bound = float(residual/5)
            if all(powers):
                bound = max(bound,sqrt(float(residual/sum(1/p for p in powers))))
            values.append(bound)
    return max(abs(a-b) for a,b in zip(*traces)),values


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', choices=['forecast','score'])
    parser.add_argument('file',type=Path)
    args = parser.parse_args()
    model = fixture(5)
    if args.stage == 'forecast':
        forecasts = {h.name:predictions(baseline(model,h)) for h in (f(5) for f in HOSTS)}
        with args.file.open('x') as stream:
            json.dump(forecasts,stream,sort_keys=True)
            stream.write('\n')
        digest = hashlib.sha256(args.file.read_bytes()).hexdigest()
        assert digest == SEALED
        print(digest)
    else:
        raw = args.file.read_bytes()
        if hashlib.sha256(raw).hexdigest() != SEALED:
            raise SystemExit('Sealed forecast mismatch')
        forecasts = json.loads(raw)
        for f in HOSTS:
            host = f(5)
            forecast = forecasts[host.name]
            gap,bounds = score(model,host,forecast)
            print(host.name, forecast.get('buttons'), 'fixed gap',float(gap),'class bounds',bounds)
