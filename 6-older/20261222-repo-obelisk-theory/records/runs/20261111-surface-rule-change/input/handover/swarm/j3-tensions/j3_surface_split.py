"""j3-tensions: the two-sided surface split and the 'pressure balance' (T4).

General conserving split at a patch (p01, two-sided reading):
    out = rho * I + tau * Psi          (sent back to the outside + interior field passed out)
    in  = (1 - rho) * I + (1 - tau) * Psi   (taken into the store)
with I the arrival from outside and Psi the interior's field reaching the patch from beneath.
Net change of the store beneath the patch (no dissipation, no lateral flow):
    J = in - Psi = (1 - rho) I - tau Psi.
Claim (proved in RESULT.md): if the patch is reciprocal in the Kirchhoff sense of p13,
tau = 1 - rho, then J = (1 - rho)(I - Psi), so sign(J) = sign(I - Psi) for every rho < 1:
the other assistant's three-state pressure balance (I against the interior's field) is exact,
with Phi_A read as Psi (field arriving from beneath, before transmission).
With tau = 1 (p01's candidate) it is exact only at rho = 0 (p01 T4).

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python j3_surface_split.py
"""
import numpy as np

rng = np.random.default_rng(7)
n = 200000
I = rng.exponential(1.0, n)
Psi = rng.exponential(1.0, n)
rho = rng.uniform(0, 1, n)

for name, tau in (("tau = 1 (p01 candidate)", np.ones(n)),
                  ("tau = 1 - rho (Kirchhoff, p13)", 1 - rho),
                  ("tau = 0.5 fixed", 0.5 * np.ones(n))):
    out = rho * I + tau * Psi
    inn = (1 - rho) * I + (1 - tau) * Psi
    cons = np.abs(out + inn - (I + Psi)).max()
    J = inn - Psi
    agree = np.mean(np.sign(J) == np.sign(I - Psi))
    print(f"{name:32s} conservation residual {cons:.1e}; sign(J) = sign(I - Psi) in {agree*100:.3f}% of cases")

tau = 1 - rho
J = (1 - rho) * I - tau * Psi
print("max |J - (1 - rho)(I - Psi)| under Kirchhoff: %.2e" % np.abs(J - (1 - rho) * (I - Psi)).max())

# the threshold for 'outside pushes in' under each reading, at Psi = 1
print("\noutside pushes in (J > 0) when I exceeds:")
for r in (0.0, 0.3, 0.6, 0.9, 0.99):
    print(f"  rho = {r:4.2f}:  tau = 1 -> I > {1/(1-r):8.3f} ;  tau = 1 - rho -> I > {1.0:5.3f}"
          f" ; rate of change of the store at I = 2: tau=1 {(1-r)*2-1:+.3f}, Kirchhoff {(1-r)*(2-1):+.3f}")
