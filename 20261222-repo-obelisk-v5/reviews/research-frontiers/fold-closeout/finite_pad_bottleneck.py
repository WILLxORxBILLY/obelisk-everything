"""Check finite-window old-pad returns against a connected thermal bottleneck."""
import json
from itertools import product
from math import exp, expm1, log, sqrt
from pathlib import Path

import numpy as np
from scipy.integrate import quad_vec
from scipy.linalg import expm

CE, CI = 1/3, 1/6
PI = CI/(CE+CI)
BETA = 1/(PI*(1-PI))
RATE_FACTOR = 1/CE+1/CI
WAIT = 2.0
PULSE = WINDOW = 1/32
GMIN = 1/3
WEAK = 0.000025
READ_ERROR = 0.001
FAST_ERROR = 0.0005


def mean_factor(z):
    return -expm1(-z)/z if z else 1.0


def rho(g):
    k = RATE_FACTOR*g
    return exp(-k*WAIT)*mean_factor(k*PULSE)*mean_factor(k*WINDOW)


def contrast(r):
    return BETA*r/((1+(CI/CE)*r)*(1+(CE/CI)*r))


def gram(s, r, decay):
    return 1+BETA*decay*np.outer(np.array(r)-PI, np.array(s)-PI)


def j(h):
    return 1-h[0,1]*h[1,0]/(h[0,0]*h[1,1])


def j_lower(h, err):
    lower = np.maximum(0, h-err)
    if min(lower[0,0], lower[1,1]) == 0:
        return 0.0
    return 1-((h[0,1]+err)*(h[1,0]+err))/(lower[0,0]*lower[1,1])


def independent_window(g, s, r):
    # Integrate the temperature ODE's matrix exponential independently in
    # both the send and read windows. The q vectors encode deposited heat.
    M = np.diag([CE, CI])
    G = g*np.linalg.solve(M, np.array([[-1.,1.],[1.,-1.]]))
    Qs = np.array([1-np.array(s), s])
    Qr = np.array([1-np.array(r), r])
    def at_read(b):
        def at_send(a):
            return Qr.T @ expm((WAIT+a+b)*G) @ np.linalg.solve(M, Qs)
        return quad_vec(at_send,0,PULSE)[0] / PULSE
    return (CE+CI)*quad_vec(at_read,0,WINDOW)[0]/WINDOW


def main():
    max_error = 0.
    for g in (0, WEAK, GMIN):
        s,r = [.12,.92], [.23,.68]
        h = gram(s,r,rho(g))
        max_error = max(max_error, np.max(abs(h-independent_window(g,s,r))))
        assert abs(np.linalg.det(h)-BETA*rho(g)*(s[0]-s[1])*(r[0]-r[1])) < 3e-14
    assert max_error < 5e-13
    # The endpoint certificate is analytic; this independent sampling checks
    # nonreciprocal fractions as well as reciprocal ones.
    observed = -1.
    for s0,s1,r0,r1 in product(np.linspace(0,1,9), repeat=4):
        h = gram([s0,s1],[r0,r1],rho(GMIN))
        observed = max(observed,j(h))
    sharp = contrast(rho(GMIN))
    assert abs(sharp-observed) < 5e-15

    # One connected rival fits all four one-window values exactly, with the
    # same pulse and gains, by an admissible adjustment of contact fractions.
    a = np.array([0.20,0.60])
    alias_g = 0.02
    connected_a = PI+(a-PI)/sqrt(rho(alias_g))
    assert min(connected_a)>0 and max(connected_a)<1
    aliases = np.max(abs(gram(a,a,1)-gram(connected_a,connected_a,rho(alias_g))))
    assert aliases < 1e-14

    Jtarget = .02
    b = BETA - Jtarget*(CI/CE+CE/CI)
    xstar = 2*Jtarget/(b+sqrt(b*b-4*Jtarget**2))
    example = np.array([[1.005,.995],[.995,1.005]])
    weak_bound = max(CE/CI, CI/CE)*(-expm1(-RATE_FACTOR*WEAK*(WAIT+PULSE+WINDOW)))
    assert weak_bound < READ_ERROR
    out = dict(old_pad_depths=[3/8,1/2], capacities=[CE,CI], wait=WAIT,
               pulse_width=PULSE, read_width=WINDOW, read_error=READ_ERROR,
               within_compartment_remainder=FAST_ERROR,
               independent_expm_max_error=float(max_error),
               connected_contact_alias=dict(g=alias_g, sealed_fractions=a.tolist(),
                                            connected_fractions=connected_a.tolist(),
                                            max_error=float(aliases)),
               same_contact_weak_rival=dict(g=WEAK,uniform_entry_gap_upper=weak_bound),
               example_calibration=dict(g_min=GMIN,tau_max=1/(RATE_FACTOR*GMIN),
                                        rho_max=rho(GMIN),J_threshold=sharp,
                                        conservative_instantaneous_threshold=contrast(exp(-RATE_FACTOR*GMIN*WAIT))),
               hypothetical_readings=example.tolist(),
               hypothetical_J_lower=j_lower(example,READ_ERROR+FAST_ERROR),
               hypothetical_result="clears conditional threshold",
               inverse_example=dict(J_lower=Jtarget,g_required_above=log(1/xstar)/(WAIT*RATE_FACTOR),
                                    tau_required_below=WAIT/log(1/xstar)))
    assert out['hypothetical_J_lower'] > sharp
    print(json.dumps(out,indent=2))

if __name__ == "__main__":
    main()
