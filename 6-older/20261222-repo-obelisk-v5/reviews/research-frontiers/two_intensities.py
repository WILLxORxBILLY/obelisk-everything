"""Same locked edge at two intensities. Forecast first, then score exact powers."""
import argparse
import hashlib
import json
from fractions import Fraction as F
from pathlib import Path

from coarse_mask import (CAL_ERROR, CURV, HIGH, LOW, OVERLAP, attenuation,
                         bypass, edge_stops, power)
from source_side import HOSTS, emit, fixture, receive


SEALED = "915c669c864627a42b91f215c1fe945f4434e8b3b5d521ae6822ff303a00ec47"

# Old readings in order open off, mask off, open on, mask on.
FIRST = tuple(map(F, ('0.659375','0.0483125','0.3899977099609375','0.03574970048828125')))
SRC = F(1,400)
GAIN_DRIFT = F(1,500)
DETECTOR = F(1,400)
FLOOR = F(1,200)
ADDITIVE = CAL_ERROR
LO = (1-SRC)**2*(1-GAIN_DRIFT)*(1-DETECTOR)
HI = (1+SRC)**2*(1+GAIN_DRIFT)*(1+DETECTOR)


def truth(y):
    return max(F(0),(y-ADDITIVE)/HI),(y+ADDITIVE)/LO


def brightness_fractions(readings):
    # X,Y,Z are the two solo bypass powers and their joint power.
    (xl,xh),(yl,yh),(zl,zh) = map(truth,readings)
    dim = (max(F(0),(xl+5*yl-zh)/(4*zh)), min(F(1),(xh+5*yh-zl)/(4*zl)))
    overlap = min(F(1),9*(zh-xl-yl)/(4*zl))
    return dim,overlap


def local_ratios(scale,fractions):
    (dl,dh),overlap = fractions
    def r(x,k):
        return attenuation(scale*x,k)
    dark = r(HIGH,F(101,100))
    bright = r(HIGH,F(99,100))
    return (dark+dl*(r(LOW,F(101,100))-dark)-overlap*(dark-r(OVERLAP,F(101,100))),
            bright+dh*(r(LOW,F(99,100))-bright))


def paired_levels(scale,fractions):
    # The same unknown nominal class weights appear at both intensities.
    # Bound the ratio of two affine functions over a rectangle clipped by
    # d+o<=1. Extreme values occur at vertices. Relax curvature correlation.
    (dl,dh),omax = fractions
    vertices = {(d,o) for d in (dl,dh) for o in (0,omax) if d+o<=1}
    vertices.update((d,1-d) for d in (dl,dh) if 0<=1-d<=omax)
    vertices.update((1-o,o) for o in (0,omax) if dl<=1-o<=dh)
    def avg(d,o,t,k):
        return sum(w*attenuation(t*x,k) for w,x in
                   ((d,LOW),(o,OVERLAP),(1-d-o,HIGH)))
    km,kp = F(99,100),F(101,100)
    return (min(avg(d,o,1,kp)/avg(d,o,scale,km) for d,o in vertices),
            max(avg(d,o,1,km)/avg(d,o,scale,kp) for d,o in vertices))


def boxes_ratio(x,y):
    return x[0]/y[1],x[1]/y[0]


def observation_factors(minimum):
    # If the observed power exceeds minimum, the read/ideal ratio is bounded.
    return LO/(1+ADDITIVE/minimum),HI/(1-ADDITIVE/minimum)


def forecast(cal):
    fractions = [brightness_fractions(c) for c in cal]
    def minimum_on(t):
        return min(t*t*truth(values[-1])[0]*local_ratios(t,f)[0]*LO-ADDITIVE
                   for values,f in zip(cal,fractions))
    scale = F(1)
    while minimum_on(scale/2)>=FLOOR:
        scale /= 2
    assert scale<1 and minimum_on(scale)>=FLOOR>minimum_on(scale/2)

    low = [local_ratios(scale,f) for f in fractions]
    high_over_low = [paired_levels(scale,f) for f in fractions]
    ideal_stat = boxes_ratio(high_over_low[1],high_over_low[0])
    # S=(M_on/U_on) at high divided by (M_on/U_on) at low. The
    # unknown baseline aperture fraction cancels exactly on the nominal ray.
    # High readings are known; low readings use the fixed brightness gate.
    high_factors = [observation_factors(v) for v in FIRST[2:]]
    flo,fhi = observation_factors(FLOOR)
    slow = high_factors[1][0]/high_factors[0][1]*flo/fhi
    shigh = high_factors[1][1]/high_factors[0][0]*fhi/flo
    fixed_band = (slow,shigh)
    local_band = (ideal_stat[0]*slow,ideal_stat[1]*shigh)
    assert fixed_band[1]<local_band[0]
    fixed_channels,local_channels = [],[]
    for j in range(2):
        # Low R=on/off; constant across scales for a strictly fixed attenuator.
        fixed_channels.append(boxes_ratio(truth(FIRST[2+j]),truth(FIRST[j])))
        local_channels.append(low[j])
    def measured(b):
        return b[0]*flo/fhi,b[1]*fhi/flo
    raw_fixed = [measured(b) for b in fixed_channels]
    raw_local = [measured(b) for b in local_channels]
    assert all(a[1]<b[0] for a,b in zip(raw_fixed,raw_local))
    return {'scale':scale,'fraction_bounds':fractions,'minimum_on':minimum_on(scale),
            'fixed':fixed_band,'local':local_band,'ideal_S':ideal_stat,
            'fixed_channels':raw_fixed,'local_channels':raw_local}


