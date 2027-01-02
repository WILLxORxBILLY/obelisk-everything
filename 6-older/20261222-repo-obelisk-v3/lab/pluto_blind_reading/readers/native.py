"""Shared benchmark adapter: no corpus, key, annotation or previous-row text loader."""
from math import pi

# simulate sets BLAS thread counts before import; enter through a fresh interpreter.
from lab.pluto_reference import simulate as sim
from lab.pluto_reference import placement

PHASE = {'affirm': sim.PHASE['assertion'], 'deny': pi, 'past': sim.PHASE['historical_report'],
         'quote': sim.PHASE['quotation'], 'question': sim.PHASE['attributed_question'],
         'qualified': sim.PHASE['qualified_assertion']}


class NativeStream:
    def __init__(self):
        self.fit, self.fit_ref = sim.load_frozen_placement()
        self.system = sim.make_system(self.fit, 0.)
        self.started = self.open = False

    def begin(self, reset):
        if self.open or (not self.started and not reset):
            raise ValueError('finish the previous row; start a stream with reset=True')
        if reset:
            sim.prepare(self.system)
        else:
            sim.evolve(self.system)
        self.started = self.open = True

    def readings(self, text):
        """Three pre-write phase projections at the CURRENT lexical address (not a write)."""
        if not self.open:
            raise ValueError('readings require begin before observe')
        r = placement.transform(self.fit, text, evidence_state='known')
        info = {'route': r, 'phase_predictions': {}}
        if not r['write']:
            return info
        s, np = self.system, sim.np
        w = np.array(r['weights']); keep = np.flatnonzero((w > 0) & s.activation()['active'])
        if len(keep):
            p = sum(w[j] * s.native_port(j) for j in keep); p /= np.linalg.norm(p)
            info['phase_predictions'] = {k:s.predict_classical_port_reading(p, sim.CFG['obs_var'], PHASE[k])['y_pred']
                                         for k in ('affirm','deny','past')}
        return info

    def observe(self, id, text, role):
        if not self.open:
            raise ValueError('observe exactly once after begin')
        if role in (None, 'other', 'unclear'):
            op = sim.no_write([id], 'No admitted full-A role.', 'not_admitted')
        elif role in PHASE:
            r = placement.transform(self.fit, text, evidence_state='question' if role == 'question' else 'known')
            op = (sim.condition(self.system, r['weights'], PHASE[role], [id], 'source') if r['write'] else
                  sim.no_write([id], r['reason'], 'lexical_abstention'))
        else:
            raise ValueError('unknown role')
        self.open = False
        return sim.plain(op)
