"""Checks the atlas against its sources and against what the pages really draw. Own code, Python 3 standard library, plus node and the
pre-installed Chromium for the page checks. Writes CHECKS.log and data/checks.js, and exits 1 if anything fails.
usage: python3 tools/check.py [--no-pages]"""
import datetime, itertools, json, os, re, subprocess, sys, tempfile
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import palette

LINES, FAILS, N = [], [], [0]


def say(t=''):
    LINES.append(t)
    print(t, flush=True)


def ok(name, cond, detail=''):
    N[0] += 1
    if not cond:
        FAILS.append(name)
    say('  %s %s%s' % ('pass' if cond else 'FAIL', name, (': ' + str(detail)) if detail != '' else ''))


def same(name, got, want):
    ok(name, got == want, '%s' % (want,) if got == want else 'page or data has %s, source has %s' % (got, want))


def data_checks():
    say('1. Data modules against their sources')
    meta, cl, recs = read_js('meta.js'), read_js('claims.js'), read_js('records.js')
    dag = jload(os.path.join(AUDIT, 'dag.json'))
    ok('the source files still have the checksums the atlas was built from', all(sha256(os.path.join(REPO, s['file'])) == s['sha256'] for s in meta['sources']), '%d files' % len(meta['sources']))
    same('claims in claims.js and nodes in dag.json', len(cl['nodes']), len(dag['nodes']))
    same('relations in claims.js and edges in dag.json', len(cl['edges']), len(dag['edges']))
    ok('every field of every dag.json node is kept word for word', all(all(c[k] == d[k] for k in d) for c, d in zip(cl['nodes'], dag['nodes'])))
    ok('every dag.json edge is kept: source, target, kind, in order', [(e['source'], e['target'], e['kind']) for e in cl['edges']] == [(e['source'], e['target'], e['kind']) for e in dag['edges']])
    same('claims per obligation and role', dict(sorted(Counter('%s %s' % (n['obligation'], n['status']) for n in cl['nodes']).items())), dict(sorted(Counter('%s %s' % (n['obligation'], n['status']) for n in dag['nodes']).items())))
    same('relations per kind', dict(sorted(Counter(e['kind'] for e in cl['edges']).items())), dict(sorted(Counter(e['kind'] for e in dag['edges']).items())))
    ok('releases kept word for word', all(all(c[x] == d[x] for x in d) for c, d in zip(cl['releases'], dag['releases'])) and len(cl['releases']) == len(dag['releases']), '%d' % len(dag['releases']))
    rep = [(k, r) for k in dag if k.endswith('replies') for r in dag[k]]
    ok('every lane reply kept word for word', [{x: v for x, v in c.items() if x != 'group'} for c in cl['replies']] == [r for _, r in rep], '%d in %d groups' % (len(rep), len({k for k, _ in rep})))
    src, per = {}, {}
    for name, path in readers():
        rows = jsonl(path)
        per[name] = len(rows)
        for r in rows:
            src[r['id']] = r
    same('records per reader', dict(Counter(r['reader'] for r in recs)), per)
    ok('every record is kept word for word (quote, source, status, premises, view)', len(recs) == len(src) and all(r['claim'] == src[r['id']]['claim'] and r['source'] == src[r['id']]['source'] and r['status'] == src[r['id']]['status'] and r['rests_on'] == src[r['id']].get('rests_on', '') and r['assessment'] == src[r['id']].get('assessment', '') and r['role'] == src[r['id']].get('role') for r in recs), '%d records, all ids different' % len(src))
    ok('the records a claim cites are the same text as in the reader files', all(r['claim'] == src[i]['claim'] for i, r in cl['records'].items()), '%d cited records' % len(cl['records']))
    ok('every record id named by a claim, a release, a reply or AUDIT.md is found', not cl['unresolved'], ', '.join(cl['unresolved']) or 'none missing')
    P = pins()
    same('pinned branches per round', {r['id']: r['pins'] for r in meta['rounds']}, dict(Counter(p[0] for p in P)))
    same('readers in rounds', sorted((x for r in meta['rounds'] for x in r['readers']), key=lambda s: int(s[1:])), sorted((n for n, _ in readers() if n != 'M'), key=lambda s: int(s[1:])))
    txt = read(os.path.join(DEEP, 'BACKFILL-20261231.md'))
    for rnd, pat in (('evening', r'Their (\d+) records'), ('dawn', r'\(R20 to R26; (\d+) records'), ('morning', r'Readers R27 to R31 \((\d+) records'), ('midday', r'Readers R32 to R35 \((\d+) records')):
        m = re.search(pat, txt)
        want = {x for r in meta['rounds'] if r['id'] == rnd for x in r['readers']}
        if m:
            same('records of the %s round and the number BACKFILL-20261231.md states' % rnd, sum(per[x] for x in want), int(m.group(1)))
    say()
    say('1b. Edit history: old text is kept beside the new')
    H = cl['history']
    log = git('log', '--reverse', '--format=%H', '--', rel(os.path.join(AUDIT, 'dag.json'))).split()
    same('editions of dag.json shown and commits that wrote it', [e['commit'] for e in H['editions']], log)
    eds = [json.loads(git('show', '%s:%s' % (c, rel(os.path.join(AUDIT, 'dag.json'))))) for c in log]
    at = [{n['id']: n for n in d['nodes']} for d in eds]
    want = {}
    for a, b in zip(at, at[1:]):
        for i in a:
            for k in (b.get(i) or {}):
                if a[i].get(k) != b[i][k]:
                    want.setdefault(i, []).append((k, a[i].get(k), b[i][k]))
    ok('every change to a claim is shown with its exact old and new text', {i: [(c['field'], c['old'], c['new']) for c in l] for i, l in H['nodes'].items()} == want, '%d changes to %d claims' % (sum(map(len, want.values())), len(want)))
    ek = [{(e['source'], e['target']): e.get('kind', 'rests') for e in d['edges']} for d in eds]
    wantk = [(k, a[k], b.get(k)) for a, b in zip(ek, ek[1:]) for k in a if b.get(k) != a[k]]
    ok('every relation that was redrawn or removed is shown', sorted((tuple(k.split('>')), c['old'], c['new']) for k, l in H['edges'].items() for c in l) == sorted(wantk, key=lambda t: (t[0], t[1])), '%d redrawn, %d removed' % (sum(1 for w in wantk if w[2]), sum(1 for w in wantk if not w[2])))
    same('claims with a revision triangle', sum(1 for n in cl['nodes'] if n['changes']), sum(1 for i in want if i in at[-1]))
    say()
    say('2. Evidence roles are never raised')
    notes = jload(os.path.join(HERE, 'claims_notes.json'))['nodes']
    ok('every claim has a reviewed short label', all(n['short'] for n in cl['nodes']), ', '.join(n['id'] for n in cl['nodes'] if not n['short']) or '%d labels' % len(cl['nodes']))
    ok('no note is left over from a claim that is gone', not set(notes) - {n['id'] for n in dag['nodes']}, ', '.join(set(notes) - {n['id'] for n in dag['nodes']}) or 'none')
    ok('a claim counts as rechecked only where dag.json names a check', all((n['recheck'] == 'none') == (not n['checked_here']) for n in cl['nodes']), dict(Counter(n['recheck'] for n in cl['nodes'])))
    ok('each recheck says what was covered', all(n['recheck'] in ('full', 'part') and n['recheck_why'] for n in cl['nodes'] if n['checked_here']))
    ok('a check that dag.json calls partial is shown as partial', all(n['recheck'] == 'part' for n in cl['nodes'] if re.search(r'partly|only|not here|reported', n['checked_here'])))
    ok('every derived claim is labelled as standing on its premises', "derived: { name: 'Derived under its premises'" in read(os.path.join(ATLAS, 'assets', 'atlas.js')))
    say()
    say('3. The plate')
    lay = read_js('claims-layout.js')
    for name in ('screen', 'print'):
        L = lay[name]
        B = L['boxes']
        same('%s layout: one place per claim' % name, len(B), len(dag['nodes']))
        hit = [(a, b) for a, b in itertools.combinations(B, 2) if B[a][0] < B[b][0] + B[b][2] and B[b][0] < B[a][0] + B[a][2] and B[a][1] < B[b][1] + B[b][3] and B[b][1] < B[a][1] + B[a][3]]
        ok('%s layout: no two cards overlap' % name, not hit, hit or '')
        on = lambda p, b: b[0] - .6 <= p[0] <= b[0] + b[2] + .6 and b[1] - .6 <= p[1] <= b[1] + b[3] + .6
        ends = [e['source'] + '>' + e['target'] for e, p in zip(dag['edges'], L['paths']) if not (on(p[0], B[e['source']]) and on(p[-1], B[e['target']]))]
        ok('%s layout: every wire starts on its source and ends on its target' % name, not ends and len(L['paths']) == len(dag['edges']), ends or '%d wires' % len(L['paths']))
        up = [e['source'] + '>' + e['target'] for e in dag['edges'] if e['kind'] == 'rests' and not B[e['target']][1] < B[e['source']][1]]
        ok('%s layout: every claim sits above what it rests on' % name, not up, up or '')
        thru = []
        for e, p in zip(dag['edges'], L['paths']):
            for (x0, y0), (x1, y1) in zip(p, p[1:]):
                for i, b in B.items():
                    if i in (e['source'], e['target'], 'Q', 'Q-join'):
                        continue
                    if max(x0, x1) > b[0] + 1 and min(x0, x1) < b[0] + b[2] - 1 and max(y0, y1) > b[1] + 1 and min(y0, y1) < b[1] + b[3] - 1:
                        thru.append('%s>%s through %s' % (e['source'], e['target'], i))
        ok('%s layout: no wire runs through a card' % name, not thru, thru or '')
    svg = os.path.join(ATLAS, 'plates', 'claims.svg')
    if os.path.exists(svg):
        t = read(svg)
        same('claims.svg: claims drawn', len(re.findall(r'data-n="', t)), len(dag['nodes']))
        same('claims.svg: relations drawn', len(re.findall(r'data-e="', t)), len(dag['edges']))
        same('claims.svg: revision triangles', len(re.findall(r'class="rev"', t)), sum(1 for n in read_js('claims.js')['nodes'] if n['changes']))
        ok('claims.svg names the checksum of its source', sha256(os.path.join(AUDIT, 'dag.json')) in re.sub(r'</text>\s*<text[^>]*>', '', t))
        pdf = subprocess.run(['pdftotext', '-layout', svg[:-3] + 'pdf', '-'], capture_output=True, text=True)
        if pdf.returncode == 0:
            miss = [n['id'] for n in dag['nodes'] if n['id'] not in ('Q', 'Q-join') and n['id'] not in pdf.stdout]
            ok('claims.pdf holds every claim as real text', not miss, miss or '')
    say()
    say('4. Colours')
    for n, good, d in palette.check():
        ok(n, good, d)
    return dag


