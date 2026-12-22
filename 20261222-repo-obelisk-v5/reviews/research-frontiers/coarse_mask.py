"""One pre-mixer edge mask, bypass-only selection and a scalar-placement control."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations

from source_side import HOSTS, emit, fixture, mix, receive, saturate

LOW, HIGH, OVERLAP = F(1,4), F(1,2), F(3,4)
GAIN = (F(4,5), F(5,4), F(1), F(6,5), F(3,4))
CURV = (F(99,100), F(201,200), F(1), F(199,200), F(101,100))
CAL_ERROR = F(1,100000)


def attenuation(x, k):
    return (1-k*x/2)**2


def spill_limit(extra):
    lo = attenuation(LOW,F(101,100))
    hi = attenuation(LOW,F(99,100))
    bright = attenuation(HIGH,F(99,100))
    contaminant = attenuation(extra,F(101,100))
    return (lo-bright)/(lo-contaminant+hi-bright)


def gap_bounds(p,q,extra):
    a = (1-p)*attenuation(LOW,F(101,100)) + p*attenuation(extra,F(101,100))
    b = (1-q)*attenuation(HIGH,F(99,100)) + q*attenuation(LOW,F(99,100))
    return a,b


def distance_floor(m,a,b):
    return m*(1-m)*(a-b)/(1+m+2*m*a+(1-m)*b)


def edge_stops():
    # A single removable edge, inserted successively from either side.
    for width in range(1,5):
        for side in ('left','right'):
            profile = []
            for position in range(5):
                depth = position if side=='left' else 4-position
                relative = depth-width
                power = 98 if relative < -1 else 90 if relative == -1 else 7 if relative == 0 else 1
                profile.append(F(power,100))
            yield (side,width),profile


def power(amplitudes,profile):
    return sum(g*t*x*x for g,t,x in zip(GAIN,profile,amplitudes))


def bypass(first,second,profile):
    combo = [x+y for x,y in zip(first,second)]
    return tuple(power(x,profile) for x in (first,second,combo))


def dim_power(reads):
    first,second,both = reads
    return (first+5*second-both)/4


def screen(open_reads,mask_reads):
    # Only aggregate bypass readings reach this function. Each input power
    # has the same absolute calibration error after dark subtraction.
    e = CAL_ERROR
    rejected = [u-m for u,m in zip(open_reads,mask_reads)]
    total,accepted,rest = open_reads[-1],mask_reads[-1],rejected[-1]
    if min(total-e,accepted-e,rest-2*e)<=0:
        return None
    p = 1 - max(F(0),dim_power(mask_reads)-7*e/4)/(accepted+e)
    q = (dim_power(rejected)+7*e/2)/(rest-2*e)
    m_lo,m_hi = (accepted-e)/(total+e),(accepted+e)/(total-e)
    if max(p,q)>F(1,4) or m_lo<F(1,20) or m_hi>F(19,20):
        return None
    return p,q,m_lo,m_hi


def lock_mask(open_reads,candidates):
    for index,(name,reads) in enumerate(candidates):
        certificate = screen(open_reads,reads)
        if certificate is not None:
            return index,name,certificate
    return None


def raw_distance(values):
    u,m,v,n = values
    return (u*n-m*v)/sum(values)


def closest_scalar(values):
    # Exact projection in the maximum absolute error per raw reading.
    u,m,v,n = values
    d = raw_distance(values)
    rival = (u-d,m+d,v+d,n-d)
    assert rival[0]*rival[3] == rival[1]*rival[2]
    assert all(x>=0 for x in rival)
    return rival


def run(first,second,permutation):
    x = [first[i]/2 for i in permutation]
    y = [second[i]/4 for i in permutation]
    opened = [F(1)]*5
    stops = list(edge_stops())
    u = bypass(x,y,opened)
    mask_reads = [(name,bypass(x,y,profile)) for name,profile in stops]
    lock = lock_mask(u,mask_reads)
    if lock is None:
        return None
    index,name,(p,q,m_lo,m_hi) = lock
    profile = stops[index][1]
    baseline = [a+b for a,b in zip(x,y)]
    on = [a*(1-k*a/2) for a,k in zip(baseline,CURV)]
    values = (u[-1],mask_reads[index][1][-1],power(on,opened),power(on,profile))
    a,b = gap_bounds(p,q,HIGH)
    # The detector need not be told if an overlap class exists. Bound its
    # admitted power fraction from the three masked bypass measurements.
    first_read,second_read,both_read = mask_reads[index][1]
    overlap_power = 9*(both_read-first_read-second_read)/4
    overlap_fraction = min(p,(overlap_power+27*CAL_ERROR/4)/(both_read-CAL_ERROR))
    a -= overlap_fraction*(attenuation(HIGH,F(101,100))-attenuation(OVERLAP,F(101,100)))
    floor = min(distance_floor(m,a,b) for m in (m_lo,m_hi))
    assert a>b and raw_distance(values)/values[0]>=floor>0
    closest_scalar(values)
    for scalar in (F(1),F(7,10)):
        assert raw_distance((values[0],values[1],scalar*values[0],scalar*values[1])) == 0
    return name,p,q,values,floor


def threshold_rival(s,extra):
    # Each entry is one physical spot with bypass power w: its fixed
    # collection gain is w/x^2. The edge admits the first two spots.
    spots = [(LOW,(1-s)/2),(extra,s/2),(LOW,s/2)]
    spots += [(HIGH,(1-s)/2)] if extra==HIGH else [(HIGH,(1-s)/4)]*2
    enabled = [w*attenuation(x,F(101 if i<2 else 99,100))
               for i,(x,w) in enumerate(spots)]
    u,m = sum(w for x,w in spots),sum(w for x,w in spots[:2])
    v,n = sum(enabled),sum(enabled[:2])
    assert u==1 and m==F(1,2) and raw_distance((u,m,v,n))==0
    k = v/u
    assert (u,m,v,n)==(u,m,k*u,k*m)


def main():
    model = fixture(5)
    for family,extra in [('pair',HIGH),('triple',OVERLAP)]:
        first,second = emit(model,family)[:2]
        s = spill_limit(extra)
        a,b = gap_bounds(s,s,extra)
        assert a == b
        threshold_rival(s,extra)
        a,b = gap_bounds(F(1,4),F(1,4),extra)
        guaranteed = min(distance_floor(m,a,b)/2 for m in (F(1,20),F(19,20)))
        print(family,'equal spill cutoff',s,'uniform raw radius / U0',float(guaranteed))
        count = Counter()
        example = None
        for order in permutations(range(5)):
            result = run(first,second,order)
            count['accepted' if result else 'abstained'] += 1
            if result and example is None:
                example = order,result
        order,(name,p,q,values,floor) = example
        print(dict(count),'first accepted permutation',order,'edge',name)
        print('p,q ceilings',float(p),float(q),'U0,M0,U1,M1',*[float(v) for v in values])
        print('instance raw radius / U0',float(raw_distance(values)/(2*values[0])),
              'bypass-certified floor',float(floor/2))
    # The tap precedes every host. As a control, propagate both indistinguishable
    # exterior states on all eight hosts for this same anonymous drive.
    pair = emit(model,'pair')[:2]
    triple = emit(model,'triple')[:2]
    def drive(rows):
        return [a/2+b/4 for a,b in zip(*rows)]
    upstream = saturate(drive(pair))
    downstream = saturate(mix('triple',drive(triple)))
    assert upstream == downstream
    for constructor in HOSTS:
        walk = model.Walk(constructor(5),delayed=False)
        left,right = receive(model,walk,[upstream,downstream])
        assert left==right

    # Without a radiometric source calibration an undetected gain rescaling
    # on the high spots makes the local response scalar at this intensity.
    x,y = (drive([pair[0],[0]*5]),drive([[0]*5,pair[1]]))
    for _,profile in edge_stops():
        for z in (x,y,[a+b for a,b in zip(x,y)]):
            gains = [F(1,2) if a else F(1) for a in x]
            assert power(z,profile)==sum(g*t/d**2*(v*d)**2
                                        for g,t,d,v in zip(GAIN,profile,gains,z))
        flat = [(a+b)*d for a,b,d in zip(x,y,gains)]
        assert set(flat)=={0,LOW}
        assert saturate(flat)==[F(7,8)*v for v in flat]


if __name__ == '__main__':
    main()
