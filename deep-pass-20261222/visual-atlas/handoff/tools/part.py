"""run single parts of check.py: python3 part.py probe.json page1,page2 check1,check2   (names of functions; a page function gets its probe)"""
import sys, os, json
sys.path.insert(0, os.path.join(os.getcwd(), 'tools'))
import check as c
P = json.load(open(sys.argv[1])) if sys.argv[1] != '-' else {}
for f in [x for x in sys.argv[3].split(',') if x]:
    getattr(c, f)()
for v in [x for x in sys.argv[2].split(',') if x]:
    p = P[v]
    c.ok('%s: no error, no warning' % v, not p['log'], p['log'])
    q = p['phone']
    c.ok('%s on a phone' % v, q['wide'] <= 0 and not q['cut'] and q['tab'] and all(h >= 320 for h in q['stage']), q)
    c.ok('%s: nothing wider than the window, every control named' % v, p['overflow'] <= 0 and p['unnamed'] == 0, (p['overflow'], p['unnamed']))
    f = getattr(c, v + '_page', None)
    if f: f(p)
    else: print('no page function for', v)
print('DONE', len(c.LINES), 'FAILS', c.FAILS)
