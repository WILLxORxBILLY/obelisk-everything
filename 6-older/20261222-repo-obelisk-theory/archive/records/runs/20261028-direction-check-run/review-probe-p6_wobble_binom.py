# REVIEW PROBE (tracker #92, starscream): run only from a COPY OUTSIDE the record, never inside this run folder: it reads the committed logs and writes files that hold per-step sizes, which the protocol keeps out of the record; some probes expect the reviewer's original file names.
# tracker #92 review probe 6: (a) what share of five-identical integer reads a re-read sd implies; (b) sign tests on the moved steps
from scipy.stats import norm, binom
import numpy as np
for sd in (0.3, 0.35, 0.4, 0.5, 0.61, 0.8):
    offs = np.linspace(-0.5, 0.5, 201)          # latent mean's offset from the nearest integer, uniform
    p = []
    for o in offs:
        ks = np.arange(-4, 5)
        pk = norm.cdf(ks + 0.5, o, sd) - norm.cdf(ks - 0.5, o, sd)
        p.append((pk ** 5).sum())
    print('re-read sd %.2f points: P(five identical) best case %.2f, averaged over offset %.2f' % (sd, max(p), np.mean(p)))
print('P(V>=13 | M=19, 0.5) = %.3f   (is 13 of 19 against distinguishable from a coin toss?)' % binom.sf(12, 19, .5))
print('P(X>=13; 60, 0.10) = %.5f ; P(X>=12; 60, 0.10) = %.5f' % (binom.sf(12, 60, .1), binom.sf(11, 60, .1)))
print('Hamilton only P(X>=11; 33, 0.10) = %.5f' % binom.sf(10, 33, .1))
