from fractions import Fraction as Q
from math import isqrt
from gram import DEPTHS, PAIRS, overlap

def sqrt_interval(value, scale=10**15):
    scaled = value*scale**2
    root = isqrt(scaled.numerator//scaled.denominator)
    low, high = Q(root,scale), Q(root+1,scale)
    assert low**2 <= value <= high**2
    return low,high

def sum_intervals(items):
    lows, highs = zip(*items)
    return sum(lows), sum(highs)

def signed(interval, sign):
    low,high = interval
    return (sign*high,sign*low) if sign < 0 else (sign*low,sign*high)

def gram(i,j):
    if i==j:
        return Q(1),Q(1)
    raw=overlap(PAIRS[i],PAIRS[j])
    if not raw:
        return Q(0),Q(0)
    low,high=sqrt_interval(overlap(PAIRS[i],PAIRS[i])*overlap(PAIRS[j],PAIRS[j]))
    return raw/high,raw/low

# Exact norm-preserving reflection across a direction in the endpoint kernel.
d=(0,-1,1,1,-1,0)
for v in range(4):
    for role in (0,1):
        assert sum(c for c,pair in zip(d,PAIRS) if pair[role]==v)==0
g13d = sum_intervals(signed(gram(1,j),a) for j,a in enumerate(d))
d2 = sum_intervals(signed(gram(i,j),a*b) for i,a in enumerate(d) for j,b in enumerate(d))
assert d2[0]>0 and g13d[1]<0
reflected_lower = -2*g13d[1]/d2[1]
reflected_upper = -2*g13d[0]/d2[0]
assert Q(8343,10000) < reflected_lower < reflected_upper < Q(8344,10000)
witness_mass = reflected_lower**2/972
assert witness_mass > Q(1,3888)

# Pulse, approximated collar trace and uniform detector/estimator certificates.
delta, tau = Q(1,2**42), Q(1,2**63)
gain, first_bin, eps = Q(1,4),Q(1,512), Q(1,10**6)
reference = Q(3*2**179)
aperture_volume = Q(19,262144)
collar_thickness, radius_max, radius_min = Q(1,64),Q(5,16),Q(9,32)
norm_loss2 = 4*delta*collar_thickness*radius_max/aperture_volume
loss_bound = Q(8,10**6)
assert norm_loss2 < loss_bound**2
# Two meridional cutoff derivatives bounded by 2/delta and 1/delta.
# The angular hat derivative has squared norm ratio 12/pi^2 < 4/3.
assert 5/delta**2 + Q(4,3)/radius_min**2 <= (8/delta)**2
proxy_error = 2*loss_bound+tau*8/(3*delta)+tau**2/12
assert proxy_error < Q(18,10**6)
assert all(DEPTHS[i]-(DEPTHS[j]-DEPTHS[i])/2 >= Q(5,16)
           for i,j in PAIRS if (i,j)!=(0,3))
aperture_overlap = Q(191,12582912)
k2 = aperture_overlap**2 / (aperture_volume*overlap(PAIRS[2],PAIRS[2]))
assert k2 == 2*Q(182405,592551936) and k2 > Q(1,42)**2
uniform_proxy_gap = Q(1,10752)-2*proxy_error
assert uniform_proxy_gap > Q(1,18000)
scale=reference*gain*tau**3/(6*first_bin)
assert scale==Q(1,16)
gap_lower = scale*uniform_proxy_gap
assert gap_lower>2*eps
coefficient_error = 42*(proxy_error+eps/scale)
mass_error=64*coefficient_error/972
assert mass_error < Q(1,7776)

# Residual raw per-port power for either packet after removing the linear terms.
packet_hminus_sq = (Q(2,256)**2-Q(1,256)**2)/2
kappa=1-gain**2/9
max_bin_mean_t2=Q(37,192)
residual = gain**2*Q(1,1000)*packet_hminus_sq*max_bin_mean_t2/(2*kappa)
assert residual<eps
print('equal-endpoint reflection: reflected coefficient in',
      float(reflected_lower),float(reflected_upper),'cap gap >',float(witness_mass))
print('odd residual per port <=',float(residual))
print('uniform normalized proxy error <=',float(proxy_error))
print('uniform raw component separation >=',float(gap_lower))
print('uniform cap estimator error <=',float(mass_error))
print('reference amplitude',reference,'reference energy',float(reference**2*tau))
