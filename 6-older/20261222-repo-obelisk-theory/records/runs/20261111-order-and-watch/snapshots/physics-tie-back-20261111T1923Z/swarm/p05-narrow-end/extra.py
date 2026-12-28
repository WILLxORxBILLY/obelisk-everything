"""Two follow-ups.

1. Smearing S6(b), population, resolved finely near A (cells of 1/400): per unit surface arrival
   at depths D = 1 - h' below A. Compares with the atom prediction T(h') -> pi * Int_0^R r e^{-lam r} dr
   (only the across walkers that never switch land exactly at their own height).
2. Best case per departure: max over the place's height h of the fraction of its emission
   landing within depth eps of A, for each medium. (S3: closed form; removal: closed form;
   smearing: exact walk; beam: ray sampling.)
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> extra.py
"""
import numpy as np
from walk import landing_distribution, cap_fraction
from beam import cast

def smear_apex(R=1.0, N=400, lam=10.0, hmin=0.85):
    a = lam / N
    top = 1.0
    nb = 40                                  # 1-cell bins over the top 0.1
    edges = np.linspace(0.9, 1.0, nb + 1)
    T = np.zeros(nb)
    cache = {}
    for i in range(1, int(R * N) + 1):
        r = i / N
        for j in range(int(hmin * N), N + 1):
            h = j / N
            n = i + j - N
            if n <= 0:
                continue
            w = 2 * np.pi * r / N**2
            if n not in cache:
                cache[n] = landing_distribution(n, a)
            p = cache[n]
            kmax = min(n, int(round((h - 0.9) * N)))
            if kmax < 0:
                continue
            land = h - np.arange(kmax + 1) / N
            idx = np.clip(np.floor((land - 0.9) * N / 1.0 * (nb / (0.1 * N)) + 1e-9).astype(int), 0, nb - 1)
            np.add.at(T, idx, w * p[:kmax + 1] / (0.1 / nb))
    D = 1 - (edges[:-1] + 0.5 * (edges[1] - edges[0]))
    atomT = np.pi * (1 - np.exp(-lam * R) * (1 + lam * R)) / lam**2
    print(f"== smearing, population R={R}, N={N}, lam={lam}: per unit height T and per unit surface near A ==")
    print(f"atom prediction for T at D->0: {atomT:.5f}")
    for k in (0, 1, 2, 4, 8, 16, 24, 32, 39):
        kk = nb - 1 - k
        print(f"D={D[kk]:.4f}  T={T[kk]:.5f}  per-area T/(2 pi D)={T[kk]/(2*np.pi*D[kk]):.4f}")


def best_case():
    eps = 0.1
    hs = np.linspace(0.6, 1.0, 17)
    print(f"\n== best case over the place's height: max_h fraction landing within depth {eps} of A ==")
    print(f"{'d':>5} {'S3':>7} {'rem g=2':>8} {'rem g=5':>8} {'smear l=10':>10} {'beam .1':>8} {'beam .2':>8}")
    for d in (0.05, 0.1, 0.2, 0.5, 1.0, 2.0, 4.0):
        s3 = max(0.5 * (h >= 1 - eps) + 0.5 * ((1 - (1 - h + d)) >= 1 - eps) for h in hs)
        sm = max(cap_fraction(h, d, eps, 200, 0.05) for h in hs)
        bm = []
        for beta in (0.1, 0.2):
            best = 0
            for h in hs:
                zd, za = cast(1 - h + d, h, beta, 60_000)
                f = 0.5 * np.nanmean(np.where(np.isnan(zd), 0, zd >= 1 - eps)) + \
                    0.5 * np.nanmean(np.where(np.isnan(za), 0, za >= 1 - eps))
                best = max(best, f)
            bm.append(best)
        print(f"{d:5.2f} {s3:7.3f} {s3*np.exp(-2*d):8.4f} {s3*np.exp(-5*d):8.4f} {sm:10.5f} "
              f"{bm[0]:8.4f} {bm[1]:8.4f}")


if __name__ == "__main__":
    smear_apex()
    best_case()
