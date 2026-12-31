"""Separate re-check of the saved certificates of section 41 (b16_open_local_m*.json): for every length
and prime, B = free entries + saved roots satisfies the six equations to the stated power of p, the roots
are separated, and B has a p-adic unit; every prime below the Weil point is present; real part recorded."""
import json, glob, math
for fn in sorted(glob.glob('b16_open_local_m*.json')):
    C = json.load(open(fn)); m = C['m']
    if C.get('result') != 'no local obstruction': print(f"m={m}: {C.get('result')}"); continue
    A = C['A']; assert len(A) == 7 and all(a % 7 == 0 for a in A)
    N = [None] + [m * sum(a**j for a in A) for j in range(1, 7)]
    assert all(N[j] % 7 == 0 for j in range(1, 7)); N = [None] + [N[j] // 7 for j in range(1, 7)]
    bad = []; primes = []
    for key, cert in C.items():
        if not key.isdigit(): continue
        p = int(key); primes.append(p); k = int(cert['checked_mod'].split('^')[1]); q = p**k
        B = cert['free'] + cert['roots']
        if len(B) != m: bad.append((p, 'length'))
        for j in range(1, 7):
            if (sum(pow(b, j, q) for b in B) - N[j]) % q: bad.append((p, j))
        d = max(max(i for i in range(k + 1) if (x - y) % p**i == 0) for n, x in enumerate(cert['roots']) for y in cert['roots'][:n])
        if d >= k // 2: bad.append((p, 'separation'))
        if all(b % p == 0 for b in B): bad.append((p, 'unit'))
    need = [p for p in range(2, C['weil_P0']) if all(p % q for q in range(2, int(p**.5) + 1))]
    missing = sorted(set(need) - set(primes))
    print(f"m={m}: {len(primes)} primes re-checked (all primes below {C['weil_P0']}: {not missing}), "
          f"{'all equations hold' if not bad else bad}; real: squarefree {C['real']['squarefree']}, positive roots {C['real']['positive_real_roots']}; Weil from {C['weil_P0']}: {C['weil_ok']}")
