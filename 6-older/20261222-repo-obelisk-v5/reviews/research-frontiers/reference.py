"""Forecast an omitted write using 14 singleton and 13 reference preparations."""
import argparse
import json
from fractions import Fraction as Q
from pathlib import Path
from random import Random

from missing_port import forecast
from ports import HOSTS, fixture, read_rows


def reconstruct(singles, doubles):
    """Doubles are unit-energy pairs in phase with the first button."""
    anchor = singles[0]
    if not anchor:
        if any(singles):
            return None
        return [[Q(0)]*len(singles) for _ in singles]
    cross = [anchor] + [p - (anchor+s)/2 for p,s in zip(doubles, singles[1:])]
    return [[x*y/anchor for y in cross] for x in cross]


def trial(host, face_cache):
    model = fixture(6)
    rows = read_rows(model, host(6))
    keys = list(range(len(model.PAIRS)))
    Random(20261204).shuffle(keys)
    frames = []
    reference_strength = []
    for row in rows:
        training = [row[j]*(i+2) for i,j in enumerate(keys[:-1])]
        singles = [x*x for x in training]
        doubles = [(training[0]+x)**2/2 for x in training[1:]]
        frame = reconstruct(singles, doubles)
        if frame is None:
            return {'result': 'reference dark on an active tick'}
        frames.append(frame)
        reference_strength.append(singles[0]/4)  # gain of first blinded column is 2
    total = [[sum(frame[i][j] for frame in frames) for j in range(14)] for i in range(14)]
    trained = forecast(total, face_cache)
    if trained is None:
        return {'result': 'training rank below six'}
    basis, _, _, _, _, coef = trained
    predicted = [sum(coef[i]*coef[j]*f[a][b] for i,a in enumerate(basis)
                     for j,b in enumerate(basis)) for f in frames]
    actual = [row[keys[-1]]**2 for row in rows]
    observed_total = sum(actual)
    forecast_total = sum(predicted)
    assert observed_total > 0 and forecast_total > 0
    assert all(x*observed_total == y*forecast_total for x,y in zip(predicted,actual))
    return {'result':'exact normalized six-tick forecast',
            'smallest_unit_anchor_power_floor_1e18':int(min(reference_strength)*10**18)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--emit', action='store_true')
    args = parser.parse_args()
    cache = {}
    found = {h(6).name:trial(h, cache) for h in HOSTS}
    if args.emit:
        print(json.dumps(found, sort_keys=True, indent=2))
    elif found != json.loads(Path(__file__).with_name('reference.json').read_text()):
        raise SystemExit('reference forecast certificate mismatch')
    else:
        print('Single-reference predictions reproduce on all eight hosts.')
