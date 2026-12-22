# tracker #87 review probe: recompute RESULTS §1/§4 numbers from results87.json
import json, sys
d = json.load(open(sys.argv[1]))
s = d['stand']; pr = d['paired']; v = d['verdicts']
def pc(a, b): return 100.0 * a / b if b else float('nan')
arms = ['E4','T50','T57','T66','E5','B5','E6','S50','A4','A6']
print("false rates (sl/pass) tent/sector/sweep")
for a in arms:
    print(a, ["%.1f%% (%d/%d)" % (pc(s[a]['mover|'+x]['sl'], s[a]['mover|'+x]['pass']), s[a]['mover|'+x]['sl'], s[a]['mover|'+x]['pass']) for x in ('tent','sector','sweep')])
print("pass% -> catch%")
for w in ['chord|tent','chord|sector','chord|sweep','gentle|tent','route|sector','decel','chord_random']:
    print(w, {a: "%.0f->%.0f" % (pc(s[a][w]['pass'], s[a][w]['stands']), pc(s[a][w]['sl'], s[a][w]['pass'])) for a in arms[:8]})
print("paired control->calendar")
for c in ['T50','T57','T66','B5','S50']:
    print(c, {w.split('|',1)[1]: "%.0f->%.0f(n%d)" % (pc(pr[w]['control'], pr[w]['both']), pc(pr[w]['calendar'], pr[w]['both']), pr[w]['both']) for w in pr if w.startswith(c+'|') and not w.split('|',1)[1].startswith('mover')})
print("kinds separated of nine")
for a in arms:
    print(a, v[a]['count9_at'])
print("gentle separated anywhere:", [(a,k) for a in arms for k,x in v[a]['kind_separated'].items() if k.startswith('gentle') and x])
print("counting")
for k, c in sorted(d['counting'].items()):
    print(k, c['counts'], {t: (p['named'], p['batches'], p['wrong_t'], p['wrong_r'], round(p['decided_per_named'],1)) for t, p in c['per_truth'].items()})
for key in ['S50|N20|route_to_sector|0.5','E6|N20|route_to_sector|0.5','T50|N20|chord_to_tent|0.5','S50|N10|chord_to_sector|0.5','B5|N40|decel|0.5','E5|N40|decel|0.5','B5|N20|decel|0.5','E5|N20|decel|0.5','S50|N40|gentle_to_tent|0.5']:
    m = {t: d['main'].get(key+'|'+t) for t in ('tent','sector','sweep')}
    print(key, {t: (str(x)[:120]) for t, x in m.items()})
