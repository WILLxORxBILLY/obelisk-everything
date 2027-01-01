"""Builds the whole atlas from the repository. Own code, Python 3 standard library; the pictures need node and Chromium.
usage: python3 tools/build.py [colours] [data] [algebra] [twins] [shares] [layout] [lanes] [plates] [stills]   (no argument: everything; plates and stills run side by side)
then:  python3 tools/check.py   and   python3 tools/selftest.py"""
import os, subprocess, sys
H = os.path.dirname(os.path.abspath(__file__))
PY = lambda f, *a: [sys.executable, '-I', os.path.join(H, f), *a]
NODE = lambda m: ['node', os.path.join(H, 'render.mjs'), m]
STAGES = [{'colours': PY('palette.py', '--write')}, {'data': PY('build_data.py'), 'algebra': PY('algebra.py'), 'twins': PY('twins.py'), 'shares': PY('shares.py')}, {'layout': PY('layout_claims.py'), 'lanes': PY('build_lanes.py')}, {'plates': NODE('plates'), 'stills': NODE('stills')}]
want = sys.argv[1:]
for stage in STAGES:
    run = {k: subprocess.Popen(c) for k, c in stage.items() if not want or k in want}
    for k, p in run.items():
        if p.wait():
            sys.exit('build step failed: ' + k)