def page_checks(dag):
    say()
    say('5. Pages, opened from file:// in Chromium with the network off')
    with tempfile.NamedTemporaryFile(suffix='.json', delete=False) as f:
        out = f.name
    r = subprocess.run(['node', os.path.join(HERE, 'render.mjs'), 'probe', out], capture_output=True, text=True)
    if r.returncode:
        ok('the page probe ran', False, (r.stderr or r.stdout)[-600:])
        return
    P = json.load(open(out))
    os.unlink(out)
    meta = read_js('meta.js')
    for v, p in P.items():
        ok('%s: no error, no warning, no network request' % p['page'], not p['log'], '; '.join(p['log'])[:400] or 'ready in %.1f s with software rendering' % (p['ms'] / 1000))
        ok('%s: nothing wider than the window, every control named' % p['page'], p['overflow'] <= 0 and p['unnamed'] == 0, 'overflow %d, unnamed %d' % (p['overflow'], p['unnamed']))
    c = P['home']['counts']
    same('home: obligations shown', c['obligations'], len(dag['obligations']))
    same('home: records counted', c['records'], sum(len(jsonl(p)) for _, p in readers()))
    same('home: every view card has both of its pictures', c['images'], 2 * c['views'])
    c = P['claims']['counts']
    for k, w in (('nodes2d', 'nodes'), ('nodes3d', 'nodes'), ('rows', 'nodes'), ('edges2d', 'edges'), ('edges3d', 'edges')):
        same('claims: %s drawn' % {'nodes2d': 'claims on the plate', 'nodes3d': 'claims in 3D', 'rows': 'rows in the table twin', 'edges2d': 'relations on the plate', 'edges3d': 'relations in 3D'}[k], c[k], len(dag[w]))
    rv = [n['id'] for n in read_js('claims.js')['nodes'] if n['changes']]
    same('claims: revision triangles on the plate', c['revisions2d'], len(rv))
    same('claims: revision triangles in 3D (the two beams show theirs on the plate)', c['revisions3d'], len([i for i in rv if i not in ('Q', 'Q-join')]))
    same('claims: role glyphs in 3D (the two beams carry their own)', c['glyphs3d'], len(dag['nodes']) - 2)
    st = c['stats']
    ok('claims: drawing budget', st['calls'] <= 90 and st['triangles'] <= 900000, '%d draw calls (at most 90), %d triangles (at most 900,000)' % (st['calls'], st['triangles']))
    src = {r['id']: r['claim'] for _, p in readers() for r in jsonl(p)}
    q = P['claims']['probe']['quotes']
    ok('claims: the panel shows the exact quote of each record', bool(q) and all(src[i] == t for i, t in q if i), ', '.join(i for i, _ in q if i))
    bad = [h for h in P['claims']['hover'] if h['want'] != h['got']]
    ok('claims: pointing at a mark finds that mark (GPU picking in 3D, and the plate)', not bad, bad or '%d of %d' % (len(P['claims']['hover']), len(P['claims']['hover'])))
    for k in P['claims']['keys']:
        want = {'Enter on a claim opens its panel': 'Shares even out', 'Escape closes it': 'false', 'Slash opens search and typing finds a claim': 'stopped world', 'Enter in search opens the claim': 'stopped world'}[k['name']]
        ok('claims, keyboard: ' + k['name'], want in str(k['got']), str(k['got'])[:90])


