"""Code behind PROOFS-FOR-THEORY.md. Agent-written 2026-11-09 on Billy's order of about 14:36 ("prove it"; and where a
proof takes something away, bring an alternative). Standard library only. The theory track's law is imported
read-only and never changed; the variants below are subclasses that live in this folder.

  ForcedField          the law, with chosen firings forced (a stray firing, as noise would make it), nothing else changed
  ProductOrderField    one alternative: new order content opens the gate only together with persuasion,
                       E = (lit neighbours + outside event) * (1 + kappa_pi * newly read), in place of the sum
  NoSelfReadField      a smaller alternative: a cell's own deposit is not news to its own gate
  resting_gate         the gate a quiet cell settles at while it reads x units of order content per moment
  relay_threshold      the sender's gate below which a stray firing is not passed on
"""
import math
import sys

import canon

if canon.THEORY not in sys.path:
    sys.path.insert(0, canon.THEORY)

from integrated_law import IntegratedField   # noqa: E402


class ForcedMixin:
    """Force species X at cell i to fire at moment s + 1 (decided at step s), if it is eligible: forced = {(s, X, i)}."""
    forced = frozenset()

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        if (s, X, i) in self.forced:
            return 1e9
        return super().margin(X, i, a, new_all, new_M, s, p, g)


class ProductMixin:
    def excitation(self, i, s, new_all):
        n = self.n
        lit = sum(self.a[X][(i + d) % n] for X in ("M", "K") for d in (1, -1))
        ext = self.extra.get((s, i), 0.0)
        if self.trigger and s == self.trigger[0] and i == self.trigger[1]:
            ext += self.trigger[2]
        return (lit + ext) * (1 + self.pi_law["kappa_pi"] * new_all[i])


class NoSelfReadMixin:
    def excitation(self, i, s, new_all):
        own = self.a["M"][i] + self.a["K"][i]            # the cell's own deposits of this moment, read at distance 0
        return super().excitation(i, s, new_all) - self.pi_law["kappa_pi"] * own


class ForcedField(ForcedMixin, IntegratedField):
    pass


class ProductOrderField(ForcedMixin, ProductMixin, IntegratedField):
    pass


class NoSelfReadField(ForcedMixin, NoSelfReadMixin, IntegratedField):
    pass


VARIANTS = {"law": ForcedField, "product": ProductOrderField, "no_self_read": NoSelfReadField}

# Since about 16:06 CST on 2026-11-09 the theory track's default excitation is the product form ("multiplicative"), by
# Billy's order of 15:56, and the perceived gate keeps the sender's channel ("sender_kept"). Everything in this file
# and in test_for_theory.py that is about the law as it stood before then (the record law) names the old forms:
# excitation="additive", link="receiver_only". Arm "law" is that record law. (Added at the theory session's
# instruction, relayed by Billy at about 17:20.)
FORM = {"law": "additive", "no_self_read": "additive", "product": "multiplicative", "hold": "multiplicative"}


def record_law(law):
    """The persuadability law as it stood from 14:13 to 15:56: additive excitation."""
    return dict(law, excitation="additive")


def current_law(law):
    """The persuadability law since 15:56: product ("multiplicative") excitation."""
    return dict(law, excitation="multiplicative")


def make(variant, law, load=0.3, beta=None, seed=0, trigger=None, forced=()):
    f = VARIANTS[variant](chi=0.5, load=load, trigger=trigger, beta=beta, seed=seed,
                          pi_law=dict(law, excitation=FORM[variant]), symmetric_poles=False)
    # pinned 2026-11-09 ~19:13 CST: the law before Billy's rulings of 18:08 (RECONCILIATION.md §7)
    f.forced = frozenset(forced)
    return f


def resting_gate(pi0, lam, alpha, kappa_pi, x, gamma=0.0, F=0.0):
    """Fixed point of the section 8.6 update for a cell with no lit neighbour that newly reads x units each moment and
    carries fatigue F:  u = 1 - pi satisfies u' = e^(-alpha kappa x) [1 - (1 - lam) c (1 - u) - lam pi0],  c = e^(-gamma F)."""
    q = math.exp(-alpha * kappa_pi * x)
    c = math.exp(-gamma * F)
    # pi' = 1 - q (1 - pi_r),  pi_r = (1 - lam) c pi + lam pi0   =>   pi (1 - q (1 - lam) c) = 1 - q + q lam pi0
    return (1 - q + q * lam * pi0) / (1 - q * (1 - lam) * c)


def relay_threshold(theta=0.9, load=0.3, wf=1.5, alpha=3.0, F=0.0):
    """A stray firing is passed on (zero noise, rested receiver, no order content at the receiver) exactly when the
    sender's gate is at least (theta - G + F) / (pi_receiver w_f). The receiver has a lit neighbour, so its gate is at
    least 1 - e^(-alpha). Returns (lowest possible threshold, highest possible threshold)."""
    return (theta - load + F) / wf, (theta - load + F) / ((1 - math.exp(-alpha)) * wf)


# ------------------------------------------------------------------------------------------ sameness at every cell, with noise
def table_uniform(seed, s, X, i):
    """A fixed uniform number for decision (moment s, species X, cell i): the noise, written as a table."""
    import hashlib
    h = hashlib.sha256(("%d|%d|%s|%d" % (seed, s, X, i)).encode()).digest()
    return int.from_bytes(h[:8], "big") / 2.0 ** 64


