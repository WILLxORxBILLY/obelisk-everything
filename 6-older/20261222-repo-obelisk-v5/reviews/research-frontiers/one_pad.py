"""Exact two-stage replay of a one-tick pad attenuation at five endpoints."""
import argparse
import hashlib
import json
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
from random import Random

from ports import HOSTS, fixture, read_rows, rref


SEALED_FORECAST = "082ecbfbeafea03fb053b6795266435c97610b79acf2e464784ae42d09c69dd0"


def ordered_buttons(model):
    buttons = list(model.PAIRS)
    Random(20261204).shuffle(buttons)
    return buttons


def observations(model, walk, buttons, gated, reference=None):
    """Read five signed samples. The only changed operation is the first half gate."""
    states = []
    pad = walk.pads[0, 0]
    den = 2 * walk.contact.den * walk.scatter.den
    for button in buttons:
        launch = [0] * walk.size
        launch[walk.cells[0, button]] = 1
        if reference is not None:
            assert button != reference
            launch[walk.cells[0, reference]] = 1
        contact = walk.contact.apply(launch)
        state = [2*x for x in contact]
        if gated:
            state[pad] = contact[pad]
        states.append(walk.scatter.apply(state))
        assert sum(v*v for v in states[-1]) == (1 + int(reference is not None))*den**2 - (
            3*(contact[pad]*walk.scatter.den)**2 if gated else 0)
    for _ in range(model.WRITE_TICKS - 1):
        states, den = walk.advance(states, den)
    for v in states:
        v[:walk.exterior_size] = [0] * walk.exterior_size
    receiver = walk.cells[1, (0, 1)]
    reads = [[] for _ in buttons]
    for _ in range(5):
        states, den = walk.advance(states, den)
        for read, v in zip(reads, states):
            read.append(Q(v[receiver], den))
    return reads


def dot(x, y):
    return sum(v*w for v,w in zip(x,y))


def fit(training, baseline, high_count, high, low):
    """Allow every anonymous assignment and one free five-tick impulse response."""
    best = None
    forecasts = set()
    for members in combinations(range(10), high_count):
        coeff = [high if j in members else low for j in range(10)]
        energy = dot(coeff[:9], coeff[:9])
        response = [dot(coeff[:9], col)/energy for col in zip(*training)]
        error = sum((x-c*r)**2 for c, row in zip(coeff, training)
                    for x, r in zip(row, response))
        if best is None or error < best:
            best = error
            forecasts.clear()
        if error == best:
            forecasts.add(tuple(h + coeff[-1]*r for h,r in zip(baseline, response)))
    return {'training_sse': str(best), 'signed': [list(map(str,f)) for f in sorted(forecasts)]}


def endpoint_identity(model):
    # J/3 - I maps each complementary triple to its pair. Transpose the
    # coupling on the return path, as required by the midpoint equations.
    for pair in model.PAIRS:
        triple = [int(i not in pair) for i in range(5)]
        mixed = [Q(sum(triple),3) - x for x in triple]
        assert mixed == [int(i in pair) for i in range(5)]


def native_triple_fixture():
    model = fixture(5)
    contact = model.contact

    def triple_contact(pairs, exterior, interior):
        triples = [tuple(j for j in range(5) if j not in pair) for pair in pairs]
        return contact(triples, exterior, interior)

    model.contact = triple_contact
    return model


def forecast(model, host):
    buttons = ordered_buttons(model)
    walk = model.Walk(host, delayed=False)
    baseline = observations(model, walk, buttons, False)
    train = observations(model, walk, buttons[:9], True)
    delta = [[v-u for v,u in zip(y,x)] for y,x in zip(train,baseline)]
    rank = len(rref(baseline)[1])
    pair = fit(delta, baseline[-1], 4, 5, -1)
    triple = fit(delta, baseline[-1], 6, 13, -9)
    assert pair['training_sse'] == '0' and len(pair['signed']) == 1
    return {'baseline_rank': rank, 'pair_and_mixed_triple': pair, 'bare_unit_triple': triple}


def score(model, triple_model, host, forecasts):
    buttons = ordered_buttons(model)
    walk = model.Walk(host, delayed=False)
    measured, = observations(model, walk, buttons[-1:], True)
    native_baseline = read_rows(model, host)
    baseline = list(zip(*native_baseline))[model.PAIRS.index(buttons[-1])]
    direct, = observations(model, walk, buttons[-1:], False)
    assert list(baseline) == direct
    pair, = forecasts['pair_and_mixed_triple']['signed']
    assert list(map(Q,pair)) == measured
    native = forecasts['bare_unit_triple']
    power_gap = min(max(abs(Q(p)**2-v*v) for p,v in zip(trial, measured))
                    for trial in native['signed'])
    if forecasts['baseline_rank'] == 5:
        assert Q(native['training_sse']) > 0 and power_gap > 0
    else:
        assert host.name == 'MonotoneNull' and not any(measured) and power_gap == 0
    native_walk = triple_model.Walk(host, delayed=False)
    native_off = observations(triple_model, native_walk, buttons, False)
    native_on = observations(triple_model, native_walk, buttons, True)
    traces = [[(v-u)/(13 if 0 not in edge else -9) for v,u in zip(y,x)]
              for edge,x,y in zip(buttons,native_off,native_on)]
    assert all(trace == traces[0] for trace in traces)
    physical_gap = max(abs(v*v-p*p) for v,p in zip(measured,native_on[-1]))
    return float(power_gap), float(physical_gap), [float(v*v) for v in measured]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', choices=['forecast', 'score'])
    parser.add_argument('forecast_file', type=Path)
    args = parser.parse_args()
    model = fixture(5)
    endpoint_identity(model)
    if args.stage == 'forecast':
        result = {}
        for factory in HOSTS:
            host = factory(5)
            result[host.name] = forecast(model, host)
        with args.forecast_file.open('x') as stream:
            json.dump(result, stream, sort_keys=True)
            stream.write('\n')
        digest = hashlib.sha256(args.forecast_file.read_bytes()).hexdigest()
        assert digest == SEALED_FORECAST
        print(digest)
    else:
        raw = args.forecast_file.read_bytes()
        if hashlib.sha256(raw).hexdigest() != SEALED_FORECAST:
            raise SystemExit('Forecast file differs from the sealed predictions.')
        forecasts = json.loads(raw)
        triple_model = native_triple_fixture()
        for factory in HOSTS:
            host = factory(5)
            gap, physical_gap, powers = score(model, triple_model, host, forecasts[host.name])
            print(host.name, 'rank', forecasts[host.name]['baseline_rank'],
                  'max held-out power gap', format(gap,'.9g'),
                  'fixed-receiver native triple gap', format(physical_gap,'.9g'),
                  'measured powers', ' '.join(format(x,'.8g') for x in powers))


if __name__ == '__main__':
    main()