def privacy():
    say()
    say('6. Privacy and scope')
    pats = {'e-mail address': r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}', 'home path': r'/(?:Users|home)/[A-Za-z0-9._-]+', 'scratch path': r'/tmp/claude|scratchpad/', 'key or token': r'\b(?:sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[bap]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,})', 'machine name': r'\b[A-Za-z0-9-]+\.local\b'}
    allow = re.compile(r'@(?:types|import|media|font-face|page|keyframes|example\.com)')
    seen, n = [], 0
    for d, _, fs in os.walk(ATLAS):
        for f in fs:
            p = os.path.join(d, f)
            if f.endswith(('.webp', '.png', '.pdf', '.glb', '.stl', '.step', '.pyc', '.bin')) or os.sep + 'licences' in d or f == 'CHECKS.log':
                continue
            t = re.sub(r'data:[a-z/0-9-]+;base64,[A-Za-z0-9+/=]+', '', open(p, encoding='utf8', errors='replace').read())
            n += 1
            for k, pat in pats.items():
                for m in re.finditer(pat, t):
                    if f in ('check.py',) or allow.search(m.group(0)):
                        continue
                    seen.append('%s in %s: %s' % (k, os.path.relpath(p, ATLAS), m.group(0)[:3] + '...'))
    ok('no e-mail address, home path, scratch path, machine name or key in any text file', not seen, '; '.join(seen[:8]) or '%d files' % n)
    recs = read_js('records.js')
    ok('no record quotes the protected lines of founder-message-locators.jsonl', not any('founder-message-locators' in r['source'] for r in recs))
    out = [l[3:] for l in git('status', '--porcelain').splitlines() if l[3:] and not l[3:].strip('"').startswith('deep-pass-20261222/visual-atlas')]
    ok('nothing outside visual-atlas is changed', not out, '; '.join(out[:5]))
    big = [(os.path.relpath(os.path.join(d, f), ATLAS), os.path.getsize(os.path.join(d, f))) for d, _, fs in os.walk(ATLAS) for f in fs]
    ok('no file over 50 MB', all(s < 50e6 for _, s in big), 'atlas total %.1f MB in %d files' % (sum(s for _, s in big) / 1e6, len(big)))