class TableNoiseField(IntegratedField):
    """The law with its noise read from a table u(s, X, cell - shift), so that the same noise can be laid on the ring
    turned by `shift` cells. Turning the table is a relabelling of independent, identically distributed draws, so it
    does not change the law of the noise."""
    shift, table_seed = 0, 0

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        self._cur = (s, X, i)
        return super().margin(X, i, a, new_all, new_M, s, p, g)

    def _fires(self, margin):
        s, X, i = self._cur
        x = self.beta * margin
        pr = 1.0 / (1.0 + math.exp(-x)) if x > -700 else 0.0
        return table_uniform(self.table_seed, s, X, (i - self.shift) % self.n) < pr


# ------------------------------------------------------------------------------------------ windows back into moments
def lit_arcs(row):
    """Maximal arcs of lit cells, each listed in loop order (first lit first): loop order is decreasing index, so an
    arc starts at its highest cell."""
    n = len(row)
    lit = [1 if v > 0 else 0 for v in row]
    if not any(lit):
        return []
    if all(lit):
        return [list(range(n - 1, -1, -1))]
    arcs = []
    for c in range(n):
        if lit[c] and not lit[(c + 1) % n]:                # c is the upstream end of an arc
            arc, k = [], c
            while lit[k % n]:
                arc.append(k % n)
                k -= 1
            arcs.append(arc)
    return arcs


def unbundle(Y, YK):
    """Rebuild a moment record from window counts, using only what the law declares: one cell per moment, in loop
    order. The moments in a window are read as the longest lit arc (the cone clock). An arc as long as the window is
    laid out one cell per moment. A shorter arc is laid from the window's first moment if it carries on from the cell
    where that species was last lit, and up to the window's last moment otherwise.
    Returns histories {"M": [...], "K": [...]} with an all-dark moment 0, as the simulator's own histories have."""
    n = len(Y[0])
    hist = {"M": [[0] * n], "K": [[0] * n]}
    last = {"M": None, "K": None}
    for row, rowK in zip(Y, YK):
        arcs = {"M": lit_arcs(row), "K": lit_arcs(rowK)}
        # the clock is read from the movement species, whose fronts pass cell to cell; the counter is lit by what it
        # reads of the order and can light several cells in one moment, so its arcs do not count moments
        N = max([len(a) for a in arcs["M"]] or [len(a) for a in arcs["K"]] or [0])
        if N == 0:
            continue
        for X in ("M", "K"):
            block = [[0] * n for _ in range(N)]
            newlast = last[X]
            for arc in arcs[X]:
                arc = arc[:N]
                L = len(arc)
                carries_on = last[X] is not None and (arc[0] + 1) % n == last[X]
                start = 0 if (L == N or carries_on) else N - L
                for k, c in enumerate(arc):
                    block[start + k][c] = 1
                if start + L == N:
                    newlast = arc[-1]
            hist[X].extend(block)
            last[X] = newlast
    return hist


def window_as_moment(Y, YK):
    """What an analyst does who takes each non-empty window for one moment."""
    n = len(Y[0])
    hist = {"M": [[0] * n], "K": [[0] * n]}
    for row, rowK in zip(Y, YK):
        if any(row) or any(rowK):
            hist["M"].append([1 if v else 0 for v in row])
            hist["K"].append([1 if v else 0 for v in rowK])
    return hist


# ------------------------------------------------------------------------------------------ the perceived gate
def perceiving_classes():
    """Three forms of the perceived-persuadability law, each with forced firings and each naming its own forms:
      Perceived          the record of 14:26 to 15:56: link "receiver_only", g[i<-j] = pi_i * pihat[i<-j], additive excitation
      SenderKept         the sender's channel kept, g[i<-j] = pi_i * pi_j * pihat[i<-j], still with additive excitation
      SenderKeptProduct  both alternatives at once, which is the theory track's law since 15:56"""
    from perceived_law import PerceivingField

    def forms(excitation, link):
        class Named(ForcedMixin, PerceivingField):
            def __init__(self, *args, pi_law=None, perception=None, **kw):
                super().__init__(*args, pi_law=dict(pi_law, excitation=excitation),
                                 perception=dict(perception or {}, link=link), **kw)
        return Named

    Perceived = forms("additive", "receiver_only")
    SenderKept = forms("additive", "sender_kept")
    SenderKeptProduct = forms("multiplicative", "sender_kept")
    return Perceived, SenderKept, SenderKeptProduct


# ------------------------------------------------------------------------------------------ PLAN-4: the hold arm
class ProductHoldMixin:
    """The product form, with a neighbour counted as exciting if it is lit now or was lit one moment ago, so that a
    cell that fired on persuasion keeps its gate for the moment it passes the message on."""

    def excitation(self, i, s, new_all):
        n = self.n
        now = sum(self.a[X][(i + d) % n] for X in ("M", "K") for d in (1, -1))
        before = sum(self.history[X][s - 1][(i + d) % n] for X in ("M", "K") for d in (1, -1)) if s >= 1 else 0
        ext = self.extra.get((s, i), 0.0)
        if self.trigger and s == self.trigger[0] and i == self.trigger[1]:
            ext += self.trigger[2]
        return (max(now, before) + ext) * (1 + self.pi_law["kappa_pi"] * new_all[i])


class ProductHoldField(ForcedMixin, ProductHoldMixin, IntegratedField):
    pass


VARIANTS["hold"] = ProductHoldField
