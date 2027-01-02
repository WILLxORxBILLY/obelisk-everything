# Proposition D check: GM2 of the Gaussian state with AB covariance t*Gamma equals (t^2/2)||Gamma_AB||_F^2 + O(t^4).
# (Importing ureduce runs its own check first; that line opens the log.)
import numpy as np
from scipy.linalg import expm
from ureduce import rand_contraction, ratio_U
rng = np.random.default_rng(5)
worst = 0
for mA, mB in ((1, 1), (2, 2), (3, 2), (2, 3)):
    for k in range(50):
        G = rand_contraction(2 * (mA + mB)); a = 2 * mA; Y = G[:a, a:]
        for t in (1e-2, 3e-3):
            gm = -0.5 * np.log(ratio_U(t * G, mA, mB)[0])
            pred = 0.5 * t**2 * np.sum(Y**2)
            worst = max(worst, abs(gm - pred) / pred)
print('small-t expansion GM2(t*Gamma) = (t^2/2)||Gamma_AB||_F^2 + O(t^3): max relative error over 200 contractions, t <= 1e-2: %.2e' % worst)
