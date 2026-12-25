"""Largest length that the parity test excludes in each residue class mod p (section 2b, 'Lengths
come in classes').  Recovered on 2026-12-25 from the session transcript: it was first run inline and
its output saved as b16_parity_classes.out."""
from b16_parity import test_minus1
print("Largest length that the parity test excludes, in each residue class modulo p.")
print("A collision at m gives one at m + p, so in each class the lengths with no collision")
print("are an initial run; this is a lower bound for where that run ends.")
for p in (5, 7, 11, 13):
    top = 2**(p+1) if p <= 7 else 4 * 2**(p-1)
    ex = [m for m in range(1, top + 1) if m % p and not test_minus1(p, m, p)]
    best = {r: max([m for m in ex if m % p == r], default=None) for r in range(1, p)}
    print(f"p={p} (searched to {top}):", best)