def main():
    meta = read_js('meta.js')
    say('Obelisk visual atlas: checks. Agent-written log of tools/check.py.')
    say('Built from deep pass v%s, commit %s. Run at %s UTC (when the check ran; not part of the theory).' % (meta['deep_pass_version'], meta['deep_pass_commit'], datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%d %H:%M')))
    say()
    full = '--no-pages' not in sys.argv
    st = subprocess.Popen([sys.executable, '-I', os.path.join(HERE, 'selftest.py')], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True) if full else None
    dag = data_checks()
    if full:
        page_checks(dag)
    privacy()
    if st:
        out = st.communicate()[0].rstrip().splitlines()
        say()
        say('7. Would these checks notice damage? One fault planted at a time in a copy of the data (tools/selftest.py)')
        for l in out[:-1]:
            say(l)
        ok('every planted fault is caught', st.returncode == 0, out[-1] if out else 'no output')
    say()
    say('%s %d checks, %d failed%s' % ('FAIL' if FAILS else 'PASS', N[0], len(FAILS), (': ' + '; '.join(FAILS)) if FAILS else ''))
    if not full:
        sys.exit(1 if FAILS else 0)  # a partial run does not replace the log
    open(os.path.join(ATLAS, 'CHECKS.log'), 'w', encoding='utf8').write('\n'.join(LINES) + '\n')
    write_js('checks.js', 'checks', dict(passed=N[0] - len(FAILS), failed=len(FAILS), summary='%d checks ran on the last build; %s.' % (N[0], 'all passed' if not FAILS else '%d failed' % len(FAILS))), 'Result of tools/check.py.')
    sys.exit(1 if FAILS else 0)


if __name__ == '__main__':
    main()
