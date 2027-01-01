"""Does tools/check.py notice damage? Copies the atlas data, plants one fault at a time, runs the check on the copy and expects a failure
that names the fault. Own code, standard library. Exits 1 if any fault goes unnoticed."""
import json, os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
H = os.path.dirname(os.path.abspath(__file__))


def edit(name, f):
    def g(d):
        p = os.path.join(d, 'data', name)
        t = open(p, encoding='utf8').read()
        i = t.index('=', t.index('window.ATLAS||{};')) + 1
        o = json.loads(t[i:].rstrip().rstrip(';'))
        f(o)
        open(p, 'w', encoding='utf8').write(t[:i] + json.dumps(o, ensure_ascii=False) + ';\n')
    return g


def text(name, a, b):
    def g(d):
        p = os.path.join(d, name)
        t = open(p, encoding='utf8').read()
        assert a in t, a
        open(p, 'w', encoding='utf8').write(t.replace(a, b, 1))
    return g


def node(o, i):
    return next(n for n in o['nodes'] if n['id'] == i)


def raise_role(o):
    n = node(o, 'R2-repl')
    n['recheck'], n['recheck_why'] = 'full', 'not true'


FAULTS = [
    ('a claim is missing', edit('claims.js', lambda o: o['nodes'].pop()), 'nodes in dag.json'),
    ('a relation changes its kind', edit('claims.js', lambda o: o['edges'][3].update(kind='rests')), 'edge is kept'),
    ('a supplied premise is shown as derived', edit('claims.js', lambda o: node(o, 'S-lift').update(status='derived')), 'per obligation and role'),
    ('a reported claim is shown as rechecked', edit('claims.js', raise_role), 'rechecked only where'),
    ('a partial recheck is shown as full', edit('claims.js', lambda o: node(o, 'P1-read').update(recheck='full')), 'calls partial'),
    ('a quote is altered', edit('records.js', lambda o: o[700].update(claim=o[700]['claim'] + ' indeed')), 'every record is kept'),
    ('a record is dropped', edit('records.js', lambda o: o.pop(5)), 'records per reader'),
    ('a cited quote is altered', edit('claims.js', lambda o: o['records']['R18-01'].update(claim='Something else.')), 'same text as in the reader files'),
    ('the atlas is older than its source', edit('meta.js', lambda o: o['sources'][0].update(sha256='0' * 64)), 'checksums the atlas was built from'),
    ('a card covers another card', edit('claims-layout.js', lambda o: o['screen']['boxes'].update({'S-lift': o['screen']['boxes']['S-acc']})), 'no two cards overlap'),
    ('a wire ends at the wrong claim', edit('claims-layout.js', lambda o: o['screen']['paths'][0].__setitem__(-1, [0, 0])), 'every wire starts'),
    ('two role colours become alike', text('assets/atlas.css', '--price: #9d3cb3', '--price: #3a5fe0'), 'palette light'),
    ('a home path slips in', text('index.html', '</body>', '<!-- /' + 'Users/someone/x --></body>'), 'no e-mail address'),
    ('a claim vanishes from the print plate', text('plates/claims.svg', 'data-n="R5-any"', 'data-x="R5-any"'), 'claims.svg: claims drawn'),
]


def run(f):
    name, damage, expect = f
    with tempfile.TemporaryDirectory() as t:
        d = os.path.join(t, 'visual-atlas')
        shutil.copytree(ATLAS, d, ignore=shutil.ignore_patterns('stills', 'models', '__pycache__'))
        if damage:
            damage(d)
        r = subprocess.run([sys.executable, '-I', os.path.join(H, 'check.py'), '--no-pages'], capture_output=True, text=True, env={**os.environ, 'ATLAS_DIR': d})
        fails = [l for l in r.stdout.splitlines() if l.startswith('  FAIL')]
        good = (r.returncode == 1 and any(expect in l for l in fails)) if damage else (r.returncode == 0)
        return good, name, (fails or ['no failure reported'])[0].strip()[:110] if damage else 'passes'


with ThreadPoolExecutor(4) as ex:
    res = list(ex.map(run, [('an undamaged copy', None, '')] + FAULTS))
bad = [r for r in res if not r[0]]
for g, n, why in res:
    print('  %s %s: %s' % ('caught' if g and n != 'an undamaged copy' else 'pass' if g else 'MISSED', n, why))
line = '%s self-test: %d planted faults, %d caught' % ('FAIL' if bad else 'PASS', len(FAULTS), sum(1 for r in res[1:] if r[0]))
print(line)
p = os.path.join(ATLAS, 'CHECKS.log')
t = read(p).split('\nSelf-test of the check')[0].rstrip('\n')
open(p, 'w', encoding='utf8').write(t + '\n\nSelf-test of the check (tools/selftest.py): one fault planted at a time in a copy of the data\n' + '\n'.join('  %s %s: %s' % ('caught' if g and n != 'an undamaged copy' else 'pass' if g else 'MISSED', n, why) for g, n, why in res) + '\n' + line + '\n')
sys.exit(1 if bad else 0)
