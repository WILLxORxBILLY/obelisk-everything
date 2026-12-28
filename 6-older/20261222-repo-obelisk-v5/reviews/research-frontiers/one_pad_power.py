"""Check the pad result using independently phased power measurements in each setting."""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt

from one_pad import (HOSTS, dot, fixture, observations, ordered_buttons, rref)
from baseline import solve


def rational_sqrt(power):
    root = Q(isqrt(power.numerator), isqrt(power.denominator))
    assert root*root == power
    return root


def reference_rows(singles, doubles):
    """Inputs are powers only. Each double has the same launch energy as a single."""
    rows = []
    for powers, double_powers in zip(zip(*singles), zip(*doubles)):
        reference = rational_sqrt(powers[0])
        if reference == 0:
            assert not any(powers)  # only the disconnected control in this fixture
            rows.append([Q(0)]*len(powers))
            continue
        row = [reference]
        for power, double in zip(powers[1:], double_powers):
            cross = double - (powers[0]+power)/2
            row.append(cross/reference)
        assert [v*v for v in row] == list(powers)
        rows.append(row)
    return rows


def power_reads(model, walk, buttons, gated):
    singles = observations(model, walk, buttons, gated)
    doubles = observations(model, walk, buttons[1:], gated, reference=buttons[0])
    single_powers = [[v*v for v in read] for read in singles]
    double_powers = [[v*v/2 for v in read] for read in doubles]
    return reference_rows(single_powers, double_powers), min(single_powers[0])


def compatible_powers(off, on):
    """Recover the held-out power under either sign of every training tick."""
    forecasts = set()
    for included in combinations(range(10), 4):
        coeff = [5 if j in included else -1 for j in range(10)]
        powers = []
        for base, gated in zip(off,on):
            possible = set()
            for sign in (-1,1):
                response = (sign*gated[0]-base[0])/coeff[0]
                if all(sign*v == u+c*response for v,u,c in zip(gated,base,coeff)):
                    possible.add((base[-1]+coeff[-1]*response)**2)
            if not possible:
                break
            assert len(possible) == 1
            powers.append(possible.pop())
        if len(powers) == len(off):
            forecasts.add(tuple(powers))
    return forecasts


def signed_margin(buttons, off, on):
    """Sup-norm gap in nine signed increments at the best tick, given exact baseline."""
    # Rows of the left inverse of the 9-by-5 complementary incidence.
    columns = [[Q(i not in edge) for edge in buttons[:9]] for i in range(5)]
    gram = [[dot(x,y) for y in columns] for x in columns]
    inverse = list(zip(*(solve(gram,row) for row in zip(*columns))))
    row_norms = [sum(map(abs,row)) for row in inverse]
    sum_norm = sum(abs(sum(col)) for col in zip(*inverse))
    margins = []
    active_rows = []
    for base, gated in zip(off,on):
        delta = [v-u for u,v in zip(base,gated)]
        if not any(delta):
            continue
        active_rows.append(base[:9])
        coords = [dot(row,delta) for row in inverse]
        assert all(dot(coords,c) == v for c,v in zip(zip(*columns),delta))
        oriented = [v if sum(coords)>0 else -v for v in coords]
        assert sum(v>0 for v in oriented) == 4
        margins.append(min([sum(oriented)/sum_norm] +
                           [abs(v)/norm for v,norm in zip(oriented,row_norms)]))
    return max(margins, default=Q(0)), len(rref(active_rows)[1]) if active_rows else 0


def run(model, host):
    buttons = ordered_buttons(model)
    walk = model.Walk(host, delayed=False)
    off, ref_off = power_reads(model,walk,buttons,False)
    on, ref_on = power_reads(model,walk,buttons[:9],True)
    estimates = compatible_powers(off,on)
    actual, = observations(model,walk,buttons[-1:],True)
    assert estimates == {tuple(v*v for v in actual)}
    signed_off = list(zip(*observations(model,walk,buttons,False)))
    signed_on = list(zip(*observations(model,walk,buttons[:9],True)))
    gap, rank = signed_margin(buttons, signed_off, signed_on)
    if host.name == 'MonotoneNull':
        assert gap == ref_off == ref_on == rank == 0
    else:
        assert min(gap,ref_off,ref_on)>0 and rank==5
    return min(ref_off,ref_on), gap, rank


if __name__ == '__main__':
    model = fixture(5)
    for factory in HOSTS:
        host = factory(5)
        weak, gap, rank = run(model,host)
        print(host.name, 'minimum reference power', format(float(weak), '.8g'),
              'conditional signed gap', format(float(gap), '.8g'), 'active rank', rank)
