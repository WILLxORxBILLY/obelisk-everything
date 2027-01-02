# Rounds 1 + A/n: how far apart two energies drift (Lincoln session, Jan 2, 2027).
# The part with energy e is multiplied by (1 + i e / n) each round; after time T (n*T rounds)
# its size has grown by |1 + i e/n|^(n T) ~ exp(e^2 T / (2 n)).
# Energies: the two ends of E6's list as relayed by the framework session (0.701 and 4.075).
import numpy as np
e = np.array([0.701, 4.075])
print("n     T     exact ratio top/bottom   formula exp((e1^2-e2^2)T/2n)")
for n in [10, 100, 1000]:
    for T in [1, 10, 100]:
        r = np.abs(1 + 1j * e / n) ** (n * T)
        print(f"{n:<5} {T:<5} {r[1]/r[0]:<24.4g} {np.exp((e[1]**2 - e[0]**2) * T / (2 * n)):.4g}")
print("To stay within a factor 1+d over time T: n >= (emax^2 - emin^2) T / (2 d).")
