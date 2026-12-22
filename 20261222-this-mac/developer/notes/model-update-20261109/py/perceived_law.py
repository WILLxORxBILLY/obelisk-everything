"""Perceived persuadability (R7 (d)) inside the law. Agent-written 2026-11-09 for LAW-AS-NETWORK.md §9, on Billy's
message of 14:26. Standard library only. Subclasses IntegratedField, which is left unchanged.

Receiver i keeps, for each neighbour j, a perception pihat[i<-j] in [0, 1] of j's responsiveness to persuasion:
  - it watches its own movement firings a_i(s-1) and j's reply a_j(s), on moments when j was eligible at s-1 (j had
    not fired in the last R moments; i can see that, since j is its neighbour);
  - it keeps forgetting counts n1, k1 (i lit; j replied) and n0, k0 (i quiet; j replied), discounted by rho each moment;
  - pihat = clip((logit((k1 + 1/2)/(n1 + 1)) - logit((k0 + 1/2)/(n0 + 1))) / kappa_dir, 0, 1), where kappa_dir is the
    receiver's own model of how much one unit of gate lifts the sender's log-odds of replying (kappa_f for the
    neighbour that receives i through w_f, kappa_b through w_b); until both n1 and n0 reach n_min, pihat = pihat0.
Second evidence channel (Billy, 15:00): cone-corroborated responsiveness. At moment s receiver i reads newly
arrived movement content new_M[i](s). Subtracting what it can account for itself (its own deposit at s and its two
neighbours' deposits at s - 1, all observed) leaves the residual R_i(s): deposits from distance >= 2, emitted at
s - d. A firing of j's far neighbour at s - 2 (distance 2 from i) arrives in R_i(s) exactly when j's response to it,
at s - 1, is visible to i. So for each decision of j taken at s - 2 (j eligible then), with i itself quiet at s - 2:
and with i's other neighbour quiet over s - 4 .. s - 2 (so that a wave receding on that side, whose deposits also
arrive from distance >= 2, is not mistaken for j's input): context "corroborated" if R_i(s) >= r_c, "quiet" otherwise; counts m1, r1 (corroborated; j fired at s - 1) and m0, r0.
  pihat_cone = clip((logit((r1 + 1/2)/(m1 + 1)) - logit((r0 + 1/2)/(m0 + 1))) / kappa_cone, 0, 1),
with kappa_cone the receiver's model of how strongly j's far neighbour drives j: kappa_f for the upstream neighbour
(its far neighbour feeds it through w_f), kappa_b for the downstream one (through w_b), the mirror of the reply
channel's. The two channels are pooled by evidence:
  pihat = (n_min * pihat0 + w_r * pihat_reply + w_c * pihat_cone) / (n_min + w_r + w_c),
w_r = min(n1, n0) and w_c = min(m1, m0), each counted only once both of its counts reach n_min.
Everything used is still at cell i: its own reads, its own firings, its neighbours' firings. The cone is kept. The exchange from j into i passes the gate
    g[i<-j] = pi_i * pi_j * pihat[i<-j]            (perception["link"] = "sender_kept", the law since about 15:56)
the plain law's product gate pi_i pi_j (§5.4: both sides' channels must open, and they open independently) times the
receiver's trust. The sender's channel being shut is a fact at the sender's end of the link (R7 (a)); the receiver
does not read pi_j, it adds its own judgement of j's behaviour on top (R7 (d)). With trust 1 this is the plain law,
firing for firing. The record form of 14:26 to 15:56, g[i<-j] = pi_i * pihat[i<-j] ("receiver_only"), dropped the
sender's gate, so that a resting sender that fired by stray noise was passed on at every load, even none, because
pihat0 = 0.9 (bridge-20261109/PROOFS-FOR-THEORY.md T7, verified here: LAW-AS-NETWORK.md §9.5). The cells' model constants kappa are constants of the perception law, separate from the
law's weights; when they equal beta * w_f and beta * w_b the cells' model is the true one.
"""
import math

from integrated_law import IntegratedField


def logit(p):
    return math.log(p / (1 - p))


