#!/usr/bin/env python3
"""The symmetry law of selection: the analysis shared by sym_runtime.py and sym_general.py (framework session, Jan 1, 2027).
Standard library only. A model gives: states, productive(s), apply_set(s, U) (all sends of U at once; None if refused),
terminals(s), stab(s) (the symmetries that fix s, identity included), act_send(g, m), act_state(g, s).
A law singles out nothing when it commutes with every symmetry. At a state s with stabilizer H:
  - a law that picks one send must pick a send fixed by H (Lean: fixed_of_namefree, selector_iff);
  - a law that enacts a set of sends at once must enact a union of H-orbits (Lean: set_law_invariant);
  - a law that picks at random must give equal weight within each H-orbit (Lean: weight_const_on_orbit).
NF(s): some law that singles out nothing and enacts sets of sends at once, with no refusal, completes from s."""
import itertools
def orbits(items, H, act):
    seen, out = set(), []
    for m in items:
        if m in seen: continue
        o = frozenset({act(g, m) for g in H} | {m}); seen |= o; out.append(o)
    return out
class Analysis:
    def __init__(self, model):
        self.M = model; self.nf = {}
    def NF(self, s):
        if s in self.nf: return self.nf[s]
        M = self.M; pr = M.productive(s)
        if not pr: self.nf[s] = True; return True
        orbs = orbits(pr, M.stab(s), M.act_send)
        ok = False
        for k in range(1, len(orbs) + 1):
            for combo in itertools.combinations(orbs, k):
                s2 = M.apply_set(s, frozenset().union(*combo))
                if s2 is not None and s2 != s and self.NF(s2): ok = True; break
            if ok: break
        self.nf[s] = ok; return ok
    def NF_label(self, s, e):
        """With the end e supplied as a label: can a law that singles out nothing else complete? Its symmetries are those
        that fix both the state and e."""
        key = (s, e)
        if not hasattr(self, 'nfl'): self.nfl = {}
        if key in self.nfl: return self.nfl[key]
        M = self.M; pr = M.productive(s)
        if not pr: self.nfl[key] = True; return True
        K = [g for g in M.stab(s) if M.act_state(g, e) == e]
        orbs = orbits(pr, K, M.act_send); ok = False
        for k in range(1, len(orbs) + 1):
            for combo in itertools.combinations(orbs, k):
                s2 = M.apply_set(s, frozenset().union(*combo))
                if s2 is not None and s2 != s and self.NF_label(s2, e): ok = True; break
            if ok: break
        self.nfl[key] = ok; return ok
    def agreeing(self, states):
        """Agreeing states with a productive send: is the next send forced, free among fixed sends, or tied?"""
        M = self.M; r = dict(n=0, forced=0, forced_single=0, several=0, tie=0, tie_orbit={}, one_orbit=0, instep_refused=0, nf_false=0)
        for s in states:
            pr = M.productive(s)
            if not pr: continue
            r['n'] += 1; H = M.stab(s); orbs = orbits(pr, H, M.act_send)
            nfix = sum(1 for o in orbs if len(o) == 1)
            if nfix == 1:
                r['forced'] += 1; r['forced_single'] += len(pr) == 1
            elif nfix >= 2: r['several'] += 1
            else:
                r['tie'] += 1; k = min(len(o) for o in orbs); r['tie_orbit'][k] = r['tie_orbit'].get(k, 0) + 1
            r['one_orbit'] += len(orbs) == 1
            r['instep_refused'] += M.apply_set(s, frozenset(pr)) is None
            r['nf_false'] += not self.NF(s)
        return r
    def disagreeing(self, states):
        """Disagreeing states: ends, fixed ends, end orbits, and whether a law that singles out nothing can complete."""
        M = self.M; r = dict(n=0, orderdep=0, fixed_end=0, no_fixed_end=0, nf_false=0, nf_false_orderdep=0, one_end_orbit=0,
                             weights={}, least_end_orbit={}, smallest=None, nf_but_no_fixed=0)
        for s in states:
            r['n'] += 1; T = M.terminals(s); H = M.stab(s)
            nf = self.NF(s)
            if not nf: r['nf_false'] += 1
            if len(T) < 2: continue
            r['orderdep'] += 1
            if not nf: r['nf_false_orderdep'] += 1
            eo = orbits(sorted(T, key=M.key), H, M.act_state)
            if any(len(o) == 1 for o in eo): r['fixed_end'] += 1
            else:
                r['no_fixed_end'] += 1; k = min(len(o) for o in eo); r['least_end_orbit'][k] = r['least_end_orbit'].get(k, 0) + 1
                if nf: r['nf_but_no_fixed'] += 1
                if len(eo) == 1:
                    r['one_end_orbit'] += 1; w = f'1/{len(T)}'; r['weights'][w] = r['weights'].get(w, 0) + 1
                if r['smallest'] is None or M.size(s) < M.size(r['smallest'][0]): r['smallest'] = (s, T)
                least = [o for o in eo if len(o) == k]
                if any(self.NF_label(s, e) for o in least for e in o): r['label_enough'] = r.get('label_enough', 0) + 1
        return r
