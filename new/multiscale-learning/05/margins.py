"""Uniform component inequalities, including reciprocal feedthrough. V, ms, kOhm, mA."""
from collections import Counter
from flint import arb as R, ctx
import json
from coast import coast_gates,deck
from net import topology,flags
ctx.prec=160
def v(x):return R(str(x))
stats=[]
for g in (topology(),coast_gates()):
    loads=Counter(w for a,l in g.items() for b in l for w in [a,b])
    assert max(loads.values())<=13
    assert 13*v(.15)/100<v(.02)
    assert 100<=123+13*v(.15)<130
    stats.append([len(g),sum(map(len,g.values())),max(loads.values())])
assert stats==[[38,104,13],[42,110,13]]
for line in deck(1,1,0).split('.control')[0].splitlines()[1:]:
    assert line[0] in 'RCM.'
assert v(3.75)/v(.98)<v(3.83)
assert v(.02)*v(3.83)<v(.08)
assert v(3.83)/2200<v(.00175)
assert (v(3.75)-v(.08)-v(3.5))/52>v(.002)
assert v(.45)+v(.2)<v(.72) and v(.75)+v(.2)<1
# beta >= 1 mA/V², overdrive >= .7 V (coast timing leads), Vds >= .27
on=v(.7)*v(.27)-v(.27)**2/2
down=v(.13)*v(3.4)/(on-v(3.5)/42-v(.002)) # us, nF
eq=3-v(.08)-52*v(.002)
up=52*v(.13)*((eq+v(.12))/(eq-v(2.5))).log()
assert up<16 and down<7
assert v(.35)+v(.08)<v(.45) and v(2.5)-v(.08)>v(2.4)
# Current through load resistors, including reverse feedthrough at high rail.
max_draw=42*v(3.7)/42
max_return=42*v(.33)/42
assert max_draw < 20/v(4.7)
assert max_return < 3/v(4.7)
assert v(3.32)-(20/v(4.7)+v(.1))*100/4700-v(.02)>3
assert v(3.38)+(3/v(4.7)+v(.1))*100/4700+v(.003)<v(3.5)
# Cyclic supply droop with a nonzero internal resistance.
assert (v(3.1)-3)*1000/10>max_draw
assert (v(3.5)-v(3.49))*1000/10>max_return
# Timer gate capacitance and parallel leakage. External wire caps in cyclic version have >100 pF.
assert 13*v(.15)/10**6<v(.00002)
assert 2*v(.00002)*4+v(.000005)*57<v(.001)
timer_high=v(3.31)*(-v(.5)/v(.979)).exp()-v(.001)
timer_low=v(3.39)*(-v(1.6)/v(1.021)).exp()+v(.001)
assert timer_high>v(1.9) and timer_low<v(.75)
# Consecutive worst-case end and start times leave >5 gates of overlap.
tau=list(map(v,[.18,1,4,15,55]))
assert tau[0]/2>v(.06)
assert all(a*v(1.6)+v(.1)<b/2 for a,b in zip(tau,tau[1:]))
assert tau[-1]*v(1.6)+v(.1)<100
p=6*(3-v(.45))**2/52 # one low per complementary pair, mW
print(json.dumps(dict(topology=stats,up_us=float(up),down_us=float(down),timer_V=list(map(float,[timer_high,timer_low])),
                      min_mW=float(p)),indent=2))
