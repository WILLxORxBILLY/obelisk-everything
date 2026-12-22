"""A flat piecewise-linear angular profile that matches the calibrated aperture ratio."""
import json
from fractions import Fraction as F
from pathlib import Path
from math import isclose

from aperture import CONE_ANGULAR, CONE_WIDTH, HALF, OFFSET, cone_lower, sample

PAD = F(1, 1024)


def slope_for_ratio(ratio):
    return (1-ratio)/(OFFSET-ratio*HALF/2)


def angular_energy(slope, tail):
    edge = 1-slope*PAD
    half_norm = PAD - slope*PAD**2 + slope**2*PAD**3/3 + edge**2*tail/3
    half_gradient = slope**2*PAD + edge**2/tail
    return half_gradient/half_norm


def main():
    # R0>1/2, |l|<=h, |v|<=b+h. For t=v/(R0+l),
    # atan(t)>=t/(1+t²), hence R0*atan(t)>v/2 on the positive rim.
    assert (1+2*HALF)*(1+(2*(OFFSET+HALF))**2) < 2
    low = cone_lower(OFFSET+HALF)
    high = (1-(OFFSET-HALF)/(2*CONE_ANGULAR))/cone_lower(HALF)
    assert 0 < low < high < 1
    assert 0 < slope_for_ratio(high) < slope_for_ratio(low) < 35
    fixture = Path(__file__).resolve().parents[2]/'arena/shared_setpoint'
    with (fixture/'surface-certificate.json').open() as stream:
        refit = json.load(stream)['homogeneous_value_only_rematch']
    energies = list(map(F, refit['angular_energy_E_at_root']))
    assert 393157 < energies[0] <= energies[1] < 393201
    assert F(refit['physical_pad_half_side']) == PAD
    with (fixture/'certificate.json').open() as stream:
        initial_flat = json.load(stream)['full_flat_match']
    assert initial_flat['angular_energy_bounds'] == [393199, 393201]
    # Uniform existence bracket for *all* 0<m<35, 393157<E<393201.
    min_edge = 1-35*PAD
    short, long = F(1, 1000), F(1, 32)
    assert (min_edge**2/short)/(PAD+short/3) > 393201
    assert (35**2*PAD+1/long)/(min_edge**2*(PAD+long/3)) < 393157
    # Numerical illustration for one angular energy inside the certified range.
    avg = lambda center: sample(True, center, float(CONE_WIDTH), float(CONE_ANGULAR), 96)
    target = avg(float(OFFSET))/avg(0.)
    slope = slope_for_ratio(target)
    left, right = float(short), float(long)
    for _ in range(60):
        mid = (left+right)/2
        if angular_energy(slope, mid) > 393170:
            left = mid
        else:
            right = mid
    ratio = (1-slope*OFFSET)/(1-slope*HALF/2)
    assert isclose(angular_energy(slope, mid), 393170, rel_tol=1e-12)
    assert isclose(ratio, target, abs_tol=1e-14)
    print(f'Cone ratio {target:.10f}; adapted flat ratio {ratio:.10f}')
    print(f'Illustrative slope {slope:.8f}, tail {mid:.10f}; E={angular_energy(slope,mid):.3f}')


if __name__ == '__main__':
    main()