def estimate(n1, k1, n0, k0, kappa, n_min, pihat0):
    """The perception estimator, shared by the law and its tests."""
    if n1 < n_min or n0 < n_min:
        return pihat0
    lift = logit((k1 + 0.5) / (n1 + 1)) - logit((k0 + 0.5) / (n0 + 1))
    return min(1.0, max(0.0, lift / kappa))


def log_lr(m1, r1, m0, r0, lam1):
    """Log likelihood ratio of "responsive" (the sender fires with p1 = p0 + lam1 (1 - p0) in tested contexts) against
    "unresponsive" (p1 = p0), with p0 estimated from the quiet contexts: r1 log(p1/p0) + (m1 - r1) log((1-p1)/(1-p0))."""
    p0 = (r0 + 0.5) / (m0 + 1)
    p1 = p0 + lam1 * (1 - p0)
    return r1 * math.log(p1 / p0) + (m1 - r1) * math.log((1 - p1) / (1 - p0))


class PerceivingField(IntegratedField):

    def __init__(self, *args, perception=None, load_cell=None, pi_fixed=None, pihat_override=None, **kw):
        super().__init__(*args, **kw)
        P = perception or {}
        self.kf, self.kb = P.get("kappa_f", 1.0), P.get("kappa_b", 1.0)
        self.rho, self.n_min = P.get("rho", 0.995), P.get("n_min", 20.0)
        self.pihat0 = P.get("pihat0", 1.0 if P.get("mode", "bayes") == "gate" else 0.9)
        self.trust_all = P.get("trust_all", False)           # pihat fixed at 1: no perception (for comparison)
        self.mode = P.get("mode", "bayes")                    # "gate": 14:26 estimator; "bayes": 15:00 law
        self.use_cone = P.get("cone", True) and self.mode == "bayes"
        self.r_c = P.get("r_c", 2.0)                          # corroboration threshold on the residual (a pile-up)
        self.lam1 = P.get("lam1", 0.5)                        # the receiver's model: a responsive sender realizes at
                                                              # least this fraction of the possible lift
        self.load_cell = load_cell or {}                      # per-cell extra load (e.g. a noisy zealot)
        self.pi_fixed = pi_fixed or {}                        # cells whose actual pi is held (e.g. a zealot at 0)
        self.pihat_override = pihat_override or {}            # (i, j) -> forced perception, for tests
        self.link = P.get("link", "sender_kept")              # the link's gate: see the module docstring
        n = self.n
        self.cnt = {(i, (i + d) % n): [0.0, 0.0, 0.0, 0.0] for i in range(n) for d in (1, -1)}
        self.ccnt = {k: [0.0, 0.0, 0.0, 0.0] for k in self.cnt}        # m1, r1, m0, r0 (cone channel)
        self.pihat_parts = {}
        self.pihat = {k: self.pihat0 for k in self.cnt}
        self.pihat_hist = []
        if self.pi_law:
            for c, v in self.pi_fixed.items():
                self.pi[c] = v

    def update_pi(self, s, new_all):
        super().update_pi(s, new_all)
        for c, v in self.pi_fixed.items():
            self.pi[c] = v
        self.pi_hist[-1] = list(self.pi)

    def kappa(self, i, j):
        return self.kf if j == (i - 1) % self.n else self.kb    # i - 1 receives i through w_f; i + 1 through w_b

    def residual(self, i):
        """New movement content at i that i cannot account for itself: R_i(s) = new_M[i](s) - own movement deposit at s
        - the two neighbours' movement deposits at s - 1. (Movement only: a cell's movement unit answers movement.)"""
        s, n, M = self.s, self.n, self.history["M"]
        new = self.order.read(i, s, "M", with_imprint=False) - self.read_prev["M"][i]   # movement content only
        own = M[s][i]
        nb = sum(M[s - 1][(i + d) % n] for d in (1, -1)) if s >= 1 else 0
        return new - own - nb

    def kappa_cone(self, i, j):
        return self.kf if j == (i + 1) % self.n else self.kb   # j's far neighbour feeds j through w_f if j = i + 1

    def update_perception(self):
        s, n, R, M = self.s, self.n, self.R, self.history["M"]
        if s >= 1:
            for (i, j), c in self.cnt.items():
                for k in range(4):
                    c[k] *= self.rho
                eligible = not any(M[u][j] for u in range(max(0, s - R), s))
                if eligible:
                    if M[s - 1][i]:
                        c[0] += 1
                        c[1] += M[s][j]
                    else:
                        c[2] += 1
                        c[3] += M[s][j]
        if self.use_cone and s >= 2:
            res = [self.residual(i) for i in range(n)]
            for (i, j), c in self.ccnt.items():
                for k in range(4):
                    c[k] *= self.rho
                eligible = not any(M[u][j] for u in range(max(0, s - 2 - R + 1), s - 1))   # j free at step s - 2
                o = (2 * i - j) % n                                    # i's other neighbour
                other_quiet = not any(M[u][o] for u in range(max(0, s - 4), s - 1))
                if eligible and not M[s - 2][i] and other_quiet:
                    if res[i] >= self.r_c:
                        c[0] += 1
                        c[1] += M[s - 1][j]
                    else:
                        c[2] += 1
                        c[3] += M[s - 1][j]
        for key, c in self.cnt.items():
            if key in self.pihat_override:
                self.pihat[key] = self.pihat_override[key]
                continue
            if self.trust_all:
                self.pihat[key] = 1.0
                continue
            if self.mode == "bayes":
                i, j = key
                lo = math.log(self.pihat0 / (1 - self.pihat0))
                parts = {}
                if j == (i - 1) % self.n:                     # downstream: tested by its replies to i (via w_f)
                    parts["reply"] = log_lr(c[0], c[1], c[2], c[3], self.lam1)
                else:                                         # upstream: by its replies to its far neighbour (via w_f)
                    cc = self.ccnt[key]
                    parts["cone"] = log_lr(cc[0], cc[1], cc[2], cc[3], self.lam1)
                z = lo + sum(parts.values())
                self.pihat[key] = 1 / (1 + math.exp(-z)) if z > -700 else 0.0
                self.pihat_parts[key] = parts
                continue
            num, den = self.n_min * self.pihat0, self.n_min
            parts = {}
            if c[0] >= self.n_min and c[2] >= self.n_min:
                w = min(c[0], c[2])
                parts["reply"] = estimate(c[0], c[1], c[2], c[3], self.kappa(*key), 0, 0)
                num += w * parts["reply"]
                den += w
            cc = self.ccnt[key]
            if self.use_cone and cc[0] >= self.n_min and cc[2] >= self.n_min:
                w = min(cc[0], cc[2])
                parts["cone"] = estimate(cc[0], cc[1], cc[2], cc[3], self.kappa_cone(*key), 0, 0)
                num += w * parts["cone"]
                den += w
            if not self.use_cone and "reply" not in parts:
                self.pihat[key] = self.pihat0 if not (c[0] >= self.n_min and c[2] >= self.n_min) else parts["reply"]
            elif not self.use_cone:
                self.pihat[key] = parts["reply"]
            else:
                self.pihat[key] = num / den
            self.pihat_parts[key] = parts
        self.pihat_hist.append(dict(self.pihat))

    def perceived_gate(self, i, j, p):
        if self.link == "sender_kept":
            return p[i] * p[j] * self.pihat[(i, j)]
        if self.link == "receiver_only":
            return p[i] * self.pihat[(i, j)]
        raise ValueError(self.link)

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        """As IntegratedField.margin, with the perceived gate on the nearest-neighbour exchange. Since Billy's rulings
        of 2026-11-09 18:08 CST (agent-written): what is not exchange comes from IntegratedField.drive (so the poles are
        symmetric here too), and theta and the load are per cell. Perception is kept only for nearest neighbours, so
        longer-range couplings (Ruling 4) are not supported here."""
        if self.couplings != [(1, self.wf, self.wb)]:
            raise NotImplementedError("perception is defined for nearest-neighbour links only")
        n = self.n
        up, dn = (i + 1) % n, (i - 1) % n
        u = (self.perceived_gate(i, up, p) * self.wf * a[up] + self.perceived_gate(i, dn, p) * self.wb * a[dn]
             + self.G_c[i])
        u += self.load_cell.get(i, 0.0)
        return u + p[i] * self.drive(X, i, new_all, new_M, s) - (self.theta_c[i] + self.F[X][i])

    def step(self):
        self.update_perception()
        super().step()
