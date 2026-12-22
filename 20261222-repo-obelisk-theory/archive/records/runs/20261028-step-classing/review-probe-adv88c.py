# tracker #88 review probe (starscream) part 3: a pooled WITH that is UNDECIDED without Hamilton, no side AGAINST.
import sys, importlib.util
sys.path.insert(0, sys.argv[1])
import repro88 as r
sc = r.sc
t = ([{'h': -1, 'd': -1, 'side': 'defender', 'writer': 'publius (alexander hamilton)'}] * 40 +
     [{'h': -1, 'd': -1, 'side': 'opponent', 'writer': 'brutus'}] * 7 + [{'h': 1, 'd': 0, 'side': 'opponent', 'writer': 'brutus'}] * 3)
res = sc.direction_check(r.stands_from_signs(t), 'R1 synthetic', 'A', r.TINY)
print(res['verdict'].name, res['verdict'].counts(), res['bits'], {k: v.name for k, v in res['per_side'].items()},
      'without:', res['without'][1].name, 'qualified:', res['qualified'])
print('\n'.join(sc.report_direction(res)[:6]))
