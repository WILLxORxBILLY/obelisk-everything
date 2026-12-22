"""Forecast one unseen response from fourteen unlabeled training writes."""
import argparse
import json
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
from random import Random

from ports import HOSTS, facets, fixture, polarized_gram, read_rows, rref


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def solve(matrix, right):
    n = len(matrix)
    reduced, pivots = rref([list(row) + list(rhs) for row, rhs in zip(matrix, right)])
    assert pivots == list(range(n))
    return [row[n:] for row in reduced]


def hyperplane(columns):
    reduced, pivots = rref(columns)
    d = len(columns[0])
    assert len(pivots) == d-1
    free = next(i for i in range(d) if i not in pivots)
    normal = [Q(0)]*d
    normal[free] = 1
    for j, p in enumerate(pivots):
        normal[p] = -reduced[j][free]
    return normal


def forecast(training_gram, face_cache):
    _, basis = rref(training_gram)
    if len(basis) < 6:
        return
    basis_gram = [[training_gram[i][j] for j in basis] for i in basis]
    training = list(zip(*solve(basis_gram, [training_gram[i] for i in basis])))
    key = tuple(training)
    if key not in face_cache:
        face_cache[key] = sorted(f for f in facets(training) if len(f) >= 9)
    deletions = face_cache[key]
    assert sorted(map(len, deletions)) == [9]*4 + [10]*2
    normals = [hyperplane([training[i] for i in f]) for f in deletions]
    latent = [[dot(h, col) for h in normals] for col in training]
    for i in range(6):
        direction = next(col[i] for col in latent if col[i])
        if direction < 0:
            normals[i] = [-x for x in normals[i]]
            for col in latent:
                col[i] *= -1
    by_support = {tuple(i for i, x in enumerate(col) if x): col for col in latent}
    missing, = set(combinations(range(6), 2)) - set(by_support)
    u, v = missing
    k = next(i for i in range(6) if i not in missing)
    uk = by_support[tuple(sorted((u,k)))]
    vk = by_support[tuple(sorted((v,k)))]
    ratio = (uk[u]/uk[k]) / (vk[v]/vk[k])
    latent_ray = [[ratio if i == u else Q(i == v)] for i in range(6)]
    relative_basis = [q for q, in solve(normals, latent_ray)]
    return basis, basis_gram, normals, missing, ratio, relative_basis


def score(trained, cross_powers):
    basis, basis_gram, normals, (u,v), ratio, _ = trained
    coords = [q for q, in solve(basis_gram, [[cross_powers[i]] for i in basis])]
    actual = [dot(h, coords) for h in normals]
    constrained = all(not x for i,x in enumerate(actual) if i not in (u,v))
    in_sector = constrained and actual[u] > 0 and actual[v] > 0
    return in_sector, in_sector and actual[u] == ratio*actual[v]


def trial(make_host, face_cache):
    model = fixture(6)
    rows = read_rows(model, make_host(6))
    keys = list(range(len(model.PAIRS)))
    Random(20261204).shuffle(keys)
    train = [[row[j]*(k+2) for k,j in enumerate(keys[:-1])] for row in rows]
    trained = forecast(polarized_gram(train), face_cache)
    if trained is None:
        return {'training_rank': len(rref(polarized_gram(train))[1]), 'forecast': 'unavailable'}
    basis, _, _, _, _, coefficients = trained
    predicted = []
    for row in train:
        tick_gram = polarized_gram([[row[i] for i in basis]])
        predicted.append(dot(coefficients, [dot(r, coefficients) for r in tick_gram]))
    # Reveal the held-out response only after the support and ray were fixed.
    held = [row[keys[-1]] for row in rows]
    predicted = [q/sum(predicted) for q in predicted]
    actual_power = sum(q*q for q in held)
    assert predicted == [q*q/actual_power for q in held]
    cols = list(zip(*train))
    def cross(target):
        return [(sum((a+b)**2 for a,b in zip(c,target))-dot(c,c)-dot(target,target))/2 for c in cols]
    plane, ray = score(trained, cross(held))
    assert plane and ray
    assert score(trained, cross([-q for q in held])) == (False, False)
    # A synthetic unequal-endpoint rival uses two fixed equal-arm training columns
    # and the held column to isolate the amplitude of u. Add it once (2u + v).
    u, v = model.PAIRS[keys[-1]]
    w = next(i for i in range(6) if i not in (u,v))
    uw = model.PAIRS.index(tuple(sorted((u,w))))
    vw = model.PAIRS.index(tuple(sorted((v,w))))
    unequal = [x+(x+row[uw]-row[vw])/2 for x,row in zip(held,rows)]
    assert score(trained, cross(unequal)) == (True, False)
    return {'training_rank': 6, 'facet_sizes': [9]*4+[10]*2,
            'normalized_tick_power_floor_1e9': [int(q*10**9) for q in predicted],
            'positive_plane': plane, 'equal_arm_ray': ray, 'unequal_control_ray': False, 'negative_control_sector': False}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--emit', action='store_true')
    args = p.parse_args()
    cache = {}
    results = {h(6).name: trial(h, cache) for h in HOSTS}
    if args.emit:
        print(json.dumps(results, sort_keys=True, indent=2))
    elif results != json.loads(Path(__file__).with_name('missing-port.json').read_text()):
        raise SystemExit('held-out port certificate mismatch')
    else:
        print('Six-depth unseen port forecast and unequal-endpoint control reproduced on all hosts.')


if __name__ == '__main__':
    main()
