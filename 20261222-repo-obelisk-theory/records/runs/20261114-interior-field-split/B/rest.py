import sys, json; sys.path.insert(0, '.')
from drive import *
import drive; drive.EXE = os.path.join(B, 'cone2')
out = {}
cases = {'Aplus': ('Ap', 'top', 5), 'Cplus': ('Cp', 'top', 0.01), 'Aminus': ('Am', 'top', 0.01), 'Cminus': ('Cm', 'top', 0.01)}
for name, (law, es, qs) in cases.items():
    d = run(law, 4, es=es, qs=qs)
    d2 = run(law, 4, es=es, qs=qs, dt=0.0025)
    r = {'status': d['status'], 't': d['t'], 'outside_total': d['outside_total'], 'inside_total': d['inside_total'],
         'R0': d['R'][0], 'R12': d['R'][12], 'R23': d['R'][23], 'E0': d['E'][0], 'E12': d['E'][12],
         'Q0': d['Q'][0], 'Q12': d['Q'][12], 'centre0': d['centre'][0], 'centre21': d['centre'][21],
         'argmaxE': max(range(24), key=lambda k: d['E'][k]), 'argmaxQ': max(range(24), key=lambda k: d['Q'][k]),
         'E': d['E'], 'Q': d['Q'], 'R': d['R'], 'centre': d['centre'],
         'dt_half_outside': d2['outside_total'], 'dt_half_inside': d2['inside_total'], 'dt_half_status': d2['status']}
    out[name] = r
    print(name, {k: v for k, v in r.items() if not isinstance(v, list)}, flush=True)
for g in (3, 6):
    d = run('Am', g, es='top', qs=0.01)
    out[f'Am_g{g}'] = {'status': d['status'], 'outside_total': d['outside_total'], 'inside_total': d['inside_total']}
    print('Am', g, out[f'Am_g{g}'], flush=True)
# tip
for kap in (1, 3):
    gt, lo, hi = tip(kap=kap)
    conf = {}
    for g in (lo - 0.01, hi + 0.01):
        d = run('Am', g, kap=kap, es='top', qs=1e-4, mode='tip', tmax=100000)
        conf[g] = (d['status'], d['t'], d['inside_total'])
    out[f'tip_kap{kap}'] = {'tip': gt, 'lo': lo, 'hi': hi, 'confirm': {str(k): v for k, v in conf.items()}}
    print('tip', kap, out[f'tip_kap{kap}'], flush=True)
print('UNSETTLED', unsettled)
json.dump(out, open('rest.json', 'w'))