def fixture_inputs():
    model=fixture(5)
    a,b=emit(model,'pair')[:2]
    x=[v/2 for v in a]
    y=[v/4 for v in b]
    edge=dict(edge_stops())['right',1]
    profiles = [[F(1)]*5,edge]
    return x,y,profiles


def calibration():
    x,y,profiles=fixture_inputs()
    out=[bypass(x,y,p) for p in profiles]
    assert [r[-1] for r in out]==list(FIRST[:2])
    return out


def encode(data):
    return json.dumps(data,default=str,sort_keys=True,indent=2)+'\n'


def score(plan):
    x,y,profiles=fixture_inputs()
    t = plan['scale']
    base = [a+b for a,b in zip(x,y)]
    raw = []
    for scale in (F(1),t):
        off = [a*scale for a in base]
        on = [v*(1-k*v/2) for v,k in zip(off,CURV)]
        raw.append([power(values,p) for values in (off,on) for p in profiles])
    high,low=raw
    assert tuple(high)==FIRST and min(low)>=FLOOR
    s=high[3]/high[2]*low[2]/low[3]
    observed=[low[2]/low[0],low[3]/low[1]]
    assert plan['local'][0]<=s<=plan['local'][1] and s>plan['fixed'][1]
    for r,b,f in zip(observed,plan['local_channels'],plan['fixed_channels']):
        assert b[0]<=r<=b[1] and r>f[1]
    # A fixed first-test fit, with arbitrary mode-dependent transmission.
    linear = [a*(1-k*a/2) for a,k in zip(base,CURV)]
    assert [power([t*v for v in linear],p) for p in profiles] == [t*t*v for v in high[2:]]
    return low,observed,s


def detector_rival(low,t):
    # Fix every old bypass measurement up to the selected stop, even their
    # scaled copies. One static monotone response can still move both low on
    # measurements into the local-saturation trace when linearity is unpriced.
    x,y,profiles = fixture_inputs()
    anchors = {F(0):F(0)}
    def assign(input_power,output_power):
        assert input_power not in anchors or anchors[input_power]==output_power
        anchors[input_power] = output_power
    for profile in [profiles[0],dict(edge_stops())['left',1],profiles[1]]:
        for raw in bypass(x,y,profile):
            for scale in (1,t):
                value = scale**2*raw
                assign(value,value)
    for value in FIRST:
        assign(value,value)
    for fixed_high,local_low in zip(FIRST[2:],low[2:]):
        assign(t*t*fixed_high,local_low)
    points = sorted(anchors.items())
    assert all(a[1]<b[1] for a,b in zip(points,points[1:]))


def check_reported_precision(plan,cal):
    # Lower bounds are rounded toward zero in the human-readable report.
    lower,upper = plan['local'][0],plan['fixed'][1]
    assert lower-upper > F('0.01704627')
    extra = F('0.002026')
    assert ((1+extra)/(1-extra))**4 < lower/upper
    full_ratio = FIRST[3]/FIRST[2]
    fixed_slope,local_slope = full_ratio/upper,full_ratio/lower
    t = plan['scale']
    minima = [t*t*truth(c[-1])[0]*local_ratios(t,brightness_fractions(c))[0]*LO-ADDITIVE
              for c in cal]
    distance = minima[0]*(fixed_slope-local_slope)/(1+fixed_slope)
    assert min(distance,min(minima)-FLOOR) > F('0.00016271')


def host_check(t):
    # The scored tap precedes the hosts. Independently propagate the fixed
    # spatial attenuator's two states to check homogeneity on every host.
    model = fixture(5)
    x,y,_ = fixture_inputs()
    source = [a+b for a,b in zip(x,y)]
    fixed = [v*(1-k*v/2) for v,k in zip(source,CURV)]
    for constructor in HOSTS:
        walk = model.Walk(constructor(5),delayed=False)
        high,low = receive(model,walk,[fixed,[t*v for v in fixed]])
        assert low==[t*v for v in high]


def display(value):
    if isinstance(value,(tuple,list)):
        return [display(x) for x in value]
    return float(value)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage',choices=['forecast','score'])
    parser.add_argument('file',type=Path)
    args = parser.parse_args()
    plan = forecast(calibration())
    if args.stage=='forecast':
        with args.file.open('x') as f:
            f.write(encode(plan))
        digest = hashlib.sha256(args.file.read_bytes()).hexdigest()
        assert digest==SEALED
        print(digest)
        for name,band in plan.items():
            print(name,display(band))
    else:
        assert hashlib.sha256(args.file.read_bytes()).hexdigest()==SEALED
        assert encode(plan)==args.file.read_text()
        low,r,s = score(plan)
        check_reported_precision(plan,calibration())
        detector_rival(low,plan['scale'])
        host_check(plan['scale'])
        print('powers',display(low),'ratios',display(r),'S',display(s))
