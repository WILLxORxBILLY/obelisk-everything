from fractions import Fraction as Q
from math import isqrt

edges = [Q(0), Q(1, 512), Q(1, 4), Q(3, 8), Q(1, 2)]
noise, eta, gain = Q(1, 10**6), Q(1, 1000), Q(1, 4)
collar = Q(0), Q(1, 64)
packet = Q(1, 256), Q(2, 256)
kappa = 1 - gain**2 / 9
minimum_outside_flight = Q(81, 256) - Q(5, 16)
assert minimum_outside_flight == Q(1, 256) > edges[1]

def sqrt_up(value, denominator=10**15):
    scaled = value * denominator**2
    integer = isqrt(scaled.numerator // scaled.denominator)
    result = Q(integer + 1, denominator)
    assert (result-Q(1,denominator))**2 <= value <= result**2
    return result

def hminus_square(support):
    inner, outer = support
    return (outer**2-inner**2)/2

even_linear = sqrt_up(gain**2 * (1-eta) * hminus_square(collar) / kappa)
odd_linear = sqrt_up(gain**2 * eta * hminus_square(packet) / kappa)
even_quadratic = sqrt_up(gain**2 * (1-eta)/4)
odd_quadratic = sqrt_up(gain**2 * eta/4)

def moment(left, right, order):
    return (right**(order+1)-left**(order+1))/((order+1)*(right-left))

def decimal_up(value, units=10**18):
    scaled = value * units
    rounded = Q(-(-scaled.numerator // scaled.denominator),units)
    return f'{float(rounded):.12g}'

gaps = []
power_bounds = []
for index, (left, right) in enumerate(zip(edges, edges[1:])):
    second = moment(left,right,2)
    fourth = moment(left,right,4)
    # Independent exact integrations of the moments.
    assert second == (left**2 + left*right + right**2)/3
    assert fourth == sum(left**i*right**(4-i) for i in range(5))/5
    even_power = min(even_linear**2*second, even_quadratic**2*fourth)
    odd_power = min(odd_linear**2*second, odd_quadratic**2*fourth)
    cross = min(even_linear*odd_linear*second, even_quadratic*odd_quadratic*fourth)
    cap_mixer = (even_power+odd_power)/2+cross
    outside_mixer = even_power/2 if index == 0 else cap_mixer
    outside_cross = 0 if index == 0 else cross
    gap = odd_power/2+cross+outside_cross
    gaps.append(gap)
    power_bounds.extend([cap_mixer,outside_mixer])
    print(f'bin {index+1}: |Ccap| <= {decimal_up(cross)}, |Cout| <= {decimal_up(outside_cross)}, '
          f'Pcap +/- <= {decimal_up(cap_mixer)}, Pout +/- <= {decimal_up(outside_mixer)}, '
          f'raw gap +/- <= {decimal_up(gap)}')
assert max(power_bounds) < noise
assert gaps[-1] == max(gaps) < 2*noise
assert eta/2 > Q(1,7776)
print(f'largest raw gap bound {decimal_up(max(gaps))}; '
      f'separation threshold minus that bound {float(2*noise-max(gaps)):.12g}; '
      f'zero-record slack {float(noise-max(power_bounds)):.12g}')
