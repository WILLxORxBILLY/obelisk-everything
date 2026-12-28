#!/usr/bin/env python3
"""Turn a table of fact coordinates over time into cube.html layouts.

Input CSV columns: fact,label,colour,time,x,y,z
Output: <outdir>/blm-<time>.json  (one point per fact at that time)
        <outdir>/blm-trajectories.json (chained segments per fact, plus end points)
        <outdir>/blm-series.json (time series for the page's Timeline slider; load with Import JSON)
Agent-written 2026-11-07.
"""
import csv, json, sys, os
from collections import OrderedDict

def clamp(v):
    """CSV values are on [0, 1]; the page's origin is the cube's centre, so output is on [-1, 1]."""
    v = float(v)
    return round(2 * max(0.0, min(1.0, v)) - 1, 4)

def main(src, outdir):
    rows = list(csv.DictReader(open(src, newline='')))
    facts = OrderedDict()
    times = []
    for r in rows:
        f = facts.setdefault(r['fact'], {'label': r['label'], 'colour': r['colour'], 'pts': OrderedDict()})
        f['pts'][r['time']] = (clamp(r['x']), clamp(r['y']), clamp(r['z']))
        if r['time'] not in times:
            times.append(r['time'])
    os.makedirs(outdir, exist_ok=True)
    n = 0
    for t in times:
        objs = []
        for key, f in facts.items():
            if t not in f['pts']:
                continue
            x, y, z = f['pts'][t]
            objs.append({'id': 'p-%s-%s' % (key, t), 'type': 'point', 'name': f['label'],
                         'color': f['colour'], 'visible': True, 'p': {'x': x, 'y': y, 'z': z}})
        json.dump({'v': 2, 'range': [-1, 1], 'settings': {'caption': 'Black Lives Matter: standing of key facts, %s.' % t},
                   'objects': objs}, open(os.path.join(outdir, 'blm-%s.json' % t), 'w'), indent=1)
        n += 1
    objs = []
    for key, f in facts.items():
        ts = list(f['pts'].items())
        for (t0, a), (t1, b) in zip(ts, ts[1:]):
            objs.append({'id': 's-%s-%s' % (key, t0), 'type': 'segment', 'name': '%s %s→%s' % (f['label'], t0, t1),
                         'color': f['colour'], 'visible': True,
                         'a': {'x': a[0], 'y': a[1], 'z': a[2]}, 'b': {'x': b[0], 'y': b[1], 'z': b[2]}})
        t_last, p = ts[-1]
        objs.append({'id': 'p-%s-end' % key, 'type': 'point', 'name': f['label'] + ' (' + t_last + ')',
                     'color': f['colour'], 'visible': True, 'p': {'x': p[0], 'y': p[1], 'z': p[2]}})
    json.dump({'v': 2, 'range': [-1, 1], 'settings': {'caption': 'Black Lives Matter: trajectories of key facts, %s to %s.' % (times[0], times[-1])},
               'objects': objs}, open(os.path.join(outdir, 'blm-trajectories.json'), 'w'), indent=1)
    # time series for the page's Timeline slider
    series = {'times': times, 'facts': []}
    for key, f in facts.items():
        series['facts'].append({'id': key, 'label': f['label'], 'colour': f['colour'],
                                'points': {t: list(p) for t, p in f['pts'].items()}})
    json.dump({'v': 2, 'range': [-1, 1], 'settings': {'caption': 'Black Lives Matter: standing of key facts, %s to %s.' % (times[0], times[-1])},
               'series': series}, open(os.path.join(outdir, 'blm-series.json'), 'w'), indent=1)
    print('wrote %d slices + trajectories + series to %s' % (n, outdir))

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
