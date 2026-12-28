"""Replay the held-out powers, profile placement rivals, and enclose calibration errors."""
import csv
import sys
from fractions import Fraction as Q
from itertools import product
from math import isqrt

from one_pad import HOSTS, fixture, observations, ordered_buttons, rref
from one_pad_power import power_reads
from source_side import dot, effective_launch, emit, mix, receive, saturate
from source_support import (combine, decode, full_calibration, measures,
                            predict_new_double)

FAMILIES = ('pair','triple','shear','collision')
POWER_ERROR = Q(1,10**12)
CURVATURE_ERROR = Q(1,100)


def unmix(family,z):
    if family == 'triple':
        return [sum(z)/2-a for a in z]
    x = list(z)
    if family == 'shear':
        x[1] += x[2]/2
    if family == 'collision':
        x[2] += x[4]/2
    return x


def nonlinear(x,curvature):
    return [a-k*a*a/2 for a,k in zip(x,curvature)]


def downstream(family,z,curvature):
    output = mix(family,nonlinear(unmix(family,z),curvature))
    if family=='triple' and all(k==1 for k in curvature):
        total = sum(z)
        squared = dot(z,z)
        explicit = [a + a*a/2 - total*a/2 + total**2/12 - squared/6 for a in z]
        assert output == explicit
    return output


