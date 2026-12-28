"""The field law with noise: each eligible cell fires with probability sigma(beta * margin), margin = u - theta - F.
beta = None is the deterministic law of field_law.py exactly. Agent-written 2026-11-09 for MOTION-INTEGRATION.md.

field_law.py produced the frozen run of FIELD-SIMULATION-PLAN.md; with scalar constants and three-part triggers it is
still that law, firing for firing (it gained per-cell constants and a trigger's species on 2026-11-09 at 18:08 CST,
below). This subclass copies its step() and replaces only the firing rule. Everything else (refractoriness, fatigue, the order's retarded read, the
deposits) is unchanged and stays deterministic given the firings, so the order remains deterministic given what
reality registers in it (P-Det).

Billy's rulings of 2026-11-09 18:08 CST, as in field_law.py (agent-written): theta and the load may differ by cell
(Ruling 3: a scalar, 4 quadrant values [E, S, I, O], or n values), and a trigger may name its species (Ruling 2)."""
import math
import random

from field_law import ThresholdField, trigger_parts


class StochasticThresholdField(ThresholdField):

    def __init__(self, *args, beta=None, seed=0, **kw):
        super().__init__(*args, **kw)
        self.beta = beta
        self.rng = random.Random(seed)
        self.min_margin = math.inf        # smallest |margin| met at an eligible decision
        self.flip_bound = 0.0             # sum over eligible decisions of exp(-beta |margin|)

    def _fires(self, margin):
        self.min_margin = min(self.min_margin, abs(margin))
        if self.beta is None:
            return margin >= 0
        self.flip_bound += math.exp(-self.beta * abs(margin))
        x = self.beta * margin
        p = 1.0 / (1.0 + math.exp(-x)) if x > -700 else 0.0
        return self.rng.random() < p

    def step(self):
        n, s = self.n, self.s
        read_all = [self.order.read(i, s, "all") for i in range(n)]
        read_M = [self.order.read(i, s, "M", with_imprint=False) for i in range(n)]
        new_all = [read_all[i] - self.read_prev["all"][i] for i in range(n)]
        new_M = [read_M[i] - self.read_prev["M"][i] for i in range(n)]
        self.read_prev = {"all": read_all, "M": read_M}
        nxt = {}
        for X in ("M", "K"):
            a, ref, F = self.a[X], self.ref[X], self.F[X]
            na, nref, nF = [0] * n, [0] * n, [0.0] * n
            ts, tj, tw, tX = trigger_parts(self.trigger)
            for i in range(n):
                u = self.wf * a[(i + 1) % n] + self.wb * a[(i - 1) % n] + self.G_c[i]
                if X == "M":
                    u += self.kE * new_all[i]
                else:
                    u += self.kK * new_M[i]
                if self.trigger and X == tX and s == ts and i == tj:
                    u += tw
                if ref[i] == 0 and self._fires(u - (self.theta_c[i] + F[i])):
                    na[i] = 1
                    nref[i] = self.R
                else:
                    nref[i] = max(0, ref[i] - 1)
                nF[i] = F[i] * (1 - 1 / self.tau_F) + self.phi * a[i]
            nxt[X] = (na, nref, nF)
        self.order.add_moment()
        for X in ("M", "K"):
            self.a[X], self.ref[X], self.F[X] = nxt[X]
            for i in range(n):
                if self.a[X][i]:
                    self.order.deposit(s + 1, i, 1.0, X)
            self.history[X].append(list(self.a[X]))
        self.order.close_moment(s + 1)
        self.s += 1
