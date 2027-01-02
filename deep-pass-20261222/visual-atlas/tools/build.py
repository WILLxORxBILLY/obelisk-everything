"""Builds the whole atlas from the repository. Own code, Python 3 standard library; the pictures need node and Chromium.
usage: python3 tools/build.py [colours] [data] [algebra] [twins] [shares] [join] [ledger] [worlds] [results] [gaussian] [papers] [layout] [lanes] [corrections] [islands] [problems] [verdict] [plates] [stills] [manifest]   (no argument: everything; plates and stills run side by side)
then:  python3 tools/check.py   and   python3 tools/selftest.py
If a step fails, the data modules of before come back, so a broken build never leaves half of a new atlas. After every build the home page says that the
checks have not run yet, until tools/check.py has run."""
import os, shutil, subprocess, sys, tempfile
H = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(os.path.dirname(H), 'data')
PY = lambda f, *a: [sys.executable, '-I', os.path.join(H, f), *a]
NODE = lambda m: ['node', os.path.join(H, 'render.mjs'), m]
STAGES = [{'colours': PY('palette.py', '--write')}, {'data': PY('build_data.py'), 'algebra': PY('algebra.py'), 'twins': PY('twins.py'), 'shares': PY('shares.py'), 'ledger': PY('ledger.py'), 'worlds': PY('worlds.py'), 'results': PY('results.py'), 'gaussian': PY('gaussian.py'), 'papers': PY('papers.py')}, {'layout': PY('layout_claims.py'), 'verdict': PY('verdict.py'), 'lanes': PY('build_lanes.py'), 'corrections': PY('corrections.py'), 'join': PY('join.py')}, {'islands': PY('islands.py'), 'problems': PY('problems.py')}, {'plates': NODE('plates'), 'stills': NODE('stills')}, {'manifest': PY('manifest.py')}]
want = sys.argv[1:]
with tempfile.TemporaryDirectory() as tmp:
    shutil.copytree(DATA, os.path.join(tmp, 'data'))
    for stage in STAGES:
        run = {k: subprocess.Popen(c) for k, c in stage.items() if not want or k in want}
        bad = [k for k, p in run.items() if p.wait()]
        if bad:
            for f in os.listdir(os.path.join(tmp, 'data')):
                shutil.copy2(os.path.join(tmp, 'data', f), os.path.join(DATA, f))
            sys.exit('build step failed: %s. The data modules of before are back' % ', '.join(bad))
with open(os.path.join(DATA, 'checks.js'), 'w', encoding='utf8') as f:
    f.write('/* Written by tools/build.py. tools/check.py writes the result. */\nwindow.ATLAS=window.ATLAS||{};ATLAS.checks={"passed":null,"failed":null,"summary":"The checks have not run since the last build."};\n')
