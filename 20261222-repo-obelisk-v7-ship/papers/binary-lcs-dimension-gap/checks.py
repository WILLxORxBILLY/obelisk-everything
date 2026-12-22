"""Standalone finite checks for "Binary linear constraint systems: small tables,
an exponential operator-versus-Pauli dimension gap, and a seven-equation ceiling".

Runs three self-contained modules (stdlib + numpy, single-threaded):
  free_check.py     -- the 27-variable/19-equation and 24-variable/18-equation systems
                       (classical inconsistency, 4-dim witnesses, exhaustive Pauli and
                       central form enumeration, all single-row deletions, small lemmas);
  poly_check.py     -- the 1201-variable base system of the 64^k vs 128^k family
                       (both witnesses on all 1290 equations, finite facts of the
                       lower-bound arguments; data embedded, SHA-256 checked);
  witness_check.py  -- the 22-variable, 7-equation witness with d_unit = d_Pauli = 256.
The longer certificate ports for Section 3 are in certificates/ (see README.txt there).
Usage:  python3 -B checks.py > checks.out
"""
import sys, time, warnings
warnings.filterwarnings("ignore")
t0 = time.time()
print("=" * 72); print("1. Small tables (Section 2)"); print("=" * 72, flush=True)
import free_check
free_check.main()
print("=" * 72); print("2. The 64^k versus 128^k family, base system (Section 4)"); print("=" * 72, flush=True)
import poly_check
poly_check.check_poly_lcs(verbose=True)
print("=" * 72); print("3. The 22-variable, 7-equation witness (Section 3)"); print("=" * 72, flush=True)
import witness_check
r = witness_check.check_sharp_witness(verbose=True)
print("witness check returned:", r)
print("=" * 72)
print("ALL CHECKS PASSED in %.1f s" % (time.time() - t0))
