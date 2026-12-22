"""Rerun of the package's own cone run behind its headline claim (tracker #194).

The package's Part 3 reports, on its 64-patch cone with 192 lattice sites, an in-phase
cycle of period 0.55 with an opposing cast and nothing else (no budget, no directed
term): opposer return am = 1.4, erosion km = 12, start 'built', T = 40, forward Euler
at dt = 0.004. That is one run.

This script imports the pinned obelisk_testbed_v2.py unchanged and calls its own `sim`:
  A. the claimed run as delivered;
  B. the same at half and at a quarter of the step;
  C. the same over a horizon three times as long (the swing is measured over the last
     40 per cent of a run, so a dying oscillation shows as a smaller swing);
  D. nearby settings, am in 1.2 .. 1.6 and km in 8 .. 20, as delivered otherwise;
  E. the claimed setting from the package's other starts.

Usage: python -I cone_rerun.py <path to the pinned obelisk_testbed_v2.py>
No file is written; output goes to stdout.
"""
import sys, importlib.util, time
import numpy as np

spec = importlib.util.spec_from_file_location('pkg_v2', sys.argv[1])
pkg = importlib.util.module_from_spec(spec); spec.loader.exec_module(pkg)

HDR = f"{'case':46s} {'label':15s} {'L2':>5s} {'net':>6s} {'period':>6s} {'swing':>6s} {'rip_M':>6s} {'rip_s':>6s} {'sig':>5s} {'L3rms':>6s} {'resid':>8s} {'clips':>5s} {'sec':>5s}"


def row(name, par, **kw):
    t0 = time.time(); o = pkg.sim(dict(pkg.P, O1=True, **par), **kw)
    print(f"{name:46s} {o['label']:15s} {o['L2']:5.2f} {o['net']:6.2f} {o['period']:6.2f} {o['amp']:6.3f} {o['rip_M']:6.2f} {o['rip_sig']:6.2f} "
          f"{o['sig']:5.2f} {o['L3_rms']:6.2f} {o['resid']:8.1e} {o['clips']:5d} {time.time() - t0:5.0f}", flush=True)
    return o


if __name__ == '__main__':
    C = dict(am=1.4, km=12.0)
    print('A to C. the claimed run (am 1.4, km 12, start built), then smaller steps and a longer horizon'); print(HDR)
    row('A. as delivered: T 40, dt 0.004', C, T=40.0, dt=0.004, init='built')
    row('B. T 40, dt 0.002', C, T=40.0, dt=0.002, every=10, init='built')
    row('B. T 40, dt 0.001', C, T=40.0, dt=0.001, every=20, init='built')
    row('C. T 120, dt 0.004', C, T=120.0, dt=0.004, init='built')
    print('\nD. nearby settings, as delivered otherwise (T 40, dt 0.004, start built)'); print(HDR)
    for am in (1.2, 1.3, 1.4, 1.5, 1.6):
        for km in (8.0, 10.0, 12.0, 14.0, 16.0, 20.0):
            row(f'D. am {am} km {km:g}', dict(am=am, km=km), T=40.0, dt=0.004, init='built')
    print('\nE. the claimed setting from the package\'s other starts (T 40, dt 0.004)'); print(HDR)
    for init in ('pole', 'poles4', 'base'):
        row(f'E. start {init}', C, T=40.0, dt=0.004, init=init)
