"""Reviewer's scratch: when does 'taking in builds structure, structure bounces more' give one resting level and no threshold?
Every model below is an illustrative rate law chosen by the reviewer, not a law of the theory.
dS/dt = G(S) - Loss(S). Count resting levels (roots of G - Loss) as arriving energy I is swept up and down."""
import math

def roots(f, a=0.0, b=60.0, n=60000):
    out = []; x0 = a; f0 = f(x0)
    for i in range(1, n + 1):
        x1 = a + (b - a) * i / n; f1 = f(x1)
        if f0 == 0: out.append(x0)
        elif f0 * f1 < 0:
            lo, hi = x0, x1
            for _ in range(60):
                m = 0.5 * (lo + hi)
                if f(lo) * f(m) <= 0: hi = m
                else: lo = m
            out.append(0.5 * (lo + hi))
        x0, f0 = x1, f1
    return out

def R_edge(c, w):  # smooth-step reflection (same closed form as the draft's edge.py), outside wavelength 1, width w (10-90%)
    k1 = 2 * math.pi; k2 = c * k1
    if w <= 0: return ((k1 - k2) / (k1 + k2)) ** 2
    al = math.log(81.0) / w; a = math.pi * (k1 - k2) / al; b = math.pi * (k1 + k2) / al
    if b > 300: return math.exp(2 * (abs(a) - b))
    return (math.sinh(a) / math.sinh(b)) ** 2

def sweep(name, G, Loss, Is):
    print(name)
    for I in Is:
        r = roots(lambda S: G(S, I) - Loss(S))
        print(f"   arriving {I:7.3f}: resting levels of structure {[round(x, 3) for x in r]}")

# 0. The draft's premise with no loss term: never rests unless bouncing reaches 100%.
print("0. no loss: dS/dt = (1 - R(S)) I with R = S/(1+S) is > 0 for every S, so S grows without end; no resting level.")
# 1. Draft's case with a loss that grows with structure: one resting level.
sweep("1. R = S/(1+S), loss = S  (the draft's case, plus a loss the draft does not state)",
      lambda S, I: (1 - S / (1 + S)) * I, lambda S: S, [0.1, 1, 10])

# 2. Structure raises contrast AND widens the boundary (draft result 4's own two knobs).
c_of = lambda S: 1 + 40 * S; w_of = lambda S: 0.25 * S * S
print("2. contrast = 1 + 40S, edge width = 0.25 S^2 wavelengths; bounced share R(S) at S = 0, .1, .25, .5, 1, 1.5, 2:",
      [round(R_edge(c_of(S), w_of(S)), 4) for S in (0, .1, .25, .5, 1, 1.5, 2)])
sweep("   loss = S", lambda S, I: (1 - R_edge(c_of(S), w_of(S))) * I, lambda S: S, [0.3, 0.6, 0.8, 1.0, 1.2, 1.6])
sweep("3. R = S/(1+S) (rises with structure, as the draft assumes); loss = 0.05 S + 4 S/(1+S^3)",
      lambda S, I: (1 - S / (1 + S)) * I, lambda S: 0.05 * S + 4 * S / (1 + S ** 3), [2.0, 2.5, 3.0, 3.5, 4.5])
sweep("4. building easier where structure is: dS/dt = (0.02 + S^3/(1+S^3)) (1 - R) I - S, R = 0.5 S/(1+S)",
      lambda S, I: (0.02 + S ** 3 / (1 + S ** 3)) * (1 - 0.5 * S / (1 + S)) * I, lambda S: S, [1, 2, 2.5, 3, 4, 6])
R5 = lambda S: 0.54 * S ** 4 / (1 + S ** 4)
for g in (0.5, 1.8):
    sweep(f"5. bounced energy goes back to the outside places, which answer with gain g = {g}: arriving = I0/(1 - g R), R = 0.54 S^4/(1+S^4), loss = S",
          lambda S, I, g=g: (1 - R5(S)) * I / (1 - g * R5(S)), lambda S: S, [0.3, 0.4, 0.5, 0.6, 0.8])
print("   absorbed energy (1-R) I0/(1-gR) rises with R exactly when g > 1: d/dR = I0 (g-1)/(1-gR)^2.")