def sqrt_bounds(x):
    # Rational outward rounding at fixed absolute precision, including zero.
    scale = 10**24
    j = isqrt((x.numerator*scale**2)//x.denominator)
    return Q(j,scale), Q(j+int(j*j*x.denominator != x.numerator*scale**2),scale)


def baseline_boxes(traces):
    """Bound the signed amplitude rows from noisy singles and reference doubles."""
    boxes = []
    for row in zip(*traces):
        ref = row[0]
        low = sqrt_bounds(max(Q(0),ref**2-POWER_ERROR))[0]
        high = sqrt_bounds(ref**2+POWER_ERROR)[1]
        box = [(low,high)]
        for a in row[1:]:
            cap = sqrt_bounds(a*a+POWER_ERROR)[1]
            if low:
                # cross = P_double - (P_ref+P_single)/2 at equal energy.
                cross = a*ref
                ratios = [x/d for x in (cross-2*POWER_ERROR,cross+2*POWER_ERROR)
                          for d in (low,high)]
                box.append((max(-cap,min(ratios)), min(cap,max(ratios))))
            else:
                box.append((-cap,cap))
        boxes.append(box)
    return boxes


def enclosure(model,family,x,boxes):
    keys = [model.PAIRS.index(b) for b in ordered_buttons(model)]
    weights = []
    for k in product((1-CURVATURE_ERROR,1+CURVATURE_ERROR), repeat=5):
        z = mix(family,nonlinear(x,k))
        assert z == downstream(family,mix(family,x),k)
        exterior = effective_launch(model,z)
        weights.append([exterior[j] for j in keys])
    result = []
    for box in boxes:
        lower = min(sum(min(v*lo,v*hi) for v,(lo,hi) in zip(w,box)) for w in weights)
        upper = max(sum(max(v*lo,v*hi) for v,(lo,hi) in zip(w,box)) for w in weights)
        result.append((0 if lower<=0<=upper else min(lower**2,upper**2),
                       max(lower**2,upper**2)))
    return result


def scalar_fit(linear,saturated):
    """Minimum max-tick power residual over every nonnegative per-drive gain."""
    p = [v*v for v in saturated]
    b = [v*v for v in linear]
    gaps = [abs(p[i]*b[j]-p[j]*b[i])/(b[i]+b[j])
            for i in range(5) for j in range(i) if b[i]+b[j]]
    gaps.extend(pi for pi,bi in zip(p,b) if not bi)
    return max(gaps,default=Q(0))


def squared_interval(lo,hi):
    return (0 if lo<=0<=hi else min(lo*lo,hi*hi),max(lo*lo,hi*hi))


def scalar_bound(linear,nonlinear_bounds):
    # Each pair of ticks constrains the same unknown nonnegative power gain.
    bounds = [Q(0)]
    for baseline_high,(p_low,_) in zip((hi for _,hi in linear),nonlinear_bounds):
        for (baseline_low,_),(_,p_high) in zip(linear,nonlinear_bounds):
            if baseline_high+baseline_low:
                bounds.append((p_low*baseline_low-p_high*baseline_high)/(baseline_high+baseline_low))
    return max(bounds)


def calibration_controls(model,walk,family,boxes,gated_columns):
    src = emit(model,family)
    curv = [Q(1)]*5
    pump = [v/256 for v in combine(src,[2,3,5,7,11,13,17,19,23,0])]
    z = mix(family,pump)
    y = mix(family,saturate(pump))
    assert y == downstream(family,z,curv)
    before,after = receive(model,walk,[z,y])
    # Single-button half drive. The known pad gate follows both realizations.
    half = [a/2 for a in src[0]]
    native = mix(family,saturate(half))
    rival = downstream(family,mix(family,half),curv)
    # Evaluate the time-local gated operator on arbitrary bright-source inputs
    # by superposing its separately propagated unit-button basis responses.
    assert combine(gated_columns,effective_launch(model,native)) == combine(
        gated_columns,effective_launch(model,rival))
    weights = [Q(v,256) for v in (2,3,5,7,11,13,17,19,23,0)]
    linear_bounds = [squared_interval(dot(weights,lo),dot(weights,hi))
                     for lo,hi in (zip(*box) for box in boxes)]
    nominal = scalar_fit(before,after)
    bound = scalar_bound(linear_bounds,enclosure(model,family,pump,boxes))
    assert 0<=bound<=nominal
    return nominal,bound


def intermediate_contrast(model):
    # Proposed differential measurement at the registered INPUT of the mixer.
    # Select two nonzero patches by their off-state brightness, independent
    # of button-to-endpoint labels. Test the triplet before a downstream f.
    for family in ('pair','triple'):
        writes = emit(model,family)
        x = [a/2+b/4 for a,b in zip(writes[0],writes[1])]
        hi,lo = x.index(Q(1,2)),x.index(Q(1,4))
        for k in product((1-CURVATURE_ERROR,1+CURVATURE_ERROR),repeat=5):
            y = nonlinear(x,k)
            contrast = (y[hi]*x[lo]/(x[hi]*y[lo]))**2
            assert contrast == ((1-k[hi]/4)/(1-k[lo]/8))**2 < 1
        assert ((1-Q(1,4))/(1-Q(1,8)))**2 == Q(36,49)


def run():
    model = fixture(5)
    buttons = ordered_buttons(model)
    intermediate_contrast(model)
    for factory in HOSTS:
        host = factory(5)
        walk = model.Walk(host,delayed=False)
        base,_ = power_reads(model,walk,buttons,False)
        traces = list(zip(*base))
        boxes = baseline_boxes(traces)
        _,basis = rref(list(zip(*traces[:9])))
        gated_columns = observations(model,walk,model.PAIRS,True)
        for family in FAMILIES:
            sources = emit(model,family)
            x = [(a+b)/4 for a,b in zip(sources[3],sources[9])]
            up = mix(family,saturate(x))
            rival = downstream(family,mix(family,x),[Q(1)]*5)
            assert up == rival
            actual,rival_read = receive(model,walk,[up,rival])
            assert actual == rival_read
            powers = [v*v for v in actual]
            if len(basis)==5:
                cross,pump = measures(model,walk,family,basis,traces)
                if decode(traces,basis,cross) is None:
                    _,cross,pump = full_calibration(model,walk,family,basis,traces)
                assert predict_new_double(traces,basis,cross,pump)==powers
            else:
                assert host.name=='MonotoneNull' and not any(powers)
            gap,gap_floor = calibration_controls(model,walk,family,boxes,gated_columns)
            assert (gap>0) == (len(basis)==5)
            bounds = enclosure(model,family,x,boxes)
            for tick,(p,(lo,hi)) in enumerate(zip(powers,bounds),1):
                assert lo<=p<=hi
                yield host.name,family,tick,float(p),float(lo),float(hi),float(gap),float(gap_floor),0


if __name__ == '__main__':
    writer = csv.writer(sys.stdout,lineterminator='\n')
    writer.writerow(['host','source','tick','held_power','power_lower','power_upper',
                     'pump_global_scalar_residual','pump_scalar_lower_bound','placement_residual'])
    writer.writerows(run())
